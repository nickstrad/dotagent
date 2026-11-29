---
id: S002
kind: suggestion
status: adopted
created: 2026-11-29
updated: 2026-11-29
author: Astra / dotagent-v1-code
origin: dotagent-v1-code run
scope: arising from saved-work-code aspect
sources: Nick directive of 2026-11-29 00:12 CT; PROPOSAL.md; baseline 54fce96
---

# Preserve enough context to interpret results

Suggestion by Astra, 2026-11-29, arising from this aspect.
Benefit: a later run can distinguish a changed workload from a changed implementation.
Cost: a few fields with each result: generating command, code/input identity, date,
relevant versions and measurement conditions, plus limitations and raw-output availability.
Adoption: included as a natural completion of Nick's results-retention requirement in
PROPOSAL.md §4; not an execution/replay guarantee or a separate owner decision.
For this docs-only seed, a script digest and source baseline identify the checker;
the capture record describes the dirty amendment snapshot without inventing a commit.
