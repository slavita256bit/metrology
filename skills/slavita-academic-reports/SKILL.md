---
name: slavita-academic-reports
description: "Write or revise Slavita's coursework reports from the actual assignment, using concise Russian explanations, separate defense notes, and verified final layout. Use for new lab or practical reports and matching his report style, especially BSUIR Typst work. Not for implementing lab code or writing business documents."
---

# Slavita Academic Reports

Produce a report Slavita can understand and defend orally. Write the report, notes, and user-facing updates in Russian unless requested otherwise. This skill is written in English for reuse, not to change the output language.

## Establish the actual task

Read applicable project instructions, README, the actual assignment, and the relevant editable source. A previous report, a friend's accepted work, or an earlier assistant answer is context, not the assignment. Identify the author, group, work number, variant, product, required standard editions, and output format before adapting a template. Filenames alone do not identify the student.

Map each assignment task to a deliverable and a meaningful check in working notes. Keep required conclusions and improvement proposals in the report even when lengthy methodology belongs elsewhere. Do not impose a fixed page count or a universal outline.

If the user requests research and a plan before edits, deliver that plan first and wait for agreement before dependent edits. Otherwise execute authorized work without repeatedly asking for confirmation. Do not revise already submitted work or other students' versions merely to harmonize formatting.

## Write for understanding and oral defense

Read [writing-and-defense.md](references/writing-and-defense.md) when drafting or revising substantive text.

- Prefer a concrete result, a short reason, and one useful example. Concise does not mean a bare list of facts. Explain what a comparison or design choice helps the reader understand.
- Use only terms needed for the assignment or the argument. Explain retained terms in a separate defense guide. Remove gratuitous internals that would force the student to defend unrelated details.
- Keep comments to the student, evidence limitations, detailed checks, and preparation material outside the submitted prose. Preserve material uncertainty without repeating a disclaimer in every row.
- Treat user observations as evidence in their stated context, not measurements or universal facts. Assess suggested grades independently and explain material disagreements. Do not manufacture first-person experience, measurements, code audits, or research completion.
- In submitted Russian prose, avoid semicolons, “но”, “однако”, and lecturing constructions such as “the existence of X does not mean Y”. State each relevant observation directly.

## Separate results, evidence, and preparation

Follow existing project filenames. Where useful, maintain `ПЗN_заметки.md` for assignment mapping, source sections, uncertainties, decisions, and verification plans, and `ПЗN_подготовка_к_защите.md` for plain explanations and likely questions with short answers. A simple report may need only one notes file. Do not create empty companion files.

Verify specific standard definitions against the requested edition. Inspect whether a supplied PDF is a complete standard, an excerpt, or an article about it. Record unavailable sections honestly. An article's proposed extensions are not standard requirements. Do not replace an assigned older edition with the newest model automatically.

References omitted from one report by explicit user choice must remain in working notes. This does not waive a bibliography required by a new assignment. Distinguish documented changes in a model from an explanation of their practical benefit, and both from unsupported claims about the authors' historical motives.

## Build and inspect the deliverable

For BSUIR Typst reports, read [typst-stp.md](references/typst-stp.md). Reuse the current project's formatting helpers and packages where appropriate. Verify the actual local STP before claiming compliance. Do not carry local template values into an unrelated institution or assignment.

Check repository status and relevant diffs before edits. Use explicit working directories for commands. Preserve existing changes and untracked files. Never commit or publish for this user. Never delete or move resources, including temporary outputs, without explicit permission. Create preliminary builds in new temporary directories and update the intended output only after checking it.

Successful compilation proves syntax, not layout or content. Inspect rendered changed pages, and downstream pages when pagination changes. Check numerical work independently of typesetting. Measure final PDF spacing and placement when formatting is in scope. Use an available PDF or document skill for format-specific authoring and rendering requirements when relevant.

Before finishing, review the diff and reconcile the report with its notes. State what changed, what was actually checked, and any material limitation. Link the final artifact using the host application's required file format. Do not claim a full-document review from a partial inspection.

## Scope of inherited preferences

The process is reusable. Product names, personal data, scores, source omissions, screenshot choices, and exact laboratory findings are not defaults for the next report. In the metrology project, consult `ПОДХОД_К_ОТЧЁТАМ.md`, `AGENTS.md`, and the relevant `ПЗN_заметки.md` for those decisions. Preserve a teacher-approved product when a list does not include it, but do not infer approval for another task.
