# Complete spacetime classification and the limits of computation

Jing-Hong Han — revised bilingual working manuscript, 2026-12-11.

This revision supersedes the first manuscript draft in the parent directory while preserving the earlier research history. The two independent principal claims are:

1. A single Borel map into pairs of closed subsets of the proper orthochronous Lorentz group classifies all nonempty connected Hausdorff second-countable smooth four-dimensional Lorentzian manifolds without boundary up to global isometry. The target group acts on the encoding, not necessarily as a physical symmetry. Independent matter fields are not automatically included.
2. No ordinary Turing algorithm can always terminate with the correct exact global-isometry decision on effective compact-uniform metric presentations. The second Turing-jump lower bound already holds in an analytic, everywhere nonflat, Ricci-flat, geodesically complete witness class on R^4, independent of the method chosen for classification. No exact Turing degree is asserted for the unrestricted class.

## Manuscript

- [English Article and Methods](article_en.md)
- [Chinese Article and Methods](article_zh.md)
- [English Supplementary Information](supplement_en.md)
- [Chinese Supplementary Information](supplement_zh.md)

The main text including its summary is approximately 2,500 English words, excluding mathematics and citation markers, and contains 34 references. The Supplementary Information includes 16 references.

## Reproduce the PDFs

The four Markdown files are the canonical sources. They were checked against the local originals by Git blob SHA. Run `sh compile.sh` from this directory to generate the four LaTeX files and compile the English and Chinese PDFs. Requirements: Python 3, Pandoc, TeX Live with newtx and XeLaTeX, Liberation Serif and Noto CJK fonts. The compiled PDFs and full historical source bundle were delivered separately in the research conversation; the reproducible manuscript source is archived here.

## Verification

Run `python verification/check.py` with SymPy installed. The [saved rerun output](verification/recheck.txt) records finite exact checks of the binary sequence construction, derivative markers, vacuum equations, curvature and affine-coordinate pullbacks. These are not a formal verification of the general infinite construction or undecidability theorem.

The proofs are analytic working proofs, not Lean-certified, independently refereed or priority-certified. The manuscript is not a published Nature article. Author affiliation, correspondence, funding and competing-interest statements require author confirmation. AI assistance is disclosed in the manuscript.
