# Verification

From the repository root run `sh verify.sh`. It uses Ruby (standard library), PARI/GP and a C++20 compiler. It runs the two matrix checks sequentially, in temporary storage. The packaged coset lists determine all entries. Compare standard output to [the transcript](evidence/verified.log).

1. The Ruby generator verifies the coset partition, all printed autocorrelations, both sumsets in the translation argument, row sums, the two skew words and the full four-word identity. It writes the phases of the order-146 conference matrix.
2. The C++ checker verifies every seed phase, its transpose relation and the complete conference Gram. PARI/GP generates the three real inner blocks for each prime field. The checker assembles the real sign matrix, examines its entire transpose relation, and checks every Gram entry in one triangle including its diagonal using integer dot products. Symmetry of the Gram covers the other triangle.
3. Run `make paper` to rebuild the two-page PDF with pdfLaTeX. The release uses the default Computer Modern fonts and a fixed timestamp.

The living reading copy with the version DOI on the title page has SHA-256 `56a5d5e6ae1ab893b911d62b3dabaf8d0b2ec24a8bee6d086c73702d4bc8ed7b`. The archived reading copy with the revised abstract has SHA-256 `9014dadfdb00724ed58aa75db9fd73b68d980234eafdba6cf1546ac2d673916d`.

The prime-field generator and packed checker are reproduced from the accompanying code of the odd-power paper, version 0.1.0, under GPL-3.0-only. The width-73 certificate identifies the additional input. [Earlier release](https://doi.org/10.5281/zenodo.24759475)

## Version 0.1.1 archive

Two GitHub API downloads of the tagged archive agreed before publication. The ZIP downloaded from Zenodo matched those 189,394 bytes and its advertised MD5 `7e6bb3a382154fe73d5e638a2467357f`. Its SHA-256 is `c1c1f77dc1cb9aba8dc1e368c6ebb7828d1626d05d280ea3c4e3c4050061561b`. All 17 file hashes in the archived manifest passed. A clean extraction of the tag rebuilt the PDF and reproduced both recorded matrix checks. [Version DOI](https://doi.org/10.5281/zenodo.24765370)
