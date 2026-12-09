# Real skew Hadamard matrices from conference matrices over roots of unity

Jeffery Kline

**Status: version 0.3.0 admitted December 9, 2026 (UTC).** [Tag v0.3.0](https://github.com/jeff-kline/two-field-skew-hadamard/tree/v0.3.0) · [Version DOI](https://doi.org/10.5281/zenodo.25022144) · [All versions](https://doi.org/10.5281/zenodo.24735228) · [Release record](ADMISSION.md)

Admission records the checks completed under Kline’s [research standard](https://jeff-kline.github.io/posts/research-program/index.html). Independent expert peer review remains outstanding. [Paper](paper/main.pdf) · [TeX source](paper/main.tex) · [Previous release](https://doi.org/10.5281/zenodo.24750060)

For twenty odd integers $v$, Cati and Pasechnik list $16v$ as the smallest known order of the form $2^t v$ for a skew Hadamard matrix. We construct real skew Hadamard matrices of order $8v$ in all twenty cases, beginning at order 2440. A skew-symmetric quaternary conference matrix of order $n$ gives a real skew Hadamard matrix of order $n(q+1)$ for every prime power $q\equiv3\pmod4$. Quartic characters give fourteen of the twenty orders, and three explicit conference matrices of orders 10, 26 and 46 give the other six. More generally, if $q_1$ and $q$ are prime powers and $2^a$ exactly divides $q_1-1$ and divides $q+1$ for some $a\ge2$, there is a real skew Hadamard matrix of order $(q_1+1)(q+1)$. This lowers the recorded power of two for odd part 577 from $2^{29}$ to $2^8$. We build and check a matrix of order $19912=2^3\cdot2489$; a classical product gives order $2^4\cdot2489$. We also obtain order $2^5\cdot851$, one power of two below the recorded $2^6$.

## What is new

Cati and Pasechnik's Table 5 records the least known power of two in skew Hadamard orders $2^tv$ for odd $v\le999$. Pender's quartic array gave the two-field precedent. The paper contributes the following.

- **Twenty orders $8v$ (principal result).** For twenty odd $v$ where Table 5 lists $16v$, the paper constructs real skew Hadamard matrices of order $8v$, beginning at order 2440.
- **Any quaternary seed (Theorem 1).** Version 0.1.0 used Pender's quartic array with two signed permutations of the rows of a Paley matrix. The same blocks work with any skew-symmetric quaternary conference matrix. Quartic characters (Theorem 2) give fourteen of the twenty orders, and three explicit seeds of orders 10, 26 and 46 give the other six: 2440, 5240, 5512, 6072, 6920 and 7544.
- **A nested family.** It comes from odd-degree extensions of the quartic-character field.
- **$2^a$-th roots of unity (Theorem 4, new in version 0.3.0).** If $2^a$ exactly divides $q_1-1$ and divides $q+1$ for some $a\ge2$, there is a real skew Hadamard matrix of order $(q_1+1)(q+1)$. At odd part 577 it lowers the recorded exponent from 29 to 8.
- **Odd parts 2489 and 851 (new in version 0.3.0).** Order $19912=2^3\cdot2489$, built and checked in full, and order $27232=2^5\cdot851$ are instances of Theorems 2 and 1; we did not find them stated elsewhere.

### Changes from version 0.2.0 to version 0.3.0

<table>
<tr><th width="16%"></th><th width="42%">Version 0.2.0</th><th width="42%">Version 0.3.0</th></tr>
<tr><td>Title</td><td>Real skew Hadamard matrices from quaternary conference matrices</td><td>Real skew Hadamard matrices from conference matrices over roots of unity</td></tr>
<tr><td>Main theorems</td><td>Theorems 1 and 2, from quartic characters (fourth roots of unity)</td><td>Unchanged, plus <b>Theorem 4 (principal new result)</b> for $2^a$-th roots of unity and every $a\ge2$; the case $a=2$ is Theorem 2</td></tr>
<tr><td>Orders below 10000</td><td>Twenty orders $8v$ where Cati and Pasechnik list $16v$</td><td>Unchanged</td></tr>
<tr><td>Odd part 577</td><td>—</td><td>Exponent 29 lowered to 8, order 147712, from Theorem 4; follows from the proof, not built</td></tr>
<tr><td>Odd part 2489</td><td>—</td><td>Order $19912=2^3\cdot2489$ from Theorem 2 with $p=37$ and $q=523$, built and checked in full; a classical product gives order $2^4\cdot2489$</td></tr>
<tr><td>Odd part 851</td><td>—</td><td>Order $27232=2^5\cdot851$, one power of two below Cati and Pasechnik's $2^6$; Theorem 1 with the order-74 conference matrix of the odd-powers paper; not built</td></tr>
<tr><td>New credits</td><td>—</td><td>Ionin and Kharaghani (Theorem 3.4 with $d=1$) for the exterior array of Theorem 4; the odd-powers paper and Đoković and Kotsireas for the order-74 matrix; Szekeres and Williamson's product for the classical order $2^4\cdot2489$</td></tr>
<tr><td>Verification</td><td><code>make verify-full</code> builds the six seed orders and checks orders 24 and 3480</td><td>Also regenerates the order-38 matrix and builds and checks order 19912</td></tr>
<tr><td>Unchanged</td><td></td><td>The nested family, the comparison with Pender and Hall, and all earlier certificates</td></tr>
</table>

Theorem 4 combines Ionin and Kharaghani's exterior array with Paley blocks over a second field; we did not find this combination in the sources we searched. Historical priority for the general construction and for Theorem 4 remains open. [Cati and Pasechnik, Table 5](https://arxiv.org/pdf/2411.18897v2#page=19) · [Prior-work comparison](audit/PRIOR-ART.md) · [Version 0.3.0 prior-work record](audit/PRIOR-ART-v0.3.0.md)

## Earlier work

Hall gave three Hadamard blocks with the required cross-product identities. The Paley blocks here also satisfy the transpose symmetries that make the output skew. Pender's quartic array supplies the two-field precedent. Ionin and Kharaghani's skew balanced generalized weighing matrices over cyclic groups supply the exterior array of Theorem 4; they used them for doubly regular asymmetric digraphs. [Hall, Lemmas 14.1.5 and 14.1.7](https://doi.org/10.1002/9781118032862) · [Pender, §6.1](https://www.ulethbridge.ca/sites/default/files/2020/12/pender_thesis.pdf#page=84) · [Ionin and Kharaghani, Theorem 3.4](https://doi.org/10.1016/S0097-3165(02)00015-8)

## Paper and verification

[Read the paper](paper/main.pdf) or [inspect the TeX source](paper/main.tex). Table 1 gives the seventeen two-field examples and marks the three odd parts beyond the range of Cati and Pasechnik’s Table 5. Table 2 gives the seed and field sizes for the six additional orders. Section 4 proves Theorem 4 and Section 5 treats the odd parts 577, 2489 and 851.

Run `make verify` with PARI/GP to check the finite-field identities and the comparison with Pender. Run `make verify-full` with PARI/GP and a C++20 compiler to check the three seed certificates, construct all six additional real matrices, and verify each entire Gram matrix. The same command also checks orders 24 and 3480, regenerates the order-38 matrix from the quartic character of the field of 37 elements, and builds and checks order 19912; it takes about a minute on one core. Run `make paper` with pdfLaTeX to rebuild the paper. [Verification details](VERIFICATION.md)

Jeffery Kline directed the work and used AI in deriving, checking and writing it. Separate AI sessions checked the construction, the seed certificates and the source comparison. [Audit ledger](audit/LEDGER.md)

## Citation

Jeffery Kline, *Real skew Hadamard matrices from conference matrices over roots of unity*, version 0.3.0, [doi:10.5281/zenodo.25022144](https://doi.org/10.5281/zenodo.25022144). [Citation metadata](CITATION.cff)

The paper and code are available under GPL-3.0-only. [License](LICENSE) · [Corrections and versions](CORRECTIONS.md)
