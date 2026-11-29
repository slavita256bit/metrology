# Writing and oral defense

Read this reference for substantive drafting, evidence-based grading, and explaining comparisons. It describes Slavita's repeated preferences, not an additional assignment.

## Make brevity carry meaning

The intended style is compact, natural Russian academic prose. Avoid both exhaustive textbook detail and unexplained labels. Each paragraph should help the reader understand the result. A useful pattern is an observation, its relevance to the task, and a consequence or example. Do not mechanically force every sentence into that pattern.

The student expects questions about every word in the report. Keep the needed terminology and give plain explanations in private preparation notes. Prefer a small, understandable claim to an impressive claim that requires defending undocumented architecture or an unrelated theory.

Examples of editorial choices:

| Weak choice | Better decision |
| --- | --- |
| A long mapping of every renamed subcharacteristic | Explain the practical value of separate scores, then illustrate it with the chosen product |
| “The ability to install does not guarantee comfortable use” | Discuss supported environments under portability and observed delays under performance |
| A methodology disclaimer repeated in each row | A brief statement of the grading basis and only material row-specific qualifications |
| “Use a more secure architecture” with no meaning | Explain one boundary: a problem in one component should not expose another component's data |
| Confidently describing an internal microservice design | Mark the architecture as unknown, or express a proposal without claiming the mechanism is absent |
| A giant table of every caveat, improvement, and test | A compact results table and a short required recommendation section, with the detailed plan in notes |

Do not repeat results in a table, a paragraph for every row, a summary table, and the conclusion unless the assignment needs those views. Keep useful examples and remove redundant restatements. Do not shrink fonts to hide an oversized table.

Avoid semicolons, “но”, and “однако” in submitted Russian prose. Avoid long boilerplate scale definitions, unexplained stars, evaluation timestamps, recurring “Допущение”, and assistant-facing advice. A final conclusion reports findings; it does not narrate the editing conversation.

Natural prose is not permission to invent observations or conceal missing work. Do not add deliberate errors, fabricated personal experience, or claims of measurement to make the work sound student-written.

## Evidence and grades

Maintain a useful distinction in notes:

- **Assignment requirement:** what the teacher asks for and where the report fulfills it.
- **Verified fact:** the source, relevant section, date or version, and scope of the claim.
- **User observation:** what was experienced, under which known conditions, and what was not observed.
- **Provisional judgment:** why a grade was chosen and what would strengthen it.

Do not demand a full audit merely to write an ordinary coursework evaluation. Use the evidence available, qualify its scope, and keep the text proportionate. Conversely, the user's confidence does not turn an unsupported allegation into an independently verified fact. If the user elects to omit a disputed topic, omit it rather than arguing repeatedly or reintroducing it elsewhere in the report.

For quality models, inspect each characteristic separately even when two editions use similar names. Do not copy scores mechanically. A single observation can be relevant to several qualities, but avoid duplicate penalties without distinct reasoning.

Useful distinctions from prior metrology work, only when relevant:

- Interoperability and co-existence differ from installation on several operating systems.
- Account synchronization is one practical part of migration, not proof of all portability criteria.
- Moving buttons and untranslated action labels primarily concern usability. Proper names and brands are not automatically translation defects.
- Update frequency alone does not establish maintainability. A leaked codebase is not automatically evidence about the current application's code.
- A hardware outage is not automatically a software defect. Identify the assessed boundary and include recovery when discussing reliability.
- Historical disclosure of customer data concerns the named service and period. Include announced corrective measures where supported, and avoid presenting the incident as an audit of today's entire product.

Expert scores are not measurements or certification. A five-point scale used in a lab is not necessarily prescribed by ISO. Lack of evidence alone does not prove poor quality. Preserve a user-approved provisional notation such as `3*` with a concise explanation where it actually applies; do not apply that score or notation to every unknown property.

## Standards and other sources

Check exact document identifiers and editions. A withdrawn edition can still be required for an academic comparison. Do not merge the old and new definitions into a nonexistent model.

Inspect the content, not just the filename or number of PDF pages. An entire supplied file can be read while still being only a preview of the standard. Use a standard's abstract for its declared scope, not as proof that every definition has been reviewed. An application paper can quote definitions and also propose changes. Label those two roles separately.

Accepted peer reports are useful examples of clarity, not authoritative evidence. Preserve the current student's identity and product. Borrow no grades or unverified claims merely because the peer passed.

Keep source links and verification boundaries in notes when the user explicitly omits citations from the submitted file. Check a new assignment's citation requirements independently. Verify legal and banking statements for the relevant jurisdiction before calling them checked. Do not turn historical contract answers into current legal advice.

## Defense notes

Make preparation easy to rehearse. For a necessary characteristic or term, provide its plain meaning, a concrete product example, the reasoning behind the result, and a short answer the student can say aloud. Include a boundary or common confusion only when it is likely to matter.

For a model comparison, answer “What does this change help us see?” before cataloging renamed items. If the student asks why authors changed a standard, distinguish documented rationale from a reasonable explanation of the change's usefulness.

For a recommendation involving infrastructure or architecture, explain both in ordinary terms. Infrastructure is the servers, networks, and storage supporting the service. Architecture is how components and access boundaries are organized. Do not claim that an unexamined system lacks those protections.

Questions should follow the teacher's actual expectations. In the metrology course these include meanings of report terms, justification of choices, standards, security, portability, and mandatory versus voluntary requirements. Do not append every possible legal or technical topic to every new defense guide.

## Finishing choices

Check that recommendations required by the assignment remain inside the report. A private testing table does not replace a mandatory submitted section. Keep the conclusion and use screenshots when they support analysis. Reuse a main-screen image that already shows advertising rather than adding a redundant ad image.

Preserve explicit exceptions as local decisions: a teacher-approved off-list product, permitted screenshot placeholders before actual images exist, omission of a bibliography, or a plan-only phase. Do not generalize them into unconditional rules.
