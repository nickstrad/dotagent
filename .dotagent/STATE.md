# DotAgent state

## Goal and specification

Found a public repository for a new, folder-first agent-context proposal grounded in
recent projects. Specification: Nick's November 28 directive and amendments, expressed
in [PROPOSAL.md](../PROPOSAL.md); evidence in [docs/survey.md](../docs/survey.md).

## Status

State-location ruling applied: D004 recorded, O002 settled, state moved into this folder.
Awaiting Nick’s two remaining decisions in proposal
§9. No tool implementation is authorized or in progress.

## Ruling checkpoint — 2026-11-30

- Applied Nick’s 2026-11-29 ruling in D004; O002 settled. O001 and O004 are
  unchanged and open; O003 is unchanged and superseded.
- Moved state into `.dotagent/`, aligned design and entry points, and preserved
  survey facts about other repos. No implementation or pilot ran.
- Validation: W001 check-docs.sh PASS: 44 local inline links, one JSON file,
  one internal symlink, whitespace clean. Full diff inspected for public hygiene.
- No new reusable code or additional durable findings arose; reused W001 unchanged.
- This checkpoint lands with the ruling commit; the completion marker records its
  exact pushed SHA and publication verification.

## Done

- `0ee1d45` — saved-code aspect: proposal §4 lifecycle, §8 handoff proof, aligned
  founding documents, D003, W001 Bash checker and result, suggestions S002–S004.
  Independent Sonnet review: PASS. Author and reviewer ran the seed: 40 local inline
  links, one JSON file, one symlink, whitespace clean; deliberate failures detected.
  This subsequent checkpoint closes review metadata. No product pilot has run.
  Public visibility verified on 2026-11-29; final pushed SHA is in the coordinator's
  completion marker. No tags created.

- `18e28ca` — removed v1 syncing, retained four extension seams, and stated the CLI
  verdict. Independent Sonnet review: PASS, no required repairs. Author checks: 28
  local Markdown links, JSON parsing, symlink, and whitespace checks passed; full diff
  screened for public hygiene. Repository visibility verified PUBLIC on 2026-11-29.
  This final metadata checkpoint records review closure; publication verification and
  its exact head SHA are in the amendment coordinator's completion marker.

- `ace4d07` — reviewed founding documents pushed to public main. GitHub visibility
  confirmed PUBLIC; anonymous repository API and raw README returned HTTP 200 on
  2026-11-29. This final state update is a subsequent metadata-only checkpoint.

- `f0cb056` — founding context, four research items and four owner-decision entries.
- `4a20e85` — proposal, source survey and illustrative manifests.
- `afbf77f` — public-facing foundation, MIT license, root rules and state.

- Reused earlier Sol projects/templates reading records and checked source evidence.
- Founding sync scope has been superseded by the decision below.
- Confirmed the existing empty `nickstrad/dotagent` remote is public; reused its checkout.
- Added provisional self-context and example manifests; they are illustrations, not a
  released format. No source repository was changed or migrated.

- Sol reviewed `f0cb056`: NITS, no blockers; **NITS CLOSED** by adding its context
  checkpoint above. JSON parsing, 27 relative links, symlink and whitespace checks passed.
  Full founding diff screened for prohibited public details. Product pilot tests remain
  unexecuted by design. No tags created.

## Amendment decision

Nick, 2026-11-28 20:22 CT: “Have it propose approach without syncing but made
extensibly to potentially support it.” This supersedes Amendment 4's v1 scope.
His 20:23 CT follow-up requests both future sync shapes and an explicit tooling verdict.

V1 excludes a central home, sync protocol/manifest, central checks, and the sync pilot
chunk. PROPOSAL.md §5 holds the sole future approach sketch; §3 names four extension
seams. O003 is superseded and Q003 withdrawn. Three local pilot chunks remain.
Astra's verdict (§8): no dedicated CLI in v1; use existing deterministic tools for hashes
and acceptance evidence, with a local validator/receipt assembler as a named later step.
This is a technical recommendation, not another owner question.

## Saved-code decision — 2026-11-29

Nick, 2026-11-29 00:12 CT: “I want useful code being developed per runs doing work to be
saved and itemized and extended used over time. Scripts, harnesses, one off tests,
profile scripts and results, etc. I'd like to lean towards bash for bashy stuff and
the language of the project as the default behavior. Have astral add that aspect and
see if thinks of anything else helpful based on that”

Recorded in D003. Proposal §4 now saves optional run code in the folder, itemizes it,
extends before rewriting, retains interpretable results, reviews rot, and graduates
required dependencies into the repository. No new owner decision is introduced.

## In progress

None. State-location ruling pass is complete; no worker remains or needs relaunching.
No product trial has run. No product implementation is authorized.

## Next steps

1. Nick answers proposal §9; record each answer once in `.dotagent/direction/`.
2. The lead closes the corresponding owner-decision entries and updates the index.
3. After approval, prepare the first fresh pilot chunk. Three research items remain open; Q003 is withdrawn;
   neither research dispatch nor implementation is implied by publication.
4. In the approved two-run pilot, A saves a useful helper plus results; B finds and
   extends the same ID, records attribution and fresh evidence. If it becomes a normal
   check dependency, graduate it and repeat deletion acceptance.

## Owner decisions and blockers

Owner: Nick. Defaults are recommendations, not assumed approvals.

1. Approve manual-first baby v1? Recommended: approve the three proposed chunks.
2. Choose pilot/rollout boundary? Recommended: disposable skeleton-derived checkout first.

O002 is SETTLED by D004 (2026-11-29): `.dotagent/` inside each adopting repo, with
`STATE.md` inside the folder. O003 remains superseded.

Researchable unknowns live in `.dotagent/side-quests/`, not on this decision list.
Publication is complete. Implementation is gated on Nick’s approval.

## Resume

Checkout: `nickstrad/dotagent`, branch `main`. Read `.dotagent/STATE.md` first, compare `git status` and
`git log`, then read `PROPOSAL.md` and `.dotagent/INDEX.md`. Git wins if state disagrees.
Compare local HEAD with remote main before any new work. Do not relaunch a
builder: no implementation phase has been approved. Founding run evidence and the final
done marker are maintained by its coordinator outside this public tree.
