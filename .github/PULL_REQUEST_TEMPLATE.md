## Summary

Describe what changed and why.

## Scope

- [ ] Manuscript (`paper/main.tex`, `paper/refs.bib`)
- [ ] Synchronized exports (`paper/main.md`, `paper/main.html`, `paper/figures/`)
- [ ] Documentation (`README.md`, `AGENTS.md`, `docs/`)
- [ ] Formalization (`lean/`) — requires re-running `bash scripts/check.sh` and updating `verification/axioms.txt` and `docs/verification.md`

## Checklist

- [ ] `python scripts/export_paper.py --check` passes with exit code 0.
- [ ] `latexmk -pdf -bibtex -interaction=nonstopmode -halt-on-error main.tex` compiles cleanly in `paper/` with zero warnings or errors.
- [ ] Every BibTeX entry added or modified in `paper/refs.bib` is verified against publisher/Crossref records and logged in `docs/references.md`.
- [ ] `lean/`, `verification/`, `scripts/check.sh`, and `scripts/verify.py` remain untouched unless explicitly updating the formalization and re-running the full audit.
