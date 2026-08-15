#let committee-page(
  title: none,
  author: none,
  degree: none,
  program: none,
  examining-committee: (),
  additional-committee: (),
) = [
  // The following individuals certify that they have read, and recommend to the
  // Faculty of Graduate and Postdoctoral Studies for acceptance, the dissertation
  // entitled:
  //
  // #text(title, weight: "bold")
  //
  // submitted by #text(author, weight: "bold") in partial fulfilment of the
  // requirements for the degree of #degree in #program.
  //
  #v(1em)
  #text("Reading Committee:", weight: "bold")

  #(
    examining-committee
      .map(member => [
        #text(member.name, weight: "bold"), #member.title, #member.department,
        #member.institution \
        #member.role
        #v(0.1em)
      ])
      .join()
  )

  #if additional-committee.len() > 0 [
    #v(1em)
    #text("Additional Supervisory Committee Members:", weight: "bold")

    #(
      additional-committee
        .map(member => [
          #text(member.name, weight: "bold"), #member.title, #member.department,
          #member.institution \
          #member.role
          #v(0.1em)
        ])
        .join()
    )
  ]
]
