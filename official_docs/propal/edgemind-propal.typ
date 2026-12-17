// EdgeMind Propal Template for Typst
// Port from Google Docs-based Propositions Techniques et Commerciales
// Version 1.0 - 2026-04-17
//
// Brand tokens mirror those declared in ../report/edgemind-report.typ.
// They are duplicated here so `typst compile` works without --root.
// If a brand color ever changes, update both files.

// EdgeMind brand colors (converted from CMYK to RGB with standard formula)
#let em-logo-blue = rgb("#1F416D")        // charter EMBlue (was #11416D)
#let em-logo-orange = rgb(239, 123, 38)   // #EF7B26
#let em-grey = rgb(201, 212, 230)         // #C9D4E6
#let em-brown-light = rgb(163, 115, 65)   // #A37341
#let em-red = rgb(161, 0, 16)             // #A10010
#let em-brown = rgb(76, 0, 10)            // #4C000A

// ============================================================
// Shared design kit (2026-12-16 refresh, aligned on the Claude Slides charter)
// Duplicated in report/, propal/ and note/: Typst --root forbids a shared import.
// ============================================================
#let em-blue-2 = rgb("#2E5A8F")
#let em-light = rgb("#EEF2F8")
#let em-zone = rgb("#DCE5F2")
#let em-accent = rgb("#FCE8D8")
#let em-paper = rgb("#F7F9FC")
#let em-orange-dark = rgb("#C85A0E")
#let em-muted = rgb("#5A6B80")
#let em-ink = rgb("#1C2A3A")
#let em-gradient = gradient.linear(em-logo-blue, em-blue-2, angle: 45deg)

// EdgeMind symbol as inline SVG, recoloured for watermarks (no asset to copy).
#let _em-mark-svg = "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"99.21\" height=\"100\"><g transform=\"translate(-421.82257,-437.3998)\" fill=\"MARK\"><path d=\"m 477.74632,535.43855 c -25.80875,0 -46.7325,-20.92375 -46.7325,-46.7325 0,-25.80875 20.92375,-46.7325 46.7325,-46.7325 12.01375,0 22.965,4.53625 31.24375,11.98625 -9.15249,-10.165 -22.4125,-16.56 -37.16625,-16.56 -27.615,0 -50.00125,22.3875 -50.00125,50.00125 0,27.61375 22.38625,50.00125 50.00125,50.00125 6.98,0 13.62375,-1.435 19.66125,-4.02 -4.345,1.335 -8.9575,2.05625 -13.73875,2.05625\"/><path d=\"m 504.76845,460.47268 c 15.1225,18.70875 12.21375,46.1375 -6.5,61.25875 -8.95125,7.23624 -19.89875,10.33249 -30.54,9.55625 12.58125,2.87999 26.30875,0.17625 37.12375,-8.56751 18.7125,-15.12125 21.62125,-42.5475 6.49875,-61.26 -7.88625,-9.75875 -19.12125,-15.2075 -30.72,-16.0525 9.18125,2.1 17.7575,7.16875 24.1375,15.065\"/><path d=\"m 472.8427,472.47043 0,4.27125 -19.52125,0 c -2.48875,0 -4.45875,0.5825 -5.855,1.73125 -1.37,1.12875 -2.32125,2.725 -2.82375,4.7475 l -0.55625,2.24 2.30625,0 22.12,0 0,3.925 -22.48,0 -1.80375,0 0,1.80625 0,5.065 0,1.80375 1.80375,0 26.81,0 0,4.2725 -31.79,0 0,-14.99625 c 0,-2.3475 0.295,-4.4925 0.87625,-6.375 0.56125,-1.82375 1.37875,-3.38625 2.42125,-4.63875 1.02125,-1.225 2.2825,-2.18375 3.74375,-2.845 1.47625,-0.66875 3.18625,-1.0075 5.0825,-1.0075 l 19.66625,0\"/><path d=\"m 486.93695,472.47043 c 2.34875,0 4.4925,0.295 6.37375,0.87625 1.82375,0.56375 3.38625,1.37875 4.64,2.42125 1.22625,1.0225 2.1825,2.2825 2.84375,3.745 0.67,1.47375 1.01,3.18375 1.01,5.0825 l 0,17.7375 -4.2725,0 0,-17.59375 c 0,-2.48875 -0.58125,-4.4575 -1.7325,-5.855 -1.1275,-1.3725 -2.725,-2.32125 -4.74625,-2.8225 l -2.24,-0.5575 0,2.3075 0,22.12 -3.925,0 0,-22.48 0,-1.80625 -1.80375,0 -5.06625,0 -1.80375,0 0,1.80625 0,24.88125 -4.27375,0 0,-29.8625 14.99625,0\"/></g></svg>"
#let _em-mark(color, ..args) = image(bytes(_em-mark-svg.replace("MARK", color)), format: "svg", ..args)

#let _em-kicker(body, fill: em-orange-dark, size: 9pt) = text(size: size, weight: "bold", fill: fill, tracking: 0.15em, upper(body))
#let _em-bar = rect(width: 2.6cm, height: 5pt, radius: 2.5pt, fill: em-logo-orange)

// Framed remark with a tag: #em-callout[À retenir][Texte.]
// kind: "accent" (orange tint) or "info" (blue tint).
#let em-callout(tag, body, kind: "accent") = {
  let info = kind == "info"
  block(width: 100%, radius: 9pt, fill: if info { em-zone } else { em-accent }, inset: (x: 13pt, y: 11pt), breakable: false,
    grid(columns: (auto, 1fr), column-gutter: 11pt, align: (left + top, left + horizon),
      box(radius: 20pt, fill: if info { em-logo-blue } else { em-logo-orange }, inset: (x: 8pt, y: 3.5pt),
        text(size: 0.75em, weight: "bold", fill: if info { em-paper } else { rgb("#14213D") }, tag)),
      { set par(justify: false); set text(size: 0.92em); body }))
}

// Table look shared by every template: blue header row, striped body, light rules.
#let em-table-fill(_, y) = if y == 0 { em-logo-blue } else if calc.even(y) { em-light }
#let em-table-stroke(_, y) = (bottom: 0.5pt + em-grey)

// Table of contents entry. Going back up a level (x.x.x to x.x or x, x.x to x)
// opens the list; entries of the same branch stay closer. The state holds the
// level of the previous entry shown, so headings hidden by `depth` do not count.
#let _em-outline-prev = state("em-outline-prev", 0)
#let _em-outline-entry(it) = context {
  let is-heading = it.element.func() == heading
  let gap = if is-heading and it.level == 1 { 1.5em }
    else if is-heading and _em-outline-prev.get() > it.level { 1.15em }
    else { 0.8em }
  block(above: gap, below: 0.8em, { _em-outline-prev.update(it.level); it })
}

// Title page, two styles on one grid: every element sits at the same
// coordinates in both, only fills and colours change.
//   "full":  blue full-bleed title zone      "light": white page, blue margin band
// meta: array of (label, value); extra: content placed under the abstract.
#let _em-cover(style: "full", kind: none, title: none, subtitle: none, abstract: none,
  meta: (), logo: none, logo-white: none, logo-client: none, logo-client-height: 1.6cm,
  extra: none, legal: none) = {
  let full = style == "full"
  let x0 = 2.4cm
  let w = 21cm - 2 * x0
  let split = 15.2cm
  let c = if full {
    (kicker: em-grey, title: em-paper, sub: em-grey, logo: logo-white, mark: "#2c5688")
  } else {
    (kicker: em-orange-dark, title: em-logo-blue, sub: em-blue-2, logo: logo, mark: "#eef2f8")
  }
  page(paper: "a4", margin: 0cm, header: none, footer: none, {
    set par(justify: false)
    place(top + left, block(width: 100%, height: split, clip: true, fill: if full { em-gradient },
      place(bottom + right, dx: 5.2cm, dy: 3.6cm, _em-mark(c.mark, height: 14.5cm))))
    if not full {
      place(top + left, rect(width: 0.9cm, height: split, fill: em-gradient))
      place(top + left, dx: x0, dy: split, line(length: w, stroke: 0.5pt + em-grey))
    }
    if c.logo != none { place(top + left, dx: x0, dy: 1.8cm, image(c.logo, height: 2.3cm)) }
    // Title block anchored by its bottom edge: a long title grows upwards.
    place(top + left, dx: x0, block(width: 14cm, height: split - 1.5cm, align(bottom, stack(dir: ttb, spacing: 0.55cm,
      ..if kind != none { (_em-kicker(fill: c.kicker, kind),) },
      text(size: 28pt, weight: "extrabold", fill: c.title, par(leading: 0.42em, title)),
      _em-bar,
      ..if subtitle != none { (text(size: 14pt, weight: "semibold", fill: c.sub, subtitle),) }))))
    // Abstract, then optional extra content, under the title zone.
    place(top + left, dx: x0, dy: split + 1.1cm, block(width: w, {
      if abstract != none {
        stack(dir: ttb, spacing: 0.32cm, _em-kicker[Résumé],
          par(justify: true, leading: 0.62em, text(size: 9.5pt, fill: em-ink, abstract)))
      }
      if extra != none { v(0.5cm, weak: true); align(center, extra) }
    }))
    // Document information anchored by its bottom edge; client logo on the right.
    place(bottom + left, dx: x0, dy: -2.3cm, block(width: w, grid(columns: (12cm, 1fr), align: (left + bottom, right + bottom),
      table(columns: (auto, 1fr), stroke: none, fill: none, inset: (x: 0pt, y: 5.5pt), column-gutter: 16pt, align: left,
        ..meta.map(m => (table.hline(stroke: 0.5pt + em-grey),
          text(size: 7.5pt, weight: "bold", fill: em-orange-dark, tracking: 0.1em, upper(m.at(0))),
          text(size: 9.5pt, weight: "regular", fill: em-logo-blue, m.at(1)))).flatten(),
        table.hline(stroke: 0.5pt + em-grey)),
      // The client logo fits a fixed box: a wide logo never leaves the page.
      if logo-client != none {
        box(width: 3.8cm, height: logo-client-height,
          align(right + bottom, image(logo-client, width: 100%, height: 100%, fit: "contain")))
      })))
    if legal != none { place(bottom + center, dy: -0.9cm, legal) }
  })
}

// ============================================================
// Propal-specific design tokens
// ============================================================

// Table styling
#let propal-table-header-fill = em-logo-blue
#let propal-table-total-fill = em-zone
// Light horizontal rules for list-like tables, full light grid for the timeline
#let propal-table-stroke = em-table-stroke
#let propal-grid-stroke = 0.5pt + em-grey

// Timeline cell intensity (3 thresholds on UO / jours)
#let propal-timeline-cell-light = em-logo-orange.lighten(85%)  // 0 < UO < 1
#let propal-timeline-cell-medium = em-logo-orange.lighten(65%) // 1 <= UO < 3
#let propal-timeline-cell-strong = em-logo-orange.lighten(40%) // UO >= 3

// Utility: pick a timeline cell fill based on UO value
#let _timeline-fill(v) = {
  if v == none or v == "" { white }
  else if type(v) == str and v == "" { white }
  else {
    let x = if type(v) == str { float(v) } else { float(v) }
    if x <= 0 { white }
    else if x < 1 { propal-timeline-cell-light }
    else if x < 3 { propal-timeline-cell-medium }
    else { propal-timeline-cell-strong }
  }
}

// Utility: format a number FR-style (comma decimal, space thousands)
#let _fmt-num(x, decimals: 2) = {
  if x == none { return "" }
  let n = if type(x) == str { float(x) } else { float(x) }
  let s = str(calc.round(n, digits: decimals))
  // Replace dot with comma
  s = s.replace(".", ",")
  s
}

// Utility: format a currency amount FR-style
#let _fmt-currency(x, currency: "€", decimals: 2) = {
  if x == none { return "" }
  let n = if type(x) == str { float(x) } else { float(x) }
  let rounded = calc.round(n, digits: decimals)
  let int-part = calc.floor(rounded)
  let frac = calc.round((rounded - int-part) * calc.pow(10, decimals))
  // Thousands separator (narrow no-break space U+202F)
  let int-str = str(int-part)
  let grouped = ""
  let i = int-str.len()
  while i > 3 {
    grouped = " " + int-str.slice(i - 3, i) + grouped
    i = i - 3
  }
  grouped = int-str.slice(0, i) + grouped
  // Decimal part
  let frac-str = str(frac)
  while frac-str.len() < decimals { frac-str = "0" + frac-str }
  grouped + "," + frac-str + " " + currency
}

// ============================================================
// Main template function
// ============================================================

#let edgemind-propal(
  // Required metadata
  title: "Titre de la proposition",
  date: datetime.today().display("[day]/[month]/[year]"),
  version: "1.0",
  ref-edgemind: "EM-PTC-YYYY-XXX",

  // Optional metadata
  subtitle: "Proposition Technique et Commerciale",
  // Title page: "full" (blue full-bleed title zone) or "light" (white page).
  // Both share the same grid: title and metadata do not move.
  cover-style: "full",
  // Small caps line above the title; none hides it.
  kind: none,
  // Optional summary under the title zone of the title page.
  abstract: none,
  // Running header text of the inner pages; auto reuses the title.
  header-title: auto,
  authors: none,            // none, string, or array of strings
  customer: none,           // used as label prefix: "Reference <customer> :"
  ref-customer: none,

  // Logos (paths relative to the user's .typ file)
  logo-left: "logos/logo_edgemind_original.png",
  // White variant, used on the blue zone of the "full" title page.
  logo-left-white: "logos/logo_edgemind_original_white.png",
  logo-left-height: 2.5cm, // kept for compatibility; the title page fixes 2.3cm
  // Client logo, bottom right of the title page.
  logo-right: none,
  logo-right-height: 1.6cm,
  // Footer logo of the inner pages; none falls back to "EdgeMind S.A.S.".
  logo-footer: "logos/logo_edgemind_hz.png",

  // Localization
  lang: "fr",

  // Bibliography (optional, inherited from report pattern)
  bibliography-file: none,
  bibliography-title: "Références",
  bibliography-style: "ieee",

  // Document body
  body,
) = {

  // Page setup
  set page(
    paper: "a4",
    margin: (top: 2.25cm, bottom: 2.25cm, left: 2.5cm, right: 2.5cm),

    header-ascent: 35%,
    // Header: document title on the left, reference and version on the right
    header: {
      grid(
        columns: (1fr, auto),
        column-gutter: 1.5em,
        align: (left + bottom, right + bottom),
        text(size: 7.5pt, weight: "bold", fill: em-orange-dark, tracking: 0.1em,
          upper(if header-title == auto { title } else { header-title })),
        text(size: 7.5pt, fill: em-muted)[#ref-edgemind · version #version],
      )
      v(-0.45em)
      line(length: 100%, stroke: 0.6pt + em-grey)
    },

    // Footer: logo (or company name), tagline, page number
    footer: context {
      line(length: 100%, stroke: 0.6pt + em-grey)
      v(-0.3em)
      grid(
        columns: (1fr, auto, 1fr),
        align: (left + horizon, center + horizon, right + horizon),
        if logo-footer != none { image(logo-footer, height: 0.62cm) } else {
          text(size: 7.5pt, fill: em-muted)[EdgeMind S.A.S.]
        },
        text(size: 7.5pt, fill: em-muted)[Comprendre aujourd'hui, optimiser demain],
        text(size: 8pt, fill: em-logo-blue)[
          #text(weight: "bold", fill: em-orange-dark)[#counter(page).get().first()] / #counter(page).final().first()
        ],
      )
    },
  )

  // Text settings
  set text(
    font: "Open Sans",
    size: 11pt,
    lang: lang,
    fill: em-ink,
    fallback: true,
  )

  // Paragraph settings
  set par(
    justify: true,
    leading: 0.65em,
    spacing: 1.2em,
    first-line-indent: 0pt,
  )

  // Heading numbering
  set heading(numbering: "1.1")

  // Outline (TOC) styling - level 1 bold orange, level 2 blue (matching headings)
  show outline.entry: _em-outline-entry
  show outline.entry.where(level: 1): it => {
    text(fill: em-logo-orange, weight: "bold")[#it]
  }
  show outline.entry.where(level: 2): it => {
    text(fill: em-logo-blue)[#it]
  }

  // Default outline title + depth. Spacing below the title is handled by the
  // `heading.where(outlined: false)` show rule below so it does not clash with
  // the regular level-1 heading rule.
  set outline(
    title: [Table des matières],
    depth: 2,
  )

  // Heading level 1 (outlined — regular chapters): number in a blue disc,
  // orange title, short grey rule, new page
  show heading.where(level: 1, outlined: true): it => {
    pagebreak(weak: true)
    let label = stack(dir: ttb, spacing: 7pt,
      text(size: 21pt, weight: "extrabold", fill: em-logo-orange, it.body),
      rect(width: 2cm, height: 3.5pt, radius: 2pt, fill: em-grey))
    block(above: 2em, below: 1.2em,
      if it.numbering != none {
        grid(columns: (auto, 1fr), column-gutter: 12pt, align: horizon,
          box(width: 1.15cm, height: 1.15cm, radius: 50%, fill: em-gradient,
            align(center + horizon, text(size: 15pt, weight: "extrabold", fill: em-paper, counter(heading).display()))),
          label)
      } else { label })
  }

  // Heading level 1 (unoutlined — outline title): orange 24pt, generous
  // spacing below. NOTE: the block's own `below:` is absorbed by the heading
  // layout in this context, so we emit an explicit non-weak `v()` after the
  // block to reliably create the gap before the TOC entries.
  show heading.where(level: 1, outlined: false): it => {
    block(above: 2em)[
      #text(size: 24pt, weight: "bold", fill: em-logo-orange)[#it.body]
    ]
    v(40pt, weak: false)
  }

  // Heading level 2: blue 16pt
  show heading.where(level: 2): it => {
    block(above: 1.4em, below: 0.8em)[
      #text(size: 16pt, weight: "bold", fill: em-logo-blue)[
        #if it.numbering != none {
          text(fill: em-logo-orange, counter(heading).display())
          h(0.6em)
        }
        #it.body
      ]
    ]
  }

  // Heading level 3: black 12pt bold
  show heading.where(level: 3): it => {
    // Same gap to the content as level 2: Typst scales em by 1.2 in level 2
    // headings and by 1 in level 3, hence 1.2 x 0.8em.
    block(above: 1.4em, below: 0.96em)[
      #text(size: 12pt, weight: "bold")[
        #if it.numbering != none {
          counter(heading).display()
          h(0.5em)
        }
        #it.body
      ]
    ]
  }

  // Lists: dashes on paper documents (dots are for slides), orange then grey
  set list(marker: (text(fill: em-logo-orange, weight: "bold", "-"), text(fill: em-muted, weight: "bold", "-")), indent: 0.6em, body-indent: 0.6em)

  // A list stays close to the sentence that introduces it (usually ending
  // with a colon): small gap above, regular paragraph gap below.
  show list: set block(above: 0.7em)
  show enum: set block(above: 0.7em)

  // Figures and tables: force full "Figure" word for both captions and refs
  // (Typst's French locale would otherwise abbreviate references to "Fig.").
  set figure(supplement: [Figure])
  show figure.where(kind: table): set figure(supplement: [Tableau])

  // Allow figures (especially large tables) to break across pages
  show figure: set block(breakable: true)

  // Captions: bold supplement + number, then body in regular weight
  // The caption sits under the figure or the table (Typst default position).
  show figure.caption: it => {
    text(size: 9pt, fill: em-muted)[
      #text(weight: "bold", fill: em-logo-blue)[#it.supplement #it.counter.display(it.numbering).] #it.body
    ]
  }

  // ============================================================
  // Title page
  // ============================================================
  _em-cover(
    style: cover-style,
    kind: kind,
    title: title,
    subtitle: subtitle,
    abstract: abstract,
    meta: (
      ..if authors != none {
        (("Auteurs", if type(authors) == array { authors.join(", ") } else { authors }),)
      },
      ("Date", date),
      ("Version", version),
      ..if ref-customer != none {
        ((if customer != none { "Référence " + customer } else { "Référence client" }, ref-customer),)
      },
      ("Référence EdgeMind", ref-edgemind),
    ),
    logo: logo-left,
    logo-white: logo-left-white,
    logo-client: logo-right,
    logo-client-height: logo-right-height,
    legal: align(center, par(leading: 0.3em)[
      #text(size: 6pt, weight: "bold")[
        #text(fill: em-logo-blue)[Edge]#text(fill: em-logo-orange)[Mind] - 23 rue du Départ, Boîte 37, 75014 Paris
      ]
      #linebreak()
      #text(size: 6pt, fill: em-muted)[
        Société par Actions Simplifiée au capital de 10000 € - R.C.S. Paris - SIRET : 799 582 945 00017 / APE : 7022Z
      ]
    ]),
  )

  // Reset page and heading counters for the body
  counter(page).update(1)
  counter(heading).update(0)

  // Bibliography configuration (optional)
  if bibliography-file != none {
    set bibliography(
      title: bibliography-title,
      style: bibliography-style,
    )
  }

  // Tables: white bold header text (the helpers fill the header row in
  // blue), striped body, no justification. Set after the title page so that
  // its metadata table keeps its own layout.
  set table(fill: em-table-fill, stroke: em-table-stroke)
  show table.cell.where(y: 0): set text(weight: "bold", fill: white)
  show table: set par(justify: false)

  // ============================================================
  // Document body
  // ============================================================
  body
}

// ============================================================
// Helpers: simple tables (Phase 2)
// ============================================================

// Glossary: two-column table (Term / Definition)
#let propal-glossary(entries, caption: "Vocabulaire technique employé dans ce document.") = {
  figure(
    caption: caption,
    table(
      columns: (auto, 1fr),
      align: (left + horizon, left + horizon),
      stroke: propal-table-stroke,
      inset: (x: 9pt, y: 6.5pt),

      table.header(
        table.cell(fill: propal-table-header-fill)[*Terme*],
        table.cell(fill: propal-table-header-fill)[*Signification*],
      ),

      ..entries.map(e => {
        let term = if type(e) == dictionary { e.at("term") } else { e.at(0) }
        let definition = if type(e) == dictionary { e.at("definition") } else { e.at(1) }
        ([#term], [#definition])
      }).flatten(),
    ),
  )
}

// Lots: three-column table (#Lot / Lot / Description)
#let propal-lots(lots, caption: "Lotissement proposé.") = {
  figure(
    caption: caption,
    table(
      columns: (auto, auto, 1fr),
      align: (left + horizon, left + horizon, left + horizon),
      stroke: propal-table-stroke,
      inset: (x: 9pt, y: 6.5pt),

      table.header(
        table.cell(fill: propal-table-header-fill)[*\#*],
        table.cell(fill: propal-table-header-fill)[_Lot_],
        table.cell(fill: propal-table-header-fill)[Description],
      ),

      ..lots.map(l => {
        let id = if type(l) == dictionary { l.at("id") } else { l.at(0) }
        let name = if type(l) == dictionary { l.at("name") } else { l.at(1) }
        let desc = if type(l) == dictionary { l.at("description") } else { l.at(2) }
        ([#id], [#name], desc)
      }).flatten(),
    ),
  )
}

// Deliverables: two-column table (Livrable / Description)
#let propal-deliverables(items, caption: "Livrables contractuels.") = {
  figure(
    caption: caption,
    table(
      columns: (auto, 1fr),
      align: (left + horizon, left + horizon),
      stroke: propal-table-stroke,
      inset: (x: 9pt, y: 6.5pt),

      table.header(
        table.cell(fill: propal-table-header-fill)[*Livrable*],
        table.cell(fill: propal-table-header-fill)[*Description*],
      ),

      ..items.map(i => {
        let id = if type(i) == dictionary { i.at("id") } else { i.at(0) }
        let desc = if type(i) == dictionary { i.at("description") } else { i.at(1) }
        ([#id], desc)
      }).flatten(),
    ),
  )
}

// Tasks: four-column table (#T / Description / Lot / UO) with auto total
#let propal-tasks(tasks, caption: "Actions de développement prévues et UO associées (en jours).", show-total: true, unit-label: "UO (en jours)") = {
  let total = tasks.fold(0.0, (acc, t) => {
    let uo = if type(t) == dictionary { t.at("uo") } else { t.at(3) }
    let v = if type(uo) == str { float(uo) } else { float(uo) }
    acc + v
  })

  figure(
    caption: caption,
    table(
      columns: (auto, 1fr, auto, auto),
      align: (right + horizon, left + horizon, left + horizon, right + horizon),
      stroke: propal-table-stroke,
      inset: (x: 9pt, y: 6.5pt),

      table.header(
        table.cell(fill: propal-table-header-fill)[*\#T*],
        table.cell(fill: propal-table-header-fill)[_Tâche_],
        table.cell(fill: propal-table-header-fill)[_Lot_],
        table.cell(fill: propal-table-header-fill)[#unit-label],
      ),

      ..tasks.enumerate().map(((idx, t)) => {
        let id = if type(t) == dictionary and "id" in t { t.at("id") } else { str(idx + 1) }
        let desc = if type(t) == dictionary { t.at("description") } else { t.at(1) }
        let lot = if type(t) == dictionary { t.at("lot") } else { t.at(2) }
        let uo = if type(t) == dictionary { t.at("uo") } else { t.at(3) }
        ([#id], desc, [#lot], [#_fmt-num(uo, decimals: 2)])
      }).flatten(),

      ..if show-total {
        (
          table.cell(fill: propal-table-total-fill, colspan: 3)[*Total général*],
          table.cell(fill: propal-table-total-fill, align: right + horizon)[*#_fmt-num(total, decimals: 2)*],
        )
      } else { () },
    ),
  )
}

// ============================================================
// Helpers: composite (Phase 3)
// ============================================================

// Resources: people cards with photo, name, role, bio
#let propal-resources(people, photo-width: 3.5cm) = {
  for person in people {
    let photo = if type(person) == dictionary and "photo" in person { person.at("photo") } else { none }
    let name = if type(person) == dictionary { person.at("name") } else { person.at(0) }
    let role = if type(person) == dictionary { person.at("role") } else { person.at(1) }
    let bio = if type(person) == dictionary { person.at("bio") } else { person.at(2) }

    block(breakable: false)[
      #grid(
        columns: (photo-width, 1fr),
        column-gutter: 1em,
        align: (center + top, left + top),

        if photo != none {
          image(photo, width: photo-width)
        } else {
          // Silhouette placeholder
          rect(
            width: photo-width,
            height: photo-width * 1.2,
            fill: em-grey.lighten(30%),
            stroke: 0.5pt + em-grey,
            radius: 3pt,
          )[
            #align(center + horizon)[
              #text(size: 10pt, fill: em-grey.darken(40%))[photo]
            ]
          ]
        },

        [
          #text(weight: "bold", size: 13pt, fill: em-logo-blue)[#name] \
          #text(weight: "bold", fill: em-logo-orange)[#role] \
          #v(0.3em)
          #bio
        ],
      )
    ]
    v(1em)
  }
}

// Commercial offer (synthesis): #Lot / Lot / UO / (Amount)
// show-amount: false hides the amount column (useful for UO-only summary tables)
#let propal-commercial-offer(
  lots,
  rate: none,
  currency: "€",
  unit-label: "UO (en jours)",
  amount-label: "Montant (€ HT)",
  caption: "Montant de l'offre.",
  show-total: true,
  show-amount: auto,
) = {
  // Auto-detect whether to show amount column
  let has-amounts = lots.any(l => {
    (type(l) == dictionary and "amount" in l and l.at("amount") != none) or (type(l) == array and l.len() >= 4 and l.at(3) != none)
  })
  let show-amount-col = if show-amount == auto {
    rate != none or has-amounts
  } else { show-amount }
  // Compute amounts if rate provided
  let enriched = lots.map(l => {
    let id = if type(l) == dictionary { l.at("id") } else { l.at(0) }
    let name = if type(l) == dictionary { l.at("name") } else { l.at(1) }
    let uo = if type(l) == dictionary { l.at("uo") } else { l.at(2) }
    let amount = if type(l) == dictionary and "amount" in l {
      l.at("amount")
    } else if l.len() >= 4 {
      l.at(3)
    } else if rate != none {
      float(uo) * float(rate)
    } else {
      none
    }
    (id: id, name: name, uo: float(uo), amount: amount)
  })

  let total-uo = enriched.fold(0.0, (acc, l) => acc + l.uo)
  let total-amount = enriched.fold(0.0, (acc, l) => {
    if l.amount != none { acc + float(l.amount) } else { acc }
  })

  let columns = if show-amount-col { (auto, 1fr, auto, auto) } else { (auto, 1fr, auto) }
  let alignments = if show-amount-col {
    (left + horizon, left + horizon, right + horizon, right + horizon)
  } else {
    (left + horizon, left + horizon, right + horizon)
  }

  figure(
    caption: caption,
    table(
      columns: columns,
      align: alignments,
      stroke: propal-table-stroke,
      inset: (x: 9pt, y: 6.5pt),

      table.header(
        table.cell(fill: propal-table-header-fill)[*\#Lot*],
        table.cell(fill: propal-table-header-fill)[_Lot_],
        table.cell(fill: propal-table-header-fill)[#unit-label],
        ..if show-amount-col {
          (table.cell(fill: propal-table-header-fill)[#amount-label],)
        } else { () },
      ),

      ..enriched.map(l => {
        let row = (
          [#l.id],
          [#l.name],
          [#_fmt-num(l.uo, decimals: 2)],
        )
        if show-amount-col {
          row + ([#_fmt-currency(l.amount, currency: currency)],)
        } else { row }
      }).flatten(),

      ..if show-total {
        let row = (
          table.cell(fill: propal-table-total-fill)[*Total général*],
          table.cell(fill: propal-table-total-fill)[],
          table.cell(fill: propal-table-total-fill, align: right + horizon)[*#_fmt-num(total-uo, decimals: 2)*],
        )
        if show-amount-col {
          row + (table.cell(fill: propal-table-total-fill, align: right + horizon)[*#_fmt-currency(total-amount, currency: currency)*],)
        } else { row }
      } else { () },
    ),
  )
}

// Commercial offer (detailed): grouped by lot with tasks
#let propal-commercial-offer-detailed(
  tasks,
  rate: none,
  currency: "€",
  effort-label: "Effort (en j)",
  amount-label: "Montant (€ HT)",
  caption: "Offre commerciale détaillée pour chaque lot.",
) = {
  let enriched = tasks.map(t => {
    let lot = if type(t) == dictionary { t.at("lot") } else { t.at(0) }
    let desc = if type(t) == dictionary { t.at("description") } else { t.at(1) }
    let effort = if type(t) == dictionary { t.at("effort") } else { t.at(2) }
    let amount = if type(t) == dictionary and "amount" in t {
      t.at("amount")
    } else if type(t) == array and t.len() >= 4 {
      t.at(3)
    } else if rate != none {
      float(effort) * float(rate)
    } else {
      none
    }
    (lot: lot, description: desc, effort: float(effort), amount: amount)
  })

  figure(
    caption: caption,
    table(
      columns: (auto, 1fr, auto, auto),
      align: (left + horizon, left + horizon, right + horizon, right + horizon),
      stroke: propal-table-stroke,
      inset: (x: 9pt, y: 6.5pt),

      table.header(
        table.cell(fill: propal-table-header-fill)[_Lot_],
        table.cell(fill: propal-table-header-fill)[_Tâche_],
        table.cell(fill: propal-table-header-fill)[#effort-label],
        table.cell(fill: propal-table-header-fill)[#amount-label],
      ),

      ..enriched.map(t => (
        [#t.lot],
        t.description,
        [#_fmt-num(t.effort, decimals: 2)],
        [#_fmt-currency(t.amount, currency: currency)],
      )).flatten(),
    ),
  )
}

// Billing schedule: Milestone / % / Amount
#let propal-billing-schedule(
  milestones,
  currency: "€",
  caption: "Échéances de facturation.",
) = {
  figure(
    caption: caption,
    table(
      columns: (1fr, auto, auto),
      align: (left + horizon, right + horizon, right + horizon),
      stroke: propal-table-stroke,
      inset: (x: 9pt, y: 6.5pt),

      table.header(
        table.cell(fill: propal-table-header-fill)[_Échéance_],
        table.cell(fill: propal-table-header-fill)[% Facturation],
        table.cell(fill: propal-table-header-fill)[Montant (€ HT)],
      ),

      ..milestones.map(m => {
        let label = if type(m) == dictionary { m.at("label") } else { m.at(0) }
        let percent = if type(m) == dictionary { m.at("percent") } else { m.at(1) }
        let amount = if type(m) == dictionary { m.at("amount") } else { m.at(2) }
        (label, [#percent%], [#_fmt-currency(amount, currency: currency)])
      }).flatten(),
    ),
  )
}

// Offer validity: bold sentence
#let propal-offer-validity(date) = {
  block(above: 1em, below: 1em)[
    #text(weight: "bold")[Cette offre est valable jusqu'au #date.]
  ]
}

// Timeline: matrix of lot x period with intensity-colored cells
//
// tasks: array of (id, name, values) where values is aligned with periods
//        e.g. ("L01", "Pilotage", (0.5, 0.5, 0.5, ...))
// periods: array of period labels (months, weeks, etc.)
// granularity: "month" | "week" (affects header rotation)
#let propal-timeline(
  tasks,
  periods,
  granularity: "month",
  caption: "Planning prévisionnel.",
  id-label: "T#",
  name-label: "Tâche",
) = {
  let rotate-headers = granularity == "week"
  // Weekly headers are rotated 90deg; cells still need enough width for values like "2,75"
  let period-col = if rotate-headers { 2.6em } else { auto }

  figure(
    caption: caption,
    table(
      columns: (auto, 1fr) + (period-col,) * periods.len(),
      align: (left + horizon, left + horizon) + (center + horizon,) * periods.len(),
      stroke: propal-grid-stroke,
      fill: none,
      inset: 5pt,

      table.header(
        table.cell(fill: propal-table-header-fill)[#id-label],
        table.cell(fill: propal-table-header-fill)[#name-label],
        ..periods.map(p => {
          table.cell(fill: propal-table-header-fill)[
            #if rotate-headers {
              rotate(-90deg, reflow: true)[#text(size: 8pt)[#p]]
            } else {
              text(size: 8pt)[#p]
            }
          ]
        }),
      ),

      ..tasks.map(t => {
        let id = if type(t) == dictionary { t.at("id") } else { t.at(0) }
        let name = if type(t) == dictionary { t.at("name") } else { t.at(1) }
        let values = if type(t) == dictionary { t.at("values") } else { t.at(2) }
        (
          [#id],
          [#name],
          ..values.map(v => {
            table.cell(fill: _timeline-fill(v))[
              #if v == none or v == "" or v == 0 { [] } else { _fmt-num(v, decimals: 2) }
            ]
          }),
        )
      }).flatten(),
    ),
  )
}
