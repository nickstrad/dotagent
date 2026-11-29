# DotAgent state

## Goal and specification

Found a public repository for a new, folder-first agent-context proposal grounded in
recent projects. Specification: Nick's November 28 directive and amendments, expressed
in [PROPOSAL.md](PROPOSAL.md); evidence in [docs/survey.md](docs/survey.md).

## Status

Founding proposal complete locally; Sol review has no blocking findings; publication pending. Tool implementation
is not authorized. The four decisions in proposal §9 await Nick.

## Done

- `f0cb056` — founding context, four research items and four owner-decision entries.
- `4a20e85` — proposal, source survey and illustrative manifests.
- `afbf77f` — public-facing foundation, MIT license, root rules and state.

- Reused earlier Sol projects/templates reading records and checked source evidence.
- Reconciled the four amendments into a folder, write-back, research, and sync design.
- Confirmed the existing empty `nickstrad/dotagent` remote is public; reused its checkout.
- Added provisional self-context and example manifests; they are illustrations, not a
  released format. No source repository was changed or migrated.

- Sol reviewed `f0cb056`: NITS, no blockers; **NITS CLOSED** by adding its context
  checkpoint above. JSON parsing, 27 relative links, symlink and whitespace checks passed.
  Full founding diff screened for prohibited public details. Product pilot tests remain
  unexecuted by design. No tags created.

## In progress

Astra is publishing the reviewed founding documents on `main`. No tool build or survey
worker is running. This founding run uses Astra with Sol help only, by explicit owner instruction;
that overrides the usual different-company review seat for this run, not other work.

## Next steps

1. Push the reviewed founding documents and verify public visibility and anonymous README access.
2. Nick answers proposal §9; record each answer once in `.dotagent/direction/`.
3. After approval, prepare the first fresh pilot chunk. Research queue is ready; no
   side-quest dispatch or implementation is implied by this proposal's publication.

## Owner decisions and blockers

Owner: Nick. Defaults are recommendations, not assumed approvals.

1. Approve manual-first baby v1? Recommended: approve the four proposed chunks.
2. Accept `.dotagent/` with root `STATE.md`? Recommended: yes.
3. Accept public `library/` central home and scoped adoption? Recommended: yes, reserved
   gates stay with Nick.
4. Choose pilot/rollout boundary? Recommended: disposable skeleton-derived checkout first.

Researchable unknowns live in `.dotagent/side-quests/`, not on this decision list.
No technical blocker to publishing the proposal is known.

## Resume

Checkout: `nickstrad/dotagent`, branch `main`. Read this file, compare `git status` and
`git log`, then read the proposal and optional context index. Git wins if state disagrees.
Before repeating publication, compare local HEAD with remote main. Do not relaunch a
builder: no implementation phase has been approved. Founding run evidence and the final
done marker are maintained by its coordinator outside this public tree.
