#include <bit>
#include <cstdint>
#include <exception>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>

struct Matrix {
    int order;
    std::vector<std::int8_t> entries;

    explicit Matrix(int n) : order(n), entries(n * n) {}

    std::int8_t& operator()(int row, int col) {
        return entries[row * order + col];
    }

    int operator()(int row, int col) const {
        return entries[row * order + col];
    }
};

void verify(const Matrix& h, bool dense_control) {
    const int n = h.order;
    const int words_per_row = (n + 63) / 64;
    std::vector<std::uint64_t> packed(n * words_per_row);
    for (int i = 0; i < n; ++i) {
        for (int j = 0; j < n; ++j) {
            const int value = h(i, j);
            if (value != 1 && value != -1) {
                throw std::runtime_error("non-sign entry at " + std::to_string(i) + ", "
                                         + std::to_string(j));
            }
            if (value + h(j, i) != (i == j ? 2 : 0)) {
                throw std::runtime_error("skew identity failed at " + std::to_string(i) + ", "
                                         + std::to_string(j));
            }
            if (value == -1) {
                packed[i * words_per_row + j / 64] |= std::uint64_t{1} << (j % 64);
            }
        }
    }

    // A bit in the XOR indicates differing signs. Zero padding contributes
    // no differences. Gram symmetry lets us check one triangle and the diagonal.
    for (int i = 0; i < n; ++i) {
        const auto* row_i = packed.data() + i * words_per_row;
        for (int j = 0; j <= i; ++j) {
            const auto* row_j = packed.data() + j * words_per_row;
            int differences = 0;
            for (int word = 0; word < words_per_row; ++word) {
                differences += std::popcount(row_i[word] ^ row_j[word]);
            }
            const int dot = n - 2 * differences;
            if (dense_control) {
                int dense_dot = 0;
                for (int k = 0; k < n; ++k) {
                    dense_dot += h(i, k) * h(j, k);
                }
                if (dot != dense_dot) {
                    throw std::runtime_error("packed and dense dot products disagree at "
                                             + std::to_string(i) + ", " + std::to_string(j));
                }
            }
            if (dot != (i == j ? n : 0)) {
                throw std::runtime_error("Gram identity failed at " + std::to_string(i) + ", "
                                         + std::to_string(j) + " with dot product " + std::to_string(dot));
            }
        }
    }
    std::cout << "Order " << n << ": " << n * n << " sign and skew entries, "
              << n * (n + 1) / 2 << " Gram entries (one triangle including the diagonal) PASS";
    if (dense_control) {
        std::cout << "; dense reference agrees";
    }
    std::cout << '\n';
}

Matrix read_seed(int n) {
    std::ifstream input("evidence/seed-" + std::to_string(n) + ".txt");
    Matrix phase(n);
    std::string row;
    for (int i = 0; i < n; ++i) {
        if (!(input >> row) || static_cast<int>(row.size()) != n) {
            throw std::runtime_error("missing or truncated conference seed");
        }
        for (int j = 0; j < n; ++j) {
            char k = row[j];
            if (i == j ? k != '.' : (k < '0' || k > '3')) {
                throw std::runtime_error("invalid seed phase");
            }
            phase(i, j) = i == j ? -1 : k - '0';
        }
    }
    if (input >> row) throw std::runtime_error("extra seed data");
    for (int i = 0; i < n; ++i) {
        for (int j = 0; j < i; ++j) {
            if (phase(i, j) != (phase(j, i) + 2) % 4) {
                throw std::runtime_error("seed is not skew-symmetric");
            }
            int counts[4] = {};
            for (int k = 0; k < n; ++k) {
                if (k != i && k != j) ++counts[(4 + phase(i, k) - phase(j, k)) % 4];
            }
            if (counts[0] != counts[2] || counts[1] != counts[3]) {
                throw std::runtime_error("seed Gram identity failed");
            }
        }
    }
    return phase;
}

Matrix read_block(std::istream& input, int m) {
    Matrix block(m);
    std::string row;
    for (int i = 0; i < m; ++i) {
        if (!(input >> row) || static_cast<int>(row.size()) != m) {
            throw std::runtime_error("missing or truncated Paley block");
        }
        for (int j = 0; j < m; ++j) {
            if (row[j] != '+' && row[j] != '-') throw std::runtime_error("invalid block entry");
            block(i, j) = row[j] == '+' ? 1 : -1;
        }
    }
    return block;
}

void verify_seed_order(std::istream& input, int n, int q) {
    int field_size;
    if (!(input >> field_size) || field_size != q) throw std::runtime_error("wrong field");
    const Matrix phase = read_seed(n);
    const int m = q + 1;
    const Matrix a = read_block(input, m);
    const Matrix s = read_block(input, m);
    const Matrix t = read_block(input, m);
    Matrix h(n * m);
    for (int i = 0; i < n; ++i) {
        for (int j = 0; j < n; ++j) {
            const int k = phase(i, j);
            const Matrix& block = k == -1 ? a : (k % 2 == 0 ? s : t);
            const int sign = k >= 2 ? -1 : 1;
            for (int r = 0; r < m; ++r) {
                for (int c = 0; c < m; ++c) h(i*m+r, j*m+c) = sign * block(r, c);
            }
        }
    }
    verify(h, h.order <= 256);
}

int main(int argc, char** argv) {
    try {
        if (argc != 4) throw std::runtime_error("usage: check SEED_ORDER FIELD_SIZE BLOCK_FILE");
        std::ifstream input(argv[3]);
        verify_seed_order(input, std::stoi(argv[1]), std::stoi(argv[2]));
        std::string extra;
        if (input >> extra) throw std::runtime_error("extra block data");
    } catch (const std::exception& error) {
        std::cerr << error.what() << '\n';
        return 1;
    }
    return 0;
}
