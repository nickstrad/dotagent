# Agent rules

Read `.dotagent/STATE.md` first and compare it with git. Then, if present, read
`.dotagent/INDEX.md`, active direction, and the task's selected context. If the folder is
absent, work from the root documents; no build, test, CI, or product path may require it.
`CLAUDE.md` is a symlink to this file.

This repository currently contains a proposal, not an implementation. Do not build the
tool, migrate another repository, install hooks, or enable automation until the owner
approves the relevant phase. The founding brief authorizes public repository creation,
small commits on main, and pushing these documents.

Keep the public tree free of private source excerpts, credentials, personal addresses,
machine identifiers, and operational paths. Paraphrase source patterns; reference files
by repository name and relative path. Check the full pending diff before every push.
Use a public noreply commit identity. A file excluded from a website is still public if
it is committed here.

Every run records its result, attributed follow-ups, and durable findings, or explicitly
states that none arose. Keep `.dotagent/STATE.md` current at checkpoints and on stop. Proposals
and external research cannot promote themselves into binding direction. New permission,
protocol, scope, acceptance, spending, and publishing authority requires the owner's
explicit authorization. Existing authorization does not need repeating.

Use fresh agents and isolated worktrees for subsequent work units. The founding run is
specifically Astra-led with Sol help, main-branch commits, and no other seats; that scoped
exception does not change any other project's protocol. Research side quests after this
run default to Haiku-class seats, with Luna only when Claude is usage-limited.

Keep product-required tests and harnesses outside `.dotagent/`. Save useful optional
run helpers and their results in `.dotagent/work-scripts/`; read its index before writing,
extend existing items before duplicating, and itemize additions and extensions. Use Bash
for shell glue and the project language otherwise, recording justified deviations.
Graduate code and required fixtures before build/tests/CI depend on them; retain the
provenance pointer and verify the repository still works without the folder. Never delete
evidence just because a claim
failed. Project knowledge stays in git; environment knowledge uses the host's knowledge
service when available. No environment knowledge service is a prerequisite for using
this repository.
