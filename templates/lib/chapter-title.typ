#let chapter-short = state("chapter-short", none)
#let chapter-subtitle = state("chapter-subtitle", none)
#let on-chapter-title-page = state("on-chapter-title-page", false)

#let chapter-meta(subtitle: none, short: none) = {
  chapter-short.update(short)
  chapter-subtitle.update(subtitle)
}

#let chapter-title(it) = {
  on-chapter-title-page.update(true)
  pagebreak(weak: true)
  set align(center)
  v(1fr)
  {
    set text(size: 28pt, weight: "bold")
    it
  }
  context {
    let subtitle = chapter-subtitle.get()
    if subtitle != none and subtitle != "" {
      v(0.8em)
      text(size: 15pt, style: "italic", subtitle)
    }
  }
  v(2fr)
  on-chapter-title-page.update(false)
  pagebreak(weak: true)
}
