#import "../../helpers/lib.typ": *

#figure(
  table(
    columns: (1.3fr, 0.9fr, 1.8fr),
    align: (left, center, left),
    stroke: 0.5pt + luma(180),
    fill: (_, row) => if row == 0 { luma(230) } else if calc.odd(row) { luma(250) } else { none },
    inset: 6pt,

    table.header(
      [*Designation / Type*],
      [*Device / Serial No.*],
      [*Notes*],
    ),

    [Digital Storage Oscilloscope \ _Keysight InfiniiVision DSO-X 3014G_],
    [--],
    [Frequency response (Ratio & Phase), passband gain, sine and step response],

    [Dual DC Power Supply \ _Model: --_],
    [--],
    [Symmetric supply $V_"CC" = +5 "V"$, $V_"EE" = -5 "V"$],

    [Circuit Simulation Software \ _Cadence OrCAD PSpice_],
    [--],
    [Transient, AC Bode, AC Noise, and Monte Carlo simulations (Version: 26.1)],

    [Numerical & Plotting Software \ _MATLAB_],
    [--],
    [Solving for $alpha$ and creating Bode plots (Version: R2026b)],
  ),
  caption: [Measurement instruments, hardware platforms and software tools used],
) <tab:instrument_device_list>
