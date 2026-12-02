# Release audit, December 1, 2026

Three separate, read-only AI reviews examined the assembled manuscript, the cited sources, and a clean export of the paper and code. The author retained publication authority. The reviews provide process evidence and exact calculations. Independent human expert review remains open.

| Question | Finding and disposition |
| --- | --- |
| Do the blocks give a skew matrix and the claimed Gram matrix? | PASS. The proof reviewer rederived both character correlations, the determinant action on the Paley matrix, the mixed-term cancellation and the signed entries in the assembled proof. The same reviewer checked the norm restriction and the fixed indices giving the principal inclusions. |
| Does Pender’s literal half-block hypothesis hold at the first target? | PASS for the stated exclusion. An independently written determinant and dot-product enumeration found that, at inner field size 19, 1,020 of the 1,024 representative choices meet two of the six amicability equations and four meet four. The scope is the displayed Paley input under the stated signed coordinate changes. |
| Is the numerical comparison accurately attributed? | PASS for the bounded claim. All fourteen unstarred odd parts have exponent four on page 19 of Cati and Pasechnik v2. The three starred cases have classical skew products at twice the orders reported here. The attribution reviewer checked Pender’s thesis, its date, and all six references. A final edit credits the classical ordinary-order product described in Proposition 4.4 and specifies the restricted arithmetic comparison with Proposition 6.3(iv). [Source comparisons](PRIOR-ART.md) |
| Can a reader reproduce the calculations? | PASS locally. A clean export reproduced both verifiers and the PDF. The full checker tests every entry and every distinct Gram entry at order 3480. The repository records the earlier fourteen-order full-run transcript separately. [Verification](../VERIFICATION.md) |
| Are the reading copies usable? | Two section symbols originally required Type 3 bitmap fonts. Spelling out the section references removed those fonts. The final PDF has three pages, 18 embedded Type 1 fonts and a searchable author name. The author selected the title during the audit. The final README’s 15 inline math expressions, including the title, rendered in GitHub’s Markdown renderer. |
| Does the public archive establish a permanent citation? | PARTIAL. Candidate checks are local. Public release, archive verification and DOI remain outstanding. [Release record](../ADMISSION.md) |

The final manuscript SHA-256 is `037baad674a3559b307993bf3ba8887aa0e5af5c9ab25c99ab406793bc7db983`. The reading copy is `eb2352ae79adfe7bca22d4cfc10a750dd0eb37cc8d1676942607e064f38edf60`. The [manifest](../MANIFEST.sha256) binds the checker sources, expected output, release records and paper to the same candidate.

## Admission on December 2, 2026 (UTC)

The public archive closes the candidate’s outstanding stewardship check. The Zenodo download matches the tagged GitHub zipball, and the public site entry links this repository and the version DOI. [Archive verification](../VERIFICATION.md#archive-verification) · [Public Work listing](https://jeff-kline.github.io/#project-two-field-skew-hadamard)
