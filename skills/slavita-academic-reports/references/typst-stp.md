# BSUIR Typst formatting and verification

Read for BSUIR reports using Typst or for a requested STP layout check. The values below are the established metrology project's conventions from STP 01–2024, particularly clause 2.1.1 and appendix Л. Check the applicable local document and assignment before treating them as requirements elsewhere.

## Reuse without disturbing submitted work

Inspect local formatting helpers before adding overrides. The metrology project uses `stp.typ` with `stp-title`, `stp-format`, `stp-tables`, and `stp-table`. Reuse its actual API rather than reconstructing it from memory. It is not bundled into this skill and may evolve.

The format hook belongs after the report package's `gost` setup. Table rules are a separate opt-in because text-heavy quality tables and contract tables have different needs. The current `stp-table(number: n, ...)` expects the surrounding figure label `<quality-n>`, repeats its header and continuation caption, and prevents cell splits. Rows still have to fit on a page. Do not assume this helper is a universal table implementation.

The shared file also affects submitted PЗ1. Prefer changes scoped to the active report. An actual shared change requires checking dependents and respecting any instruction not to alter submitted work. Do not replace installed packages or bump dependencies just to make reports look consistent.

## Established parameters

| Item | Current convention |
| --- | --- |
| Paper | A4, 210 × 297 mm |
| Main font | Times New Roman, 14 pt |
| Math | STIX Two Math |
| Language | Russian |
| Margins | Left 30, right 15, top 20, bottom 20 mm |
| Baseline spacing | 18 pt within ordinary lines |
| First-line indent | 12.5 mm |
| Adjacent body paragraphs | No extra blank line |
| Footer number | Right-aligned, approximately 10 mm from the bottom, absent on the title page |
| Section/list numbering | No trailing period after the final number; retain dots between hierarchical levels |
| Paragraph alignment | Justified body text, including wrapped list items under the adopted local convention |
| Text tables | No paragraph justification or first-line indent inside cells |
| Lists | Marker/number at the first-line indent; wrapped lines at the text area's left edge, matching appendix Л |

Do not restore generic hanging list indents when the project's reviewed example uses paragraph-style items. Inspect actual wrapped items. Do not infer paragraph spacing from one `spacing` value: font metrics, line edges, leading, and block behavior jointly determine final positions.

For the current local helper, 14 pt text uses explicit edges and 4 pt leading to yield 18 pt baselines. These implementation values are specific to that helper and font. Measure rather than copying isolated numbers into another setup.

The heading convention leaves a blank line before and after, keeps the heading with its following content, and gives the next ordinary paragraph its normal first-line indent. Inspect the current helper rather than independently adding more vertical space. Table captions and continuation headings need coherent page breaks.

## Calculations

Compute derived numerical results in Typst from named input values, and reuse those values in tables, substitutions, comparisons, and conclusions. Keep intermediate precision and round only displayed results. Independently verify the formulas and numerical output.

## Code in reports

Use the report’s ordinary Times New Roman text for identifiers, operators, and short examples in prose and tables. In Typst, avoid backtick markup. Put full source listings in an appendix when requested, using a block `raw(..., block: true, lang: "c")` or the report package’s listing helper. Check that the appendix is cited from the main text and that code indentation and symbols survive compilation.

## Native Typst dashes

Write `--` in Typst source to obtain an en dash. Do not escape it as `\-\-`, which produces two visible hyphens. The metrology report locally maps automatically generated em dashes with `#show "—": [--]`. Do not change shared formatting merely for a report-specific dash preference. Inspect captions as well as manually written prose in the PDF.

## Title page details

For local `typst-bsuir-core:1.18.8`, put the subject in `discipline`, without a “Дисциплина:” prefix and without inserting it into `department`. For Доронина А.В., use `manager: (name: "Доронина А.В.", verb: "Проверила")`. Preserve `year: none` with the required year in `footer` to avoid duplication. Do not update report years or contractual dates to the current calendar date automatically.

Verify the student and group in the source. Other students' versions may use older package versions or different fields. A suffix such as `_me` or `_kap` is not sufficient proof of authorship.

## Render and measure the actual PDF

Compile the active source into a newly created temporary directory with an explicit working directory. Keep the assignment PDFs, typically `ПЗN.pdf`, distinct from outputs such as `mtN.pdf`. Do not overwrite assignment files. Preserve all temporary outputs unless deletion is explicitly authorized.

Use an available PDF skill for required authoring markers, rendering tools, and delivery conventions. For DOCX editing, use the document workflow rather than treating XML extraction as a layout review. Reading a peer DOCX for content alone does not require changing or re-rendering the peer's file.

Visual checks should cover changed pages and all pagination effects: title details, tables and repeated headers, captions, images, formulas, headings, wrapped paragraphs, lists, page numbering, and unintended blank pages. A successful build and extracted text are not visual validation.

For spacing and margins, inspect final coordinates where practical:

- Measure baseline differences within a paragraph or cell, not between unrelated blocks. The expected body-line step in this setup is 18 pt.
- Measure first-line indentation from the text area's left edge; 30 + 12.5 = 42.5 mm from the paper's left edge for a typical indented line.
- Check non-whitespace glyph bounds rather than entire justified span rectangles, which may include trailing spaces. Exclude footer numbers from body-margin checks.
- Treat small differences in visible glyph tops as font metrics, not automatically a changed margin. Avoid arbitrary tolerances that conceal actual overflow.
- Inspect footer placement separately. Prior verified outputs had a number baseline about 10.05 mm from the bottom, not a general requirement for every template.
- Check paragraph boundaries and list continuations, not only multi-line prose. Verify heading spacing and that the paragraph under a heading has not lost its indent.

Do not reduce the font or excessively compress spacing to force a target page count. Shorten repeated content, narrow the purpose of a table, or allow a sensible continuation instead.

After inspection, update the intended final PDF only when output replacement is authorized by the task. State whether all pages or only changed pages were inspected. If claiming unchanged dependent reports, use evidence such as unchanged file hashes. Preserve the distinction between layout compliance, correct calculations, and substantively verified claims.
