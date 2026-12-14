# Source concordance

Brice Pouly, [Local freedom and capacity barriers in quadratic trace reconstruction](https://doi.org/10.5281/zenodo.23319030). The statement headings and source locations refer to the [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) Zenodo release. This index pairs the printed headings with TeX environments in input order. It includes 31 entries. Labels, when shown, are taken from the statement. A heading may introduce an external input, a conditional statement or a result proved in the paper. The index records their locations without assigning proof status.

Page numbers count PDF pages starting at one. File paths are relative to the root of the source ZIP. [The machine-readable index](statements.json) includes full paths and SHA-256 digests of the inclusive line spans, with LF line endings and no final newline. The `refs` field lists explicit LaTeX cross-references in the statement only. It does not describe the proof dependencies.

## `N3_local_freedom_capacity_barriers_publication_en.pdf`


### `N3_publication/sections/01_introduction.tex`

| Statement | PDF page | TeX lines | Heading or label |
|---|---:|---:|---|
| Theorem 1.1 | 3 | 52–54 | `Simultaneous partial compatibility` |
| Theorem 1.2 | 4 | 69–79 | `Arithmetic gaps and composition` |
| Proposition 1.3 | 4 | 84–90 | `Logarithmic disjoint packing` |

### `N3_publication/sections/02_arithmetic.tex`

| Statement | PDF page | TeX lines | Heading or label |
|---|---:|---:|---|
| Lemma 2.1 | 7 | 6–12 | `Uniform norm count` |
| Theorem 2.2 | 7 | 29–36 | `Uniform pair count` |
| Theorem 2.3 | 8 | 77–89 | `Uniform odd-factor sieve` |

### `N3_publication/sections/03_local.tex`

| Statement | PDF page | TeX lines | Heading or label |
|---|---:|---:|---|
| Lemma 3.1 | 10 | 12–19 | `A common divisor pays for the separation` |
| Theorem 3.2 | 10 | 23–30 | `Exact window fibre` |
| Proposition 3.3 | 10 | 36–45 | `Optimal repair inside one window` |
| Corollary 3.4 | 11 | 56–63 | `Average exceptional fraction` |
| Theorem 3.5 | 11 | 73–80 | `Exact gluing criterion` |
| Proposition 3.7 | 12 | 103–105 | `Repair as a minimum join` |

### `N3_publication/sections/04_partial.tex`

| Statement | PDF page | TeX lines | Heading or label |
|---|---:|---:|---|
| Theorem 4.1 | 13 | 24–35 | `Quantitative common-table construction` |
| Proposition 4.2 | 15 | 74–76 | `Exact fibre after two full traces` |

### `N3_publication/sections/05_geometry.tex`

| Statement | PDF page | TeX lines | Heading or label |
|---|---:|---:|---|
| Theorem 5.1 | 15 | 5–11 | `All sizes, bounded width` |
| Theorem 5.2 | 16 | 50–56 | `A singly represented trace` |
| Theorem 5.3 | 17 | 78–85 | `Bounded size and width` |
| Proposition 5.4 | 18 | 118–133 | `Exact rational-centre correspondence` |
| Theorem 5.5 | 19 | 142–148 | `Denominator diversity` |

### `N3_publication/sections/06_curves.tex`

| Statement | PDF page | TeX lines | Heading or label |
|---|---:|---:|---|
| Theorem 6.1 | 20 | 10–14 | `Fixed-curve barrier` |
| Lemma 6.2 | 20 | 18–23 | `A fixed gcd for primitive evaluations` |

### `N3_publication/sections/07_transport.tex`

| Statement | PDF page | TeX lines | Heading or label |
|---|---:|---:|---|
| Theorem 7.1 | 24 | 33–41 | `Algebraic-library barrier` |
| Proposition 7.2 | 25 | 81–87 | `Exact-ratio libraries` |

### `N3_publication/sections/08_gap.tex`

| Statement | PDF page | TeX lines | Heading or label |
|---|---:|---:|---|
| Proposition 8.1 | 26 | 17–19 | `Integral-cover interpretation` |
| Lemma 8.2 | 27 | 28–35 | `Classical odd nonresidue criterion, specialised` |
| Corollary 8.3 | 27 | 49–53 | `Arithmetic realisation` |
| Theorem 8.4 | 27 | 60–66 | `Arbitrarily large arithmetic gaps` |

### `N3_publication/sections/10_composition.tex`

| Statement | PDF page | TeX lines | Heading or label |
|---|---:|---:|---|
| Theorem 10.1 | 31 | 5–9 | `Two-family composition` |
| Theorem 10.2 | 33 | 77–83 | `Five-family obstruction on actual readings` |

### `N3_publication/sections/appendix_rank.tex`

| Statement | PDF page | TeX lines | Heading or label |
|---|---:|---:|---|
| Theorem A.1 | 35 | 8–15 | `A growing full-rank window` |

### `N3_publication/sections/appendix_entropy.tex`

| Statement | PDF page | TeX lines | Heading or label |
|---|---:|---:|---|
| Theorem B.1 | 36 | 8–19 | `A full language with zero measured entropy` |

## Reproduce the source check

Run `python3 scripts/check_sources.py` from the project root, or supply a directory containing the original ZIP and PDF files as its argument. It checks every artifact against [the pinned release](source.json), reads the TeX in memory and verifies the span digests. This is a source-integrity check. Correct interpretation of every statement still requires reading the paper.
