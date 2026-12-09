# Release record

Current verdict: ADMITTED

## Version 0.4.0

Verdict: ADMITTED

Version 0.4.0 was archived and admitted on December 9, 2026 (UTC) under Kline’s [research standard](https://jeff-kline.github.io/posts/research-program/index.html). Independent expert peer review remains outstanding. [Version DOI](https://doi.org/10.5281/zenodo.25022811) · [All versions](https://doi.org/10.5281/zenodo.24735228) · [GitHub release](https://github.com/jeff-kline/two-field-skew-hadamard/releases/tag/v0.4.0)

Version 0.4.0 adds the odd parts 1009, 1345 and 1585 as instances of Theorem 4 and credits Berman (1978). The author approved the new abstract sentence and paragraphs on 2026-12-09.

| Gate | Status | Evidence |
|---|---|---|
| P1, prior work | PASS for the bounded comparison | Fresh clones of the Russo–Vincent and Kumar repositories, hadamards.com, the survey's Tables 6 and 7, recent arXiv and Hexagon listings show no skew Hadamard matrix with odd part 1009, 1345 or 1585 at the new exponents or below. GitHub code search failed its positive controls and is recorded as not performed. Berman 1978 and Craigen 1995 were read in full. [Prior work](audit/PRIOR-ART-v0.4.0.md) |
| A1, claims and evidence | PASS | The three parameter sets were rechecked by exact arithmetic; the abstract, Section 5, README and CORRECTIONS.md state the same values. No theorem or proof changed. |
| R1, reproduction and archive | PASS | `make verify` reproduces the recorded transcript. A clean extraction rebuilt the PDF. Zenodo archived the exact GitHub tag archive byte for byte. [Archive verification](VERIFICATION.md#archive-verification-for-version-040) |

The [v0.4.0 tag](https://github.com/jeff-kline/two-field-skew-hadamard/tree/v0.4.0) fixes [commit 1340998](https://github.com/jeff-kline/two-field-skew-hadamard/commit/134099891ee0d7fc20f960b57865243c7a574bdb).

## Version 0.3.0

Verdict: ADMITTED

Version 0.3.0 was archived and admitted on December 9, 2026 (UTC) under Kline’s [research standard](https://jeff-kline.github.io/posts/research-program/index.html). Independent expert peer review remains outstanding. [Version DOI](https://doi.org/10.5281/zenodo.25022144) · [All versions](https://doi.org/10.5281/zenodo.24735228) · [GitHub release](https://github.com/jeff-kline/two-field-skew-hadamard/releases/tag/v0.3.0)

Version 0.3.0 adds Theorem 4 (conference matrices over $2^a$-th roots of unity) and the odd parts 577, 2489 and 851. The author approved the abstract on 2026-12-09.

| Gate | Status | Evidence |
|---|---|---|
| P1, prior work | PASS for the bounded comparison | Ionin and Kharaghani 2003 and Seberry and Whiteman 1988 were read in full: the first supplies the exterior array (credited), the second contains no skew construction of this form. Repository, preprint-server and survey searches found no earlier statement of Theorem 4 or of the three exponents. Craigen's weaving papers and Berman's papers were not read in full; the author accepted this residual. [Prior work](audit/PRIOR-ART-v0.3.0.md) |
| A1, claims and evidence | PASS | A process-separated AI review verified the proof of Theorem 4 on 2026-12-01, with exact full-matrix checks at three instances. A second, cold review of the manuscript on 2026-12-09 rederived every step, rebuilt the matrix at five parameter sets up to order 3136 and rechecked the arithmetic of Section 5; it found no error, and its wording fixes were applied before the tag. The abstract, introduction, Section 5, README and CORRECTIONS.md state the same results and credits. |
| R1, reproduction and archive | PASS | `make verify` and `make verify-full` reproduce the recorded transcripts, including order 19912. A clean extraction rebuilt the PDF. Zenodo archived the exact GitHub tag archive byte for byte. [Archive verification](VERIFICATION.md#archive-verification-for-version-030) |

The [v0.3.0 tag](https://github.com/jeff-kline/two-field-skew-hadamard/tree/v0.3.0) fixes [commit 0a8751d](https://github.com/jeff-kline/two-field-skew-hadamard/commit/0a8751d065c5c682f53a4f29aa3803e6447a52ce).

## Version 0.2.0

Verdict: ADMITTED

Version 0.2.0 was archived and admitted on December 2, 2026 (UTC) under Kline’s [research standard](https://jeff-kline.github.io/posts/research-program/index.html). Independent expert peer review remains outstanding. [Version DOI](https://doi.org/10.5281/zenodo.24750060) · [All versions](https://doi.org/10.5281/zenodo.24735228) · [GitHub release](https://github.com/jeff-kline/two-field-skew-hadamard/releases/tag/v0.2.0)

| Gate | Result | Evidence |
| --- | --- | --- |
| P1 · Prior work and attribution | PASS for the stated table comparison | The twenty specified odd parts have exponent four in Cati and Pasechnik’s Table 5. The constructions give exponent three. Historical priority for the general construction remains open. [Prior work](audit/PRIOR-ART.md) |
| A1 · Claims and verification | PASS | Separate AI reviews checked the proof, source comparisons and seed provenance. Two implementations verified every sign, the skew identity and all row inner products at each of the six additional orders. [Audit ledger](audit/LEDGER.md) |
| R1 · Reproduction and archive | PASS | A clean checkout reproduced the paper and checks. Zenodo archived the exact GitHub tag archive, including all 23 manifest entries. The deployed site identifies the canonical repository and version DOI. [Archive verification](VERIFICATION.md#archive-verification-for-version-020) · [Public Work listing](https://jeff-kline.github.io/#project-two-field-skew-hadamard) |

The [v0.2.0 tag](https://github.com/jeff-kline/two-field-skew-hadamard/tree/v0.2.0) fixes [commit 2c10404](https://github.com/jeff-kline/two-field-skew-hadamard/commit/2c104049a723cf429c7114635690cc37e63ed7c5). The [site update](https://github.com/jeff-kline/jeff-kline.github.io/commit/b3b2e709b73a4d79ea2d5ed994cb2e002a22f80d) passed publication checks and deployed on December 2.

## Version 0.1.0

Historical verdict: ADMITTED

Version 0.1.0 was archived and admitted on December 2, 2026 (UTC). Admission records the checks completed under Jeffery Kline’s [research standard](https://jeff-kline.github.io/posts/research-program/index.html). Independent expert peer review remains outstanding. [Version DOI](https://doi.org/10.5281/zenodo.24735229) · [All versions](https://doi.org/10.5281/zenodo.24735228)

| Gate | Result | Evidence |
| --- | --- | --- |
| P1 · Prior work and attribution | PASS for the stated table comparison | Cati and Pasechnik’s fourteen entries and Pender’s hypotheses were checked against the source documents. Historical priority for the Paley specialization and the three starred orders remains open. [Prior work](audit/PRIOR-ART.md) |
| A1 · Claims and verification | PASS | A separate mathematics review checked Theorem 1 and Corollary 2 from the definitions. An independent enumeration reproduced the half-block counts. [Audit ledger](audit/LEDGER.md) |
| R1 · Reproduction and archive | PASS | The tagged archive matches Zenodo byte for byte, all 17 manifest entries verify, and both matrix checkers pass. The public site links the repository and exact version DOI. [Archive verification](VERIFICATION.md#archive-verification-for-version-010) · [Public Work listing](https://jeff-kline.github.io/#project-two-field-skew-hadamard) |

The annotated [tag v0.1.0](https://github.com/jeff-kline/two-field-skew-hadamard/tree/v0.1.0) fixes commit `38af15157b4c51518e97168ae3406f3c0bb8a279`. The tag retains the candidate wording in effect before the DOI was minted. The living README, citation metadata, and paper carry the version DOI. [GitHub release](https://github.com/jeff-kline/two-field-skew-hadamard/releases/tag/v0.1.0)
