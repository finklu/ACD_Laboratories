#import "../helpers/lib.typ": *

= Tables with Measurement Results <sec:tables>
/*
#prep-note(
  "Report Preparation Notes (Guideline Section 1.4)",
  [
    - Arrange columns strictly from left to right as *adjusted | measured | calculated* with a clear vertical separator between categories.
    - Keep table captions on top with numbering; document constant boundary conditions (e.g., DC offset, input amplitude, supply voltage, ambient temperature) in the caption or footnotes below the table.
    - Typeset variables in italics and constants/units upright using slash notation (e.g., $f \/ "Hz"$) — never place units in square brackets.
    - If the full Bode frequency sweep table is too extensive for this section, keep key summary points here and move the complete dataset to @sec:appendix_measurements.
  ],
)
*/
The frequency response measurement results of the 2#super[nd]-order active band-pass filter are recorded in @tab:freq_response. Key filter parameters extracted from specification, PSpice simulation, and laboratory measurement are summarized in @tab:key_parameters.

#figure(
  stack(
    dir: ttb,
    spacing: 4pt,
    text(size: 10pt, table(
      columns: (1fr, 1.1fr, 0.9fr, 0.85fr, 1.1fr, 0.9fr, 0.85fr),
      align: right,
      stroke: 0.5pt + luma(180),
      fill: (_, row) => if row < 3 { luma(230) } else if calc.even(row) { luma(250) } else { none },
      inset: 5pt,
      table.vline(x: 1, stroke: 1.5pt + black),
      table.vline(x: 4, stroke: 1.2pt + black),
      table.header(
        table.cell(rowspan: 2, align: center + horizon)[*adjusted*],
        table.cell(colspan: 6, align: center)[*measured*],
        table.cell(colspan: 3, align: center)[*Butterworth*],
        table.cell(colspan: 3, align: center)[*Chebyshev ($1 "dB"$)*],
        align(center)[$f \/ "Hz"$],
        align(center)[$U_"out(pp)" \/ "V"$],
        align(center)[$G \/ "dB"$],
        align(center)[$phi \/ degree$],
        align(center)[$U_"out(pp)" \/ "V"$],
        align(center)[$G \/ "dB"$],
        align(center)[$phi \/ degree$],
      ),
      table.hline(y: 3, stroke: 1pt + black),
      [--], [--], [--], [--], [--], [--], [--],
      [--], [--], [--], [--], [--], [--], [--],
      [--], [--], [--], [--], [--], [--], [--],
      [--], [--], [--], [--], [--], [--], [--],
      [--], [--], [--], [--], [--], [--], [--],
      [--], [--], [--], [--], [--], [--], [--],
      [--], [--], [--], [--], [--], [--], [--],
      [--], [--], [--], [--], [--], [--], [--],
      [--], [--], [--], [--], [--], [--], [--],
      [--], [--], [--], [--], [--], [--], [--],
      [--], [--], [--], [--], [--], [--], [--],
      [--], [--], [--], [--], [--], [--], [--],
      [--], [--], [--], [--], [--], [--], [--],
      [--], [--], [--], [--], [--], [--], [--],
      [--], [--], [--], [--], [--], [--], [--],
      [--], [--], [--], [--], [--], [--], [--],
      [--], [--], [--], [--], [--], [--], [--],
    )),
    align(left, text(size: 9pt)[Notes: DC-Offset = $0 "V"$ ]),
  ),
  kind: table,
  caption: [Frequency response measurement results ($V_"CC" = +5 "V"$, $V_"EE" = -5 "V"$, $hat(u)_"in" = 100 "mV"$).],
) <tab:freq_response>

#figure(
  table(
    columns: (1.6fr, 1fr, 1fr, 1fr, 1fr),
    align: (left, right, right, right, right),
    stroke: 0.5pt + luma(180),
    fill: (_, row) => if row == 0 { luma(230) } else if calc.odd(row) { luma(250) } else { none },
    inset: 6pt,
    table.header(
      [*Parameter*],
      align(center)[*Specified*],
      align(center)[*Simulated*],
      align(center)[*Measured*],
      align(center)[*Deviation*],
    ),
    [Passband gain $G(f_0) \/ "dB"$], [20.0], [--], [--], [--],
    [Center frequency $f_0 \/ "Hz"$], [--], [--], [--], [--],
    [Lower $-3 "dB"$ corner frequency $f_l \/ "Hz"$], [--], [--], [--], [--],
    [Upper $-3 "dB"$ corner frequency $f_u \/ "Hz"$], [--], [--], [--], [--],
    [Bandwidth $B \/ "Hz"$], [--], [--], [--], [--],
  ),
  kind: table,
  caption: [Comparison of specified, simulated, and measured key band-pass filter parameters],
) <tab:key_parameters>
