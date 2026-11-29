# Design illustrations

[context.json](context.json) illustrates selected layers and a receipt.

It parses as JSON, but placeholder hashes and commits make it unsuitable for operational
use. Paths describe a fictional consumer repository; they need not exist here. No resolver
is implemented. The pilot must freeze canonical hash encoding and use measured fixture
values. Optional `central_source_ref` and `central_source_version` are reserved in every
manifest format, unused in v1; null values illustrate that reservation without defining
a sync schema. Per-entry version/hash fields are optional; selected receipt inputs are hashed.

Common Markdown entry header (field values below are explanatory placeholders):

```yaml
id: unique-stable-id
version: optional version
sha256: optional content hash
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
