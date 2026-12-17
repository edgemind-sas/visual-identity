// EdgeMind note template for Typst
// Short documents of a few pages (technical note, project sheet, call for ideas).
// Layout derived from the JUPITER note for CNES (2026-11-27), refreshed on
// 2026-12-16: blue band on top, left-aligned title with the orange bar, blue
// section headings with an orange tick, justified body. Version 1.1.
//
// Brand tokens duplicated from report/edgemind-report.typ (single source of
// truth); Typst --root forbids importing it from here.
//
// Usage (copy this file and logos/ next to the document):
//   #import "edgemind-note.typ": *
//   #show: edgemind-note.with(
//     title: "Titre de la note",
//     kind: "Note technique",     // optional, small caps line above the title
//     subtitle: none,             // optional, line under the orange bar
//     header-text: none,          // optional, right-aligned header text
//     meta: none,                 // optional, line under the title (author, date...)
//     reference: none,            // optional, shown in the footer
//   )
// Build: typst compile --root . ma-note.typ

#let em-logo-blue = rgb("#1F416D")        // charter EMBlue (was #11416D)
#let em-logo-orange = rgb(239, 123, 38)   // #EF7B26
#let em-grey = rgb(201, 212, 230)         // #C9D4E6
#let em-light = rgb("#eef2f8")
#let em-text = rgb("#1c2a3a")
#let em-muted = rgb("#5a6b80")
#let em-blue-2 = rgb("#2E5A8F")
#let em-zone = rgb("#DCE5F2")
#let em-accent = rgb("#FCE8D8")
#let em-paper = rgb("#F7F9FC")
#let em-orange-dark = rgb("#C85A0E")
#let em-gradient = gradient.linear(em-logo-blue, em-blue-2, angle: 45deg)

// Framed remark with a tag: #note-callout[À retenir][Texte.]
// kind: "accent" (orange tint) or "info" (blue tint).
#let note-callout(tag, body, kind: "accent") = {
  let info = kind == "info"
  block(width: 100%, radius: 8pt, fill: if info { em-zone } else { em-accent }, inset: (x: 12pt, y: 9pt), breakable: false,
    grid(columns: (auto, 1fr), column-gutter: 10pt, align: (left + top, left + horizon),
      box(radius: 20pt, fill: if info { em-logo-blue } else { em-logo-orange }, inset: (x: 7pt, y: 3pt),
        text(size: 0.75em, weight: "bold", fill: if info { em-paper } else { rgb("#14213D") }, tag)),
      { set par(justify: false); set text(size: 0.95em); body }))
}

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
  kind: none,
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
  // Lists: dashes on paper documents (dots are for slides), orange then grey
  set list(indent: 0.6em, body-indent: 0.5em, marker: (text(fill: em-logo-orange, weight: "bold", "-"), text(fill: em-muted, weight: "bold", "-")))
  set enum(indent: 0.6em, body-indent: 0.5em)

  // A list stays close to the sentence that introduces it (usually ending
  // with a colon): small gap above, regular paragraph gap below.
  show list: set block(above: 0.6em)
  show enum: set block(above: 0.6em)

  let logo-content = if type(logo) == str { image(logo, height: 0.85cm) } else { logo }

  set page(
    paper: "a4",
    margin: (x: 2cm, top: 2.5cm, bottom: 1.8cm),
    // Blue band along the top edge of every page.
    background: place(top + left, rect(width: 100%, height: 0.45cm, fill: em-gradient)),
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

  // Section headings: blue with an orange tick (level 1), plain blue (level 2).
  show heading: set text(fill: em-logo-blue)
  show heading.where(level: 1): it => {
    v(1.1em, weak: true)
    block(below: 0.6em, grid(columns: (auto, 1fr), column-gutter: 7pt, align: horizon,
      rect(width: 4pt, height: 13pt, radius: 2pt, fill: em-logo-orange),
      text(size: 12pt, weight: "bold", fill: em-logo-blue, it.body)))
  }
  show heading.where(level: 2): it => {
    v(0.7em, weak: true)
    block(below: 0.5em, text(size: 10.5pt, weight: "bold", fill: em-logo-blue, it.body))
  }
  // Same gap to the content as level 2: Typst scales em by 1.2 in level 2
  // headings and by 1 in level 3, hence 1.2 x 0.5em.
  show heading.where(level: 3): it => {
    v(0.7em, weak: true)
    block(below: 0.6em, text(size: 10pt, weight: "bold", fill: em-logo-blue, it.body))
  }

  // Tables: light rules, no justification, no hyphenation.
  set table(stroke: none, inset: (x: 6pt, y: 5pt), align: left)
  show table: set par(justify: false)
  show table: set text(hyphenate: false)

  // Captions under figures and tables: "Figure 1." / "Tableau 1." in blue.
  set figure(supplement: [Figure])
  show figure.where(kind: table): set figure(supplement: [Tableau])
  show figure.caption: it => text(size: 8pt, fill: em-muted)[
    #text(weight: "bold", fill: em-logo-blue)[#it.supplement #it.counter.display(it.numbering).] #it.body
  ]

  // Title block: left-aligned, same order as the report title page
  // (kind, title, orange bar, subtitle, metadata).
  {
    set par(justify: false)
    stack(dir: ttb, spacing: 0.35cm,
      ..if kind != none { (text(size: 9pt, weight: "bold", fill: em-orange-dark, tracking: 0.15em, upper(kind)),) },
      text(size: 22pt, weight: "extrabold", fill: em-logo-blue, par(leading: 0.42em, title)),
      rect(width: 2.6cm, height: 5pt, radius: 2.5pt, fill: em-logo-orange),
      ..if subtitle != none { (text(size: 12pt, weight: "semibold", fill: em-blue-2, subtitle),) },
      ..if meta != none { (text(size: 8.5pt, fill: em-muted, meta),) },
    )
  }
  v(0.5cm)

  body
}
