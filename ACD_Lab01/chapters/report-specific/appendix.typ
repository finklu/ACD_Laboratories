#import "../../helpers/lib.typ": *

/*
Example: Embed a multi-page PDF (e.g., handwritten calculations or datasheets)
#embed-pdf("../../assets/files/hand_calculations.pdf", pages: 2, title: none)

Example: Include MATLAB source code listing
#figure(
  raw(read("../../assets/src/solve_alpha.m"), lang: "matlab", block: true),
  caption: [MATLAB script used to compute the staggering parameter $alpha$.],
) <lst:matlab_alpha>
*/

= Appendix

== Hand Calculations and Transfer Function Derivation <sec:appendix_calculations>

#embed-pdf("/assets/files/ACD_Lab01_2ndOrderBandPass_Derivation_pages.pdf", pages: 6, title: none)

#pagebreak(weak: true)

== MATLAB Script for Parameter Calculation <sec:appendix_matlab>

#[
  #show figure.where(kind: raw): set block(breakable: true)
  #show raw.where(block: true): set text(size: 8pt)
  #figure(
    raw(read("/assets/src/Filter_Calculator.m"), lang: "matlab", block: true),
    caption: [MATLAB script (`Filter_Calculator.m`) for calculating filter coefficients, staggered-tuning parameters, and E24 resistor values.],
  ) <lst:filter_calculator>
]


