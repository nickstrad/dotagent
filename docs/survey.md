# Evidence survey

Survey date: 2026-11-29. Purpose: explain the working-context patterns behind the new
proposal, not evaluate the products themselves. Sources were read without changing them
or running their builds. Paths below are relative to the named repository. Private
sources are paraphrased; no private source document or operational configuration is
republished. A source path documents the evidence even when public readers cannot open it.

## Provenance and limits

Two earlier fresh Sol (`gpt-6.1-sol`) headless survey runs, **projects** and **templates**,
were stopped before writing final reports. Their completed tool-output records survived.
This run reused that reading evidence rather than dispatching the surveys again. It does
not represent either run as a completed report or independent approval of this proposal.
Astra selected the evidence, checked source files, and wrote all final documents.
A third fresh Sol run independently reviewed the founding documents at `f0cb056`,
returning NITS with no blocking findings; the state-checkpoint nit was closed. That run
read the proposal, survey, examples, rules, and context entries, not the source repos
again. It independently checked links, JSON, symlink, and whitespace.

- **Sol projects** read mansio state, AGENTS/CLAUDE, SKIM, item briefs, coordination and
  event format, knowledge rules/index, observability/testing and architecture notes;
  object-store state/plan, vendored knowledge-tool context, knowledge notes, chunk briefs,
  gate evidence, observability handoff and book material; gateway state/plan/influences,
  orchestration templates, script index and C4 maintenance notes.
- **Sol templates** read the full supplied setup-guide snapshot; skeleton state, rules,
  survey, build-flow and instantiation documents, templates and instantiation script;
  personal-config agent/skill/Rex/VM conventions and book-workflow templates; walfleet
  orchestration, acceptance, repair and review records. It checked the separate
  sqlite-internals-work location, which contained no files.
- **Astra** read the directive and amendments, the supplied guide snapshot, previous
  proposal sections and stopped brief, global protocol, source snippets and documents
  cited below, and saved namesake READMEs. The synthesis distinguishes adopted design
  choices from source observations. No new competitive-market claims are made.

Local source HEADs observed during this run (working files can differ; these are snapshot
identifiers, not claims that every file was clean or the latest remote revision):

| Source | Observed HEAD |
|---|---|
| mansio | `a31efc820ece0a683f5cfcecd4c412a97deb2921` |
| object-store | `346abc369bac64f539bd73e648ffd8aa3c36728a` |
| mini-gateway | `53321a326a423288694e70298831e0956f59f8d4` |
| project-skeleton | `7065c504bf495a79a49331b3f0f8090210de1444` |
| personal-config | `d789042f13d3362c9f1efdbe120890af45b3dc95` |
| walfleet | `6394e1e0c34b2fa4741d7f7b4caa1ded6b84e9bf` |

The gateway was in flight. Nothing in this survey changes or attempts to reconcile its
live state. The knowledge CLI failed before producing a search ID because its location
configuration was unavailable. No search feedback could be recorded and its underlying
corpus was not inspected. Repository knowledge files were read as project evidence.
Personal-config had no root `STATE.md`; object-store and mini-gateway had no root
`AGENTS.md` at the inspected locations. Absence is a finding, not permission to invent
rules for them.

## Mansio: the closest existing write-back model

`AGENTS.md` describes fresh work units, coordination through files, a Haiku research
board, durable knowledge, and reusable scripts. Its side-quest convention gives each
worker a unique findings path and leaves board updates to the lead. That already solves
part of the concurrent-write problem: workers need not fight over one shared Markdown
queue. DotAgent generalizes this pattern into typed entries and coordinator-owned indexes.

`docs/knowledge/AGENTS.md` and `docs/knowledge/index.md` distinguish broad facts from topic
write-ups. Entries identify the question, date, inspected commit, file-level evidence,
and whether a claim was actually checked. Corrections supersede old findings. A session
that explains a code path records that explanation before ending. This is a stronger
model for agent memory than saving unstructured chat summaries.

`agent-work/COORDINATION.md`, `agent-work/event-log.md`, and
`agent-work/events/README.md` separate coordination, immutable attributed events, and
status. Events include actor, branch, timestamp, type, and summary; an event is not a lock
or approval. `agent-work/items/ffi-05-deadline/brief.md` and
`agent-work/items/ffi-04b-defaults/brief.md` show bounded task context and evidence-focused
acceptance. DotAgent receipts borrow attribution and exact revision references, not a
new orchestration engine.

`work-scripts/INDEX.md` and the knowledge rules make scripts reusable rather than
rediscovered. `SKIM.md` supplies a guided code tour with source pointers. `docs/adr/` keeps
architectural choices; `docs/architecture/` and the architecture maintenance rules connect
diagrams to landed changes. These are distinct retrieval surfaces, not interchangeable
memory files. Public code tours, diagrams, ADRs, and product-required scripts remain outside an
optional agent folder. The saved-code amendment now places optional run helpers inside
the folder until graduation; that is a new design choice, not a surveyed migration.

`docs/observability.md` and `docs/adr/0004-eventlog-duckdb-in-reader-only.md` separate
observation and analysis concerns. `docs/testing.md` supplies project-specific checks.
The reusable lesson is to preserve the reasoning and pointers, not copy one project's
telemetry implementation or tests into every new context pack.

There is real configuration diversity: mansio's `AGENTS.md` describes AGENTS and CLAUDE as
intentionally different files with limited overlapping rules. The skeleton instead uses
a symlink. DotAgent's new repo chooses the latter, without claiming all surveyed projects
already use it. Mansio state also records differences between local and landed revisions;
therefore a context receipt needs actual git identifiers, not just a state-file assertion.

## Object-store: tests, claims, knowledge, and evidence travel together

`STATE.md` links the source specification and approved `PLAN.md`, records scoped rulings,
renames, chunks, and review exceptions. `PLAN.md` §2 starts with testing architecture:
seeded simulation, replay, properties tied to specific laws, fuzzing, and unit tests.
Its later ruling sections demonstrate that the original specification alone is not the
whole task context. A new agent needs the approved change to a claim as well as its test.

`agent_work/01-gossip/objstore-p2-01-gossip-build.md` and the adjacent builder rules divide
scope, test expectations, and seat responsibilities. `agent_work/01-gossip/gates/result.json`
illustrates machine-readable gate evidence. `agent_work/10-observability/STAGE-C-HANDOFF.md`
is an explicit handoff between phases. These are strong inputs to a compact receipt;
copying the entire operational history into every prompt would obscure the current task.

`docs/knowledge/README.md` asks for measured findings, important seeds, narrowed claims,
and pitfalls. It describes indexing those Markdown files with the vendored `kb/` tool
through `.kb/` and `agent_work/kb-sync.sh`. `kb/STATE.md`, `kb/AGENTS.md`, and
`kb/.agent/knowledge/context-budget-frame.md` also demonstrate that a vendored tool can
bring its own nested agent context. Project knowledge and the knowledge tool's own
context must not be mistaken for the same layer.

`book/front/preface.md`, `book/chapters/01-deterministic-simulation.md`, and
`docs/c4/README.md` keep reader explanations and architecture separate from run records.
`docs/knowledge/observability-core.md`, `observability-runtime.md`, and
`observability-adapters.md` document component-owned state, collection, and adapters;
new observability state/resources can be disabled. The proposal borrows the small
interface and config-gating principle if tooling is later built.

Manual pain, inferred from these files: the next brief must assemble the source claim,
its later narrowing, the relevant seed, current seat ruling, and the correct gate commit.
A pointer index and explicit supersession reduce that assembly work. Product-critical
checks in `agent_work/` cannot simply migrate into a removable folder: their execution
paths must remain available to the ordinary repository.

## Mini-gateway: scoped rulings and testing the gates themselves

`STATE.md`, `PLAN.md`, and `INFLUENCES.md` distinguish original ideas, project steering,
source evidence, and the chosen plan. State includes superseded direction and subsequent
rulings. This is a concrete reason to give recorded direction scope, authority, and
supersession links. A recent sentence in a research note is not automatically the rule.

`INFLUENCES.md` identifies borrowed principles and where they do not fit. It explicitly
examines the limits of importing another project's simulator. Any future DotAgent exchange should move
working principles selectively; it should not assume a successful implementation or
harness is portable without project-specific validation.

`agent_work/INDEX.md` records probes, research, ownership, commands, outcomes, and promoted
scripts. `scripts/gate.sh` and `scripts/gate-canaries.sh` are indexed with the failures
their planted violations should expose. Notes under `agent_work/chunks/` and
`chunks/` connect work to gate evidence. Preserve this adversarial history outside the
optional context folder; point to it from findings and briefs.

`docs/knowledge/c4-as-built.md` and `docs/c4/gen.py` explain how planned, partial, and
built architecture are represented and checked. This is a useful staleness discipline:
a planned description cannot silently become an as-built claim. The same distinction
belongs in DotAgent insights and receipts.

The skeleton's survey and gateway plan describe lightweight component snapshots and
config-gated detailed telemetry. That differs from object-store's disabled-new-state
model; do not flatten both into an unsupported claim that every existing metric costs
nothing when disabled. Likewise, sampled headless launchers use bypassed approval modes:
file ownership rules in their briefs are procedural controls, not proof of a sandbox.
DotAgent must distinguish a permission reference from actual enforcement.

## Template layer: birth-time structure and ongoing conventions

Project-skeleton `docs/survey.md` records the source patterns it generalized: layering,
Makefile/scripts, testing, observation interfaces, CSV/DuckDB reports, book/C4 structure,
state, and knowledge. Its `STATE.md` records delivered scaffold and documentation work;
`AGENTS.md` is the common contract with `CLAUDE.md` as a symlink.

`docs/build-flow.md` specifies tests-first briefs, bounded work units, review and repair,
late evidence-grounded prose, checkpoint maintenance, script retention, and incremental
end-to-end validation. `templates/brief.md`, `templates/STATE.md`, `templates/adr.md`, and
test templates make those practices reusable. `docs/conventions.md` and `docs/testing.md`
separate the general approach from each project's actual laws. Generalized dependency
policy favors proven infrastructure behind project-owned interfaces and a recorded ADR;
it does not mean every project must forbid dependencies.

`docs/instantiating.md` and `scripts/instantiate.sh` describe an export/instantiate process
that rewrites identifiers, resets state, removes template-only provenance, and preserves
the instruction-file symlink. The optional remote-creation route is private. This founding
run explicitly requires public visibility and therefore does not use that route.
Instantiation is a birth-time copy. It supplies no general answer for how a year-old
project adopts one revised testing principle while preserving local edits: that is the
future extension's concern, outside v1.

The testing toolkit in the skeleton includes deterministic replay, seed plumbing,
shrinking, property examples, oracle self-tests, and fuzz templates. The shared context
should explain when each technique earns its cost, with pointers to the project's actual
tests. A template is not evidence that a new project's invariants have been proved.

## Supplied setup guide and global protocol

The full text snapshot of **Setting Up the Multi-Agent Build Flow From Scratch**, supplied
as a November 28 export, was used rather than a live Drive fetch. Sections 3–5 cover
scaffold, state, seats, and planning; §6 covers testing, observability, and structured
reports; §§7–8 cover chunk flow, skills, knowledge, and permanent scripts; §§9–12 cover
publication, monitoring, owner gates, and the setup checklist. It is a source of patterns,
not a document republished here.

Its important reusable ideas are tests tied to claims, deterministic failure replay,
unit tests by default, property tests for genuine invariants, fuzzing at arbitrary-input
boundaries, incremental real-system checks, canaries against vacuous gates, permanent
adversarial scripts, explicit handoffs, and saved state at every checkpoint. Successful
agent scripts graduate to normal shipped tooling. The growing folder records rationale
and lessons while those executable artifacts retain a normal repository home.

The guide includes historical seat assignments and a two-store knowledge habit. The
current global protocol separates project knowledge in git from environment knowledge
in the host store, defines fresh agents/worktrees, and has newer review/arbitration rules.
The template build-flow also combines generalized roles with some concrete historical
seat language. These differences are evidence for explicit scoped governance, not
instructions to combine incompatible seat assignments. This founding brief names Astra
and Sol only; no other reviewer seat is introduced.

The global `STATE.md` contract is particularly useful: short current state, goal/spec,
landed commits, active work, ordered next steps, named decisions, and concrete restart
information; git wins on disagreement. DotAgent keeps that state contract inside
`.dotagent/STATE.md`, with root agent files pointing to it under Nick’s D004 ruling.
It does not copy global protocol text into the public library or treat publication of a
proposal as approval to change the protocol.

## Personal-config and walfleet

Personal-config's `agents/visual-drawer.md` shows a reusable role definition with tool
scope; `skills/topic-book/SKILL.md` and its `templates/` carry a specialized workflow.
`skills/topic-book/templates/repo/agent_work/RUNS.md` isolates machine notes and restart
information from reader material. `build-and-operate.md` and the orchestration templates
show how reusable methods coexist with per-project instances.

`claude/statusline.md` documents local harness customization. `rex/docs/06-agents.md`
describes skill and hook installation, preview, status, and harness-specific approval;
`rex/docs/03-scripting.md` and `vm/tool_tips.md` are local operating guidance. That mixture
would argue against making personal-config itself a future public shared library. Reusable policy
can be curated out; machine installation state and private configuration stay there.
No credentials were needed for this survey.

Walfleet's `STATE.md` identifies it as the SQLite Internals course repository.
`agent_work/orch/mkbrief.sh` renders briefs from templates outside the source tree;
`agent_work/orch/accept.sh` combines evidence reproduction, cross-platform checks, prose
provenance, and adversarial results. `agent_work/INDEX.md`, `agent_work/ch01/REVIEW-1.md`,
and `REPAIR-REPORT.md` preserve the work and review trail. This adds a useful warning:
a committed runner that depends on an uncommitted external template is not a portable
handoff. DotAgent should vendor selected reusable context rather than merely record a
machine-local path. The separately named sqlite-internals-work directory was empty, so
no independent claims are made about its contents.

## Earlier proposals and namesakes

Agentic-platforms-ideas `OPTIONS.md` separates durable execution (Tether), harness
simulation (Mirage), memory, and coordination. `PASS2.md` revises the ranking based on
research and makes the model-versus-harness testing distinction more precise. These
remain historical proposals; this survey does not revalidate their market evidence.

`PASS3.md` §2 proposes Lockstep's hash-pinned dependency set, approvals bound to content,
and stopping on live definition drift. §§3, 9, and 13 separate session retention
(Tombstone), workspace snapshots (Stratum), and large tool results (Spool). The proposed
context receipt uses that separation: it pins inputs without becoming a run engine,
blob service, or complete session store.

`OBJECT-STORAGE.md` explores immutable data with publication through a manifest pointer,
plus the costs and additional state needed around blobs. The relevant design lesson is
reviewed immutable content with a controlled change of the active reference. The current
context workload is small git-native text, so the proposal does not import an object
store just because one is available. `STATE.md` records no completed pass-4 document.
The stopped November 14 brief supplied the per-session, composed, content-addressed pack
idea. The stop/November 15 closure and November 28 restart as Nick's own project are
history supplied by the current directive, not a completed earlier DotAgent design.

Saved research clones were skimmed, without installing or applying anything. The following
are observations of their local READMEs, not current-release guarantees:

| Saved source | Observed README emphasis | Relevance |
|---|---|---|
| `harryy2510/dotagent` | Shared instruction fragment and skill library applied through AgentSync, user or project scope | Existing config distribution; not evidence of a per-run context receipt |
| `spxrogers/agentsync` | Canonical configuration rendered through harness adapters, preview, drift/merge and rollback | Native config projection already has substantial scope; defer it here |
| `yourconscience/dotagents` clone | README identifies itself as tackroom; outside skills pinned and audited, multi-harness sync | Existing pinning and governance work; do not assume the clone's old name describes its contents |
| `jose-pr/dotagents` | Neutral base and opt-in overlays, load-on-demand routing, additive customization | Composable context is not new; reusable opinions can be separate from mechanism |
| `FradSer/dotagent-cli` | Claude configuration synchronized with a GitHub repo, project options and dry-run | Bidirectional config sync differs from maintaining project evidence and direction |

No implementation-level claim that these tools lack a feature is made from a README
skim. Compatibility details are a bounded side quest before any adapter work. The new
project is independent of these namesakes; naming and packaging must avoid implying
continuity or affiliation.

## Synthesis

The recent projects already contain most useful ingredients. The proposal standardizes
their entry point, attribution, authority, handoff receipt, research queue, and update
loop. It deliberately preserves normal repository checks and reader documentation outside
the folder. The unproven part is whether this convention reduces relay work across real
harnesses; the baby-v1 pilot is designed to test that, without a service or resolver.
