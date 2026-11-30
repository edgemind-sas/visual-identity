// EdgeMind note template for Typst
// Short documents of a few pages (technical note, project sheet, call for ideas).
// Layout derived from the JUPITER note for CNES (2026-11-27): centred title,
// orange section headings, justified body. Version 1.0 - 2026-11-30.
//
// Brand tokens duplicated from report/edgemind-report.typ (single source of
// truth); Typst --root forbids importing it from here.
//
// Usage (copy this file and logos/ next to the document):
//   #import "edgemind-note.typ": *
//   #show: edgemind-note.with(
//     title: "Titre de la note",
//     subtitle: none,             // optional, orange line under the title
//     header-text: none,          // optional, right-aligned header text
//     meta: none,                 // optional, line under the title (author, date...)
//     reference: none,            // optional, shown in the footer
//   )
// Build: typst compile --root . ma-note.typ

#let em-logo-blue = rgb(17, 65, 109)      // #11416D
#let em-logo-orange = rgb(239, 123, 38)   // #EF7B26
#let em-grey = rgb(201, 212, 230)         // #C9D4E6
#let em-light = rgb("#eef2f8")
#let em-text = rgb("#1c2a3a")
#let em-muted = rgb("#5a6b80")

// Table header cell: white bold text on the brand blue.
#let note-header-cell(body) = text(fill: white, weight: "bold", body)

// Striped fill for tables whose first row is a header.
#let note-striped(_, y) = if y == 0 { em-logo-blue } else if calc.odd(y) { em-light } else { none }

// Two-column glossary: entries = (("Term", [Definition]), ...).
#let note-glossary(entries) = {
  set text(size: 8.5pt)
  table(
    columns: (3cm, 1fr),
    inset: (x: 6pt, y: 3.5pt),
    fill: note-striped,
    table.header(note-header-cell[Terme], note-header-cell[Définition]),
    ..entries.flatten(),
  )
}

#let edgemind-note(
  title: "",
  subtitle: none,
  header-text: none,
  meta: none,
  author: "EdgeMind",
  reference: none,
  logo: "logos/logo_edgemind_hz.png",
  lang: "fr",
  body,
) = {
  set document(title: title, author: author)
  set text(font: "Open Sans", size: 10pt, lang: lang, fill: em-text, hyphenate: false)
  set par(justify: true, leading: 0.58em, spacing: 0.8em)
  set list(indent: 0.6em, body-indent: 0.5em, marker: text(fill: em-logo-orange, weight: "bold")[•])
  set enum(indent: 0.6em, body-indent: 0.5em)

  let logo-content = if type(logo) == str { image(logo, height: 0.85cm) } else { logo }

  set page(
    paper: "a4",
    margin: (x: 2cm, top: 2.3cm, bottom: 1.8cm),
    header-ascent: 25%,
    header: {
      grid(
        columns: (auto, 1fr),
        align: (left + horizon, right + horizon),
        column-gutter: 1.5em,
        logo-content,
        if header-text != none { text(size: 8pt, fill: em-muted, header-text) },
      )
      v(-0.3em)
      line(length: 100%, stroke: 0.5pt + em-grey)
    },
    footer: context {
      set text(size: 8pt, fill: em-muted)
      line(length: 100%, stroke: 0.5pt + em-grey)
      v(-0.4em)
      grid(
        columns: (1fr, auto, 1fr),
        align: (left, center, right),
        [EdgeMind S.A.S.],
        if reference != none { reference },
        counter(page).display("1 / 1", both: true),
      )
    },
  )

  // Section headings: orange level 1, blue level 2.
  show heading: set text(fill: em-logo-blue)
  show heading.where(level: 1): it => {
    v(0.9em, weak: true)
    block(below: 0.6em, text(size: 12pt, weight: "bold", fill: em-logo-orange, it.body))
  }
  show heading.where(level: 2): it => {
    v(0.7em, weak: true)
    block(below: 0.5em, text(size: 10.5pt, weight: "bold", fill: em-logo-blue, it.body))
  }

  // Tables: light rules, no justification, no hyphenation.
  set table(stroke: none, inset: (x: 6pt, y: 5pt), align: left)
  show table: set par(justify: false)
  show table: set text(hyphenate: false)

  // Title block.
  align(center, {
    set par(justify: false)
    text(size: 20pt, weight: "bold", fill: em-logo-blue, title)
    if subtitle != none {
      v(0.15em)
      text(size: 13pt, weight: "semibold", fill: em-logo-orange, subtitle)
    }
    if meta != none {
      v(0.4em)
      text(size: 9.5pt, fill: em-muted, meta)
    }
  })
  v(0.6em)

  body
}
