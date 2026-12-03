<div align="center">

# The base-$b$ irrationality exponent of $\pi$ is one

**Yin-Kai Yu**  
Institute of Physics, Chinese Academy of Sciences · [`yuyinkai@iphy.ac.cn`](mailto:yuyinkai@iphy.ac.cn)

[![Online HTML Reader](https://img.shields.io/badge/Reader-Online_HTML-0F766E?style=for-the-badge)](https://www.yykspace.com/pi-base-b-irrationality-exponent/)
[![Manuscript PDF](https://img.shields.io/badge/Paper-PDF_(JLMS)-1B365D?style=for-the-badge)](paper/main.pdf)
[![Manuscript Markdown](https://img.shields.io/badge/Paper-Markdown-334155?style=for-the-badge)](paper/main.md)
[![Paper CI](https://img.shields.io/github/actions/workflow/status/YinkaiYu/pi-base-b-irrationality-exponent/paper.yml?branch=main&label=Paper%20CI&style=for-the-badge)](.github/workflows/paper.yml)
[![Lean 4.36.0](https://img.shields.io/badge/Lean-4.36.0-4338CA?style=for-the-badge)](lean/Main.lean)
[![Axioms](https://img.shields.io/badge/Axioms-Standard_Only-15803D?style=for-the-badge)](verification/axioms.txt)
[![License](https://img.shields.io/badge/License-Apache_2.0-64748B?style=for-the-badge)](LICENSE)

</div>

---

## Read the Paper

| Edition | Description | Link |
| --- | --- | --- |
| **Online HTML Reader** | Interactive KaTeX reader with sticky table of contents, light/dark theme toggle, and one-click BibTeX copy (deployed via GitHub Pages) | [`www.yykspace.com/...`](https://www.yykspace.com/pi-base-b-irrationality-exponent/) |
| **Compiled PDF** | Publication-grade Palatino (`article` + `mathpazo`) manuscript prepared for *Journal of the London Mathematical Society* | [`paper/main.pdf`](paper/main.pdf) |
| **Synchronized Markdown** | GitHub-native MathJax edition kept in exact numbering lockstep with the PDF | [`paper/main.md`](paper/main.md) |
| **LaTeX & BibTeX Source** | Authoritative mathematical source and Crossref-verified bibliography (27 entries) | [`paper/main.tex`](paper/main.tex) · [`paper/refs.bib`](paper/refs.bib) |

---

## Overview of Results

For every integer base $b \ge 2$, the base-$b$ irrationality exponent $\mu_b(\pi)$ is proved to equal $1$, which is the optimal lower bound shared by Lebesgue-almost every real number and by irrational algebraic numbers. Equivalently, for every $\varepsilon > 0$ and all sufficiently large integers $n$,

$$
\left|\pi - \frac{p}{b^n}\right| > b^{-n(1+\varepsilon)} \qquad \text{for all } p \in \mathbb{Z}.
$$

Three further consequences follow from this base-$b$ theorem:

- **Uniform $S$-smooth lower bound (Theorem 1.2).** For every finite set of primes $S$ and every $\varepsilon > 0$, $|\pi - p/q| > q^{-1-\varepsilon}$ holds for all $p \in \mathbb{Z}$ and all sufficiently large $S$-smooth integers $q$.
- **Unbounded prime factors of convergent denominators (Corollary 1.3).** Whenever $p_k/q_k$ satisfies $q_k \to \infty$ and $|\pi - p_k/q_k| \le q_k^{-1-\delta}$ for some fixed $\delta > 0$, the greatest prime factor $P(q_k)$ tends to infinity. In particular, this holds for the simple continued-fraction convergents to $\pi$.
- **Superlogarithmic digit changes in every base $b \ge 2$ (Corollary 1.4).** The number $C_b(N)$ of digit changes among the first $N$ base-$b$ fractional digits of $\pi$ satisfies $C_b(N)/\log N \to \infty$. In base $2$, both the count of zeros and the count of ones among the first $N$ binary digits exceed any constant multiple of $\log N$ for large $N$.

<div align="center">
<img src="paper/figures/parameter-wedge.svg" alt="Admissible parameter wedge A^2 < theta < A < 1 comparing the general-denominator nu = 2 barrier against common-base lines" width="600">
</div>

Even with $\mu(\pi) = 2$ known from the upstream separated-weight interpolation theorem on the logarithmic curve, general denominators stop at exponent $\nu > 2$ because the admissible wedge $A^2 < \theta < A < 1$ satisfies $A < \sqrt{\theta} < (1+\theta)/2$. When every approximation denominator is a power $q_i = b^{n_i}$ of a single base $b$, multilinearity forces every nonvanishing determinant expansion term to avoid repeated labels, which extracts a high power of $b$ dividing $\det \widetilde{\mathcal{M}}_H$ in $\mathbb{Z}[\mathrm{i}]$. That common-base divisibility shifts the boundary to $\nu(A - \theta) > 1 - A$, slicing across the interior of the $\sqrt{\theta}$ wedge for every $\nu > 1$.

---

## Paper-to-Lean Verification Map

| Paper statement | Lean declaration ([`lean/Main.lean`](lean/Main.lean)) | Verification scope |
| --- | --- | --- |
| Theorem 1.1 ($\mu_b(\pi) = 1$) | `PiPower.base_exponent` | Machine-checked in Lean 4.36.0 (`propext`, `Classical.choice`, `Quot.sound`) |
| Theorem 1.1 (power bound) | `PiPower.power_bound` | Machine-checked in Lean 4.36.0 |
| Theorem 1.2 (finite generators) | `PiPower.smooth_bound` | Machine-checked in Lean 4.36.0 |
| Theorem 1.2 ($S$-smooth form) | `PiPower.prime_support_bound` | Machine-checked in Lean 4.36.0 |
| Corollary 1.3 ($\delta = 1$ / $q^{-2}$ approximants) | `PiPower.large_prime_of_good_approximation` | Lean proves the $\delta = 1$ case (`q^{-2}`); arbitrary $\delta > 0$ and convergents follow from `PiPower.prime_support_bound` via Section 5.2 |
| Corollary 1.4 (base-$b$ digits) | — | Proved on paper from Theorem 1.2 in Section 5.2 |

See [docs/verification.md](docs/verification.md) and [verification/axioms.txt](verification/axioms.txt) for exact details on axioms, upstream provenance, and proof-to-Lean correspondence.

---

## Repository Structure

| Path | Contents |
| --- | --- |
| [`paper/`](paper/main.tex) | LaTeX source (`main.tex`), verified BibTeX (`refs.bib`), PDF (`main.pdf`), Markdown (`main.md`), HTML reader (`main.html`), SVG figures (`figures/`) |
| [`lean/`](lean/Main.lean) | Lean 4.36.0 formalization (`Main.lean`, `Research*.lean`, and adapted `OAI/` subtree) |
| [`verification/`](verification/axioms.txt) | Recorded axiom audit (`axioms.txt`), provenance manifest (`provenance.json`), and upstream diff digest list (`upstream-changes.tsv`) |
| [`scripts/`](scripts/check.sh) | Lean build/audit harness (`check.sh`, `verify.py`) and deterministic paper exporter (`export_paper.py`) |
| [`docs/`](docs/README.md) | Documentation index, manuscript layout, citation audit log, verification map, and contributor handoff |
| [`research/`](research/README.md) | Standalone mathematical investigation notes |

---

## Build and Verification

### Compile the PDF manuscript

From `paper/`:

```sh
latexmk -pdf -bibtex -interaction=nonstopmode -halt-on-error main.tex
```

### Synchronize and verify HTML, Markdown, SVG, and links

From the repository root:

```sh
python scripts/export_paper.py
python scripts/export_paper.py --check
```

### Rebuild and audit the Lean 4.36.0 formalization

From the repository root in Linux or WSL (requires `elan` and Lean `v4.36.0`):

```sh
bash scripts/check.sh --jobs 2
```

---

## Cite

```bibtex
@unpublished{yu2026pib,
  author = {Yu, Yin-Kai},
  title  = {The base-$b$ irrationality exponent of $\pi$ is one},
  year   = {2026},
  note   = {Preprint and Lean 4 formalization, Institute of Physics, Chinese Academy of Sciences},
  url    = {https://github.com/YinkaiYu/pi-base-b-irrationality-exponent}
}
```

## AI Disclosure

In accordance with journal transparency policies, initial derivations of the common-base divisibility argument and the Lean 4 formalization adapting the upstream library of $\mu(\pi) = 2$ were produced by GPT-6.2 Astra; subsequent mathematical refinement, bibliographic cross-checking, and primary manuscript drafting were assisted by Gemini 4 Neon (with pre-submission review assisted by ChatGPT). Yin-Kai Yu formulated the research topic, built the AI-automated research environment, and assumes authorial responsibility for the submission. See Section 1.4 of [paper/main.tex](paper/main.tex) and [CITATION.cff](CITATION.cff).
