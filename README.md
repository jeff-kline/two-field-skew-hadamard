# Real skew Hadamard matrices from quaternary conference matrices

Jeffery Kline

**Status: version 0.2.0 admitted December 2, 2026 (UTC).** [Tag v0.2.0](https://github.com/jeff-kline/two-field-skew-hadamard/tree/v0.2.0) · [Version DOI](https://doi.org/10.5281/zenodo.24750060) · [All versions](https://doi.org/10.5281/zenodo.24735228) · [Release record](ADMISSION.md)

Admission records the checks completed under Kline’s [research standard](https://jeff-kline.github.io/posts/research-program/index.html). Independent expert peer review remains outstanding. [Paper](paper/main.pdf) · [TeX source](paper/main.tex) · [Previous release](https://doi.org/10.5281/zenodo.24735229)

For twenty odd integers $v$, Cati and Pasechnik list $16v$ as the smallest known order of the form $2^t v$ for a skew Hadamard matrix. We construct real skew Hadamard matrices of order $8v$ in all twenty cases, beginning at order 2440. A skew-symmetric quaternary conference matrix of order $n$ gives a real skew Hadamard matrix of order $n(q+1)$ for every prime power $q\equiv3\pmod4$. Quartic characters give fourteen of the twenty orders. Three explicit conference matrices of orders 10, 26 and 46 give the other six.

## What is new

Version 0.1.0 used Pender's quartic array with two signed permutations of the rows of a Paley matrix. The same blocks work with any skew-symmetric quaternary conference matrix. The three explicit seeds give six further orders: 2440, 5240, 5512, 6072, 6920 and 7544. The nested family from the first version comes from odd-degree extensions of the quartic-character field. Historical priority for the general construction remains open. [Cati and Pasechnik, Table 5](https://arxiv.org/pdf/2411.18897v2#page=19) · [Prior-work comparison](audit/PRIOR-ART.md)

## Earlier work

Hall gave three Hadamard blocks with the required cross-product identities. The Paley blocks here also satisfy the transpose symmetries that make the output skew. Pender's quartic array supplies the two-field precedent. [Hall, Lemmas 14.1.5 and 14.1.7](https://doi.org/10.1002/9781118032862) · [Pender, §6.1](https://www.ulethbridge.ca/sites/default/files/2020/12/pender_thesis.pdf#page=84)

## Paper and verification

[Read the paper](paper/main.pdf) or [inspect the TeX source](paper/main.tex). Table 1 gives the seventeen two-field examples and marks the three odd parts beyond the range of Cati and Pasechnik’s Table 5. Table 2 gives the seed and field sizes for the six additional orders.

Run `make verify` with PARI/GP to check the finite-field identities and the comparison with Pender. Run `make verify-full` with PARI/GP and a C++20 compiler to check the three seed certificates, construct all six additional real matrices, and verify each entire Gram matrix. The same command also checks orders 24 and 3480. Run `make paper` with pdfLaTeX to rebuild the paper. [Verification details](VERIFICATION.md)

Jeffery Kline directed the work and used AI in deriving, checking and writing it. Separate AI sessions checked the construction, the seed certificates and the source comparison. [Audit ledger](audit/LEDGER.md)

The paper and code are available under GPL-3.0-only. [License](LICENSE) · [Citation metadata](CITATION.cff) · [Corrections and versions](CORRECTIONS.md)
