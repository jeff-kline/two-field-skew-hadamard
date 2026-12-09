# Prior-work record for version 0.4.0 (December 9, 2026)

This record covers the odd parts added in version 0.4.0. Theorem 4 and the earlier claims are covered by [PRIOR-ART-v0.3.0.md](PRIOR-ART-v0.3.0.md), which also records the readings of Berman (1978) and Craigen (1995).

Targets: a skew Hadamard matrix of order $2^tv$ with $t\le5$ at $v=1009$, $t\le7$ at $v=1345$, or $t\le5$ at $v=1585$.

| Source (searched 2026-12-09) | Method | Result |
|---|---|---|
| Russo and Vincent, `vxvware/goethals-seidel-challenge` | fresh clone; parsed all 237 records of `baselines/skew-matrices.json`; searched file names, commit subjects and text for the odd parts and every target order | no record with these odd parts; the hits for 1009 name the field of 1009 elements used for order 4040 |
| Kumar, `vatskishan03/Hadamard` | fresh clone (490 commits); same search; positive control 1416 found | `search/data/skew_census_undecided.txt` lists 1009, 1345 and 1585 as undecided; no construction |
| hadamards.com | fresh fetch; positive control 1416 found | no skew order with these odd parts |
| Survey arXiv:2612.12658 | Tables 6 and 7 | Table 6 gives 23, 17 and 7 (Appendix A: least $t$ from Paley's matrices or earlier exponent bounds where no order up to 10000 is known); Table 7 has no entry for these odd parts |
| arXiv listing (all: "skew Hadamard", newest 8) and Hexagon (all-submissions feed, 50 items) | titles | nothing on these orders |
| GitHub code search | positive controls `14384 skew`, `7496 skew-Hadamard` | controls failed; NOT PERFORMED |

At 1345, Theorem 1 with the conference matrix of order 10 and $q=68863$ gives $2^9\cdot1345$, so the gain over the constructions in this repository is one power of two there.
