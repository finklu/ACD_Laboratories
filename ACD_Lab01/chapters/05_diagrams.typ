#import "../helpers/lib.typ": *

= Curves and Diagrams <sec:diagrams>

== Simulation Results <sec:sim_diagrams>

The simulations are based on the circuits in @fig:schematic_butterworth and @fig:schematic_chebyshev. The applied excitation sources and PSpice simulation settings are summarized in @tab:pspice_settings, and the corresponding results are shown in @fig:sim_transient_sine through @fig:sim_mc_gain. The AC output noise diagrams in @fig:sim_noise_density and @fig:sim_total_noise will be added once the corresponding noise sweep data are exported.

#figure(
  stack(
    dir: ttb,
    spacing: 4pt,
    text(size: 10pt, table(
      columns: (1.15fr, 0.7fr, 1.85fr, 1.45fr),
      align: center + horizon,
      stroke: 0.5pt + luma(160),
      fill: (_, row) => if row == 0 { luma(225) } else { none },
      inset: 6pt,
      table.header(
        [*Input Signal*],
        [*Source*],
        [*Source Parameters*],
        [*Simulation Settings*],
      ),
      table.hline(y: 1, stroke: 0.8pt + black),
      table.cell(colspan: 4, fill: luma(240), align: center)[*Transient Analysis*],
      [Sine \ Butterworth \ (Passband)],
      [VSIN],
      [$hat(u)_"in" = 100 "mV"$ \ $f = f_0 = 4623 "Hz"$],
      table.cell(rowspan: 3, align: center + horizon)[$t_"end" = 5 "ms"$ \ $Delta t_"max" = 1 "µs"$],
      [Sine \ Butterworth \ (Stopband)],
      [VSIN],
      [$hat(u)_"in" = 100 "mV"$ \ $f = 1 "kHz"$],
      [Step \ Butterworth],
      [VPULSE],
      [$U_1 = 0 "V", quad U_2 = 100 "mV"$ \ $t_"d" = 0.5 "ms", quad t_"r" = 100 "ns"$],
      table.cell(colspan: 4, fill: luma(240), align: center)[*AC Analysis*],
      [AC Sweep \ both filters],
      [VSIN],
      [$hat(u)_"in" = 1 "V"$],
      [$f = 100 "Hz"$ to $1 "MHz"$ \ logarithmic \ $1000$ points/decade],
      table.cell(colspan: 4, fill: luma(240), align: center)[*Monte Carlo Analysis*],
      [AC Sweep \ both filters],
      [VSIN],
      [$hat(u)_"in" = 1 "V"$],
      [$f = 100 "Hz"$ to $1 "MHz"$ \ $N_"runs" = 100$ \ $R, C$ tolerance: $plus.minus 1%$],
    )),
    align(left, text(size: 9pt)[
      Notes: $U_1, U_2$: step levels; $t_"d", t_"r"$: delay and rise time; $t_"end"$: run time; $Delta t_"max"$: max. step size.
    ]),
  ),
  kind: table,
  caption: [PSpice excitation sources and simulation settings.],
) <tab:pspice_settings>

#figure(
  image("/assets/graphics/simulation/tran_sine.svg", width: 100%),
  kind: image,
  caption: [Simulated transient response of the Butterworth active band-pass filter for sinusoidal excitation in the passband ($f_0 = 4571 "Hz"$) and stopband ($f = 1 "kHz"$).],
) <fig:sim_transient_sine>

#figure(
  image("/assets/graphics/simulation/tran_step.svg", width: 100%),
  kind: image,
  caption: [Simulated transient step response of the Butterworth active band-pass filter ($U_"in" = 100 "mV"$ step).],
) <fig:sim_transient_step>

#figure(
  image("/assets/graphics/simulation/bode_butterworth.svg", width: 100%),
  kind: image,
  caption: [Simulated magnitude and phase Bode diagram of the 2#super[nd]-order Butterworth active band-pass filter.],
) <fig:sim_bode_butterworth>

#figure(
  image("/assets/graphics/simulation/bode_chebyshev.svg", width: 100%),
  kind: image,
  caption: [Simulated magnitude and phase Bode diagram of the 2#super[nd]-order Chebyshev ($1 "dB"$ ripple) active band-pass filter.],
) <fig:sim_bode_chebyshev>

#figure(
  fig-placeholder(
    "{Figure 3} PSpice AC Noise Analysis — Output Noise Voltage Spectral Density",
    notes: [
      Export noise sweep CSVs (`noise_butterworth.csv`, `noise_chebyshev.csv`) to `assets/data/` and re-run `scripts/plot.ipynb` to generate this figure.
    ],
  ),
  kind: image,
  caption: [Simulated output noise voltage spectral density of the active band-pass filter with cursor readouts.],
) <fig:sim_noise_density>

#figure(
  fig-placeholder(
    "{Figure 4} PSpice AC Noise Analysis — Total Output Noise Voltage",
    notes: [
      Export noise sweep CSVs (`noise_butterworth.csv`, `noise_chebyshev.csv`) to `assets/data/` and re-run `scripts/plot.ipynb` to generate this figure.
    ],
  ),
  kind: image,
  caption: [Simulated integrated total output noise voltage of the active band-pass filter with cursor readout.],
) <fig:sim_total_noise>

#figure(
  image("/assets/graphics/simulation/mc_bandwidth.svg", width: 100%),
  kind: image,
  caption: [Monte Carlo histograms of the $3 "dB"$ bandwidth $B$ for Butterworth and Chebyshev ($1 "dB"$) filters ($100$ runs, $1%$ component tolerances).],
) <fig:sim_mc_bandwidth>

#figure(
  image("/assets/graphics/simulation/mc_center_freq.svg", width: 100%),
  kind: image,
  caption: [Monte Carlo histograms of the center frequency $f_0$ for Butterworth and Chebyshev ($1 "dB"$) filters ($100$ runs, $1%$ component tolerances).],
) <fig:sim_mc_center_freq>

#figure(
  image("/assets/graphics/simulation/mc_gain.svg", width: 100%),
  kind: image,
  caption: [Monte Carlo histograms of the passband gain for Butterworth ($G_"max"$) and Chebyshev ($G(f_0)$) filters ($100$ runs, $1%$ component tolerances).],
) <fig:sim_mc_gain>

== Measurement Results and Comparison <sec:meas_diagrams>

The combined simulated and measured frequency response is shown in @fig:bode_combined, while the laboratory oscilloscope captures of the passband gain at $f_0$ and the step response are given in @fig:meas_passband_gain and @fig:meas_step_response.

#figure(
  fig-placeholder(
    "{Bode 1} Combined Bode Diagram (Simulated vs. Measured)",
    notes: [
      Generate using MATLAB `Bodplot_Spice_Xlsx.m` (logarithmic frequency axis, marked measurement points, student name and date displayed).
    ],
    height: 9cm,
  ),
  kind: image,
  caption: [Comparison of simulated and measured magnitude and phase frequency responses of the active band-pass filter.],
) <fig:bode_combined>

#figure(
  fig-placeholder(
    "{Figure 8} Oscilloscope Capture — Passband Gain at Center Frequency",
    notes: [
      Insert original oscilloscope PNG showing full Keysight header (date/time, serial number), student name annotation, trace labels (`in`, `out`), and automated Ratio/Pk-Pk/Freq measurements at $f_0$.
    ],
  ),
  kind: image,
  caption: [Measured passband input and output waveforms at the center frequency $f_0$.],
) <fig:meas_passband_gain>

#figure(
  fig-placeholder(
    "{Figure 9} Oscilloscope Capture — Unit Step Response",
    notes: [
      Insert original oscilloscope PNG showing full Keysight header, student name annotation, trace labels (`in`, `out`), and cursor/timebase settings for the step response.
    ],
  ),
  kind: image,
  caption: [Measured step response of the 2#super[nd]-order active band-pass filter.],
) <fig:meas_step_response>
