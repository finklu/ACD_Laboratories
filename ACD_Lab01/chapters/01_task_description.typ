#import "../helpers/lib.typ": *

= Task Description <sec:task_description>

This laboratory exercise covers the design, simulation, hardware implementation, and experimental characterization of a 2#super[nd]-order active band-pass filter in both Butterworth and $1 "dB"$ passband-ripple Chebyshev variants. Using a dual LM4562 operational amplifier, each filter is realized by cascading two staggered-tuned 1#super[st]-order multi-feedback (MFB) stages to meet the target specifications in @tab:filter_specs.

First, the manual derivation of the single-stage MFB transfer function and component dimensioning (solving for the detuning factor $alpha$) using E24 $1%$ resistors and $10 "nF"$ NP0 ($1%$) capacitors needs to be done. This is followed by PSpice verification with transient (sinusoidal and unit step), AC frequency, output noise (spectral density and integrated total noise) and Monte Carlo tolerance analysis ($3 "dB"$ bandwidth, center frequency and gain variation). The magnitude and phase frequency response, center-frequency passband gain, $-3 "dB"$ corner frequencies and step response are measured are measured on the assembled circuit and compared against the simulation results.

#figure(
  stack(
    dir: ttb,
    spacing: 4pt,
    table(
      columns: (1.4fr, 0.8fr, 1.2fr, 1.2fr, 0.8fr),
      align: (left, right, right, right, right),
      stroke: 0.5pt + luma(180),
      fill: (_, row) => if row == 0 { luma(230) } else if calc.odd(row) { luma(250) } else { none },
      inset: 6pt,
      table.header(
        [*Filter Type*],
        align(center)[$G \/ "dB"$],
        align(center)[$f_l \/ "Hz"$],
        align(center)[$f_u \/ "Hz"$],
        align(center)[$B \/ "Hz"$],
      ),
      table.hline(y: 1, stroke: 0.8pt + black),
      [Butterworth], [20], [$4150$], [$5150$], [1000],
      [Chebyshev ($1 "dB"$)], [20], [$4150$], [$5150$], [1000],
    ),
  ),
  kind: table,
  caption: [Target specifications of the 2#super[nd]-order active band-pass filter with ],
) <tab:filter_specs>
