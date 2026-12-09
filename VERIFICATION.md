# Reproducing the note

From the repository root run `make verify`. It needs make and PARI/GP, tested with GP 2.17.4. No downloads or candidate searches are needed. The configured GP stack is 160 MB. A successful run prints seventeen field-pair checks followed by the inclusion and half-block checks. The target compares the complete output with the [expected transcript](evidence/expected.txt).

The [verifier](evidence/check.gp) uses exact finite-field and integer arithmetic. For each outer field it checks character correlations at every nonzero lag. Translation carries a pair of distinct finite row indices to zero and that lag. For each inner field it checks skewness, the Gram entries on one finite row and the border row, both signed permutations and their action on every entry of the Paley core. Translation of field points fixes the border, so these representative rows meet every orbit of ordered row pairs. The construction proof explains how the checked identities give the full Gram matrix. The largest inner core has order 692.

A separate control constructs the complete matrices from the block formula at (5,3) and (125,3). It checks every entry, skewness and the full Gram at order 24. It embeds the smaller field, chooses the compatible quartic character in the extension and checks the extracted principal submatrix entry by entry at order 504.

The first fourteen rows also check the arithmetic exclusion for the explicit specialization of Pender discussed in the prior-work comparison. The identification of the earlier exponents comes from reading Table 5 of Cati and Pasechnik. [Source comparison](audit/PRIOR-ART.md)

The half-block check enumerates the two possible choices of a representative from each coordinate pair exchanged by the rotation at inner field sizes 3, 7 and 19. It verifies the block shapes and the suitability identity in every basis, then tests all six amicability equations. [Explanation and counts](audit/PRIOR-ART.md)

Run `make verify-full` with PARI/GP and a C++20 compiler. The three seed files give one row per line. A dot is the zero diagonal and digits 0 through 3 encode successive powers of $i$. The checker verifies opposite phases across the diagonal and counts every phase difference on common support to check the full complex row Gram. The diagonal norm is the number of off-diagonal entries.

The GP program generates the three real Paley blocks at each of the six field sizes, including the extension field of order 243. The C++ program uses the supplied seed to assemble every sign in the product. It checks skewness entry by entry, packs the signs into machine words, and counts mismatched positions between every pair of rows. For rows of length $N$ at Hamming distance $d$, the dot product is $N-2d$. A dense calculation at order 24 checks this counting procedure. The target compares the complete output, including the earlier order 3480, with the [full Gram transcript](evidence/expected-full.txt). [Paley blocks](evidence/paley.gp) · [Full verifier](evidence/check-full.cpp)

Run `make paper` to rebuild [the PDF](paper/main.pdf) using pdfLaTeX, with geometry, amsmath, amssymb, amsthm, booktabs and hyperref. The build uses two passes and a fixed timestamp. The supplied PDF was built with pdfTeX 1.40.22 from TeX Live 2021.

## Version 0.4.0 candidate replay

Version 0.4.0 changes the paper and the records only; no checker, seed or expected transcript changed. On December 9, 2026 `make verify` reproduced the recorded transcript. The three new orders, 64576, 344320 and 101440, follow from Theorem 4 and were not built; their parameters were checked by exact arithmetic. `make paper` builds the six-page reading copy deterministically with SHA-256 `29b25f22bf3e32d7fe6965ff0968fa180136f79bfed001cb09e3138a810d5c37`. The version 0.3.0 replay below still applies to `make verify-full`.

## Version 0.3.0 candidate replay

Version 0.3.0 adds one seed file, [seed-38.txt](evidence/seed-38.txt), the order-38 matrix $U$ of Theorem 2 for the field of 37 elements, and its generator [gen-seed-38.gp](evidence/gen-seed-38.gp). `make verify-full` first regenerates the seed and compares it byte for byte ("Order-38 seed regenerated from the quartic character of F_37: MATCH"), then builds order $19912=38\cdot524$ with the Paley blocks for $q=523$ and checks 396,487,744 sign and skew entries and 198,253,828 Gram entries. On December 9, 2026 `make verify` and `make verify-full` reproduced the recorded transcripts with one core at low priority; the full run took about 70 CPU-seconds. Orders 147712 (odd part 577) and 27232 (odd part 851) follow from Theorems 4 and 1 and were not built. `make paper` builds the six-page reading copy deterministically with SHA-256 `2cef0cabfe6df6240881faa71261cc797245597bd622c854d26d52e680fd3acb`.

## Version 0.2.0 candidate replay

The full checker covers the six additional orders and the controls at 24 and 3480. The six matrices alone account for 205,460,864 sign and skew entries and 102,747,296 inner products including each row with itself. GitHub rendered all 7 inline mathematical expressions in the README. The candidate paper has four pages. Its SHA-256 is `b66d3a43d76401f73bb62e44c2c02456f8f83f1501cd47ed58f542b6abfb918f`.

## Version 0.1.0 candidate replay

The December 1 release audit used GNU Make 3.81, PARI/GP 2.17.4, Apple clang 21.0.0 with C++20, and pdfTeX 1.40.22. Run `make verify`, `make verify-full` and `make paper` from the root. Fresh builds with empty TeX user caches and repeated builds produced the same three-page PDF. The full replay checked 12,110,400 sign and skew entries and all 6,056,940 entries in one triangle of the Gram matrix, including the diagonal. The recorded fourteen-order transcript in the audit directory comes from an earlier external implementation. The full checks shipped in version 0.1.0 covered orders 24 and 3480.

The release manifest gives SHA-256 digests for the paper, both checkers and the other files. Run `shasum -a 256 -c MANIFEST.sha256` in an extracted candidate to verify them. [Manifest](MANIFEST.sha256)

## Archive verification for version 0.4.0

Zenodo identifies Jeffery Kline, v0.4.0, the December 9, 2026 publication date, software resource type, GPL-3.0 license and tagged GitHub repository. The [version DOI](https://doi.org/10.5281/zenodo.25022811) resolves to the public record. The Zenodo ZIP matched two downloads of the GitHub tag archive byte for byte. Its size is 297,139 bytes, its MD5 matches Zenodo's checksum, and its SHA-256 is 4ba630877ec2052bab6716939a159afb03eaaedf6196944440dacdec87c6daed. Two runs of `git archive v0.4.0` agree with each other; that file is a secondary check and is not the archived file.

The living PDF includes the version DOI in the title block. Its SHA-256 is 45ec153f28a60a21cf1d54e3325dca6d1214f70ea53414a823d285477ac41b6c. The hash of the tagged PDF appears in the candidate replay above.

## Archive verification for version 0.3.0

Zenodo identifies Jeffery Kline, v0.3.0, the December 9, 2026 publication date, software resource type, GPL-3.0 license and tagged GitHub repository. The [version DOI](https://doi.org/10.5281/zenodo.25022144) resolves to the public record. The Zenodo ZIP matched two downloads of the GitHub tag archive byte for byte. Its size is 290,527 bytes, its MD5 matches Zenodo's checksum, and its SHA-256 is 1d2fd972043aac7b17345a199c827e17f6533db25f3a99a0fc082a06dacf2600. Two runs of `git archive v0.3.0` agree with each other (SHA-256 9206ed4e96b3de916bcd42a4921fa25437c6c6835191dca93d0ab204fc198dad); that file is a secondary check and is not the archived file.

The living PDF includes the version DOI in the title block. Its SHA-256 is 717eb13d51ddecf475c9754cdd033fb99963c834415e0b2719a66bcc770b89e7. The hash of the tagged PDF appears in the candidate replay above.

## Archive verification for version 0.2.0

Zenodo identifies Jeffery Kline, v0.2.0, the December 2, 2026 publication date, software resource type, GPL-3.0 license and tagged GitHub repository. The version DOI resolves to the public record. The Zenodo ZIP matched two downloads of the GitHub tag archive byte for byte. Its size is 250,337 bytes, its SHA-256 is 46f6867b26a325166a3e1bc5454006f615bb019ce73e55f265b4ce2fb9a0b4d8 and its provider MD5 is bb53e5d39bba3b603ddc0f0c13adf2fe. All 23 manifest entries verified. Two local git archive builds separately reproduced SHA-256 71da88f46e165a19714f1d690c2de1d5b350595ab17875f4f8ffed632f3157ea. [Zenodo record](https://doi.org/10.5281/zenodo.24750060)

The living PDF includes the version DOI in the title block. Its SHA-256 is 1eafd54f124736d79e0c63f52a7180fd3c8093e226e5320fd0d36bef856646e3. The hash of the tagged PDF appears in the candidate replay above.

## Archive verification for version 0.1.0

Zenodo’s [version record](https://doi.org/10.5281/zenodo.24735229) identifies Jeffery Kline, version v0.1.0, GPL-3.0-only, publication date December 2, 2026 (UTC), and the tagged repository. The archived file `jeff-kline/two-field-skew-hadamard-v0.1.0.zip` matched two downloads of GitHub’s tag zipball byte for byte. It is 248,302 bytes, with SHA-256 `c1b45c5107e4454dae82d01cf923293d98d39911225c621c8e423b094308e7a6` and provider MD5 `1131652bc90cbb140effae8d536310d7`. All 17 files in the archived manifest verified. Two local Git archive builds separately reproduced SHA-256 `1e20ee5b9bcbf0805d947871bc780df8b7634db1e7bc6ab61f1a8e1557b65dd6`.

The living PDF adds the version DOI to the title block. Its SHA-256 is `1e084c283f3810039add11fb3e32c2cc6a3c9ec9a15349f909940771c2aebf5d`. The paper at tag v0.1.0 retains its archived SHA-256 `eb2352ae79adfe7bca22d4cfc10a750dd0eb37cc8d1676942607e064f38edf60`.
