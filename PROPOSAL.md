# DotAgent v1 proposal

Prepared 2026-11-29 from Nick's directive; amended for his 2026-11-28 20:22–20:23 CT
rulings, 2026-11-29 00:12 CT saved-work-code direction, and the 2026-11-29 state-location ruling.
**Recommendation, pending approval:** make `.dotagent/` the living, agent-maintained
context folder of a project. Start with a file convention and a manual workflow that
works in any harness. Prove handoff and curation before building a dedicated CLI. Syncing is outside v1.

## 1. The boundary that defines v1

The repository must work **100% without `.dotagent/`**. Its build, tests, CI, packaged
artifacts, and shipped product must never read, import, execute, or require the folder.
Deleting it changes agent convenience, not product behavior or correctness. No network,
central server, account, or DotAgent binary is required to use the remaining repository.
This applies to DotAgent's own future tool repository too: its protocol specifications,
test fixtures, and implementation would live outside its own context folder.

Choose hidden `.dotagent/` over top-level `dotagent/`: it groups development context with
other repository metadata and avoids implying a product package. Root agent files (`AGENTS.md` and `CLAUDE.md`) point into the folder,
with `.dotagent/STATE.md` as the first read; the folder holds the state. Root links into the folder are optional guidance: ordinary documentation checks must
tolerate their absence, not require the folder to satisfy a link gate. Hidden does not mean private. Everything
committed in a public repository, including this folder, is public.

The folder holds generalized working principles and their project-specific instances:
coding conventions, testing strategy, scaffold rationale, brief and review conventions,
state discipline, skill selection, knowledge capture, script indexes, direction, and
findings. It is the single entry point and write-back home for agent-only context, not a
second copy of the repository. Existing plans, published documentation, and product-required
executable checks are linked by relative path. Optional run-produced helpers may live in the folder (§4).
Any text required to use, maintain, or verify the
product remains available outside the folder.

A prototype that renders a huge prompt would miss the point. The first success is that a
fresh agent finds the current direction and relevant evidence, does a bounded task, and
leaves context that another platform's agent can use without Nick relaying the work.

Nick’s pre-existing convention placed `STATE.md` at a project’s root. For repos that
adopt DotAgent, D004 supersedes that placement: state lives inside `.dotagent/`.

## 2. Evidence and concrete context inventory

The [survey](docs/survey.md) records sources, file paths, limits, and Sol contributions.
These are observed patterns; the proposed organization in the right column is new.

| Context | Where it exists in the surveyed work | DotAgent treatment |
|---|---|---|
| Goal and approved scope | Root `STATE.md`, `PLAN.md`, `docs/project-source.md`; walfleet `OUTLINE.md` | Scope documents remain authoritative; agent state lives in `.dotagent/STATE.md`; index points to relevant sections and approved revision |
| Current work and restart | `STATE.md`, chunk notes, orchestration run records | `.dotagent/STATE.md` stays short; per-run receipt and follow-ups go in the folder; operational logs remain outside public context |
| Coding and dependency standards | Skeleton `docs/conventions.md`, `AGENTS.md`, ADR template; project plan rules | Generalized principles maintained locally by item; project exceptions explicit and attributed |
| Test approach | Object-store `PLAN.md` §2; gateway plan, gate canaries; skeleton testing toolkit | Principle plus project test-map pointers; executable tests and their fixtures remain outside |
| Decisions and supersession | Mansio `docs/adr/`; object-store plan rulings; gateway state and influence resolutions | Binding direction has scope, authority, effective date, and supersedes links; ADRs stay where readers expect |
| Knowledge | Mansio `docs/knowledge/`; object-store project docs indexed by vendored `kb`; gateway knowledge notes | Agent-only findings can migrate; public explanations stay; host knowledge remains external |
| Skills and scaffolds | Personal-config `skills/`, `agents/`; skeleton `templates/` | Selected copies with provenance, licenses, hashes, and usage boundaries; no implicit installation |
| Tool and MCP definitions | Harness configuration and role descriptions; no common project receipt observed | Descriptive inventory and permission-envelope reference, never secrets or an enforcement claim |
| Brief and review evidence | Mansio item briefs; object-store `agent_work/`; gateway chunk notes and gates | Standard brief fields, exact reviewed commit, retained evidence pointers; no copied log dumps |
| Useful scripts and attacks | Mansio `work-scripts/`; other projects `agent_work/INDEX.md`, adversarial directories | Save optional run helpers and results in context; graduate required scripts into the repository |
| Unresolved questions | Mansio Haiku experiment board; other projects plan/state questions | Research queue separate from owner decisions; sourced answers flow back into the reading index |

The repeated manual work is selecting the correct documents, reconciling old instructions,
copying a ruling into another brief, and remembering which claim or script is current.
There are useful disagreements: older guides mirror project knowledge into a host store,
while newer global rules separate project and environment knowledge. Some repositories
have no root `AGENTS.md`; mansio has distinct AGENTS and CLAUDE files, whereas the skeleton
uses a symlink. V1 must record authority and exceptions rather than pretend these sources
are already one consistent configuration.

## 3. Folder format and the meaning of a pack

A **context item** is one addressable document, skill directory, or pointer record. A
**pack** is an explicitly selected set of those items at immutable versions. A **session
receipt** records what a particular run selected and read. The folder is useful without
any manifest; an optional context manifest adds reproducibility for teams that need it.

Proposed paths, all relative to a repository root:

| Path | Contents and ownership |
|---|---|
| `.dotagent/STATE.md` | Goal, status, landed SHAs, active work, next steps, owner gates, restart instructions; lead maintains |
| `AGENTS.md` and `CLAUDE.md` symlink | Minimal repository contract; points first to `.dotagent/STATE.md`; works when folder absent |
| `.dotagent/INDEX.md` | Read first after state; active direction, task routes, new findings, queues, stale entries |
| `.dotagent/context.json` | Optional selected items, ordered layers, and external-root pointers |
| `.dotagent/shared/<item>/` | Locally maintained generalized principles or skills, separate from project-local entries; no global symlinks |
| `.dotagent/direction/<id>.md` | Recorded owner direction or lead adoption, binding within stated authority |
| `.dotagent/insights/<id>.md` | Evidence-backed findings, with confidence and last verification |
| `.dotagent/suggestions/<id>.md` | Advisory improvements with costs, expected benefit, and adoption status |
| `.dotagent/side-quests/<id>.md` | Research questions, claims, evidence criteria, sourced answers |
| `.dotagent/owner-decisions/<id>.md` | Scope, taste, money, protocol, or acceptance choices for the owner |
| `.dotagent/runs/<run-id>.md` | Task, context pins, permission reference, result, follow-ups, receipt amendments |
| `.dotagent/work-scripts/INDEX.md` | Task lookup for saved run code; per-language directories contain stable-ID items and small results |
| `.dotagent/archive/` | Superseded context removed from the active reading set, still discoverable |

Use one file per entry, with a stable ID. Each begins with `id`, `kind`, `status`,
`created`, `updated`, `author` (seat and distinct agent/run), `origin` (run ID or commit),
`scope`, and `sources`. A source names a repository-relative file and inspected commit,
or a public URL with retrieval date. Add `supersedes`, `review_after`, `depends_on`, and
`waiting_runs` where applicable. UTC timestamps are unambiguous. Findings label read,
measured, inferred, or unverified evidence. Author labels are attribution, not proof of
identity or permission.

Kinds have different force. Direction states an obligation and the authority that adopted
it. A suggestion proposes action but does not authorize it. An insight supplies evidence
and is neither binding nor a request to act. Research answers may support adoption, but
they cannot change a policy merely by being filed. A run with nothing durable to add
records that assessment; agents must not invent insights to satisfy a write-back quota.

### Extension seams retained from day one

1. Every folder item and entry carries a stable ID and provenance: author/seat, date,
   and source. A directory item carries these in its entry document; optional version
   and hash fields can be added without changing its identity. Session receipts still
   hash selected inputs as described below; per-entry hashes are optional.
2. `.dotagent/shared/` holds generalized principles; direction, insights, suggestions,
   and the other project-local areas hold local context. A future library can map onto
   the generalized layer without relocating project decisions. V1 maintains both locally.
3. Any manifest format reserves optional `central_source_ref` and `central_source_version`
   fields. They are omitted or null and unused in v1: no lookup, check, or source binding.
4. Entries remain plain, diffable, tool-independent files. A future tool can copy them
   mechanically while preserving IDs and provenance; no harness owns their encoding.

These are extension points, not a sync manifest or a promise to implement syncing.

### Reading and composition

At session start, follow the root agent file to `.dotagent/STATE.md`, compare it with git,
then read the repository contract, index, and all
active direction applicable to the task. Follow the task routes to the selected standards,
knowledge, skills, plan sections, and brief. A full corpus dump is not required. The
receipt distinguishes mandatory items read from optional pointers not opened.

The conceptual layers are global governance, shared principles, project context, role,
and chunk task. Order is a reading order, **not permission to override a higher authority**.
Host and harness restrictions remain outside the folder. Within project policy, a newer
valid recorded direction supersedes older direction for the same scope and key. Prefer an
explicit `supersedes` edge to relying on a clock. A lead may adopt project-local methods
inside approved scope; only Nick may change his protocol, scope, acceptance, money, or
other reserved gates. A newer lead entry cannot cancel an owner gate. Two incomparable
concurrent directions, an unclear scope, or an unsupported claim of owner authorization
creates an owner-decision item; do not silently choose. Work on unaffected tasks continues.

A shared default applies only where the project has not recorded a valid override. A role
or task may narrow the allowed tools and owned files, but never widen them. Tool access is
the intersection of host enforcement, approved project envelope, and task restrictions.
Unknown or unrepresentable controls fail closed for that tool; they are not translated
into a promise in prose.

### Pinning without a resolver

The initial receipt names the code commit, context commit, selected item IDs, each file's
SHA-256, ordered layers, brief digest, policy revision, harness identity/version, and
approved permission-envelope reference. For a multi-file item, hash an explicit,
lexicographically sorted list of relative POSIX paths and exact file-byte hashes; no
implicit globs, timestamps, line-ending normalization, symlink traversal, or network reads.
A later format spec will define the exact canonical bytes before any resolver exists.

Start from committed context. Exclude the receipt itself and later output entries from
its input set so it cannot hash itself. If required context is dirty, commit the reviewed
context first or stop the affected task; do not record the previous commit as if it
contained the dirty bytes. A receipt may be created after those inputs are frozen and
committed at the end of the run.

Check selected input hashes on resume and before consequential operations. Unexpected
drift stops the affected run until reviewed and re-pinned, with old and new digests and
reason recorded. Intentional end-of-run write-back creates the *next* context revision;
it does not rewrite the run's starting receipt. A required mid-run direction change gets
an explicit receipt amendment before further dependent work. Purely additive findings
outside the selected inputs do not invalidate the original receipt.

This pins context, not model behavior. It cannot reproduce a model's answer, hidden
platform instructions, changing tool responses, or external systems. Record those limits;
never advertise exact execution replay from a context hash.

## 4. Agents maintain; Twin checks in

Every run ends by updating state and recording applicable follow-up questions, suggestions,
and insights. Explicitly ask: **what code did this run write that a future run would want?**
Save useful run code under the lifecycle below, or record why none qualifies. The agent
receiving direction records it once, with origin and scope, then
links it in the index. A second platform's agent reads the same files. Nick should not
need to copy it into each next brief.

At each chunk boundary the lead reconciles new entries, merges duplicates, checks cited
paths against the landed commit, and marks stale or superseded material. Active direction
never expires silently; a stale direction triggers review. Advisory findings whose
`depends_on` files changed become `needs-recheck`. `review_after` dates catch unchanged but
aging external research. Broken links and mismatched hashes are immediate staleness
signals. Archive redundant narrative and obsolete advice with replacement links; preserve
failed harnesses and decision history in git. Keep the active index bounded (target: one
short screen of mandatory reading plus routes), not an accumulating transcript.

Concurrent agents write distinct entry files in their worktrees. The lead serializes index
and state updates during landing; an index is a view, not a lock. An entry is not adopted
until its reviewed commit lands. Claims name an agent, branch, and deadline, and stale
claims are reclaimed only after checking the run's exit/liveness record. No queue entry
should be lost because two agents edited the same row.

### Saved work code: an asset, not exhaust

Nick's 2026-11-29 00:12 CT direction adds code written **to do the work**: scripts,
harnesses, one-off tests, profiling scripts **and their results**, generators, data
shapers, and checkers. Code that **is** the product stays in the product tree. The
survey's `work-scripts/` pattern groups scripts by language and requires reading its
`INDEX.md` before writing and updating it after adding; `agent_work/` indexes connect
probes, outcomes, and promoted scripts. DotAgent generalizes both into an optional,
provenance-bearing library with an explicit salvage, extension, and graduation lifecycle.
This changes the founding proposal's blanket placement of reusable scripts outside the
folder; it does not move any existing project's files.

**Location verdict: folder first, graduation when required.** Use
`.dotagent/work-scripts/<language>/<stable-id>/` with `ENTRY.md`, code, and small results.
A repo-level library alone would lose the proposed common entry point for agent assets;
putting all helpers permanently in the folder would violate removability as dependencies
grow. This split makes dependency, not usefulness or age, the boundary. Before a build,
ordinary test suite, CI, package, or product starts depending on an item, move its code,
required fixtures and results to `tools/`, `test/`, `scripts/`, or the project's chosen
home. Update every consumer and verify normal commands with the folder absent. Keep
the stable-ID entry as `graduated`, pointing to the new location and graduation commit;
do not leave a second executable copy or a reverse dependency. Optional author-invoked
checks can remain here; no hook, product gate, or automatic execution is implied.

**Plain itemization.** The root index routes to the dedicated work-scripts index; it does
not duplicate every row. The dedicated Markdown table lists ID, name/purpose, kind,
language, status, entry path, and results pointer. Read/search it by purpose, inputs and
outputs before creating a helper. Each `ENTRY.md` uses the common ID, author/seat and
distinct run, created/updated dates, origin, scope and sources header. Its `kind` is
script / harness / one-off test / profiler / checker / other (generators and data shapers
may use other with a description). Add name, one-line purpose, language, exact run
command and working directory, prerequisites, inputs, outputs, side effects, status,
producing run or commit, related item IDs, and results location (or explicitly none).
Record language deviations in one line. Keep extension history as dated lines naming
who changed what and the producing run/commit; git carries the full diff.

**Save-by-default salvage.** Useful means it ran successfully against real work, is
likely to recur (including a future verification of today's result), and costs less to
retain with a short entry than to reconstruct. Preserve qualifying helpers before
scratch cleanup. Start at `one-off` for a narrow successful probe; mark `keeper` when
intended for reuse and `extended` after a recorded substantive extension. Failed or
incomplete probes may be retained as evidence with explicit limitations, never described
as working keepers. Do not save boilerplate, secrets, private input dumps, or every
throwaway command merely to meet a quota.

**Extend before rewriting.** Inspect likely matches and their limits, then extend the
existing item and record who/when/what, validation and new results. A distinct contract
or incompatible experiment can justify a new related ID with a reason. At landing,
compare purposes, input/output contracts and code; hashes expose exact duplicates but
semantic overlap needs review. Merge useful differences into a canonical item, retain
credit and results links, and deprecate the duplicate with a replacement ID. Never
silently fork or rewrite old evidence to make it look like a new run's result.

**Results that can be interpreted later.** Keep reviewed, public-safe text results beside
the item when each file is at most 100 KiB and the item's retained results total at most
1 MiB. These are conservative v1 defaults, not a tooling requirement. For larger, binary,
sensitive, or repetitive raw outputs, commit only a summary plus a permitted locator,
SHA-256, byte size, generation command, code revision, input identity, date, and relevant
runtime/tool versions. A local ignored output directory or existing approved artifact
store can hold the raw bytes; v1 provisions no storage service. Mark unavailable or expired
outputs honestly; never invent a durable URL or expose a private machine path. Keep a
sanitized summary even when the raw output cannot be shared. A profile result needs
workload/measurement conditions and limitations; a number without these is not a baseline.
Never overwrite a prior result as if its evidence applied to changed code.

**Anti-rot.** Update last-used and last-verified dates and the tested revision on real use.
At the existing periodic check-in, surface unused items (default review after 90 days),
failed reruns, changed dependencies, missing results, and superseded contracts. Age is a
review prompt, not proof of failure. Reverify, extend, graduate, or mark `deprecated` with
reason/date and a replacement when one exists. Keep a discoverable tombstone and evidence
links; remove bulky code only through an explicit reviewed cleanup with its last commit
recorded. Never silently delete an item or erase failed results.

**Language direction.** [D003](.dotagent/direction/D003-saved-work-code.md) records Nick's
words: lean toward “bash for bashy stuff” (process wrangling, pipes, file shuffling, glue),
and the project's own language otherwise: Go harnesses for Go, TypeScript for TypeScript.
A justified deviation is fine; name it in the entry. This documentation-only repository's
seed is Bash orchestration using existing parsers, not a new DotAgent tool.

### Research side quests

When evidence cannot be gathered within the current chunk, record a research item and
continue independent work. Required fields beyond the common header: question, why it
matters, what it unblocks, evidence that would settle it, rough size/timebox, suggested
seat, dependencies, and waiting runs. Do not guess an answer. If the answer is necessary
for correctness, park only the dependent work and say what cannot safely proceed.

States: `open → claimed → answered → closed`, with `needs-more-evidence` and `escalated`
exits. The lead dispatches at chunk boundaries, on demand, or during a requested periodic
check-in, after checking pool availability and authority. Default research seat is
Haiku-class; Luna is the fallback only when Claude is usage-limited. The worker researches
one bounded question in a fresh worktree and writes a short answer with sources, dates,
methods, limits, and confidence. The lead checks the settling evidence and closes it, or
splits/escalates the research to a more capable seat. A research difficulty is not by
itself an owner decision. Only a real choice about taste, scope, money, protocol, or gates
goes to Nick, with options and a recommended default.

On closure, link the answer from the index and affected entries; update `waiting_runs`
and their next-step pointers. Already running agents re-read at the next checkpoint;
fresh ones see it at startup. If the result reveals a correctness or safety defect, pause
affected work immediately and notify its lead through the established coordination files.
A research answer still needs adoption before it becomes direction.

### Twin's check-in

Twin or another reviewer reads `.dotagent/STATE.md` and `.dotagent/INDEX.md`,
then git log/diff for `.dotagent/` (including its state file)
since the last checked commit. The digest reports: new direction and its scope; insights
added or invalidated; side quests answered and still waiting; owner decisions with IDs;
suggestions worth adopting; saved-code additions/extensions/graduations and unused, broken,
superseded items or unavailable results; stale entries; and the next check's base commit. Stable IDs,
kind/status fields, dates, provenance, and one index keep this inexpensive. Cross-project
check-in cursors stay with the reviewer, outside public repos when they identify private
projects. No scheduling service is required or enabled by this proposal. Nick directs
once; agents maintain; Twin audits.

## 5. Future extension: syncing (not in v1)

Nick's 2026-11-28 20:22 CT ruling supersedes Amendment 4's v1 scope:
“Have it propose approach without syncing but made extensibly to potentially support it.”
V1 has no central home, sync protocol, sync manifest requirement, or occasional central
state check. The following are approach sketches only, including his 20:23 CT request
for both shapes; neither is a scheduled baby-v1 chunk.

**A — Local/decentralized, git-native exchange.** A shared library repo that any project
can pull from, or direct exchange between project repos, could use ordinary remotes,
branches, and pull requests. Items identified by stable ID plus content hash would travel
as plain files with provenance into the generalized layer. Repos would converge eventually;
ordinary git review would resolve divergence and authorize local adoption. There is no
central server requirement: local repos/remotes support exchange, and accepted copies
work offline. Main cost: maintaining peer relationships and reviewing divergent copies.
Main risk: competing versions of an ID or stale advice being mistaken for current policy.
Choose this for a few collaborating repos, offline work, or independent ownership. It
uses the ID/provenance, layer separation, and plain-file seams; the reserved central-source
fields can remain unused.

**B — Globally centralized registry.** One central home with an index could let authors
create a generalized item once, then let repos sync only what they need, pin versions,
and check the index occasionally. An adoption gate would review publication and each
project's acceptance within existing authority. IDs/provenance and plain files would
carry attribution, the generalized layer would receive items, and the reserved source
reference fields would identify their central origin. Main cost: operating and curating
an authoritative index and its access/release process. Main risk: compromised or mistaken
central guidance spreading across projects; pinning alone does not establish trust.
Choose this when many repos need a common discovery point and accountable curation.
Selecting a home and designing its mechanics are future work, not v1 decisions.

The two can coexist: start with decentralized exchange, then add a central index as a
convenience mirror without making offline copies depend on it. A later design must state
whether that index merely advertises peer revisions or has authority to designate them;
adding a mirror must not silently change adoption authority. Either shape would need
deterministic copy, comparison, pin verification, and recovery mechanics before automated
use, while review retains judgment over conflicts, trust, and policy changes. No protocol
or sync schema is specified here.

## 6. Storage and relationships

| Storage | Fit and cost | Verdict |
|---|---|---|
| Git | Already carries state, prose, scripts, decisions, review, rollback, and offline copies; text diffs expose drift | V1 source of truth and local history |
| Object storage | Good for large immutable evidence, but adds an index, authentication, lifecycle, and publisher trust | Later optional blobs; never required for core context |
| OCI | Digest distribution and existing registry conventions suit large packaged artifacts; adds packaging machinery to small text | Defer until a real distribution need exists |
| Hybrid | Git metadata plus immutable blobs avoids large histories but introduces missing-object and retention problems | Later escape hatch, not baby v1 |

CSV and DuckDB fit optional analysis of receipts and check-in evidence; they are not the
source of truth for a small context folder. No database, daemon, registry, object-store
integration, or synchronization belongs in baby v1.

**Project-skeleton** creates code, documentation, CI, and testing structure at birth.
DotAgent carries the living working context afterward, including why that scaffold was
chosen and how project practice changed. A future skeleton may seed selected context
items, but neither existing projects nor builds depend on the skeleton or DotAgent.
V1 maintains generalized principles within each project; changes are ordinary local
edits reviewed in git. Cross-repository updates are future work (§5). No source repository is migrated during this founding run.

**Personal-config** maintains one human's agents, skills, editor integrations, and machine
setup. DotAgent generalizes only the publishable working principles and selected skills.
It does not synchronize credentials, install global configuration, or make a collaborator
adopt Nick's personal machine. A future exchange could include publishable principles from personal-config (§5).

**Global protocol files** retain higher-level governance. DotAgent records the applicable
revision and project-scoped exceptions so the next agent knows what was actually approved.
Shared copies are readable evidence, not authority to edit global rules. Inaccessible
private global policy is represented by an opaque policy reference and stated limits;
public context must not reproduce it wholesale.

**Lockstep** proposed dependency integrity for skills, plugins, and tool manifests, with
hash-bound approvals and drift detection. DotAgent is a different cut: a project context
and write-back protocol whose context receipts borrow Lockstep's pinning. It is not a registry
successor and does not claim live MCP enforcement. A future Lockstep verifier could
validate its dependency records. Mirage could test a later resolver's fault behavior;
Tether could carry receipt IDs through execution; Stratum could checkpoint workspaces;
Spool could hold large evidence; Tombstone could manage private run-log retention. None
is a prerequisite, and a context receipt is not a session event store.

**History and namesakes.** The November 14 investigation targeted an external DotAgent;
that run stopped and the question closed November 15. Nick's November 28 directive
supersedes it with his own new project. The older brief supplies the useful idea of
composable, hash-pinned context. Existing namesakes already distribute skills, render
native harness configuration, or compose overlays; this proposal does not claim invention
of config sync. The distinction being tested is a removable project folder with ongoing
agent write-back, research follow-ups, and recorded direction.
The survey uses saved clones as historical evidence, not claims about today's releases.

## 7. Trust, drift, and permissions

A context pack contains instructions. A malicious insight that is promoted to direction,
a changed skill script, or a tool description that widens its apparent purpose can persist
across many runs. Treat fetched content and research answers as untrusted data until an
authorized review adopts the exact bytes. Hash equality proves integrity relative to a
pin; it does not prove that the pinned content is safe or that its claimed author is real.

Git review and an approved immutable commit are the initial trust boundary. Signed
commits or signed item manifests can authenticate publisher identity against keys trusted
outside the pack; signing is useful later but does not replace review. Untrusted content
cannot replace the key list, adoption policy, or permission envelope used to judge itself.
A self-declared `approved_by: Nick` is not an approval without the trusted ruling record.

Secrets are references only, resolved by the host outside committed context; no values in
receipts, logs, examples, or vendored files. Tool/MCP endpoints, launch definitions, hooks,
and script references are inert inventory in baby v1. Adding them never installs or runs
them. Any later harness adapter must enforce the approved envelope and stop on live
definition drift; a prose allowlist alone is not a sandbox.

Reject path traversal, absolute paths, external symlinks, unexpected binary content, and
unreviewed executable changes in selected shared items. Pin all files in a skill directory,
not just its `SKILL.md`. Rollback restores an earlier reviewed context commit; it cannot
undo effects an
agent already performed under bad instructions. Preserve the affected run IDs for audit.

## 8. Baby-v1 plan for approval

The smallest useful build is **a documented folder protocol, locally authored seed context, and
a two-run manual handoff trial on a disposable pilot checkout**. The examples here
are design illustrations only. Do not build a resolver first. Proposed chunks below are
not authorized by publication of this proposal.

Testing comes first and stays proportional. Documents get link, format, and scenario
checks. Any later helper gets table-driven unit tests for path validation, hashing,
classification, and conflict errors; property tests only for real invariants such as
same selected bytes and order yielding the same digest.
Fuzz only parsers and unsafe path boundaries. Retain adversarial cases permanently outside
the folder. A distributed simulator is unnecessary for this local file convention.

| Chunk | Deliverable | Acceptance and evidence |
|---|---|---|
| 0 — Freeze the protocol | Exact entry fields, canonical digest recipe, authority matrix, small examples outside the optional folder | Two readers independently classify a direction/suggestion/insight; examples have valid links and real computed fixture hashes; ambiguous authority refuses adoption; malformed IDs and paths rejected by the documented checklist |
| 1 — Seed one disposable pilot | Seed `.dotagent/STATE.md` inside the folder and root agent-file pointers to it; public-safe local items for coding, proportional tests, brief/review, knowledge/skills, and script retention; separate generalized and project-local layers in one approved pilot | Every item has an ID and provenance; selected receipt inputs have computed digests; fresh clone reads offline; no globals installed; baseline and deletion trial both pass; a planted build dependency on the folder is caught by the trial |
| 2 — Two fresh runs and check-in | Agent A records direction, insight, suggestion, and research item; another harness's agent B resumes from files; reviewer produces a diff digest | B identifies scope, current decision, tests, and next step without a private brief relay; research answer cites settling evidence and reaches a waiting run; advisory text never becomes binding without adoption; stale findings visibly flagged; every run writes back or records none; A saves a useful script and its result, B finds it through the index and extends the same ID with dated attribution and fresh evidence |

The saved-code proof also exercises graduation: if the pilot makes that helper a normal
check dependency, move it out first, retain its provenance pointer, and repeat the deletion
trial. No extra pilot chunk or new owner decision is needed.

Each chunk has a fresh builder/worktree and independent review under the eventual approved
seat plan; one repair round, then arbitration outside the pair. State, evidence, script
index, and knowledge assessment land with each checkpoint. No long final integration
chunk: handoff and deletion checks start with the first pilot. Owner gates remain gates;
research needed to define a fixture goes to the queue, not into a guessed default.

### The deletion test, precisely

An external acceptance runner or a human uses two clean disposable copies of the same
pilot commit with the same dependencies and environment. Record the normal build, test,
CI-equivalent, and packaging commands **outside** `.dotagent/`. Run them on the baseline;
then remove the folder in the second copy and run the exact same commands. Require equal
success, meaningful test discovery/counts, and equivalent package contents (allow only
previously documented nondeterministic metadata). Also inspect build definitions and
runtime imports for context references. Plant one dependency on a folder file and prove
the deletion test fails, so a vacuous test cannot pass.

The product's own CI must not inspect or require `.dotagent/`, including a DotAgent
validation step. The deletion experiment is an authoring acceptance check outside product
CI; it tests that CI's normal commands still work after removal. Context validators test
protocol fixtures elsewhere, never make the optional live folder a dependency. For this
docs-only founding repo, no product build/test command exists yet: content/link checks and
JSON parsing can be checked now, but the real product deletion experiment remains a pilot
acceptance gate, not a claimed result of this run.

### Tooling verdict: convention for v1; a minimal local CLI later

**A dedicated DotAgent CLI is not necessary for v1. Convention alone, however, cannot
promise deterministic execution.** Use files and agent discipline for the small manual
pilot, backed by existing git, hashing, and test commands for mechanical facts. Name a
local validator and receipt assembler as the first later tooling step if repeated errors
or scale justify automation. Do not build it in baby v1 or defer this recommendation to
an owner decision or side quest. Freezing the file contract and observing two handoffs
first avoids encoding an untested convention into a tool.

| Operation | What needs determinism | V1 practice and boundary of judgment |
|---|---|---|
| Session-start resolution/assembly | Given an explicit selected input set, reading order, revisions, and byte encoding, assembly and hashes must be repeatable | Agents follow the index and record their selection; existing tools compute hashes. This is an auditable manual receipt, not a guaranteed automatic resolver. Relevance and ambiguous authority need judgment; an LLM must not guess missing inputs or claim reproducible assembly it did not check. A later CLI validates paths/pins and assembles the declared set. |
| Entry validation and ID/hash stamping | Required fields, duplicate IDs, path validity, and byte hashes have objective answers | A documented checklist and git review suffice at pilot scale; generate hashes with a hashing utility, never an LLM. IDs remain stable once assigned and duplicates must be checked at landing. The later validator makes these checks repeatable; provenance truth still needs evidence and review. |
| Side-quest lifecycle | Allowed transitions, claim ownership, required evidence fields, and references should be checked consistently | Explicit state edits and serialized lead review can remain convention-only in v1. A later CLI can reject invalid transitions; it cannot decide whether research actually settles a question. That requires informed agent/reviewer judgment. |
| Delete-the-folder acceptance | Identical commands and comparable outcomes across the two clean copies; the planted dependency must fail | Execute existing build/test/package tools under the external runner or human procedure above. Prose discipline or an LLM assertion is insufficient evidence. No dedicated DotAgent CLI is needed; judgment chooses meaningful commands and allowed metadata differences before execution. |
| Future exchange (§5 A and B), outside v1 | Both shapes need repeatable ID/hash comparison, copying, pinning, divergence detection, and recovery; B also needs reliable index/version handling | Git can supply mechanics for decentralized exchange; a dedicated sync CLI is optional if existing tooling suffices. Centralized automation will need a deterministic tool/service for index and selective-update mechanics, though it need not be a CLI. An LLM may propose a change or explain a conflict; letting it improvise hashes, overwrite choices, or adoption authority is a liability. |

The recommendation accepts manual effort and possible checklist mistakes in a bounded
pilot; it does not claim files enforce themselves. If reliable unattended resolution or
transitions become a requirement, the local CLI becomes necessary before claiming that
capability. It would render immutable inputs using a fixed byte format. A later harness
adapter is separate. If runtime components are built, metrics are config-gated component
state behind a small snapshot interface with swappable CSV/log adapters; disabled means
no new counters, background workers, or exporters. Audit receipts remain correctness
records, not optional telemetry. No telemetry service is needed for v1.

Success is measured by correct handoffs, preserved direction, answered questions reaching
waiting runs, and preserved local context. Track reading time and clarification requests as
observations, not invented productivity claims. Failure means an agent still needs Nick
to relay already-recorded direction, a suggestion becomes authority without adoption,
local context is lost, or deleting the folder changes a product check.

## 9. Owner decisions (two open; folder convention settled)

1. **Approve this folder-first baby-v1 scope?** Recommend the three manual-first chunks
   above. The tooling verdict and later CLI boundary are stated in §8.
2. **Folder convention — SETTLED, 2026-11-29 (O002 / D004).** Use `.dotagent/`
   inside each adopting repo, with `STATE.md` inside that folder and visible root
   agent-file pointers to it.
3. **Which pilot and rollout boundary?** Recommend a disposable project-skeleton-derived
   checkout first, then an explicitly approved completed project. Do not touch an active
   build to validate the idea.

Technical unknowns are filed as [research side quests](.dotagent/INDEX.md), each with a
Haiku-class default seat. Those questions do not require Nick to research implementation
facts or to choose a technical answer without evidence.
