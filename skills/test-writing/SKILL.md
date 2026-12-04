---
name: test-writing
description: Front door for the guided test-writing process (medical device, digital health, lite-regulation software). Use when anyone says "write tests", "test cases", "start/resume test project", "62304", or asks what the test process is. Shows a simple menu, resumes existing projects, and routes to intake, writer, or review.
---

# Test writing – start here

Projects live in `~\.copilot\test-projects\<name>\` (each has `PROJECT.md`).

## Flow
1. List existing project folders. Ask (ask_user, choices): **Start a new test project** | **Resume <project>** | **Add inputs or see the checklist** | **Review existing test cases** | **Submit review feedback on drafted tests** | **Export test cases (any tool/format)** | **How does this work?**
2. Route:
   - New -> run skill `62304-test-intake`. It shows the whole checklist first and lets the tester work in any order.
   - Add inputs or see the checklist -> pick the project, run `~\.copilot\tools\scan-inputs.ps1 -Project <folder>`, ingest and check off each new file (see intake section 0), and show the full checklist.
   - Resume -> run `scan-inputs.ps1` first and ingest anything new, then read `PROJECT.md`; show the checklist with its progress, decisions, open questions, and coverage from `traceability.csv`; ask what to do next (more requirements, update after requirement/Figma change, review, export).
   - Write tests -> `62304-test-writer`. Review -> `62304-test-review`.
   - Submit review feedback -> run the "Review feedback round" in `62304-test-writer` (collect comments, log them in `feedback\feedback-log.csv`, triage each with the tester, correct the tests, re-audit). Also offer it after any new tests are drafted, and on Resume when `feedback\` has unapplied or deferred comments or `PROJECT.md` shows a deferred feedback round.
   - Export -> convert `testcases\` to the format recorded under "Output format" in `PROJECT.md` (ask which format if missing; do not assume qTest), keep IDs stable, and write to `exports\`. Only export reviewed items unless the tester waives the manual review gate.
   - How it works -> explain in under 120 words: intake -> write -> manual review by you -> export; everything is saved in the project folder so anyone can pick it up later.
3. Keep it conversational: one question at a time, plain language, explain jargon (class A/B/C, traceability) on first use, and after each step say what was saved and what the next step is.

## Guardrails
- Never invent requirements, UI text, thresholds, or SOP rules; mark `[TBC]` and ask.
- Client SOPs override defaults. Do not share project files outside the user's machine without being asked.
- Multiple people: before changing an existing project, note who/when in the `PROJECT.md` session log.
