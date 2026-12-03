# Skew Hadamard matrices of orders 6424 and 9928

Jeffery Kline

**Status: version 0.1.1 admitted December 2, 2026 (Chicago time).** [GitHub release](https://github.com/jeff-kline/skew-hadamard-orders-6424-and-9928/releases/tag/v0.1.1) · [Version DOI](https://doi.org/10.5281/zenodo.24765370) · [All versions](https://doi.org/10.5281/zenodo.24765369) · [Release record](ADMISSION.md) · [Public Work entry](https://jeff-kline.github.io/#project-skew-hadamard-orders-6424-and-9928)

Independent expert peer review remains outstanding. [Paper](paper/main.pdf) · [TeX source](paper/main.tex) · [Preceding odd-power construction](https://github.com/jeff-kline/odd-powers-skew-conference-hadamard/releases/tag/v0.1.0)

We construct real skew Hadamard matrices of orders 6424 and 9928. The construction at order $6424=2^3\cdot803$ updates the entry $803(4)$ in Cati and Pasechnik’s Table 5 by lowering the exponent bound from four to three. The odd part of $9928=2^3\cdot1241$ exceeds the table’s cutoff of 999. In Đoković’s construction of order 292, we replace one word of length 73 by a skew word with the same periodic autocorrelation. The resulting two skew words give a quaternary conference matrix of order 146. Applying the earlier transfer with fields of orders 43 and 67 gives the two stated orders. [Cati and Pasechnik, Table 5, p. 19](https://arxiv.org/pdf/2411.18897v2#page=19)

## What is new

Đoković’s construction used one skew word. The contribution here is the explicit second skew word that preserves the autocorrelation of the word it replaces. Page 1 gives the five short lists of cosets and the four correlations needed to verify the substitution. Page 2 applies the December 2 transfer. Historical priority for the two matrix orders remains open. [Two-page note](paper/main.pdf) · [TeX source](paper/main.tex) · [Prior-work comparison](audit/PRIOR-ART.md)

## Earlier work

The December 1 formula requires a prime-power outer field. The December 2 transfer accepts the order-146 conference matrix, and the earlier odd-power paper gives the two-skew-word recipe. Its explicit examples use other widths. Translating Đoković’s original words cannot supply a second skew word at width 73. The replacement supplies it. [Đoković, §2](https://arxiv.org/pdf/2301.02751v3#page=3) · [December 1 field formula](https://doi.org/10.5281/zenodo.24735229) · [December 2 transfer](https://doi.org/10.5281/zenodo.24750060) · [Odd-power construction](https://doi.org/10.5281/zenodo.24759475)

## Paper and verification

Run `make paper` with pdfLaTeX to rebuild the two-page note. Run `make verify` with Ruby, PARI/GP and a C++20 compiler to build the order-146 seed, assemble both real matrices, and check every entry of the skew identity and every upper-triangular Gram entry using integer arithmetic. [Verification details](VERIFICATION.md) · [Recorded results](evidence/verified.log)

Jeffery Kline directed the work and used AI in deriving, checking and writing it. The paper and code are available under GPL-3.0-only. [Review record](audit/LEDGER.md) · [License](LICENSE)

For citation use Jeffery Kline, *Skew Hadamard matrices of orders 6424 and 9928*, v0.1.1. [Citation metadata](CITATION.cff) · [Correction policy](CORRECTIONS.md)
