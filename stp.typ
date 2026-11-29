// Общие настройки отчётов по СТП 01–2024: п. 2.1.1, приложение Л.
// Подключать stp-format ПОСЛЕ gost; stp-title — адаптер титульника.
#let stp-title(template, ..args) = {
  set text(font: "Times New Roman", size: 14pt, lang: "ru", top-edge: 11.2pt, bottom-edge: -2.8pt)
  show par: set par(leading: 4pt)
  template(..args)
}

#let stp-format(body) = {
  set text(font: "Times New Roman", size: 14pt, lang: "ru")
  show math.equation: set text(font: "STIX Two Math", size: 14pt)
  show "<<": "«"
  show ">>": "»"

  // СТП 01–2024, п. 2.1.1 и приложение Л: строка 18 пт,
  // красная строка 12,5 мм, без дополнительного интервала между абзацами.
  // Явная высота строки исключает зависимость интервала от метрик шрифта.
  set text(top-edge: 11.2pt, bottom-edge: -2.8pt, overhang: false)
  set par(
    leading: 4pt,
    spacing: 4pt,
    first-line-indent: (amount: 1.25cm, all: true),
    justify: true,
  )
  set page(
    margin: (left: 30mm, right: 15mm, top: 20mm, bottom: 20mm),
  )

  // Приложение Л: маркер/номер с красной строки, продолжение — от поля.
  // Отображаем каждый элемент обычным абзацем без висячего отступа.
  show list: it => {
    for item in it.children {
      par()[– #item.body]
    }
  }
  show enum: it => {
    for (index, item) in it.children.enumerate() {
      par()[#(str((if it.start == auto { 1 } else { it.start }) + index)) #item.body]
    }
  }

  set heading(numbering: "1.1")

  // Собственное отображение заголовков исключает левую подкладку пакета
  // у ненумерованных разделов. Пустая строка до/после — 18 пт.
  show heading: it => context {
    set par(first-line-indent: 0pt, justify: false)
    set text(weight: "bold", hyphenate: false)
    block(width: 100%, above: 22pt, below: 22pt, sticky: true)[
      #if it.numbering == none {
        align(center, it.body)
      } else {
        pad(left: 1.25cm)[#counter(heading).display(it.numbering) #it.body]
      }
    ]
  }

  show figure.where(kind: table): set par(justify: false, first-line-indent: 0pt)

  body
}

// Таблицы отчётов с текстовыми оценками; подключать отдельно от stp-format.
#let stp-tables(body) = {
  show figure.where(kind: table): set figure(numbering: "1", gap: 0pt)
  show figure.where(kind: table): set block(above: 22pt, below: 22pt)
  show figure.where(kind: table): set align(left)
  show figure.caption.where(kind: table): set align(left)
  show figure.where(kind: table): set text(hyphenate: true)
  set table(align: left + top, inset: 5pt)
  body
}

// Ячейки не разрываются, головка повторяется вместе с подписью продолжения.
#let stp-table(number: none, ..args) = {
  let cells = args.pos().map(cell => {
    if cell.func() == table.header {
      table.header(
        table.cell(colspan: 3, stroke: none, inset: 0pt, context {
          let first-page = query(label("quality-" + str(number))).first().location().page()
          if here().page() > first-page {
            block(above: 0pt, below: 0pt)[Продолжение таблицы #number]
          }
        }),
        ..cell.children.map(c => table.cell(text(hyphenate: false, c))),
      )
    } else { table.cell(breakable: false, cell) }
  })
  table(..args.named(), ..cells)
}
