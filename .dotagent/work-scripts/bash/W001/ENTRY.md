---
id: W001
kind: checker
status: keeper
created: 2026-11-29
updated: 2026-11-29
author: Astra / dotagent-v1-code
origin: dotagent-v1-code run
scope: optional document author checks
sources: Nick directive of 2026-11-29 00:12 CT; PROPOSAL.md; baseline 54fce96
---

# Document integrity checks

Name: check-docs. Purpose: repeat this repository's document-integrity checks.
Language: Bash; no deviation. Uses jq for JSON parsing, standard commands for file checks.
Code: [check-docs.sh](check-docs.sh).
Run from repository root: `bash .dotagent/work-scripts/bash/W001/check-docs.sh`.
Alternatively invoke the script with the repository root as its first argument.
Prerequisites: Bash 4.4+ (mapfile delimiter support), git, jq, GNU realpath/readlink/grep, dirname.
Inputs: tracked and unignored untracked files, current working tree and staged diff.
Outputs: pass counts or the first failure on stdout/stderr; exit 0 success, nonzero failure.
Side effects: none; no network, installation, hooks, or CI integration.
Produced by: dotagent-v1-code run, starting from 54fce96.
Related: founding and amendment run records; D003; S002.
Results: [capture assessment](results/2026-11-29.md).
Last used / verified: 2026-11-29; tested revision recorded with results.
Review after: 2027-02-27. Graduation location: none; optional author convenience only.

Provenance: this pass recreated a single script from the check categories reported in
the founding and amendment records. It does not claim to recover their exact commands.
Limitations: a narrow checker for this small text repository, not a Markdown parser,
schema validator, secret scanner, or DotAgent validator. Checks simple inline relative
link paths, not anchors, reference links, URL encoding or link titles; no remote URLs.
Checks JSON syntax, internal symlinks (and CLAUDE.md's exact target), trailing whitespace,
and git diff whitespace. Not intended for binary trees. Optional folder links are skipped
when the folder is absent; a copied checker is not a product deletion-trial substitute.

Extension history:

- 2026-11-29 — Astra / dotagent-v1-code: initial recreation and real-tree validation;
  no prior script identity or prior extension is claimed.
