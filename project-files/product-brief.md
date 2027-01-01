# PathPlan — concept requirements and validation plan
Status: AI-assisted portfolio concept, not a commissioned product or validated customer research. The demo catalog and degree rules are fictional; never use it as academic advising.

## Management phase
Target: students planning their final three terms who need to sequence courses required for graduation.
Job-to-be-done: When picking courses, help me identify prerequisites, outstanding requirements and overload conflicts before enrollment, so I can make a plan to review with an advisor.
Value risk: will students prefer this to their existing spreadsheet or catalog? Usability: can students interpret warnings? Feasibility: official degree rules vary by catalog year and transfer credits, and source data must be correct. Viability: unclear who would fund it.

Discovery hypotheses (not interview findings): prerequisite visibility, requirement tracking, schedule workload, alternative course options. Proposed research: interview 8 students and 2 academic advisors; ask for a recent real planning incident before showing mockups, then Kano paired questions. Record quotes and source/consent; separately score 1–5 importance.

## Requirements and target specifications
| User need | Hypothesized Kano class | Testable target / acceptance criteria |
|---|---|---|
| Identify unmet prerequisites | Must-be | Every seeded missing prerequisite must produce a warning, including a course scheduled in the same term. |
| Understand remaining requirements | Must-be | At least 90% of test participants correctly identify missing required courses without assistance. |
| Manage workload | Performance | Flag terms above 19 illustrative credits; total matches selected courses. |
| Try alternatives | Performance | Moving a course refreshes the term load and dependency status immediately. |
| Export for advising | Attractive | Draft plan export preserves terms and warnings. |
All targets proposed, not achieved results. Any safety-critical advising accuracy takes priority over weighted satisfaction.

House of Quality: assumed need weights [30,25,20,15,10]; metrics [dependency correctness, requirement coverage, load correctness, interaction speed, export completeness]. Relationships 9 strong, 3 medium, 1 weak, 0 none. Matrix:
Prereqs 9,3,0,1,1
Requirements 3,9,0,1,3
Workload 0,1,9,3,1
Alternatives 3,3,3,9,1
Export 0,1,1,1,9
Weighted sums 390,390,235,260,230; do not treat as survey data.

## Concept selection
Scores 1–5; weights: dependency clarity 35%, effort feasibility 25%, usability 25%, flexibility 15%.
Spreadsheet template: 2,5,3,4 => 3.30.
Interactive rules planner: 5,4,4,4 => 4.35.
Full enrollment integration: 5,1,3,5 => 3.50.
Select rules planner for MVP; integration requires official permissions, current catalog and privacy review.

## MVP and test
Build a static, reversible planning tool with three terms and illustrative courses. Accept only valid prerequisite ordering, warn on excess units, show completion and export. No login or personal academic record.
North Star: weekly unique users completing a valid planning draft (all selected prerequisites satisfied, no overload, all illustrative core courses included); inputs: activation, correct plans / attempts, return visits.
Proposed validation: counterbalanced within-subject usability comparison with 12 volunteers using a spreadsheet vs prototype, same fictitious degree task with matched complexity; record completion time, prerequisite errors, task success; report small-sample limitations. Go/no-go proposal: at least 90% task success, no seeded prerequisite false negatives, median completion time at least 20% faster than spreadsheet; do not claim statistical significance on this sample. Afterward, assess larger sample if useful.
Commercialization: explore campus licensing versus student-funded premium; don't price until willingness-to-pay interviews and buyer validation. Do not scrape restricted student records.

## Illustrative market opportunity and sample user stories
Market-sizing assumptions: 500 eligible institutions × $12,000 per year = $6.0M TAM; 80 serviceable institutions × $12,000 = $960k SAM; 5 obtainable institutions × $12,000 = $60k annual revenue. Counts and price are placeholders to validate with actual market research; not current market estimates.
Position: focused differentiation on dependency clarity and exportable advising drafts, avoiding replacement of enrollment systems.
- As a final-year student, I want to move a course to another term so I can see whether it violates a dependency. Acceptance: moving a course to the same term as its prerequisite displays an accurate warning.
- As a student, I want to see total planned credits. Acceptance: any term exceeding the example 19-credit cap shows a warning; reset restores the sample starting plan.
- As a student preparing an adviser conversation, I want an exportable draft. Acceptance: export includes all terms, unscheduled courses, and all current warnings.
