# Reproducing the note

From the repository root run `make verify`. It needs make and PARI/GP, tested with GP 2.17.4. No downloads or candidate searches are needed. The configured GP stack is 160 MB. A successful run prints seventeen field-pair checks followed by the inclusion and half-block checks. The target compares the complete output with the [expected transcript](evidence/expected.txt).

The [verifier](evidence/check.gp) uses exact finite-field and integer arithmetic. For each outer field it checks character correlations at every nonzero lag. Translation carries a pair of distinct finite row indices to zero and that lag. For each inner field it checks skewness, the Gram entries on one finite row and the border row, both signed permutations and their action on every entry of the Paley core. Translation of field points fixes the border, so these representative rows meet every orbit of ordered row pairs. The proof on page two explains how the checked identities give the full Gram matrix. The largest inner core has order 692.

A separate control constructs the complete matrices from the block formula at (5,3) and (125,3). It checks every entry, skewness and the full Gram at order 24. It embeds the smaller field, chooses the compatible quartic character in the extension and checks the extracted principal submatrix entry by entry at order 504.

The first fourteen rows also check the arithmetic exclusion for the explicit specialization of Pender discussed in the prior-work comparison. The identification of the earlier exponents comes from reading Table 5 of Cati and Pasechnik. [Source comparison](audit/PRIOR-ART.md)

The half-block check enumerates the two possible choices of a representative from each coordinate pair exchanged by the rotation at inner field sizes 3, 7 and 19. It verifies the block shapes and the suitability identity in every basis, then tests all six amicability equations. [Explanation and counts](audit/PRIOR-ART.md)

For a standalone full-matrix replay, run `make verify-full` with a C++20 compiler. It builds the 3480-by-3480 sign matrix, checks the diagonal and skewness, and uses bitwise row distances to verify every inner product. At order 24 it compares the packed computation with ordinary dense dot products. The two checks use the same field and phase conventions as the manuscript. [Full checker](evidence/check-full.cpp)

Run `make paper` to rebuild [the PDF](paper/main.pdf) using pdfLaTeX, with geometry, amsmath, amssymb, amsthm, booktabs and hyperref. The build uses two passes and a fixed timestamp. The supplied PDF was built with pdfTeX 1.40.22 from TeX Live 2021.

## Candidate replay

The December 1 release audit used GNU Make 3.81, PARI/GP 2.17.4, Apple clang 21.0.0 with C++20, and pdfTeX 1.40.22. Run `make verify`, `make verify-full` and `make paper` from the root. Fresh builds with empty TeX user caches and repeated builds produced the same three-page PDF. The full replay checked 12,110,400 sign and skew entries and all 6,056,940 entries in one triangle of the Gram matrix, including the diagonal. The recorded fourteen-order transcript in the audit directory comes from an earlier external implementation. The reproducible full checks shipped here cover orders 24 and 3480.

The release manifest gives SHA-256 digests for the paper, both checkers and the other files. Run `shasum -a 256 -c MANIFEST.sha256` in an extracted candidate to verify them. [Manifest](MANIFEST.sha256)
