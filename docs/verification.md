# Verification by type of change

| Change | Checks and evidence |
| --- | --- |
| Project documentation | Resolve local links relative to each document. Check module names and paths against the checkout. Inspect the staged diff. |
| Manuscript or bibliography | Complete the [paper review](manuscript.md). Build from the paper directory using the [typesetting command](../README.md#typeset-the-paper). Check references and citations in the log, inspect every PDF page and confirm the printed theorem still matches the intended statement. |
| Theorem or proof in Lean | Read [Main.lean](../lean/Main.lean) and follow the relevant imports. Use the [pinned verification procedure](../README.md#reproduce-the-verification) in Linux or WSL. Preserve the compiler version, Mathlib commit, completed module count and terminal axiom output. |
| Upstream adaptation | Compare against the pinned upstream source. Update the affected attribution, [change list](../verification/upstream-changes.tsv) and [provenance](../verification/provenance.json). Check the mathematical hypotheses again. |
| Public release | Link the PDF, LaTeX and checked declarations to the same commit. Verify the tag, published PDF digest and source archives. Keep existing release tags stable. |

An existing pinned Mathlib cache can be reused. The public verifier needs an empty project output directory. A clean example of the expected kernel output is in [axioms.txt](../verification/axioms.txt). The axiom list checks proof dependencies; matching the informal and formal meanings requires a separate reading of the quantifiers and definitions.

Before editing, inspect `git status --short --branch` and the changes already present. Stage only the files involved. At handoff, record what was actually tested, and identify any remaining check. Rebuilding the geometry for an editorial change alone consumes substantial time and disk space.
