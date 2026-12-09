# Real skew Hadamard matrices from conference matrices over roots of unity

Jeffery Kline

**Status: version 0.3.0 candidate.** It adds a theorem over $2^a$-th roots of unity and three further odd parts. Version 0.2.0 was admitted December 2, 2026 (UTC). [Version 0.2.0 release](https://github.com/jeff-kline/two-field-skew-hadamard/releases/tag/v0.2.0) · [Version 0.2.0 DOI](https://doi.org/10.5281/zenodo.24750060) · [All versions](https://doi.org/10.5281/zenodo.24735228) · [Release record](ADMISSION.md)

Admission records the checks completed under Kline’s [research standard](https://jeff-kline.github.io/posts/research-program/index.html). Independent expert peer review remains outstanding. [Paper](paper/main.pdf) · [TeX source](paper/main.tex)

For twenty odd integers $v$, Cati and Pasechnik list $16v$ as the smallest known order of the form $2^t v$ for a skew Hadamard matrix. We construct real skew Hadamard matrices of order $8v$ in all twenty cases, beginning at order 2440. A skew-symmetric quaternary conference matrix of order $n$ gives a real skew Hadamard matrix of order $n(q+1)$ for every prime power $q\equiv3\pmod4$. Quartic characters give fourteen of the twenty orders, and three explicit conference matrices of orders 10, 26 and 46 give the other six. More generally, if $q_1$ and $q$ are prime powers and $2^a$ exactly divides $q_1-1$ and divides $q+1$ for some $a\ge2$, there is a real skew Hadamard matrix of order $(q_1+1)(q+1)$. This lowers the recorded power of two for odd part 577 from $2^{29}$ to $2^8$. We build and check a matrix of order $19912=2^3\cdot2489$; a classical product gives order $2^4\cdot2489$. We also obtain order $2^5\cdot851$, one power of two below the recorded $2^6$.

## What is new

Versions 0.1.0 and 0.2.0 gave the twenty orders $8v$ from quartic characters and three explicit conference matrices. Version 0.3.0 keeps them and adds the following.

| | Version 0.2.0 | Version 0.3.0 |
|---|---|---|
| Title | Real skew Hadamard matrices from quaternary conference matrices | Real skew Hadamard matrices from conference matrices over roots of unity |
| Main theorems | Theorems 1 and 2, from quartic characters (fourth roots of unity) | Unchanged, plus **Theorem 4 (principal new result)** for $2^a$-th roots of unity and every $a\ge2$; the case $a=2$ is Theorem 2 |
| Orders below 10000 | Twenty orders $8v$ where Cati and Pasechnik list $16v$ | Unchanged |
| Odd part 577 | — | Exponent 29 lowered to 8, order 147712, from Theorem 4; follows from the proof, not built |
| Odd part 2489 | — | Order $19912=2^3\cdot2489$ from Theorem 2 with $p=37$ and $q=523$, built and checked in full; a classical product gives order $2^4\cdot2489$ |
| Odd part 851 | — | Order $27232=2^5\cdot851$, one power of two below Cati and Pasechnik's $2^6$; Theorem 1 with the order-74 conference matrix of the odd-powers paper; not built |
| New credits | — | Ionin and Kharaghani (Theorem 3.4 with $d=1$) for the exterior array of Theorem 4; the odd-powers paper and Đoković and Kotsireas for the order-74 matrix; Szekeres and Williamson's product for the classical order $2^4\cdot2489$ |
| Verification | `make verify-full` builds the six seed orders and checks orders 24 and 3480 | Also regenerates the order-38 matrix and builds and checks order 19912 |
| Unchanged | | The nested family, the comparison with Pender and Hall, and all earlier certificates |

The orders at 2489 and 851 are instances of Theorems 2 and 1; we did not find them stated elsewhere. Theorem 4 combines Ionin and Kharaghani's exterior array with Paley blocks over a second field; we did not find this combination in the sources we searched. Historical priority for the general construction and for Theorem 4 remains open. [Cati and Pasechnik, Table 5](https://arxiv.org/pdf/2411.18897v2#page=19) · [Prior-work comparison](audit/PRIOR-ART.md) · [Version 0.3.0 prior-work record](audit/PRIOR-ART-v0.3.0.md)

## Earlier work

Hall gave three Hadamard blocks with the required cross-product identities. The Paley blocks here also satisfy the transpose symmetries that make the output skew. Pender's quartic array supplies the two-field precedent. Ionin and Kharaghani's skew balanced generalized weighing matrices over cyclic groups supply the exterior array of Theorem 4; they used them for doubly regular asymmetric digraphs. [Hall, Lemmas 14.1.5 and 14.1.7](https://doi.org/10.1002/9781118032862) · [Pender, §6.1](https://www.ulethbridge.ca/sites/default/files/2020/12/pender_thesis.pdf#page=84) · [Ionin and Kharaghani, Theorem 3.4](https://doi.org/10.1016/S0097-3165(02)00015-8)

## Paper and verification

[Read the paper](paper/main.pdf) or [inspect the TeX source](paper/main.tex). Table 1 gives the seventeen two-field examples and marks the three odd parts beyond the range of Cati and Pasechnik’s Table 5. Table 2 gives the seed and field sizes for the six additional orders. Section 4 proves Theorem 4 and Section 5 treats the odd parts 577, 2489 and 851.

Run `make verify` with PARI/GP to check the finite-field identities and the comparison with Pender. Run `make verify-full` with PARI/GP and a C++20 compiler to check the three seed certificates, construct all six additional real matrices, and verify each entire Gram matrix. The same command also checks orders 24 and 3480, regenerates the order-38 matrix from the quartic character of the field of 37 elements, and builds and checks order 19912; it takes about a minute on one core. Run `make paper` with pdfLaTeX to rebuild the paper. [Verification details](VERIFICATION.md)

Jeffery Kline directed the work and used AI in deriving, checking and writing it. Separate AI sessions checked the construction, the seed certificates and the source comparison. [Audit ledger](audit/LEDGER.md)

## Citation

Jeffery Kline, *Real skew Hadamard matrices from conference matrices over roots of unity*, version 0.3.0. [Citation metadata](CITATION.cff)

The paper and code are available under GPL-3.0-only. [License](LICENSE) · [Corrections and versions](CORRECTIONS.md)
