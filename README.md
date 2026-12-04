# Accelerated Test Writing Kit

Guided, repeatable test-case writing with GitHub Copilot, for medical device / digital health / "lite regulation" software (IEC 62304 and company SOPs).

## Install (one time)
1. Submit an IT ticket for a GitHub account and a GitHub Copilot license. Wait for IT to confirm. Skip this step if you already have both.
2. Download the zip (green **Code** button, then **Download ZIP**) and unzip it anywhere.
3. In PowerShell: `powershell -ExecutionPolicy Bypass -File .\install.ps1`
4. Restart Copilot (or start a new session).

## Use
In Copilot, say **"start test writing"**. Copilot first shows one checklist of everything the kit needs, in one place, and you work through it in any order:
- **Things to gather:** requirements, UI screens (Figma export), company SOPs, user stories, risk list, export examples from your ALM tool (existing test cases, the import template, a screenshot of a test case), approved example tests if you have them, prior test cases and context, environments and test data.
- **Things to decide:** regulatory posture, rigor class (A/B/C), test levels, priority rule, derived scenarios, output format and ALM tool, IDs, approvals, source of truth, style examples.

Add files at any time: drop them in the project's `inputs\` folder or tell Copilot where they are. Copilot reads each new file and checks the item off automatically, and you can add your own items to the list. Required items must be checked off before tests are written.

Then it writes traceable test cases, asks you for peer review feedback (`review-feedback-template.csv` is provided for reviewers) and corrects the tests from it, reviews them with you, and exports them.

## View the review page
The writer skill builds a qTest-style review page, one HTML file you open in Chrome or Edge (no server, no install).
- `skills\62304-test-writer\review-page-template.html` is a generic, working template with two sample tests and the placeholders `PROJECT NAME` and `RELEASE NAME`. Open it to see the layout. The skill fills it with your tests and saves it to `~\.copilot\test-projects\<project>\exports\`.
- Keep the project's `exports\screens` folder next to the page so the Figma thumbnails show.
- The tree on the left holds the test folders. The right side shows a summary, a test (Properties, Test Steps, Requirements, Drafted Test Results tabs), the open items to be confirmed (`#tbc`) or the priority decisions (`#prio`).
- The **Drafted Test Results** tab gives each step a drafted actual result to copy into the ALM tool test run. Items to check by hand are highlighted, each step has a Copy button, and the button of the last step copied turns green so the tester sees where they stopped. Drafts restate the expected result; the tester edits them to what was observed.
- For a visual walkthrough, see `docs\Accelerated-Test-Writing-Kit-Workflow.pdf` (a Word version is alongside it). The same layout applies to every project.

## Rigor classes A, B and C
The client chooses one approach. All three cover the same requirements. Class C is the most detailed (one test per behavior, grouped by section). Class B combines each section into one Integration and one System test. Class A is a few long user journeys, with the fewest tests to run.

## What gets saved
`~\.copilot\test-projects\<project>\` holds the checklist (`INPUTS.md`), the `inputs\` drop folder, the decisions, SOP digest, requirements, screen notes, traceability matrix and test cases. A teammate can **resume** any project later (copy the project folder to their machine).

## Skills included
| Skill | Purpose |
|---|---|
| `test-writing` | Start here: menu, resume, route |
| `62304-test-intake` | Shows the checklist, checks off inputs as you add them, ingests requirements, Figma, SOPs, ALM exports |
| `62304-test-writer` | Writes the test cases; includes `review-page-template.html`, the qTest-style review page (sections, summary pages, gaps by workflow) |
| `62304-test-review` | SOP/traceability/coverage review |

## Notes
- Needs Windows PowerShell and Google Chrome (to read Figma SVG exports). The installer sets up a portable Python for reading PDF/Word SOPs; no admin rights needed.
- Requirements, Figma files and SOPs stay on your machine. Check your company's policy before sharing them with any AI service.
- Tip: export Figma frames as PNG/PDF if the SVG is huge.
