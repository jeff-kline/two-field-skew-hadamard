# Prior-work record for version 0.3.0 (December 9, 2026)

This record covers the claims added in version 0.3.0. The searches for versions 0.1.0 and 0.2.0 are in [PRIOR-ART.md](PRIOR-ART.md). Novelty is stated relative to the sources listed here.

## Theorem 4

| Source | Read | Finding |
| --- | --- | --- |
| Ionin and Kharaghani, J. Combin. Theory Ser. A 101 (2003) 35–48 | Full text, all 14 pages | Theorem 3.4 with $d=1$ gives a skew BGW $(q_1+1,q_1,q_1-1)$ over a cyclic group of order $n$ when $(q_1-1)/n$ is odd; the paper calls the underlying matrix well known. With $n=2^a$ this is the exterior array of Theorem 4. The paper uses it for doubly regular asymmetric digraphs and builds no real skew Hadamard matrix. Credited in Section 6. |
| Seberry and Whiteman, Graphs Combin. 4 (1988) 355–377 | Full text, all 23 pages | Mathon's construction in $\pm1$ form with blocks of order $n^2$. It gives symmetric conference matrices and Hadamard matrices of orders such as $n^2(r+3)+2$, $n^2(r+1)$ and $8m^2n^2$. No output is skew, and no order has the form $(q_1+1)(q+1)$. |
| Kharaghani and Suda, arXiv:2004.00510 | Full text | Cites Ionin and Kharaghani's theorem; uses skew BGWs for divisible design digraphs and generalized Hadamard matrices, not real skew Hadamard matrices. |
| Egan survey, arXiv:2309.07522 | Full text | No skew Hadamard construction of this form; Berman and Seberry–Whiteman items there are generalized weighing matrices. |
| Đoković, Kotsireas, Kumar, Ó Catháin and Seberry, arXiv:2612.12658 (December 8, 2026) | Full text | No general statement of Theorem 4. |
| GitHub, Zenodo, arXiv listings, aiXiv, Hexagon (searched December 9, 2026) | Query log in the release workspace | No statement of Theorem 4. |

Not read in full: Craigen's weaving papers and Berman's generalized weighing matrix papers, known here only through citations. The author accepted this residual on December 9, 2026.

## Odd parts 577, 2489 and 851

Cati and Pasechnik's Table 5 lists $577(29)$ and $851(6)$; its range stops at 999. No source searched gives a skew Hadamard matrix of order $2^t\cdot577$ with $t\le8$, $2^t\cdot851$ with $t\le5$, or $2^t\cdot2489$ with $t\le3$. The searches covered the survey above, Cati and Pasechnik, the repositories `vatskishan03/Hadamard` and `vxvware/goethals-seidel-challenge` (including commit search), the hadamards.com result list, and the preprint servers listed above. A classical product gives order $2^4\cdot2489$ (Section 5).

## Released orders

The 23 orders of versions 0.1.0 and 0.2.0 were searched again in the commit histories of `vxvware/goethals-seidel-challenge` and `vatskishan03/Hadamard` (positive controls 1416 and 14384 found). No commit names any of them. The December 8, 2026 survey records exponent 3 at all 23 odd parts and cites this work.
