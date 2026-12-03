# Verification guide

## Checks by type of change

| Change | Required checks |
| --- | --- |
| Manuscript or bibliography (`paper/`) | Verify every `\cite` key matches [paper/refs.bib](../paper/refs.bib), rebuild with `latexmk -pdf -bibtex -interaction=nonstopmode -halt-on-error main.tex` from `paper/`, inspect `main.log` and `main.blg` for zero errors, zero BibTeX warnings (`warning$ -- 0`), zero undefined citations/references, and visually inspect rendered PDF pages. |
| Synchronized web and Markdown exports | Run `python scripts/export_paper.py` followed by `python scripts/export_paper.py --check` from the repository root to verify exact synchronization across [paper/figures/parameter-wedge.svg](../paper/figures/parameter-wedge.svg), [paper/main.md](../paper/main.md), [paper/main.html](../paper/main.html), all 27 BibTeX keys, [docs/references.md](references.md), and all relative repository links. |
| Lean source (`lean/`) | Inspect [Main.lean](../lean/Main.lean) and its imports, rebuild all 865 modules from source in Linux or WSL using `bash scripts/check.sh --jobs 2` (or `python3 scripts/verify.py /path/to/mathlib --jobs 2`), and verify [axioms.txt](../verification/axioms.txt) records only `propext`, `Classical.choice`, and `Quot.sound`. |
| Upstream adaptation (`lean/OAI/`) | Compare against pinned upstream commit `3344da59991ed94f9ba711217b29c1d760badfa6`, update [upstream-changes.tsv](../verification/upstream-changes.tsv) and [provenance.json](../verification/provenance.json), and re-run the Lean verification suite. |
| CI workflows and metadata (`.github/`, `CITATION.cff`, `docs/`, `README.md`) | Validate YAML syntax cleanly (`yaml.safe_load`) and confirm all Markdown links pass `python scripts/export_paper.py --check`. |

## Paper-to-Lean coverage

The Lean 4.36.0 entry point [lean/Main.lean](../lean/Main.lean) exports five public declarations inside `namespace PiPower`:

| Declaration | Paper counterpart | Verification boundary |
| --- | --- | --- |
| `PiPower.base_exponent` | Theorem 1.1 ($\mu_b(\pi) = 1$) | Checked in Lean and proved in Section 4 |
| `PiPower.power_bound` | Theorem 1.1 (power bound) | Checked in Lean and proved in Section 4 |
| `PiPower.smooth_bound` | Theorem 1.2 (finite-generator form) | Checked in Lean and proved in Section 5 |
| `PiPower.prime_support_bound` | Theorem 1.2 ($S$-smooth form) | Checked in Lean and proved in Section 5 |
| `PiPower.large_prime_of_good_approximation` | Corollary 1.3 ($\delta = 1$ / $q_k^{-2}$ case) | Lean directly proves the $q_k^{-2}$ statement; Corollary 1.3's arbitrary $\delta > 0$ generalization and convergent application follow on paper from `PiPower.prime_support_bound` via Section 5.2 |

## Recorded paper vs. Lean differences

1. **Separated-weight interpolation input (Theorem 2.1):** In [paper/main.tex](../paper/main.tex), Theorem 2.1 is taken as an external theorem from upstream work, while the paper supplies complete proofs of the analytic estimate, the common-base arithmetic lower bound, and all consequences. In [lean/](../lean/Main.lean), the adapted `lean/OAI/` subtree also machine-checks Theorem 2.1.
2. **Taylor denominator error term $E_{\mathrm{ar}}$ in Proposition 3.3:** On paper, $T_i = \lceil F w_i / v_0 \rceil$ satisfies $T_i - 1 < F w_i / v_0$ strictly for every $i$, giving $E_{\mathrm{ar}} = \frac{\Lambda F m}{v_0} + \frac{1}{w_*}$. In `lean/ResearchRestrictedParameters.lean` (`Data.arithmeticError`), the Lean formalization retains the slightly coarser ceiling term $+\,\Lambda \sum_{i=1}^m \frac{1}{w_i}$, which sits comfortably inside the same $\varepsilon_0 / 3$ budget.
3. **Digital expansion bounds (Corollary 1.4):** Proved completely on paper in Section 5.2 from Theorem 1.2 (with an explicit $\varepsilon/4$ margin handling the constant factor $b - 1$); not formalized in `lean/`.
