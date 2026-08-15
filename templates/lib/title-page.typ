#let title-page(
  title: none,
  author: none,
  previous-degrees: (),
  degree: none,
  program: none,
  campus: none,
  month: none,
  year: none,
) = [
  #set align(center + horizon)
  #set par(justify: false)

  #upper(title)

  #v(2em)
  // A DISSERTATION

  // #v(0em)
  A DISSERTATION \
  SUBMITTED TO THE DEPARTMENT OF #upper(program) \
  AND THE COMMITTEE ON GRADUATE STUDIES \
  OF STANFORD UNIVERSITY
  // #v(2em)

  #v(2em)
  IN PARTIAL FULFILLMENT OF THE REQUIREMENTS

  #v(2em)
  FOR THE DEGREE OF \
  #upper(degree)

  #v(3em)
  #upper(author) \
  #upper(month) #year
]
