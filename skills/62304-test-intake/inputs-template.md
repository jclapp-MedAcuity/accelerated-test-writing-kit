# Checklist: PROJECT NAME

This is the whole list of what the kit needs, in one place. Work in any order and add things whenever you want. Put files in the `inputs\` folder next to this file, or tell Copilot where they are, or answer a decision in chat. At every start and resume, Copilot scans `inputs\`, reads each new file, and checks the item off. Nothing is checked off until the file has been read or the decision recorded.

Input status: MISSING | RECEIVED (file found, not read yet) | INGESTED (read and checked off) | WAIVED (tester decided to go without) | N/A (not needed)
Decision status: OPEN | DECIDED | WAIVED | N/A

## Part 1: Things to gather (inputs)

| Done | # | Input | Required | Status | Files | Checked off | Notes |
|---|---|---|---|---|---|---|---|
| [ ] | 1 | Requirements (xlsx, csv, Word, Jira export) | Yes | MISSING | | | |
| [ ] | 2 | UI designs (Figma export or link: svg, png, pdf) | If the product has a UI | MISSING | | | |
| [ ] | 3 | Company SOPs and test case template (pdf, Word, zip) | Yes | MISSING | | | |
| [ ] | 4 | User stories and acceptance criteria (Confluence or Jira export) | No | MISSING | | | |
| [ ] | 5 | Risk assessment or hazard list | If rigor is Class B or C | MISSING | | | |
| [ ] | 6 | Export examples from the target ALM tool: existing test cases with steps, the import template, a screenshot of a test case | Yes | MISSING | | | |
| [ ] | 7 | Approved example test cases, if available: tests the team or a reviewer already accepted, used as the model for wording and detail | No | MISSING | | | |
| [ ] | 8 | Prior test cases, glossary, use cases, workflow gap lists | No | MISSING | | | |
| [ ] | 9 | Environments, devices and test data lists | No | MISSING | | | |

## Part 2: Things to decide

| Done | # | Decision | Required | Status | Answer | Checked off | Needs first |
|---|---|---|---|---|---|---|---|
| [ ] | A | Project and product name | Yes | OPEN | | | |
| [ ] | B | Regulatory posture (regulated, health software, lite, unregulated) | Yes | OPEN | | | |
| [ ] | C | Rigor class (A, B, C or N/A) | Yes | OPEN | | | |
| [ ] | D | Test levels in scope | Yes | OPEN | | | |
| [ ] | E | Test priority rule (factors, scale, mapping) | Yes | OPEN | | | Requirements, risk list if any |
| [ ] | F | Derived scenarios (error handling, invalid input, boundary) | Yes | OPEN | | | E |
| [ ] | G | Output format and ALM tool | Yes | OPEN | | | Item 6 helps |
| [ ] | H | Test case ID scheme and naming | Yes | OPEN | | | SOPs |
| [ ] | I | Approvals and records | Yes | OPEN | | | SOPs |
| [ ] | J | Known requirement issues policy | Yes | OPEN | | | Requirements |
| [ ] | K | Source of truth for expected results | Yes | OPEN | | | Requirements |
| [ ] | L | Style examples (title, summary, precondition, steps, results) | Yes | OPEN | | | Requirements, UI designs, SOPs; item 7 replaces the proposed samples |

## Part 3: Added by the team

| Done | # | Item | Required | Status | Files or answer | Checked off | Notes |
|---|---|---|---|---|---|---|---|
