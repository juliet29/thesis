#import "title-page.typ": title-page
#import "committee-page.typ": committee-page
#import "chapter-title.typ": chapter-title, chapter-short, on-chapter-title-page

// All arguments are named because there are too many of them.
// Typst makes named arguments optional, so I have filled all non-optional
// arguments with `lorem` text to make the user aware that they need to put
// their own content in there.
#let thesis(
  title: [Thesis Title],
  author: "Your Name",
  previous-degrees: (),
  degree: "Your Degree",
  program: "Your Graduate Program",
  campus: "Your Campus",
  month: "Month",
  year: "Year",
  examining-committee: (
    (
      name: "Jane Doe",
      title: "Unemployed",
      department: "Department of Blindly Copying and Pasting",
      institution: "Example University",
      role: "Supervisor",
    ),
  ),
  additional-committee: (),
  abstract: lorem(350),
  lay-summary: lorem(150),
  preface: lorem(300),
  list-of-symbols: none,
  glossary: none,
  acknowledgments: none,
  dedication: none,
  // Bibliography is not optional even though it is `none` here. See the comment
  // below.
  bibliography: none,
  // appendices: none,
  body,
) = {
  // Whole document format
  set document(title: title, author: author)
  set page(width: 8.5in, height: 11in, number-align: right)
  set text(font: "New Computer Modern", size: 12pt)

  // Figure captions
  show figure.caption: set text(size: 10pt)
  show figure: set block(breakable: false)

  // See https://stackoverflow.com/a/79734315/17729094
  show ref: it => {
    let el = it.element
    if el == none or el.func() != heading or el.level != 2 or el.supplement != [Appendix] {
      return it
    }
    let lvl = counter(heading).at(el.location()).at(1)
    let body = el.supplement + numbering(" A", lvl)
    link(el.location(), body)
  }

  title-page(
    title: title,
    author: author,
    previous-degrees: previous-degrees,
    degree: degree,
    program: program,
    campus: campus,
    month: month,
    year: year,
  )

  set page(margin: (left: 1.25in, rest: 1in), numbering: "i")
  set par(justify: true)

  committee-page(
    title: title,
    author: author,
    degree: degree,
    program: program,
    examining-committee: examining-committee,
    additional-committee: additional-committee,
  )

  {
    show heading.where(level: 1): it => {
      pagebreak(weak: true)
      it
    }

    heading("Abstract")
    abstract

  // heading("Lay Summary")
  // lay-summary
  //
  // heading("Preface")
  // preface

  show outline: set heading(outlined: true)
  // Relative length indentation is needed because of the "Supplement" used for
  // appendices headings makes outline level 2 entries shift too much.
  outline(title: "Table of Contents", indent: 1.25em)

  context {
    let num-tables = query(
      figure.where(kind: table),
    ).len()

    if num-tables > 0 {
      outline(
        title: "List of Tables",
        target: figure.where(kind: table),
      )
    }

    let num-figures = query(
      figure.where(kind: image),
    ).len()

    if num-figures > 0 {
      outline(
        title: "List of Figures",
        target: figure.where(kind: image),
      )
    }
  }

  if list-of-symbols != none and list-of-symbols != [] {
    heading("List of Symbols")
    list-of-symbols
  }

  if glossary != none and glossary != [] {
    heading("Glossary")
    glossary
  }

  if acknowledgments != none and acknowledgments != [] {
    heading("Acknowledgments")
    acknowledgments
  }

  if dedication != none and dedication != [] {
    heading("Dedication")
    dedication
  }
  }

  set page(
    numbering: "1",
    header: context {
      if on-chapter-title-page.get() {
        none
      } else {
        let short = chapter-short.get()
        if short != none and short != "" {
          set text(size: 9pt, style: "italic")
          align(right, short)
        }
      }
    },
  )
  context counter(page).update(1)

  set heading(numbering: (..numbers) => {
    let levels = numbers.pos()
    if levels.len() == 1 {
      "Chapter " + str(levels.first()) + ":"
    } else {
      levels.map(str).join(".")
    }
  })
  {
    show heading.where(level: 1): chapter-title
    body
  }

  chapter-short.update(none)
  pagebreak(weak: true)

  // The bibliography is not optional, but using the same pattern as the other
  // non-optional sections (default to random refs to make users aware) would
  // require me to add an empty `refs.bib` file to the template, which I don't
  // want to do (and I don't know if it would work pulling from @preview
  // anyway).
  if bibliography == none or bibliography == [] {
    heading("Bibliography")
  }
  bibliography
}
}
