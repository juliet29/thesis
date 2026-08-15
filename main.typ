#set document(
  title: "AURA: Automated Universal floor plan Replication for Airflow and thermal analysis",
  author: ("Juliet Nwagwu Ume-Ezeoke", "Catherine Gorlé", "Rishee K. Jain"),
)
#set page(paper: "a4", margin: 2.5cm, numbering: "1")
#set text(font: "New Computer Modern", size: 11pt, lang: "en", region: "us")
#set par(justify: true, first-line-indent: (amount: 1.2em, all: true))
#set heading(numbering: "1.1")

#show figure.caption: set text(size: 9pt)
#show figure: set block(breakable: false)

#align(center)[
  #text(size: 17pt, weight: "bold")[
    AURA: Automated Universal floor plan Replication for Airflow and thermal analysis
  ]

  #v(0.6em)
  #text(size: 11pt)[
    Juliet Nwagwu Ume-Ezeoke, Catherine Gorlé, Rishee K. Jain
  ]

  #v(0.2em)
  #text(size: 9pt, style: "italic")[
    Department of Civil and Environmental Engineering, Stanford University, Stanford, California, USA
  ]

  #v(0.2em)
  #text(size: 9pt)[#link("mailto:jnwagwu@stanford.edu")[jnwagwu\@stanford.edu]]
]

#v(1em)


#v(1em)


#include "/chapters/intro/intro.typ"
#include "/chapters/ch1/main.typ"
#include "/chapters/ch2/main.typ"
#include "/chapters/ch3/main.typ"
#include "/chapters/ch4/main.typ"


// Appendix: restart heading numbering with letters
#counter(heading).update(0)
#set heading(numbering: "A.1")

#include "/chapters/title/appendix.typ"

#bibliography("dissert.bib", style: "elsevier-vancouver", title: "References")
