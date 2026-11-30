# DotAgent

A growing folder of project context that coding agents maintain together.

Fresh agents start without the decisions that shaped yesterday's work.<br>
Plans, conventions, findings, and useful scripts are scattered across files and conversations.<br>
People end up repeating direction and rebuilding each agent's reading list.<br>
DotAgent gives that context and agent state a home in `.dotagent/`, versioned with the project.<br>
The repository must build, test, and run exactly as well after that folder is deleted.

**Status: proposal awaiting Nick's decisions. No tool has been built.**

Read the [v1 proposal](PROPOSAL.md), its [source survey](docs/survey.md), and the
[current state](.dotagent/STATE.md). The [example manifest](docs/examples/context.json) illustrates a
possible format; it is not an executable configuration or a released schema.

V1 proposes plain Markdown, a small index, recorded direction, attributed insights and
suggestions, an indexed library of useful run-produced code and results, a research queue,
and a session receipt naming the context read. Shared
principles and project-local context occupy separate layers, maintained locally in v1.
Syncing is out of scope. Stable IDs, provenance, optional reserved source references,
and plain files keep future exchange possible; the proposal sketches decentralized and
centralized approaches. V1 uses existing tools for hashes and acceptance checks; a
dedicated local validator/receipt CLI is a named later step. No registry, harness
installer, or automatic permission changes belong in baby v1.

Run helpers start inside the optional folder. Later runs find and extend them; anything
needed by builds, tests, or CI graduates into the repository proper with a provenance
pointer left behind. Bash is the default for shell glue; other helpers use the project
language unless a deviation is justified.

The [.dotagent index](.dotagent/INDEX.md) applies the proposed writing convention to this
proposal's own follow-ups. Its format remains provisional until approved.

MIT licensed. This is Nick's new project, independent of other projects named DotAgent.
