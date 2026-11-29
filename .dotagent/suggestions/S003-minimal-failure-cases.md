---
id: S003
kind: suggestion
status: proposed
created: 2026-11-29
updated: 2026-11-29
author: Astra / dotagent-v1-code
origin: dotagent-v1-code run
scope: arising from saved-work-code aspect
sources: Nick directive of 2026-11-29 00:12 CT; PROPOSAL.md; baseline 54fce96
---

# Keep minimized failure cases with the helper that found them

Suggestion by Astra, 2026-11-29, arising from this aspect.
Benefit: a reusable probe can preserve the smallest input/seed that exposed a defect,
including expected failure and corrected behavior, instead of only retaining a long log.
Cost: minimization time, sanitization and a short explanation of the assertion.
Not adopted: a later approved pilot could try one real case; this pass creates no new
test framework or mandatory minimization work. If a case becomes a normal regression
test, graduate the case and its runner together. Owner action now: none.
