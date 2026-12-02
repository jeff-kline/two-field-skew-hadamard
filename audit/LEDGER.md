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

## Admission of v0.1.0 on December 2, 2026 (UTC)

The public archive closes the candidate’s outstanding stewardship check. The Zenodo download matches the tagged GitHub zipball, and the public site entry links this repository and the version DOI. [Archive verification](../VERIFICATION.md#archive-verification-for-version-010) · [Public Work listing](https://jeff-kline.github.io/#project-two-field-skew-hadamard)

## Version 0.2.0 review, December 2

The author approved the identical abstract and README opening. Three fresh AI contexts reviewed the proof, attribution, and computations. The numerical claim is relative to the twenty specified rows of the published Table 5.

| Question | Evidence and disposition |
| --- | --- |
| Does the general implication hold and does the Paley input exist? | The proof examiner recorded its initial isolated result before reading the manuscript (SHA-256 ac2bec942d5e564ed0983d0a3b3a85a0d91ea0e1b30467f81fa929356912ca81). After reading the proof it confirmed the mixed-term cancellation, skew and sign conditions, determinant action, nesting, and the scope of the Pender comparison. |
| Can the six products be reconstructed separately? | An alternative JavaScript implementation used independent finite-field arithmetic, dense block identities, and a 32-bit packed Gram check. All six orders passed every sign, skew and Gram check. Direct dense dot products agreed at seeded controls 40, 104 and 184. Across the six target matrices, 205,460,864 entries and 102,747,296 Gram entries on a triangle including the diagonal were tested. The repository supplies a PARI/GP and C++ replay. |
| Where did the seeds come from? | An independent depth-first replay recovered the order-10 seed after 36,086 nodes. For orders 26 and 46, independently checking the stored Goethals–Seidel quadruples and reconstructing their phases reproduced the seed files exactly. A skew-preserving corruption of two phases failed the seed Gram check. A file with an extra row was also rejected. |
| Which constructions deserve credit? | The attribution review confirmed the six new rows in Table 5 and checked all six half-orders against the 2025 census. It identified Hall's Lemmas 14.1.5 and 14.1.7 as explicit precedents for the skew product and block identities. The manuscript now credits both lemmas and cites Seberry's original Theorem 7. Earlier constructions at these orders remain possible. [Sources, checks and limits](PRIOR-ART.md) |

## Admission of v0.2.0 on December 2, 2026 (UTC)

The GitHub and Zenodo ZIPs matched byte for byte. GitHub’s publication checks and Pages deployment passed for the updated listing, and the live entry links the repository and exact version DOI. [Archive verification](../VERIFICATION.md#archive-verification-for-version-020) · [Deployment](https://github.com/jeff-kline/jeff-kline.github.io/actions/runs/46886052168)
