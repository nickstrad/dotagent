# DotAgent v1 proposal

Prepared 2026-11-29 from Nick's directive and four amendments of 2026-11-28.
**Recommendation, pending approval:** make `.dotagent/` the living, agent-maintained
context folder of a project. Start with a file convention and a manual workflow that
works in any harness. Prove handoff, curation, and selective sync before building a CLI.

## 1. The boundary that defines v1

The repository must work **100% without `.dotagent/`**. Its build, tests, CI, packaged
artifacts, and shipped product must never read, import, execute, or require the folder.
Deleting it changes agent convenience, not product behavior or correctness. No network,
central server, account, or DotAgent binary is required to use the remaining repository.
This applies to DotAgent's own future tool repository too: its protocol specifications,
test fixtures, and implementation would live outside its own context folder.

Choose hidden `.dotagent/` over top-level `dotagent/`: it groups development context with
other repository metadata and avoids implying a product package. A visible link in root
`AGENTS.md` and `STATE.md` makes it discoverable. Root links into the folder are optional guidance: ordinary documentation checks must
tolerate their absence, not require the folder to satisfy a link gate. Hidden does not mean private. Everything
committed in a public repository, including this folder, is public.

The folder holds generalized working principles and their project-specific instances:
coding conventions, testing strategy, scaffold rationale, brief and review conventions,
state discipline, skill selection, knowledge capture, script indexes, direction, and
findings. It is the single entry point and write-back home for agent-only context, not a
second copy of the repository. Existing plans, published documentation, and executable
checks are linked by relative path. Any text required to use, maintain, or verify the
product remains available outside the folder.

A prototype that renders a huge prompt would miss the point. The first success is that a
fresh agent finds the current direction and relevant evidence, does a bounded task, and
leaves context that another platform's agent can use without Nick relaying the work.

## 2. Evidence and concrete context inventory

The [survey](docs/survey.md) records sources, file paths, limits, and Sol contributions.
These are observed patterns; the proposed organization in the right column is new.

| Context | Where it exists in the surveyed work | DotAgent treatment |
|---|---|---|
| Goal and approved scope | Root `STATE.md`, `PLAN.md`, `docs/project-source.md`; walfleet `OUTLINE.md` | Root documents remain authoritative; index points to relevant sections and approved revision |
| Current work and restart | `STATE.md`, chunk notes, orchestration run records | Root state stays short; per-run receipt and follow-ups go in the folder; operational logs remain outside public context |
| Coding and dependency standards | Skeleton `docs/conventions.md`, `AGENTS.md`, ADR template; project plan rules | Generalized principles vendored by item; project exceptions explicit and attributed |
| Test approach | Object-store `PLAN.md` §2; gateway plan, gate canaries; skeleton testing toolkit | Principle plus project test-map pointers; executable tests and their fixtures remain outside |
| Decisions and supersession | Mansio `docs/adr/`; object-store plan rulings; gateway state and influence resolutions | Binding direction has scope, authority, effective date, and supersedes links; ADRs stay where readers expect |
| Knowledge | Mansio `docs/knowledge/`; object-store project docs indexed by vendored `kb`; gateway knowledge notes | Agent-only findings can migrate; public explanations stay; host knowledge remains external |
| Skills and scaffolds | Personal-config `skills/`, `agents/`; skeleton `templates/` | Selected copies with provenance, licenses, hashes, and usage boundaries; no implicit installation |
| Tool and MCP definitions | Harness configuration and role descriptions; no common project receipt observed | Descriptive inventory and permission-envelope reference, never secrets or an enforcement claim |
| Brief and review evidence | Mansio item briefs; object-store `agent_work/`; gateway chunk notes and gates | Standard brief fields, exact reviewed commit, retained evidence pointers; no copied log dumps |
| Useful scripts and attacks | Mansio `work-scripts/`; other projects `agent_work/INDEX.md`, adversarial directories | Index and lessons in context; permanent scripts remain independently runnable outside |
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
any manifest; manifests add reproducibility and sync bookkeeping for teams that need it.

Proposed paths, all relative to a repository root:

| Path | Contents and ownership |
|---|---|
| `STATE.md` | Goal, status, landed SHAs, active work, next steps, owner gates, restart instructions; lead maintains |
| `AGENTS.md` and `CLAUDE.md` symlink | Minimal repository contract and optional folder entry point; works when folder absent |
| `.dotagent/INDEX.md` | Read first after state; active direction, task routes, new findings, queues, stale entries |
| `.dotagent/context.json` | Optional selected items, ordered layers, and external-root pointers |
| `.dotagent/sync.json` | Sources, immutable pins, upstream and local hashes, divergence, last sync/check |
| `.dotagent/shared/<item>/` | Vendored, reviewed generalized principles or skills; no global symlinks |
| `.dotagent/direction/<id>.md` | Recorded owner direction or lead adoption, binding within stated authority |
| `.dotagent/insights/<id>.md` | Evidence-backed findings, with confidence and last verification |
| `.dotagent/suggestions/<id>.md` | Advisory improvements with costs, expected benefit, and adoption status |
| `.dotagent/side-quests/<id>.md` | Research questions, claims, evidence criteria, sourced answers |
| `.dotagent/owner-decisions/<id>.md` | Scope, taste, money, protocol, or acceptance choices for the owner |
| `.dotagent/runs/<run-id>.md` | Task, context pins, permission reference, result, follow-ups, receipt amendments |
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

### Reading and composition

At session start, read root state and the repository contract, then the index and all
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
and insights. The agent receiving direction records it once, with origin and scope, then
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

Twin or another reviewer reads `INDEX.md`, then git log/diff for `.dotagent/` and `STATE.md`
since the last checked commit. The digest reports: new direction and its scope; insights
added or invalidated; side quests answered and still waiting; owner decisions with IDs;
suggestions worth adopting; stale entries; and the next check's base commit. Stable IDs,
kind/status fields, dates, provenance, and one index keep this inexpensive. Cross-project
check-in cursors stay with the reviewer, outside public repos when they identify private
projects. No scheduling service is required or enabled by this proposal. Nick directs
once; agents maintain; Twin audits.

## 5. Shared library and sync

**Central-home verdict: `nickstrad/dotagent`, under a future `library/` directory.** This
is the public canonical library of generalized, publishable principles, patterns, skills,
and adversarial templates. It keeps protocol documentation and its reusable examples
reviewable together. Personal-config remains the human's private workstation and harness
setup; making it the public library would mix reusable policy with personal installation
state. A separate library repo adds another release boundary before there are consumers.
Split it later only if ownership or release cadence actually diverges.

The founding commit supplies designs, not a released library. Private directions are
never uploaded to the public central home. A private organization may use a separate
private source under the same protocol; that is an explicit source with its own trust
root, not an automatic mirror of personal-config.

### Sync down

An agent instruction is enough for baby v1:

> Propose syncing testing-basics and run-handoff from the approved central commit.
> Show the source, digests, local divergence, and policy changes. Apply only reviewed
> items inside the project's existing authority, then record the new pins.

There is no working `dotagent sync` command yet. The manual protocol is:

1. Select item IDs and an immutable source commit. Review source trust, license, scope,
   and dependency closure. No automatic transitive downloads.
2. Compare old upstream bytes, current vendored bytes, and proposed upstream bytes.
   Stage the proposal outside active inputs; do not execute skill scripts or hooks.
3. If local bytes differ from their recorded accepted bytes, mark divergence. A three-way
   comparison preserves project edits; conflicts remain pending. Even a clean update is
   a reviewed diff, never a silent overwrite. Upstream deletion or rename is a proposal,
   not permission to remove local context.
4. Review authority changes separately. A lead may adopt routine project-local changes;
   Nick handles reserved gates and widening tool access. An approval names the exact new
   item digest and scope. No source document can approve itself.
5. Commit selected copies, provenance, updated manifest, and direction/adoption records
   together. The prior commit is the rollback point. Interrupted staging leaves the old
   active set intact; nothing changes halfway through a run without a receipt amendment.

The sync manifest records central URL, item ID and source path, full source commit,
upstream content hash, accepted local hash, base version, divergence status/reason, last
successful sync, last optional index check, adoption record, and upstream origin lineage.
The [illustration](docs/examples/sync.json) distinguishes placeholder digests from real
pins. No remote symlinks or submodules are required: the vendored copy is ordinary git
content. Offline reads use those accepted copies indefinitely.

### Check occasionally; propose upward

At session start or between chunks a project may check a small central catalog revision
or git ref, caching the last observed revision and date. Only selected changed items need
further inspection. A newer revision produces an update notice, not an automatic adoption.
A timeout or skipped check costs freshness, never correctness or permission. Revocation
information cannot be guaranteed current offline; restrict high-risk use accordingly
through the host policy rather than claiming that a cached hash proves safety.

When a local insight generalizes, the agent opens an upward suggestion with a sanitized
problem, reusable text or template, evidence, license, and originating project/item/commit
where publishable. Private provenance remains in a private review record; the public item
says that a private source was reviewed, without exposing its location or content. A lead
can adopt a library improvement within delegated authority; protocol, scope, money,
acceptance, and access changes need Nick. Adoption creates a new central revision with
provenance and review identity. Other projects discover it on their next optional check,
review it, and sync selectively. Nothing pushes policy into every project at once.

## 6. Storage and relationships

| Storage | Fit and cost | Verdict |
|---|---|---|
| Git | Already carries state, prose, scripts, decisions, review, rollback, and offline copies; text diffs expose drift | V1 source of truth and distribution |
| Object storage | Good for large immutable evidence, but adds an index, authentication, lifecycle, and publisher trust | Later optional blobs; never required for core context |
| OCI | Digest distribution and existing registry conventions suit large packaged artifacts; adds packaging machinery to small text | Defer until a real distribution need exists |
| Hybrid | Git metadata plus immutable blobs avoids large histories but introduces missing-object and retention problems | Later escape hatch, not baby v1 |

CSV and DuckDB fit optional analysis of receipts and check-in evidence; they are not the
source of truth for a small context folder. No database, daemon, registry, object-store
integration, or continuous synchronization belongs in baby v1.

**Project-skeleton** creates code, documentation, CI, and testing structure at birth.
DotAgent carries the living working context afterward, including why that scaffold was
chosen and how project practice changed. A future skeleton may seed selected context
items, but neither existing projects nor builds depend on the skeleton or DotAgent.
Shared improvements reach existing folders through explicit vendored sync, not repeated
scaffolding. No source repository is migrated during this founding run.

**Personal-config** maintains one human's agents, skills, editor integrations, and machine
setup. DotAgent generalizes only the publishable working principles and selected skills.
It does not synchronize credentials, install global configuration, or make a collaborator
adopt Nick's personal machine. Personal-config may consume the shared library later.

**Global protocol files** retain higher-level governance. DotAgent records the applicable
revision and project-scoped exceptions so the next agent knows what was actually approved.
Shared copies are readable evidence, not authority to edit global rules. Inaccessible
private global policy is represented by an opaque policy reference and stated limits;
public context must not reproduce it wholesale.

**Lockstep** proposed dependency integrity for skills, plugins, and tool manifests, with
hash-bound approvals and drift detection. DotAgent is a different cut: a project context
and write-back protocol whose sync layer borrows Lockstep's pinning. It is not a registry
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
agent write-back, research follow-ups, recorded direction, and reviewable selective sync.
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
not just its `SKILL.md`. A future sync tool must defend against partial writes and
concurrent changes, preview removals, and refuse a changed source between review and
apply. Rollback restores an earlier reviewed context commit; it cannot undo effects an
agent already performed under bad instructions. Preserve the affected run IDs for audit.

## 8. Baby-v1 plan for approval

The smallest useful build is **a documented folder protocol, a curated seed library, and
a two-run manual handoff/sync trial on a disposable pilot checkout**. The examples here
are design illustrations only. Do not build a resolver first. Proposed chunks below are
not authorized by publication of this proposal.

Testing comes first and stays proportional. Documents get link, format, and scenario
checks. Any later helper gets table-driven unit tests for path validation, hashing,
classification, and conflict errors; property tests only for real invariants such as
same selected bytes and order yielding the same digest, or sync preserving local edits.
Fuzz only parsers and unsafe path boundaries. Retain adversarial cases permanently outside
the folder. A distributed simulator is unnecessary for a manual protocol; deterministic
fault injection for interrupted sync becomes relevant only if a sync helper is approved.

| Chunk | Deliverable | Acceptance and evidence |
|---|---|---|
| 0 — Freeze the protocol | Exact entry fields, canonical digest recipe, authority matrix, manual sync recipe, small examples outside the optional folder | Two readers independently classify a direction/suggestion/insight; examples have valid links and real computed fixture hashes; ambiguous authority refuses adoption; malformed IDs and paths rejected by the documented checklist |
| 1 — Seed one disposable pilot | Public-safe library items for coding, proportional tests, state/brief/review, knowledge/skills, and script retention; selected copies in one approved pilot | Every copy has source and local digests; fresh clone reads offline; no globals installed; baseline and deletion trial both pass; a planted build dependency on the folder is caught by the trial |
| 2 — Two fresh runs and check-in | Agent A records direction, insight, suggestion, and research item; another harness's agent B resumes from files; reviewer produces a diff digest | B identifies scope, current decision, tests, and next step without a private brief relay; research answer cites settling evidence and reaches a waiting run; advisory text never becomes binding without adoption; stale findings visibly flagged; every run writes back or records none |
| 3 — Selective sync and recovery | Change one shared item; create local divergence; propose one sanitized insight upward; sync adopted result into a second disposable folder | Unselected items unchanged; local edit preserved; upstream deletion proposed; interrupted update leaves old pins active; permission-widening update blocked pending owner ruling; offline check skipped successfully; rollback restores old selected bytes; deletion trial repeated |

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

### What comes after baby v1

Only if the manual trial shows repeated mechanical errors: a local read-only validator
and receipt renderer, then a diff-first sync helper, and finally a harness adapter if
needed. A renderer would use immutable inputs and a deterministic byte format. Metrics,
if those runtime components are built, are config-gated component state behind a small
snapshot interface with swappable CSV/log adapters; disabled means no new counters,
background workers, or exporters. Audit receipts remain required correctness records,
not optional telemetry. No telemetry service is needed for v1.

Success is measured by correct handoffs, preserved direction, answered questions reaching
waiting runs, and conflict-safe sync. Track reading time and clarification requests as
observations, not invented productivity claims. Failure means an agent still needs Nick
to relay already-recorded direction, a suggestion becomes authority without adoption, a
sync loses local context, or deleting the folder changes a product check.

## 9. Owner decisions (four)

1. **Approve this folder-first baby-v1 scope?** Recommend the four manual-first chunks
   above; defer the CLI until the trial demonstrates a specific need.
2. **Accept `.dotagent/` as the published convention?** Recommend hidden folder plus
   visible root pointers, with `STATE.md` staying at root.
3. **Accept the central home and adoption authority?** Recommend public `dotagent/library/`,
   selective reviewed vendoring, leads adopting routine project-local improvements, and
   Nick retaining all protocol, scope, acceptance, money, and access gates.
4. **Which pilot and rollout boundary?** Recommend a disposable project-skeleton-derived
   checkout first, then an explicitly approved completed project. Do not touch an active
   build to validate the idea.

Technical unknowns are filed as [research side quests](.dotagent/INDEX.md), each with a
Haiku-class default seat. Those questions do not require Nick to research implementation
facts or to choose a technical answer without evidence.
