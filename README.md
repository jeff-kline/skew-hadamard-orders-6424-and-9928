# Skew Hadamard matrices of orders 6424 and 9928

Jeffery Kline

**Version 0.1.0 release candidate.** [Paper](paper/main.pdf) · [Release record](ADMISSION.md)

We construct real skew Hadamard matrices of orders 6424 and 9928. In Đoković’s construction of order 292, we replace one word of length 73 by a skew word with the same periodic autocorrelation. The resulting two skew words give a quaternary conference matrix of order 146. Applying the earlier transfer with fields of orders 43 and 67 gives the two stated orders.

## What is new

Đoković’s construction used one skew word. The contribution here is the explicit second skew word that preserves the autocorrelation of the word it replaces. Page 1 gives the five short lists of cosets and the four correlations needed to verify the substitution. Page 2 applies the December 2 transfer. Historical priority for the two matrix orders remains open. [Two-page note](paper/main.pdf) · [TeX source](paper/main.tex) · [Prior-work comparison](audit/PRIOR-ART.md)

## Earlier work

The December 1 formula requires a prime-power outer field. The December 2 transfer accepts the order-146 conference matrix, and the earlier odd-power paper gives the two-skew-word recipe. Its explicit examples use other widths. Cati and Pasechnik’s Table 5 lists exponent four for the odd part 803. Here the exponent is three. The odd part 1241 exceeds their cutoff of 999. [December 1 field formula](https://doi.org/10.5281/zenodo.24735229) · [December 2 transfer](https://doi.org/10.5281/zenodo.24750060) · [Odd-power construction](https://doi.org/10.5281/zenodo.24759475) · [Cati and Pasechnik, Table 5](https://arxiv.org/pdf/2411.18897v2#page=19)

## Verify

Run `sh verify.sh` with Ruby, PARI/GP and a C++20 compiler. It builds the order-146 seed from the cosets, assembles both real matrices, and verifies every entry of the skew identity and every upper-triangular Gram entry using integer arithmetic. [Verification details](VERIFICATION.md)

AI assisted the construction, checking and exposition under the author’s direction. [Release status](ADMISSION.md)
