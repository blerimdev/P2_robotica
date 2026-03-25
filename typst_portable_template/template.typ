#let doc-title = "Títol"
#let doc-short-title = doc-title
#let subject-code = "00000"
#let subject-name = "Assignatura"
#let subject-tutor = "Professor/a"
#let subject-link = true
#let academic-year = "Any acadèmic 2025-26"
#let degree = "Enginyeria Informàtica"
#let school = "Escola Politècnica Superior"
#let language = "ca"
#let authors = (
  (
    Nom: "Nom Cognom",
    Dni: "00000000X",
  ),
)

#let brand-blue = rgb("#005b96")
#let light-gray = rgb("#f3f4f6")
#let mid-gray = rgb("#666")

#let make-cover(
  title: doc-title,
  short-title: doc-short-title,
  authors: authors,
  subject: (
    Codi: subject-code,
    Nom: subject-name,
    Tutor: subject-tutor,
    Link: subject-link,
  ),
  year: academic-year,
  degree: degree,
  school: school,
) = [
  #set page(margin: (x: 2.2cm, y: 2.2cm), number-align: center)
  #set par(justify: true, leading: 0.7em)
  #set text(font: "Libertinus Serif", size: 11pt, lang: language)

  #align(center)[
    #v(0.8cm)
    #text(size: 18pt, weight: "bold", fill: brand-blue)[Universitat de les Illes Balears]
    #v(0.2cm)
    #text(size: 11pt, fill: mid-gray)[#school]
    #v(0.15cm)
    #text(size: 11pt, fill: mid-gray)[#degree]
  ]

  #v(2.2cm)

  #block(
    inset: 18pt,
    radius: 8pt,
    fill: light-gray,
    stroke: (paint: rgb("#d9dde3"), thickness: 0.8pt),
  )[
    #align(center)[
      #text(size: 22pt, weight: "bold")[#title]
      #if short-title != title [
        #v(0.15cm)
        #text(size: 11pt, style: "italic", fill: mid-gray)[#short-title]
      ]
    ]
  ]

  #v(1.2cm)

  #grid(
    columns: (1fr, 1fr),
    gutter: 16pt,
    [
      #block(inset: 14pt, radius: 6pt, stroke: (paint: rgb("#d9dde3"), thickness: 0.8pt))[
        #text(weight: "bold", fill: brand-blue)[Autors]
        #v(0.35cm)
        #for a in authors [
          #text(weight: "bold")[#a.Nom] \\
          #text(size: 10pt, fill: mid-gray)[DNI: #a.Dni]
          #if a != authors.at(-1) [#v(0.45cm)]
        ]
      ]
    ],
    [
      #block(inset: 14pt, radius: 6pt, stroke: (paint: rgb("#d9dde3"), thickness: 0.8pt))[
        #text(weight: "bold", fill: brand-blue)[Assignatura]
        #v(0.35cm)
        #text(weight: "bold")[#subject.Nom] \\
        #text(size: 10pt, fill: mid-gray)[Codi: #subject.Codi] \\
        #text(size: 10pt, fill: mid-gray)[Tutor: #subject.Tutor]
      ]
    ],
  )

  #v(1fr)

  #align(center)[
    #text(size: 10pt, fill: mid-gray)[#year]
  ]

  #pagebreak()
]

#let chapter(title) = context {
  pagebreak(weak: true)
  v(0.3cm)
  block(inset: 12pt, radius: 6pt, fill: light-gray)[
    text(size: 17pt, weight: "bold", fill: brand-blue)[#title]
  ]
  v(0.45cm)
}

#let task(num, statement) = [
  #chapter([Tasca #num])
  #block(inset: 12pt, radius: 6pt, fill: rgb("#fafafa"), stroke: (paint: rgb("#e5e7eb"), thickness: 0.8pt))[
    #emph[#statement]
  ]
  #v(0.45cm)
]

#let codeblock(lang: none, body) = block(
  inset: 10pt,
  radius: 6pt,
  fill: rgb("#fbfbfb"),
  stroke: (paint: rgb("#e5e7eb"), thickness: 0.8pt),
)[
  #raw(body, lang: lang, block: true)
]

#let report(body) = [
  #show heading.where(level: 1): it => [
    #v(0.6cm)
    #text(size: 17pt, weight: "bold", fill: brand-blue)[#it.body]
    #v(0.25cm)
  ]

  #show figure.caption: set text(size: 9.5pt, style: "italic")
  #set heading(numbering: none)
  #set page(numbering: "1")
  #make-cover()
  #body
]
