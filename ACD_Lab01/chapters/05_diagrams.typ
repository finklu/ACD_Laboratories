#import "../helpers/lib.typ": *

= Curves and Diagrams <sec:diagrams>

#prep-note(
  "Report Preparation Notes (Guideline Section 1.5)",
  [
    - Do not use snipping tool screenshots: export vector graphics or high-resolution PNG files directly from PSpice, MATLAB (`Edit -> Copy Figure`), and the oscilloscope.
    - Ensure every graph has a heading, DIN 461 compliant axis designations (e.g., $f \/ "Hz"$), main and auxiliary grids with graduation marks, and legends that do not obscure curves.
    - Make simulation results clearly visible using cursors or automatic evaluation readouts.
    - For Bode plots comparing simulation and measurement, use the provided MATLAB function `Bodplot_Spice_Xlsx.m` with logarithmic frequency axis, marked measurement points (circles/stars), student name, and date.
    - Preserve oscilloscope headers (device model, serial number, date/time), display the student name and self-explanatory trace labels (`in`, `out`), and place two oscilloscope captures one below the other per A4 page.
    - End every figure caption with a period.
  ],
)

== Simulation Results <sec:sim_diagrams>

The PSpice transient, AC noise, and Monte Carlo simulation results of the designed active band-pass filter are presented in @fig:sim_transient_sine through @fig:sim_mc_gain.

#figure(
  fig-placeholder(
    "{Figure 1} PSpice Transient Analysis — Sinusoidal Input",
    notes: [
      Insert PSpice vector/high-res plot of input and output voltages ($U_"in"$, $U_"out"$) for sinusoidal excitation at $f_0$ with cursors and trace labels visible.
    ],
  ),
  kind: image,
  caption: [Simulated transient response of the active band-pass filter for a sinusoidal input signal at the center frequency $f_0$.],
) <fig:sim_transient_sine>

#figure(
  fig-placeholder(
    "{Figure 2} PSpice Transient Analysis — Unit Step Input",
    notes: [
      Insert PSpice vector/high-res plot of the filter step response with cursors showing settling behavior and peak amplitude.
    ],
  ),
  kind: image,
  caption: [Simulated transient response of the active band-pass filter to a unit step input signal.],
) <fig:sim_transient_step>

#figure(
  fig-placeholder(
    "{Figure 3} PSpice AC Noise Analysis — Output Noise Voltage Spectral Density",
    notes: [
      Insert PSpice plot of output noise voltage spectral density ($e_"n,out"$ in $"nV" \/ sqrt("Hz")$) with cursors positioned at $f_0$ and key points.
    ],
  ),
  kind: image,
  caption: [Simulated output noise voltage spectral density of the active band-pass filter with cursor readouts.],
) <fig:sim_noise_density>

#figure(
  fig-placeholder(
    "{Figure 4} PSpice AC Noise Analysis — Total Output Noise Voltage",
    notes: [
      Insert PSpice plot of integrated total output noise voltage ($U_"n,out,rms"$) with cursor positioned at the final integrated bandwidth value.
    ],
  ),
  kind: image,
  caption: [Simulated integrated total output noise voltage of the active band-pass filter with cursor readout.],
) <fig:sim_total_noise>

#figure(
  fig-placeholder(
    "{Figure 5} PSpice Monte Carlo Analysis — 3 dB Bandwidth Histogram",
    notes: [
      Insert PSpice Monte Carlo histogram for the $3 "dB"$ bandwidth $B$ considering $1%$ E24 resistor and $1%$ NP0 capacitor tolerances, including statistical summary.
    ],
  ),
  kind: image,
  caption: [Monte Carlo histogram of the $3 "dB"$ bandwidth $B$ under component tolerances.],
) <fig:sim_mc_bandwidth>

#figure(
  fig-placeholder(
    "{Figure 6} PSpice Monte Carlo Analysis — Center Frequency Histogram",
    notes: [
      Insert PSpice Monte Carlo histogram for the center frequency $f_0$ considering $1%$ component tolerances, including statistical summary.
    ],
  ),
  kind: image,
  caption: [Monte Carlo histogram of the center frequency $f_0$ under component tolerances.],
) <fig:sim_mc_center_freq>

#figure(
  fig-placeholder(
    "{Figure 7} PSpice Monte Carlo Analysis — Passband Gain Variation Histogram",
    notes: [
      Insert PSpice Monte Carlo histogram for the passband gain variation considering $1%$ component tolerances, including statistical summary.
    ],
  ),
  kind: image,
  caption: [Monte Carlo histogram of the passband gain variation under component tolerances.],
) <fig:sim_mc_gain>

== Measurement Results and Comparison <sec:meas_diagrams>

The combined simulated and measured frequency response is shown in @fig:bode_combined, while the laboratory oscilloscope captures of the passband gain at $f_0$ and the step response are given in @fig:meas_passband_gain and @fig:meas_step_response.

#figure(
  fig-placeholder(
    "{Bode 1} Combined Bode Diagram (Simulated vs. Measured)",
    notes: [
      Generate using MATLAB `Bodplot_Spice_Xlsx.m` (magnitude and phase, logarithmic frequency axis, distinct line/marker styles for simulated vs. measured points, student name and date displayed).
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
