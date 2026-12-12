#import "../helpers/lib.typ": *

// ==========================================================
// LOCAL HELPERS FOR REPORT PREPARATION (PLACEHOLDERS)
// ==========================================================

#let fig-placeholder(title, notes: none, height: 6.5cm) = rect(
  width: 100%,
  height: height,
  fill: luma(248),
  stroke: (paint: luma(150), thickness: 0.8pt, dash: "dashed"),
  radius: 3pt,
  inset: 12pt,
  align(center + horizon)[
    #stack(
      dir: ttb,
      spacing: 6pt,
      text(weight: "bold", fill: luma(70))[Placeholder: #title],
      ..if notes != none {
        (text(size: 9pt, fill: luma(105))[#notes],)
      } else { () },
    )
  ],
)

#let prep-note(title, body) = block(
  width: 100%,
  fill: rgb(250, 250, 252),
  stroke: (left: 3pt + luma(140), rest: 0.4pt + luma(210)),
  radius: 2pt,
  inset: 10pt,
  [
    #text(weight: "bold", size: 10pt, fill: luma(60))[#title]

    #set text(size: 10pt, fill: luma(70))
    #set par(spacing: 8pt)
    #body
  ],
)

= Task Description

The objective of this laboratory exercise is to 



#figure(
  table(
    columns: (1.5fr, 0.7fr, 1.5fr, 1fr),
    align: (left, center, left, right),
    stroke: 0.5pt + luma(180),
    fill: (_, row) => if row == 0 { luma(230) } else if calc.odd(row) { luma(250) } else { none },
    inset: 6pt,
    table.header(

    ),
  
  ),
  caption: [],
) <tab:filter_specs>

