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
      [*Measuring Ranges / Version & Notes*],
    ),

    [Digital Storage Oscilloscope \ _Keysight InfiniiVision DSO-X 3014G_],
    [--],
    [Frequency response (Ratio & Phase), passband gain, step response, built-in WaveGen; ranges: --],

    [Oscilloscope Probes (2#sym.times) \ _Passive 10:1_],
    [--],
    [Input ($U_"in"$) and output ($U_"out"$) signal probing],

    [Dual DC Power Supply \ _Model: --_],
    [--],
    [Symmetric supply $U_"CC" = +5 "V"$, $U_"EE" = -5 "V"$],

    [Digital Multimeter / LCR Meter \ _Model: --_],
    [--],
    [Verification of supply voltages and actual $R, C$ values; ranges: --],

    [Prototype Hardware \ _Breadboard & LM4562 Circuit_],
    [--],
    [Dual OpAmp TI LM4562, E24 $1%$ resistors, $10 "nF"$ NP0 $1%$ capacitors, $100 "nF"$ decoupling capacitors],

    [Circuit Simulation Software \ _Cadence OrCAD PSpice_],
    [--],
    [Transient, AC Bode, AC Noise, and Monte Carlo simulations (Version: --)],

    [Numerical & Plotting Software \ _MATLAB_],
    [--],
    [Solving for $alpha$ and combined Bode plotting via `Bodplot_Spice_Xlsx.m` (Version: --)],

    [Spreadsheet Software \ _Microsoft Excel / LibreOffice Calc_],
    [--],
    [Recording and evaluating laboratory measurement data (Version: --)],
  ),
  caption: [Measurement instruments, hardware platforms, and software tools used.],
) <tab:instrument_device_list>
