---
id: D004
kind: direction
status: active
created: 2026-11-29
updated: 2026-11-29
author: Astra / dotagent-v1-state
origin: dotagent-v1-state ruling pass
scope: state placement in DotAgent-adopting repositories
sources: Nick ruling of 2026-11-29 approximately 19:49 CT; PROPOSAL.md
---

# State lives inside the folder

Issuer: Nick. Authority: project owner. Effective: 2026-11-29.
Scope key: state-location. Supersedes: the proposal's root STATE.md placement and,
for DotAgent-adopting repos only, the pre-existing project-root placement convention.
Adoption evidence: explicit owner ruling supplied to this run.

“No put STATE.md in the folder.”

The `.dotagent/` folder inside each repo stands; `STATE.md` lives inside it.
State is agent state: where the project stands, what is done, what is next, and how
to resume. Saving agent state is one of the folder's purposes.
Root agent files point to `.dotagent/STATE.md` as the first read, and the folder
index routes to it. This direction binds future runs within this scope.

O002 is settled. O001 (manual-first baby-v1 scope) and O004 (pilot boundary) remain
open; O003 remains superseded. This ruling does not authorize implementation or a pilot.
