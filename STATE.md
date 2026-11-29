# DotAgent state

## Goal and specification

Found a public repository for a new, folder-first agent-context proposal grounded in
recent projects. Specification: Nick's November 28 directive and amendments, expressed
in [PROPOSAL.md](PROPOSAL.md); evidence in [docs/survey.md](docs/survey.md).

## Status

Founding proposal published publicly on main; awaiting Nick’s four decisions in proposal
§9. No tool implementation is authorized or in progress.

## Done

- `ace4d07` — reviewed founding documents pushed to public main. GitHub visibility
  confirmed PUBLIC; anonymous repository API and raw README returned HTTP 200 on
  2026-11-29. This final state update is a subsequent metadata-only checkpoint.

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

None. No background worker remains and there is nothing to relaunch. The founding run
used Astra with Sol help only, by explicit owner instruction; this scoped reviewer-seat
exception does not change the protocol for subsequent builds or other projects.

## Next steps

1. Nick answers proposal §9; record each answer once in `.dotagent/direction/`.
2. The lead closes the corresponding owner-decision entries and updates the index.
3. After approval, prepare the first fresh pilot chunk. Four research items are ready;
   neither research dispatch nor implementation is implied by publication.

## Owner decisions and blockers

Owner: Nick. Defaults are recommendations, not assumed approvals.

1. Approve manual-first baby v1? Recommended: approve the four proposed chunks.
2. Accept `.dotagent/` with root `STATE.md`? Recommended: yes.
3. Accept public `library/` central home and scoped adoption? Recommended: yes, reserved
   gates stay with Nick.
4. Choose pilot/rollout boundary? Recommended: disposable skeleton-derived checkout first.

Researchable unknowns live in `.dotagent/side-quests/`, not on this decision list.
Publication is complete. Implementation is gated on Nick’s approval.

## Resume

Checkout: `nickstrad/dotagent`, branch `main`. Read this file, compare `git status` and
`git log`, then read the proposal and optional context index. Git wins if state disagrees.
Compare local HEAD with remote main before any new work. Do not relaunch a
builder: no implementation phase has been approved. Founding run evidence and the final
done marker are maintained by its coordinator outside this public tree.
