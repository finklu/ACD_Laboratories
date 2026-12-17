#import "../helpers/lib.typ": *

= Curves and Diagrams <sec:diagrams>

== Simulation Results <sec:sim_diagrams>

The simulations are based on the circuits in @fig:schematic_butterworth and @fig:schematic_chebyshev. The applied PSpice simulation settings are summarized in @tab:pspice_settings, and the key simulation results are compiled in @tab:sim_results.

#figure(
  stack(
    dir: ttb,
    spacing: 4pt,
    text(size: 9.5pt, table(
      columns: (1.1fr, 0.65fr, 1.8fr, 1.75fr),
      align: center + horizon,
      stroke: 0.5pt + luma(160),
      fill: (_, row) => if row == 0 { luma(225) } else { none },
      inset: 5pt,
      table.header(
        [*Input Signal*],
        [*Source*],
        [*Source Parameters*],
        [*Simulation Settings*],
      ),
      table.hline(y: 1, stroke: 0.8pt + black),
      table.cell(colspan: 4, fill: luma(240), align: center)[*Transient Analysis*],
      [Sine \ Butterworth],
      [VSIN],
      [$hat(u)_"in" = 100 "mV"$ \ $f = f_"0,E24" = 4571.28 "Hz"$],
      table.cell(rowspan: 3, align: center + horizon)[$t_"end" = 5 "ms"$ \ $Delta t_"max" = 100 "ns"$],
      [Sine \ Chebyshev ($1 "dB"$)],
      [VSIN],
      [$hat(u)_"in" = 100 "mV"$ \ $f = f_"0,E24" = 4603.68 "Hz"$],
      [Step \ both filters],
      [VPULSE],
      [$U_1 = 0 "V", quad U_2 = 100 "mV"$ \ $t_"d" = 0.1 "ms", quad t_"r" = 100 "ns", quad t_"f" = 1 "ns"$ \ $t_"pw" = 100 "ms", quad T = 250 "ms"$],
      table.cell(colspan: 4, fill: luma(240), align: center)[*AC Sweep Analysis*],
      [AC Sweep \ both filters],
      [VSIN],
      [$hat(u)_"in" = 1 "V"$],
      [$f = 1 "kHz"$ to $1 "MHz"$ \ logarithmic (decade) \ $1000$ points/decade],
      table.cell(colspan: 4, fill: luma(240), align: center)[*Noise Analysis*],
      [Noise Sweep \ both filters],
      [VSIN],
      [$hat(u)_"in" = 1 "V"$],
      [$f = 1 "Hz"$ to $10 "MHz"$ \ log. (decade), $1000$ pts/dec \ Output: V(VOUT\_Butterworth), \ V(VOUT\_Chebychev)],
      table.cell(colspan: 4, fill: luma(240), align: center)[*Monte Carlo Analysis*],
      [AC Sweep \ both filters],
      [VSIN],
      [$hat(u)_"in" = 1 "V"$],
      [$f = 1 "kHz"$ to $1 "MHz"$  #linebreak()  ($1000$ pts/dec) \ $N_"runs" = 100$, Uniform, Seed $= 1$ \  Output: V(VOUT\_Butterworth), \ V(VOUT\_Chebychev)],
    )),
    align(left, text(size: 9pt)[
      Notes: $U_1, U_2$: step levels; $t_"d", t_"r", t_"f", t_"pw", T$: delay, rise, fall, pulse width, and period; $t_"end"$: run time; $Delta t_"max"$: max. step size.
    ]),
  ),
  kind: table,
  caption: [PSpice simulation settings.],
) <tab:pspice_settings>

#figure(
  image("/assets/graphics/simulation/tran_sine.svg", width: 100%),
  kind: image,
  caption: [Simulated transient response of the Butterworth and Chebyshev active band-pass filter],
) <fig:sim_transient_sine>

#figure(
  image("/assets/graphics/simulation/tran_step.svg", width: 100%),
  kind: image,
  caption: [Simulated transient step response of the Butterworth and Chebyshev ($1 "dB"$) active band-pass filter],
) <fig:sim_transient_step>

#figure(
  image("/assets/graphics/simulation/bode_butterworth.svg", width: 100%),
  kind: image,
  caption: [Simulated Bode diagram of the 2#super[nd]-order Butterworth active band-pass filter],
) <fig:sim_bode_butterworth>

#figure(
  image("/assets/graphics/simulation/bode_chebyshev.svg", width: 100%),
  kind: image,
  caption: [Simulated Bode diagram of the 2#super[nd]-order Chebyshev ($1 "dB"$ ripple) active band-pass filter],
) <fig:sim_bode_chebyshev>

#figure(
  image("/assets/graphics/simulation/noise_density.svg", width: 100%),
  kind: image,
  caption: [Simulated output noise voltage spectral density of the Butterworth and Chebyshev ($1 "dB"$) active band-pass filter],
) <fig:sim_noise_density>

#figure(
  image("/assets/graphics/simulation/noise_total.svg", width: 100%),
  kind: image,
  caption: [Simulated integrated total output noise voltage of the Butterworth and Chebyshev ($1 "dB"$) active band-pass filter],
) <fig:sim_total_noise>

#figure(
  image("/assets/graphics/simulation/mc_bandwidth.svg", width: 100%),
  kind: image,
  caption: [Monte Carlo histograms of the $3 "dB"$ bandwidth $B$ for Butterworth and Chebyshev ($1 "dB"$) filter],
) <fig:sim_mc_bandwidth>

#figure(
  image("/assets/graphics/simulation/mc_center_freq.svg", width: 100%),
  kind: image,
  caption: [Monte Carlo histograms of the center frequency $f_0$ for Butterworth and Chebyshev ($1 "dB"$) filter],
) <fig:sim_mc_center_freq>

#figure(
  image("/assets/graphics/simulation/mc_gain.svg", width: 100%),
  kind: image,
  caption: [Monte Carlo histograms of the gain variation for Butterworth ($G_"max"$) and Chebyshev ($G(f_0)$) filter],
) <fig:sim_mc_gain>
#pagebreak()
== Measurement Results and Comparison <sec:meas_diagrams>

The combined simulated and measured frequency responses are shown in @fig:bode_combined_butterworth and @fig:bode_combined_chebyshev. The laboratory oscilloscope captures of the passband gain at the center frequency $f_0$ are given in @fig:meas_passband_butterworth and @fig:meas_passband_chebyshev and the corresponding step responses in @fig:meas_step_butterworth and @fig:meas_step_chebyshev.

#figure(
  image("/assets/graphics/measurement/Bode_butterworth.png", width: 100%),
  kind: image,
  caption: [Comparison of simulated and measured Bode diagram of the 2#super[nd]-order Butterworth active band-pass filter],
) <fig:bode_combined_butterworth>

#figure(
  image("/assets/graphics/measurement/Bode_chebyshev.png", width: 100%),
  kind: image,
  caption: [Comparison of simulated and measured Bode diagram of the 2#super[nd]-order Chebyshev ($1 "dB"$ ripple) active band-pass filter],
) <fig:bode_combined_chebyshev>

#figure(
  image("/assets/graphics/measurement/butterf0.png", width: 85%),
  kind: image,
  caption: [Measured passband gain of the Butterworth filter at $f_0 approx 4.55 "kHz"$ ($U_"in(pp)" = 100 "mV"$)],
) <fig:meas_passband_butterworth>

#figure(
  image("/assets/graphics/measurement/chebyf0.png", width: 85%),
  kind: image,
  caption: [Measured passband gain of the Chebyshev ($1 "dB"$) filter at $f_0 approx 4.63 "kHz"$ ($U_"in(pp)" = 100 "mV"$)],
) <fig:meas_passband_chebyshev>

#figure(
  image("/assets/graphics/measurement/butterstep.png", width: 85%),
  kind: image,
  caption: [Measured step response of the 2#super[nd]-order Butterworth active band-pass filter ($U_"step" = 100 "mV"$, $t_"r" = t_"f" = 10 "ns"$, $f = 100 "Hz"$, $t_"step" = 5 "ms"$)],
) <fig:meas_step_butterworth>

#figure(
  image("/assets/graphics/measurement/chebystep.png", width: 85%),
  kind: image,
  caption: [Measured step response of the 2#super[nd]-order Chebyshev ($1 "dB"$) active band-pass filter ($U_"step" = 100 "mV"$, $t_"r" = t_"f" = 10 "ns"$, $f = 100 "Hz"$, $t_"step" = 5 "ms"$)],
) <fig:meas_step_chebyshev>
