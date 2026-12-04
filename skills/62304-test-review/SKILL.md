---
name: 62304-test-review
description: Review IEC 62304 test cases for SOP compliance, requirement/risk traceability, coverage gaps, and testability; produce a findings list and refreshed traceability matrix. Use after writing tests or when auditing existing ones.
---

# 62304 test review

Read `PROJECT.md`, `sop-digest.md`, `requirements.md`, `screens.md`, `traceability.csv`, and the target `testcases\` in `~\.copilot\test-projects\<project>\`.

## Checks
- **SOP compliance:** required fields, ID scheme, wording, approval fields present.
- **Traceability:** every requirement covered; no orphan tests; hazard/risk controls tested; matrix matches the files.
- **Quality:** steps atomic, expected results objective and measurable, preconditions/data defined, no ambiguous words (appropriate, quickly, etc.), no duplicates.
- **Coverage by class:** positive, negative, boundary, fault, state, UI text/state vs `screens.md`; extra rigor for Class B/C.
- **Records:** execution fields left blank and ready for 5.7.4 recording.

## Output
Write `review-<date>.md` in the project folder: findings table (ID, severity, location, issue, fix), coverage summary, and updated `traceability.csv`. Offer to apply fixes; do not silently change approved tests.
