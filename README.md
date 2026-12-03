# The base-*b* irrationality exponent of π is one

Yin-Kai Yu · December 2026 · Research preprint

[Read the paper (PDF)](paper/main.pdf) · [LaTeX source](paper/main.tex) · [Lean theorem statements](lean/Main.lean) · [Kernel audit](verification/axioms.txt)

For every fixed integer $b\ge 2$ and every $\varepsilon>0$, all sufficiently large $n$ satisfy
$$
\left|\pi-\frac p{b^n}\right|>b^{-(1+\varepsilon)n}\qquad(p\in\mathbb Z).
$$
Rounding $b^n\pi$ gives the reverse bound on the exponent, so its value is exactly one. The threshold may depend on the base and on the exponent.

The same estimate $|\pi-p/q|>q^{-1-\varepsilon}$ holds for denominators supported on any fixed finite set of primes. Consequently, the largest prime factor of the denominator of the $k$-th continued-fraction convergent to π tends to infinity. The proof adapts the separated-weight interpolation of [OpenAI](https://github.com/openai/math/tree/3344da59991ed94f9ba711217b29c1d760badfa6/preprints/The-irrationality-exponent-of-pi-is-2-September-24-2026). The new arithmetic step counts distinct labels in a Gaussian-integer determinant expansion.

Project contributors can start with the [project guide](docs/README.md) and [research handoff](docs/handoff.md).

## Read the formal proof

| Mathematical step | Source |
| --- | --- |
| Definition of the restricted exponent and rounding lower bound | [ResearchRestrictedExponent.lean](lean/ResearchRestrictedExponent.lean) |
| Cleared integer rows and common-base determinant divisor | [ResearchClearedRows.lean](lean/ResearchClearedRows.lean), [ResearchClearedMinor.lean](lean/ResearchClearedMinor.lean) |
| Counting low-weight labels and the arithmetic lower bound | [ResearchCheapTags.lean](lean/ResearchCheapTags.lean), [ResearchRestrictedArithmetic.lean](lean/ResearchRestrictedArithmetic.lean) |
| Choice of parameters, analytic upper bound, final comparison | [Parameters](lean/ResearchRestrictedParameters.lean), [analysis](lean/ResearchRestrictedAnalysis.lean), [comparison](lean/ResearchRestrictedComparison.lean) |
| Nonvanishing and application to π | [Specialized interpolation](lean/OAI/NumberTheory/PiExponent/Approximation/AdmissibleMatrixGeometry.lean), [conclusion](lean/ResearchRestrictedConclusion.lean) |
| Transfer to smooth denominators and large prime factors | [Covering lemma](lean/ResearchSmoothDenominators.lean), [public statements](lean/Main.lean) |

The paper proves the digit-count and continued-fraction corollaries in Section 5. The public Lean entry point checks the exponent and denominator inequalities, including the large-prime implication for *all* inverse-square approximants. Specializing that implication to continued-fraction convergents uses the classical convergent error estimate.

## Reproduce the verification

Use Linux or WSL with Git, Python 3.9 or newer, and [elan](https://github.com/leanprover/elan) on PATH. From the repository root run:

```sh
bash scripts/check.sh --jobs 2
```

The script obtains Mathlib at commit `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, fetches its binary cache, and builds the project source using Lean **4.36.0**. The compiler, Mathlib and its pinned dependency cache are the starting environment. No project object files are shipped. Use `--jobs 1` on machines with less free memory. Allow space for the full Mathlib cache. The verifier creates a fresh output directory and prints its path. Pass `--output PATH` to choose an empty directory explicitly.

For an existing cached, pinned Mathlib checkout:

```sh
python3 scripts/verify.py /absolute/path/to/mathlib --jobs 2
```

The last step runs `#print axioms` on all five public statements and checks the exact set of standard axioms: `propext`, `Classical.choice`, and `Quot.sound`. See the [recorded output](verification/axioms.txt). The [source manifest](verification/provenance.json) records the upstream revision and the geometry and version adaptations for the underlying 865-module proof.

## Use the Lean editor

For editor navigation the repository also includes a standard Lake package and a pinned dependency manifest. In a normal Lake checkout, after hydrating dependencies with `lake exe cache get`, the elaboration target is `lake build +Main:olean`. The resource-limited verifier above also performs the axiom audit.

## Typeset the paper

```sh
cd paper
latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex
```

## Attribution and license

The mathematical background and prior attempts are discussed in Section 1. OpenAI Codex assisted with proof development, implementation, verification, and manuscript preparation. Of the 853 files in the OAI subtree, 806 match the pinned upstream byte for byte. The [change list](verification/upstream-changes.tsv) gives upstream and release SHA-256 digests for the other 47. See [NOTICE](NOTICE) for attribution. The repository is distributed under the [Apache License 2.0](LICENSE).
