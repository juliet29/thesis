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

#block(inset: (x: 1.5em))[
  #align(center)[*Abstract*]

  Despite its importance for natural cooling, natural ventilation is rarely considered in building thermal optimization. Reduced-order ventilation models, such as EnergyPlus's Airflow Network, enable rapid assessment of thermal performance, making them valuable tools for designing naturally ventilated buildings. However, their adoption has been limited because creating Airflow Network models requires manually replicating building layouts. Moreover, compared to other interventions affecting thermal performance, building layouts have received little attention in optimization studies.

  We introduce AURA, a workflow for the rapid assessment of the ventilation and thermal performance of candidate floor-plan layouts at the early design stage. AURA consists of two open-source Python components: `svg2plan`, which reconciles rough vector sketches into simulation-ready geometry, and `plan2eplus`, which authors Airflow Network-enabled EnergyPlus models. In a case study of three apartment plans, switching between layouts shifted the space-averaged flow rate by 0.29~m³/s and the plan-averaged temperature by 0.32~°C over a cooling season, effects comparable to or larger than those of the tested ±30% window-size perturbations and construction-set changes. Adjustments to door operation, which effectively alter the functional layout, produced the largest single-intervention effect (up to 0.88~°C). While drawn from a narrow case study, these findings suggest that layout is worth examining more closely in early-stage analysis of naturally cooled buildings.

  #v(0.5em)
  *Keywords:* Building performance simulation; Smart ventilation; Natural ventilation; Early-stage design; Low carbon buildings; Energy efficiency
]

#v(1em)

#include "sections/01_intro.typ"

#include "sections/methods/020_methods.typ"
#include "sections/methods/021_svg2plan.typ"
#include "sections/methods/022_plan2eplus.typ"
#include "sections/methods/023_caseStudy.typ"

#include "sections/results/030_validation.typ"
#include "sections/results/031_svgResults.typ"
#include "sections/results/032_eplusResults.typ"

#include "sections/04_conclusion.typ"

#heading(numbering: none)[Acknowledgments]
The authors gratefully acknowledge Dr. Alissa Cooperman for her support in obtaining the floor plans used in this study and Dr. Zheng Yang for his assistance in reviewing the manuscript.

// Appendix: restart heading numbering with letters
#counter(heading).update(0)
#set heading(numbering: "A.1")
#include "sections/05_appendix.typ"

#bibliography("_PhD.bib", style: "elsevier-vancouver", title: "References")
