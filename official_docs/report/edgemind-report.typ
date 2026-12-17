// EdgeMind Report Template for Typst
// Based on edgemind-report.cls LaTeX class
// Version 1.0 - 2026-01-06

// EdgeMind Color Definitions (converted from CMYK to RGB using standard formula)
// Formula: R = 255 × (1-C) × (1-K), G = 255 × (1-M) × (1-K), B = 255 × (1-Y) × (1-K)
#let em-logo-blue = rgb("#1F416D")        // charter EMBlue (was #11416D, a CMYK conversion)
#let em-logo-orange = rgb(239, 123, 38)   // CMYK: 0.00, 0.61, 0.90, 0.00 → #EF7B26
#let em-grey = rgb(201, 212, 230)         // CMYK: 0.21, 0.17, 0.10, 0.00 → #C9D4E6
#let em-brown-light = rgb(163, 115, 65)   // CMYK: 0.25, 0.47, 0.75, 0.15 → #A37341
#let em-red = rgb(161, 0, 16)             // CMYK: 0.21, 1.00, 0.92, 0.14 → #A10010
#let em-brown = rgb(76, 0, 10)            // CMYK: 0.34, 1.00, 0.91, 0.55 → #4C000A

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

// Title-page block: optional image framed by partner logos.
// n logos: ceil(n/2) in the left column and the rest in the right one, at most 4
// per column; any remainder goes to rows below. Without an image, every logo goes
// to those rows, at most 4 per row.
#let cover-block(img, img-width, logos, logo-height, logo-width) = {
  let logo(path) = box(width: logo-width, height: logo-height,
    align(center + horizon, image(path, width: 100%, height: 100%, fit: "contain")))
  let row(paths) = if paths.len() > 0 {
    v(0.6em)
    for k in range(0, paths.len(), step: 4) {
      align(center, stack(dir: ltr, spacing: 1.5em, ..paths.slice(k, calc.min(k + 4, paths.len())).map(logo)))
      v(0.8em, weak: true)
    }
  }
  if img == none {
    return row(logos)
  }
  let nl = calc.min(calc.ceil(logos.len() / 2), 4)
  let nr = calc.min(logos.len() - nl, 4)
  let left = logos.slice(0, nl)
  let right = logos.slice(nl, nl + nr)
  let rest = logos.slice(nl + nr)
  let side = nl
  if side == 0 {
    image(img, width: img-width)
  } else {
    // The side columns spread their logos over the height of the image.
    layout(size => {
      let w = if type(img-width) == ratio { img-width * size.width } else { img-width }
      let h = measure(image(img, width: w)).height
      let column(paths) = block(height: h, stack(dir: ttb, spacing: 1fr, ..paths.map(logo)))
      grid(
        columns: (1fr, w, 1fr),
        column-gutter: 1em,
        align: center + horizon,
        column(left),
        image(img, width: w),
        column(right),
      )
    })
  }
  row(rest)
}

#let abstract-block(abstract) = block(
  width: 100%,
  inset: (x: 2em, y: 1em),
  align(left)[
    #text(weight: "bold")[Résumé]
    #par(leading: 0.5em, spacing: 1em, justify: true)[#abstract]
  ],
)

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

// Main template function
#let edgemind-report(
  // Document metadata
  title: "Document Title",
  subtitle: none,
  author: "Author Name",
  date: datetime.today().display("[day]/[month]/[year]"),
  version: "1.0",
  verif: none,

  // Title page: "full" (blue full-bleed title zone) or "light" (white page).
  // Both share the same grid: title, abstract and metadata do not move.
  cover-style: "full",
  // Small caps line above the title; none hides it.
  kind: "Rapport technique",
  // Running header text of the inner pages; auto reuses the title.
  header-title: auto,

  // Customer/Project references
  customer: "Client",
  ref-customer: none,
  ref-edgemind: "EM-RYYYYXXX",

  // Optional elements
  abstract: none,
  // false moves the abstract to the top of the page after the title page,
  // for a title page already filled by an image and partner logos.
  abstract-on-cover: true,
  // Optional executive summary ("Note de synthèse"): own page right after the
  // title page (and the abstract, if moved there), ended by a page break so the
  // table of contents starts on a fresh page.
  synthesis: none,
  synthesis-title: "Note de synthèse",
  title-image: none,
  title-image-width: 60%, // percentage of text width

  // Optional partner logos on the title page, e.g. the subscribers of a
  // collaborative project. With a title image they frame it: one column on
  // each side, the remainder in a row below. Without one they form a
  // centred row. Paths follow the same rule as the logos below.
  cover-logos: (),
  cover-logo-height: 1.1cm,
  cover-logo-width: 2.6cm, // every logo fits this box: equal visual weight

  // Logos (paths to image files)
  // IMPORTANT: Paths must be relative to your .typ document location, NOT this template file
  // Example: if your document is in official_docs/report/, use "../../logos/logo_edgemind_original.png"
  // Example: if your document is in projects/myreport/, use relative path to logos directory
  // TIP: Create symlinks in your document directory for easier path management
  logo-left: "../../logos/logo_edgemind_original.png",
  // White variant, used on the blue zone of the "full" title page.
  logo-left-white: "../../logos/logo_edgemind_original_white.png",
  logo-left-height: 2.5cm, // kept for compatibility; the title page fixes 2.3cm
  // Client or partner logo, bottom right of the title page.
  logo-right: none,
  logo-right-height: 1.6cm,

  // Footer logo (also relative to your document location)
  logo-footer: "../../logos/logo_edgemind_hz.png",

  // Bibliography settings (optional)
  // If provided, bibliography will be configured with EdgeMind styling
  bibliography-file: none,
  bibliography-title: "Références",
  bibliography-style: "ieee", // Options: "ieee", "apa", "chicago-author-date", etc.

  // Document body
  body
) = {

  // Page setup
  set page(
    paper: "a4",
    margin: (
      top: 2.25cm,
      bottom: 2.25cm,
      left: 2.5cm,
      right: 2.5cm
    ),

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

    // Footer: logo, tagline, page number
    footer: context {
      line(length: 100%, stroke: 0.6pt + em-grey)
      v(-0.3em)
      grid(
        columns: (1fr, auto, 1fr),
        align: (left + horizon, center + horizon, right + horizon),
        if logo-footer != none { image(logo-footer, height: 0.62cm) },
        text(size: 7.5pt, fill: em-muted)[Comprendre aujourd'hui, optimiser demain],
        text(size: 8pt, fill: em-logo-blue)[
          #text(weight: "bold", fill: em-orange-dark)[#counter(page).get().first()] / #counter(page).final().first()
        ],
      )
    }
  )

  // Text settings
  set text(
    font: "Open Sans",
    size: 11pt,
    lang: "fr",
    fill: em-ink,
    fallback: true
  )

  // Paragraph settings
  set par(
    justify: true,
    leading: 0.65em,
    spacing: 2em,
    first-line-indent: 0pt
  )

  // Heading settings
  set heading(numbering: "1.1")

  // Table of contents styling (outline): match heading colors (H1 + H2 in blue)
  show outline.entry: _em-outline-entry
  show outline.entry.where(level: 1): it => {
    text(fill: em-logo-orange, weight: "bold")[#it]
  }

  show outline.entry.where(level: 2): it => {
    text(fill: em-logo-blue)[#it]
  }

  // Default outline title + depth. The unoutlined level-1 heading used for
  // this title is styled via its dedicated `heading.where(outlined: false)`
  // rule below (generous spacing before entries).
  set outline(
    title: [Table des matières],
    depth: 2,
  )

  // Chapter style (level 1 headings, outlined — regular chapters): number in
  // a blue disc, orange title, short grey rule
  show heading.where(level: 1, outlined: true): it => {
    pagebreak(weak: true)
    let label = stack(dir: ttb, spacing: 7pt,
      text(size: 21pt, weight: "extrabold", fill: em-logo-orange, it.body),
      rect(width: 2cm, height: 3.5pt, radius: 2pt, fill: em-grey))
    block(above: 2em, below: 1.5em,
      if it.numbering != none {
        grid(columns: (auto, 1fr), column-gutter: 12pt, align: horizon,
          box(width: 1.15cm, height: 1.15cm, radius: 50%, fill: em-gradient,
            align(center + horizon, text(size: 15pt, weight: "extrabold", fill: em-paper, counter(heading).display()))),
          label)
      } else { label })
  }

  // Outline title (unoutlined level-1 heading): blue 24pt, generous spacing
  // below. NOTE: the block's own `below:` is absorbed by the heading layout
  // in this context, so we emit an explicit non-weak `v()` after the block
  // to reliably create the gap before the TOC entries.
  show heading.where(level: 1, outlined: false): it => {
    block(above: 2em)[
      #text(size: 24pt, weight: "bold", fill: em-logo-orange)[#it.body]
    ]
    v(40pt, weak: false)
  }

  // Section style (level 2 headings)
  show heading.where(level: 2): it => {
    block(
      above: 2.1em, // stays larger than the gap above level 3
      below: 1em,
      text(size: 16pt, weight: "bold", fill: em-logo-blue)[
        #if it.numbering != none {
          text(fill: em-logo-orange, counter(heading).display())
          h(0.6em)
        }
        #it.body
      ]
    )
  }

  // Subsection style (level 3 headings)
  show heading.where(level: 3): it => {
    // Same gap to the content as level 2: Typst scales em by 1.2 in level 2
    // headings and by 1 in level 3, hence 1.2 x 1em.
    block(
      above: 2.3em,
      below: 1.2em,
      text(size: 13pt, weight: "bold")[
        #if it.numbering != none {
          counter(heading).display()
          h(0.5em)
        }
        #it.body
      ]
    )
  }

  // Lists: dashes on paper documents (dots are for slides), orange then grey
  set list(marker: (text(fill: em-logo-orange, weight: "bold", "-"), text(fill: em-muted, weight: "bold", "-")), indent: 0.6em, body-indent: 0.6em)

  // A list stays close to the sentence that introduces it (usually ending
  // with a colon): small gap above, regular paragraph gap below.
  show list: set block(above: 0.7em)
  show enum: set block(above: 0.7em)

  // Figures: force full "Figure" word for both captions and references
  // (Typst's French locale would otherwise abbreviate references to "Fig.").
  set figure(supplement: [Figure])
  show figure.where(kind: table): set figure(supplement: [Tableau])

  // Allow figures (especially large tables) to break across pages
  show figure: set block(breakable: true)

  // Captions: bold supplement + number + ". ", then body in regular weight
  // Renders as: "Figure 1. Caption text"
  // The caption sits under the figure or the table (Typst default position).
  show figure.caption: it => {
    text(size: 9pt, fill: em-muted)[
      #text(weight: "bold", fill: em-logo-blue)[#it.supplement #it.counter.display(it.numbering).] #it.body
    ]
  }

  // --- Title Page ---
  _em-cover(
    style: cover-style,
    kind: kind,
    title: title,
    subtitle: subtitle,
    abstract: if abstract-on-cover { abstract },
    meta: (
      ("Auteurs", author),
      ..if verif != none { (("Vérificateur", verif),) },
      ("Date", date),
      ("Version", version),
      ..if ref-customer != none { (("Référence " + customer, ref-customer),) },
      ("Référence EdgeMind", ref-edgemind),
    ),
    logo: logo-left,
    logo-white: logo-left-white,
    logo-client: logo-right,
    logo-client-height: logo-right-height,
    extra: if title-image != none or cover-logos.len() > 0 {
      cover-block(title-image, title-image-width, cover-logos, cover-logo-height, cover-logo-width)
    },
    legal: align(center, par(leading: 0.3em)[
      #text(size: 6pt, weight: "bold")[
        #text(fill: em-logo-blue)[Edge]#text(fill: em-logo-orange)[Mind] - 23 rue du Départ, Boîte 37, 75014 Paris
      ]
      #linebreak()
      #text(size: 6pt, fill: em-muted)[
        Société par Actions Simplifiée au capital de 10000€ - R.C.S. Paris - SIRET : 799 582 945 00017 / APE : 7022Z
      ]
    ]),
  )

  // Reset page counter for main content
  counter(page).update(1)

  // Abstract moved off the title page: first thing of the main content
  if abstract != none and not abstract-on-cover {
    abstract-block(abstract)
  }

  // Executive summary on its own page; not numbered, not in the outline.
  if synthesis != none {
    heading(level: 1, numbering: none, outlined: false, synthesis-title)
    synthesis
    pagebreak(weak: true)
  }

  // Reset heading counter (in case document starts with H2)
  counter(heading).update(0)

  // Configure bibliography if provided
  if bibliography-file != none {
    set bibliography(
      title: bibliography-title,
      style: bibliography-style
    )
  }

  // Tables: blue header row with white bold text, striped body, light rules.
  // Set after the title page so that its metadata table keeps its own layout.
  set table(fill: em-table-fill, stroke: em-table-stroke, inset: (x: 9pt, y: 6.5pt))
  show table.cell.where(y: 0): set text(weight: "bold", fill: white)
  show table: set par(justify: false)

  // Document body
  body
}

// Example usage (commented out - uncomment to test):
/*
#show: edgemind-report.with(
  title: "Example Report Title",
  author: "John Doe",
  date: "06/01/2026",
  version: "1.0",
  customer: "Apple",
  ref-customer: "AAPL-2026-001",
  ref-edgemind: "EM-R2026001",
  abstract: [
    This is an example abstract for the EdgeMind report template.
    It demonstrates the layout and formatting of the title page.
  ],
  // logo-left: "logo_edgemind_original.png",
  // logo-right: "partner_logo.png",
)

= Introduction

This is the introduction chapter.

== Section Example

Some content here.

=== Subsection Example

More detailed content.

- Item one
- Item two
- Item three

= Second Chapter

More content follows...
*/
