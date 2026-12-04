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

#block(
  width: 100%,
  fill: luma(248),
  stroke: (paint: luma(150), thickness: 0.8pt, dash: "dashed"),
  radius: 3pt,
  inset: 12pt,
  align(center)[
    #stack(
      dir: ttb,
      spacing: 6pt,
      text(weight: "bold", fill: luma(70))[Optional Placeholder: Detailed Handwritten Derivation & Dimensioning],
      text(size: 9pt, fill: luma(105))[
        If the step-by-step handwritten derivation of the MFB single-stage transfer function and component dimensioning
        is too lengthy for @sec:calculations, embed the scanned pages here using `#embed-pdf(...)`.
        Remove this subsection if the complete calculation is already presented in @sec:calculations.
      ],
    )
  ],
)

== Complete Frequency Response Measurement Data <sec:appendix_measurements>

#block(
  width: 100%,
  fill: luma(248),
  stroke: (paint: luma(150), thickness: 0.8pt, dash: "dashed"),
  radius: 3pt,
  inset: 12pt,
  align(center)[
    #stack(
      dir: ttb,
      spacing: 6pt,
      text(weight: "bold", fill: luma(70))[Optional Placeholder: Extended Bode Sweep Measurement Table],
      text(size: 9pt, fill: luma(105))[
        If the full frequency sweep table for @fig:bode_combined is too extensive for @sec:tables,
        move the complete `adjusted | measured | calculated` table here and keep the summary points in @sec:tables.
        Remove this subsection if all measured points fit cleanly in @tab:freq_response.
      ],
    )
  ],
)

== MATLAB Script for Parameter Calculation <sec:appendix_matlab>

#block(
  width: 100%,
  fill: luma(248),
  stroke: (paint: luma(150), thickness: 0.8pt, dash: "dashed"),
  radius: 3pt,
  inset: 12pt,
  align(center)[
    #stack(
      dir: ttb,
      spacing: 6pt,
      text(weight: "bold", fill: luma(70))[Optional Placeholder: MATLAB Script for Solving $alpha$],
      text(size: 9pt, fill: luma(105))[
        Optionally attach the MATLAB script used to solve the $alpha$ equation and compute the stage parameters
        (or remove this subsection if not needed).
      ],
    )
  ],
)
