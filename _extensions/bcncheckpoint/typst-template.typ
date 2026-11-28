// =====================================================================
//  BCN Checkpoint · Plantilla d'informe PDF (Typst)
// =====================================================================

// Paleta corporativa (només blaus)
#let bcn-blau        = rgb("#0533CD")
#let bcn-blau-fosc   = rgb("#021F80")
#let bcn-blau-menu   = rgb("#4E6ECC")
#let bcn-blau-cel    = rgb("#42A7D6")
#let bcn-blau-enllac = rgb("#2EA3F2")
#let bcn-blau-clar   = rgb("#DCE4FB")
#let bcn-blau-pal    = rgb("#F2F5FE")
#let bcn-cel-clar    = rgb("#E4F3FA")
#let bcn-text        = rgb("#333333")
#let bcn-gris        = rgb("#666666")
#let bcn-gris-clar   = rgb("#E7E7E8")

#let bcn-font-titols = ("Poppins", "Open Sans")
#let bcn-font-text   = ("Open Sans",)

// Components reutilitzables (cridables des del .qmd amb ```{=typst})
#let bcn-caixa(body, color: bcn-blau, fons: bcn-blau-pal) = block(
  width: 100%, fill: fons, inset: (x: 12pt, y: 10pt), radius: 4pt,
  stroke: (left: 4pt + color), body)

#let bcn-kpi(xifra, etiqueta, color: bcn-blau) = block(
  width: 100%, inset: 10pt, radius: 4pt,
  stroke: (top: 3pt + color, rest: 0.5pt + bcn-gris-clar))[
  #text(font: bcn-font-titols, weight: "bold", size: 20pt, fill: color)[#xifra] \
  #text(size: 8.5pt, fill: bcn-gris)[#etiqueta]
]

#let article(
  title: none,
  subtitle: none,
  authors: none,
  date: none,
  abstract: none,
  abstract-title: none,
  lang: "ca",
  region: "ES",
  font: bcn-font-text,
  fontsize: 10.5pt,
  sectionnumbering: none,
  toc: false,
  toc_title: none,
  toc_depth: none,
  doc,
) = {
  set document(title: title)
  set text(lang: lang, region: region, font: font, size: fontsize, fill: bcn-text)
  set par(justify: true, leading: 0.7em, spacing: 1.1em)

  // ---------- Pàgina ----------
  set page(
    paper: "a4",
    margin: (top: 2.6cm, bottom: 2.2cm, x: 2.2cm),
    header: context {
      if counter(page).get().first() > 1 [
        #grid(columns: (1fr, auto), align: (left + horizon, right + horizon),
          image("logo.png", height: 0.75cm),
          text(size: 8pt, fill: bcn-gris)[#title])
        #v(-4pt)
        #line(length: 100%, stroke: 2pt + bcn-blau-menu)
        #v(-11.5pt)
        #line(length: 100%, stroke: 1pt + bcn-blau-cel)
      ]
    },
    footer: context {
      if counter(page).get().first() > 1 [
        #set text(size: 8pt, fill: bcn-gris)
        #grid(columns: (1fr, auto),
          [BCN Checkpoint · Homes · Sexualitat · Salut],
          text(fill: bcn-blau, weight: "bold")[#counter(page).display()])
      ]
    },
  )

  // ---------- Títols ----------
  set heading(numbering: sectionnumbering)
  show heading: set text(font: bcn-font-titols, fill: bcn-blau, weight: "bold")
  show heading.where(level: 1): it => {
    v(0.8em)
    block(below: 0.8em)[
      #text(size: 17pt)[#it]
      #v(-6pt)
      #line(length: 100%, stroke: 2.5pt + bcn-blau-clar)
    ]
  }
  show heading.where(level: 2): set text(size: 13pt, fill: bcn-blau-fosc)
  show heading.where(level: 3): set text(size: 11pt, fill: bcn-blau-menu)

  // ---------- Elements ----------
  show link: set text(fill: bcn-blau)
  show ref: set text(fill: bcn-blau)
  show raw.where(block: true): block.with(fill: bcn-blau-pal, inset: 8pt, radius: 3pt, width: 100%)
  show raw: set text(font: "DejaVu Sans Mono", size: 8.5pt)
  set list(marker: text(fill: bcn-blau)[•])
  set enum(numbering: n => text(fill: bcn-blau, weight: "bold")[#n.])
  show figure.caption: set text(size: 9pt, fill: bcn-gris)

  // Taules: capçalera blava, files alternes
  set table(
    stroke: (x, y) => (bottom: 0.5pt + bcn-gris-clar),
    fill: (x, y) => if y == 0 { bcn-blau } else if calc.even(y) { bcn-blau-pal },
    inset: (x: 7pt, y: 5pt),
  )
  show table.cell.where(y: 0): set text(fill: white, weight: "bold", font: bcn-font-titols, size: 9pt)
  show table: set text(size: 9.5pt)

  // ---------- Portada ----------
  page(margin: 0pt, header: none, footer: none)[
    #block(width: 100%, height: 62%, fill: bcn-blau, inset: (x: 2.2cm, top: 2cm, bottom: 0cm))[
      #image("logo-blanc.png", height: 2.2cm)
      #v(1fr)
      #set par(justify: false)
      #text(font: bcn-font-titols, weight: "bold", size: 28pt, fill: white)[#title]
      #if subtitle != none {
        v(0.4em)
        text(font: bcn-font-titols, weight: "medium", size: 14pt, fill: bcn-blau-clar)[#subtitle]
      }
      #v(1.6cm)
    ]
    #v(-1.2em)
    #block(width: 100%, height: 8pt, fill: bcn-blau-menu)
    #v(-1.2em)
    #block(width: 100%, height: 8pt, fill: bcn-blau-cel)
    #block(inset: (x: 2.2cm, top: 1.2cm))[
      #if authors != none and authors != () {
        for a in authors [
          #text(weight: "bold", size: 11pt)[#a.name] \
          #if a.affiliation != [] { text(fill: bcn-gris, size: 9.5pt)[#a.affiliation] }
          #v(0.4em)
        ]
      }
      #if date != none { v(0.6em); text(fill: bcn-blau, weight: "semibold")[#date] }
      #if abstract != none {
        v(1.2em)
        bcn-caixa[#text(weight: "bold", fill: bcn-blau)[#abstract-title] \ #abstract]
      }
    ]
    #place(bottom + left, dx: 2.2cm, dy: -1.2cm,
      text(size: 8pt, fill: bcn-gris)[BCN Checkpoint · Projecte dels NOMS-Hispanosida · Comte Borrell 164-166, 08015 Barcelona])
  ]

  counter(page).update(1)

  if toc {
    block(below: 2em)[
      #show outline.entry.where(level: 1): set text(weight: "bold", fill: bcn-blau)
      #outline(title: if toc_title == none { auto } else { toc_title }, depth: toc_depth, indent: 1.2em)
    ]
    pagebreak()
  }

  doc
}

