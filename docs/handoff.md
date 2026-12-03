# Research handoff

## Released baseline

[v1.0.0](https://github.com/YinkaiYu/pi-base-b-irrationality-exponent/releases/tag/v1.0.0) is the five-page English preprint of 2026-12-03, commit `0274fb087bea7ca4a1f404ee101b3f01e48b9264`. The 866 project modules were rebuilt against Lean 4.36.0 for that release. The five public declarations and their recorded axioms are in [Main.lean](../lean/Main.lean) and [axioms.txt](../verification/axioms.txt).

The exact exponent, the strict bound for powers, the finite-generator and prime-support bounds, and the large-prime implication for good approximations are checked. The specialization to continued-fraction convergents and the binary digit-count corollary are proved on paper in Section 5. The base is fixed; the threshold may depend on the base and the exponent. The digit-count conclusion gives growth beyond every constant multiple of the logarithm. It leaves the limiting frequency open.

## Where a new reader can contribute

The most useful first editorial pass is through Lemmas 2.1 and 3.1. Read the original translation and collision estimates beside Lemma 2.1. Check the scalar error incurred by each discarded logarithm term. Then derive Lemma 3.1 from a single cleared row, keeping the powers of the base visible through the determinant expansion. Finally trace both estimates to the same inequality in Section 4. Record a precise line or mathematical transition whenever the reader must supply a step. These are review questions, not findings of errors.

For a future bibliography revision, compare the abbreviated Allez title in the released PDF with the full author-displayed title in [references.md](references.md). The [research notes guide](../research/README.md) describes how to preserve a proposed strengthening or a failed approach. Update this handoff when its status changes.
