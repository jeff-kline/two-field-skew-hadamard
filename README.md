# Skew Hadamard matrices of order $(p+1)(q+1)$

Jeffery Kline

**Status: version 0.1.0 admitted December 2, 2026 (UTC).** [Tag v0.1.0](https://github.com/jeff-kline/two-field-skew-hadamard/tree/v0.1.0) · [Version DOI](https://doi.org/10.5281/zenodo.24735229) · [All versions](https://doi.org/10.5281/zenodo.24735228) · [Release record](ADMISSION.md)

Admission records the checks completed under Kline's [research standard](https://jeff-kline.github.io/posts/research-program/index.html). Independent expert peer review remains outstanding. [Paper](paper/main.pdf) · [TeX source](paper/main.tex)

For fourteen odd integers $v$, Cati and Pasechnik list $16v$ as the smallest known order of the form $2^t v$ for a skew Hadamard matrix. We construct matrices of order $8v$ in all fourteen cases, beginning at order 3480. Two signed permutations of the rows of a Paley matrix supply the blocks for Pender's quartic array. For prime powers $p\equiv5\pmod{8}$ and $q\equiv3\pmod{4}$, this gives order $(p+1)(q+1)$. Successive extensions of the first field of any fixed odd degree $d\ge3$ give orders $(p^{d^j}+1)(q+1)$ for $j\ge0$, with each matrix a principal submatrix of the next.

## What is new

Pender's array places a matrix $\alpha$ on its diagonal and rotations of a second matrix $\beta$ off the diagonal. We take $\alpha$ to be a skew Paley matrix and obtain $\beta$ by a signed permutation of its rows. These blocks satisfy the identities in Pender's proof at every admissible inner field size. At the smallest order in the table, 3480, the four half-size blocks fail the pairwise amicability hypothesis of his Theorem 6.1 in every signed coordinate basis that puts the stated rotation in his form. Historical priority for this Paley specialization remains open. [Prior-work comparison](audit/PRIOR-ART.md)

## Paper and verification

[Read the paper](paper/main.pdf) or [inspect the TeX source](paper/main.tex). Table 1 gives both field sizes for all seventeen orders. An asterisk marks the three whose odd parts exceed the range of Cati and Pasechnik’s Table 5.

Run `make verify` with PARI/GP to check the finite-field identities and the comparison with Pender. Run `make verify-full` with a C++20 compiler to construct order 3480 and check the entire Gram matrix. Run `make paper` with pdfLaTeX to rebuild the paper. [Verification details](VERIFICATION.md)

Jeffery Kline directed the work and used AI in deriving, checking and writing it. Separate AI sessions audited the manuscript. [Audit ledger](audit/LEDGER.md)

The paper and code are available under GPL-3.0-only. [License](LICENSE) · [Citation metadata](CITATION.cff) · [Corrections and versions](CORRECTIONS.md)
