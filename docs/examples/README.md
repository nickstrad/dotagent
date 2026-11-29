# Design illustrations

[context.json](context.json) illustrates selected layers and a receipt.
[sync.json](sync.json) illustrates source pins, local hashes, and divergence.

Both parse as JSON, but placeholder hashes and commits deliberately make them unsuitable
for operational use. Paths describe a fictional consumer repository and a future library;
they need not exist here. No resolver or sync command is implemented. The pilot must
freeze the canonical hash encoding and replace placeholders with measured fixture values.

Common Markdown entry header (field values below are explanatory placeholders):

```yaml
id: unique-stable-id
kind: insight
status: needs-recheck
created: UTC timestamp
updated: UTC timestamp
author: seat / unique agent
origin: run ID or inspected commit
scope: project or named subsystem
sources: repository-relative files at commit, or public URLs with retrieval dates
depends_on: paths whose changes invalidate this finding
review_after: date
supersedes: previous entry ID or none
```

Direction additionally names issuer, authority, effective date, scope key, and adoption
evidence. Suggestions name benefit, cost, and adopter. Side quests name settling evidence,
size, suggested seat, claim owner/deadline, and waiting runs. Answers name sources, method,
limits, answer date, and reviewer. Owner decisions name options and recommended default.
A run receipt names selected hashes, result, checks, follow-ups, and any explicit re-pin.
