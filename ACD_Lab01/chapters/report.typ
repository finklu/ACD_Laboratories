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

// ==========================================================
// CHAPTER 1: ACTIVE BAND PASS FILTER
// ==========================================================

= Active Band Pass Filter

== Task Description

The objective of this laboratory exercise is to design, simulate, build, and metrologically characterize a 2#super[nd]-order active band-pass filter @Okorn2026Lab. The filter is realized by cascading two staggered-tuned 1#super[st]-order band-pass filter stages in a multiple-feedback (MFB) topology @Okorn2019 @Mancini2002 @Tietze2008 using the dual operational amplifier LM4562 @TI_LM4562 operated at a dual supply voltage of $plus.minus 5 "V"$.

The exercise comprises three main stages:
- *Analytical design and simulation:* Hand derivation of the single-stage MFB transfer function and component dimensioning according to @tab:filter_specs, component selection from the E24 ($1%$) resistor series and $10 "nF"$ NP0 ($1%$) capacitors, and PSpice verification (transient, AC Bode, noise, and Monte Carlo analyses).
- *Prototype assembly and measurement:* Compact assembly on a prototype board with $100 "nF"$ supply decoupling capacitors on each supply pin, followed by laboratory measurements of the magnitude and phase frequency response, passband gain at center frequency, $-3 "dB"$ corner frequencies, and unit-step response.
- *Evaluation:* Graphical comparison of simulated and measured frequency responses in a single Bode diagram, quantitative discussion of deviations, and a theoretical concept for measuring the filter's output noise voltage.

#figure(
  table(
    columns: (1.5fr, 0.7fr, 1.5fr, 1fr),
    align: (left, center, left, right),
    stroke: 0.5pt + luma(180),
    fill: (_, row) => if row == 0 { luma(230) } else if calc.odd(row) { luma(250) } else { none },
    inset: 6pt,
    table.header(
      [*Parameter*],
      [*Symbol*],
      [*Specification / Formula*],
      [*Target Value*],
    ),
    [Lab place number], [$N$], [Assigned workplace], [--],
    [Filter approximation], [--], [Butterworth / Chebyshev $1 "dB"$], [--],
    [Passband gain (log.)], [$G$], [$20 "dB"$], [$20 "dB"$],
    [Passband gain (lin.)], [$A_"m"$], [$10^(G \/ 20)$], [$10$],
    [Lower $-3 "dB"$ corner frequency], [$f_"l"$], [$4000 + 50 dot N$ Hz], [-- Hz],
    [Upper $-3 "dB"$ corner frequency], [$f_"u"$], [$5000 + 50 dot N$ Hz], [-- Hz],
    [$-3 "dB"$ bandwidth], [$B$], [$f_"u" - f_"l"$], [$1000 "Hz"$],
    [Center frequency], [$f_"m"$], [$sqrt(f_"l" dot f_"u")$], [-- Hz],
    [Overall quality factor], [$Q$], [$f_"m" \/ B$], [--],
    [Operational amplifier], [--], [Dual OpAmp LM4562 @TI_LM4562], [LM4562],
    [Supply voltages], [$U_"CC", U_"EE"$], [Dual symmetric supply], [$+5 "V", -5 "V"$],
    [Capacitor constraint], [$C_1, dots, C_4$], [NP0 ceramic, $1%$ tolerance], [$10 "nF"$],
    [Resistor series], [$R_1, dots, R_6$], [E24 series, $1%$ tolerance], [E24 ($1%$)],
    [Supply decoupling], [$C_"dec"$], [On every supply pin], [$100 "nF"$],
  ),
  caption: [Design specifications of the 2#super[nd]-order active band-pass filter @Okorn2026Lab.],
) <tab:filter_specs>

== Schematic

The complete measuring circuit of the two-stage staggered-tuned MFB active band-pass filter is shown in @fig:schematic. Stage 1 ($U_"1a"$, components $R_1, R_2, R_3, C_1, C_2$) and Stage 2 ($U_"1b"$, components $R_4, R_5, R_6, C_3, C_4$) are implemented using a single LM4562 dual operational amplifier. Each supply pin ($U_"CC" = +5 "V"$, $U_"EE" = -5 "V"$) is decoupled to ground with a $100 "nF"$ capacitor. The marked measurement nodes $U_"in"$ and $U_"out"$ correspond directly to the voltage designations used in @tab:freq_response.

#figure(
  // Replace placeholder with final schematic (SVG/PDF/high-res PNG):
  // image("../assets/graphics/schematic_bandpass.pdf", width: 100%),
  fig-placeholder(
    "Circuit Schematic of the 2nd-Order Active Band-Pass Filter",
    notes: [
      Insert complete measuring circuit schematic with standardized symbols, final E24/NP0 component values,
      LM4562 pin numbers, $100 "nF"$ supply decoupling capacitors, and clearly labeled measurement nodes
      ($U_"in"$, $U_"out"$) with voltage reference arrows matching @tab:freq_response.
    ],
    height: 8cm,
  ),
  kind: image,
  caption: [Schematic of the 2#super[nd]-order staggered-tuned MFB active band-pass filter with marked measurement points.],
) <fig:schematic>

== Formulas and Calculations <sec:calculations>

=== Measurement Evaluation Formulas

To evaluate the measured frequency response and verify the filter specifications in @tab:freq_response and @tab:filter_summary, the following equations are used. The logarithmic voltage gain $G$ is computed from the peak-to-peak input and output voltages as:
$ G = 20 log_10 (U_"out(pp)" / U_"in(pp)") $ <eq:gain_db>

From the measured lower and upper $-3 "dB"$ corner frequencies $f_"l"$ and $f_"u"$, the geometric center frequency $f_"m"$, the $-3 "dB"$ bandwidth $B$, and the overall quality factor $Q$ are obtained via:
$ f_"m" = sqrt(f_"l" dot f_"u") $ <eq:center_freq>
$ B = f_"u" - f_"l" $ <eq:bandwidth>
$ Q = f_"m" / B $ <eq:q_factor>

To quantify discrepancies between laboratory measurements and PSpice simulation results, the absolute gain deviation $Delta G$ and the relative deviation $delta_x$ of a generic filter parameter $x$ are defined as:
$ Delta G = G_"meas" - G_"sim" $ <eq:gain_dev>
$ delta_x = (x_"meas" - x_"sim") / x_"sim" dot 100% $ <eq:rel_dev>

=== Single-Stage Transfer Function Derivation

Applying Kirchhoff's current law (KCL) to the inverting OpAmp input (virtual ground) and the central feedback node of the MFB topology with equal capacitors ($C_1 = C_2 = C_3 = C_4 = C$) yields the transfer functions of Stage 1 ($U_"1a"$) and Stage 2 ($U_"1b"$) @Okorn2019 @Mancini2002 @Tietze2008 (full handwritten derivation in @sec:appendix_calculations):
$ H_1(s) = U_"out"' / U_"in" = -((R_2 R_3) / (R_1 + R_3) s C) / (1 + s 2 C (R_1 R_3) / (R_1 + R_3) + s^2 C^2 (R_1 R_2 R_3) / (R_1 + R_3)) $ <eq:tf_stage1>
$ H_2(s) = U_"out" / (U_"out"') = -((R_5 R_6) / (R_4 + R_6) s C) / (1 + s 2 C (R_4 R_6) / (R_4 + R_6) + s^2 C^2 (R_4 R_5 R_6) / (R_4 + R_6)) $ <eq:tf_stage2>

=== Filter Dimensioning and Component Selection

*Prototype Coefficients:* Comparing $|H(upright(j) Omega)|^2$ of the normalized 2#super[nd]-order low-pass prototype $H(P) = H_0 \/ (1 + a_1 P + b_1 P^2)$ against the ideal magnitude response yields the Butterworth coefficients ($a_1 = sqrt(2)$, $b_1 = 1$). For the 2#super[nd]-order Chebyshev filter with $1 "dB"$ passband ripple ($epsilon^2 = 10^(0.1) - 1 approx 0.2589$), coefficient matching followed by frequency scaling to shift the $-3 "dB"$ cutoff to $Omega = 1$ yields $a_1 = 1.3022$ and $b_1 = 1.5515$.

*Staggered-Tuning Parameters:* Applying the low-pass-to-band-pass transformation $P = (p + 1 \/ p) \/ Delta omega_"n"$ (with normalized bandwidth $Delta omega_"n" = B \/ f_0$, center frequency $f_0 = f_"m"$, and overall linear gain $H_0 = A_"m"$) and equating coefficients with two cascaded staggered-tuned 1#super[st]-order stages @Okorn2019 yields a biquadratic equation in $x = alpha + 1 \/ alpha$:
$ x^4 - (4 + (Delta omega_"n"^2) / b_1) x^2 + ((a_1 Delta omega_"n") / b_1)^2 = 0, quad alpha = (x plus.minus sqrt(x^2 - 4)) / 2 $ <eq:alpha_eq>

Selecting a real solution for $alpha$ (solved numerically in MATLAB, @sec:appendix_matlab) gives the equal stage quality factor $Q_i$, stage midband gain $H_"r"$, and staggered resonant frequencies $f_"r1"$ and $f_"r2"$:
$ Q_i = ((1 + alpha^2) b_1) / (alpha a_1 Delta omega_"n"), quad H_"r" = Q_i Delta omega_"n" sqrt(H_0 / b_1), quad f_"r1" = f_0 / alpha, quad f_"r2" = alpha f_0 $ <eq:stage_params>

*Resistor Equations:* Equating @eq:tf_stage1 and @eq:tf_stage2 with the standard 1#super[st]-order band-pass transfer function $H(s) = (H_"mid" s \/ (Q omega_"m")) \/ (1 + s \/ (Q omega_"m") + s^2 \/ omega_"m"^2)$ yields the resistor dimensioning equations for $C = 10 "nF"$:
$ R_2 = Q_i / (upright(pi) f_"r1" C), quad R_1 = R_2 / (2 |H_"r"|), quad R_3 = (|H_"r"| R_1) / (2 Q_i^2 - |H_"r"|) $ <eq:res_stage1>
$ R_5 = Q_i / (upright(pi) f_"r2" C), quad R_4 = R_5 / (2 |H_"r"|), quad R_6 = (|H_"r"| R_4) / (2 Q_i^2 - |H_"r"|) $ <eq:res_stage2>

The resulting filter parameters and passive component values (chosen from the E24 $1%$ resistor series and $10 "nF"$ NP0 $1%$ capacitors) are compiled in @tab:stage_params and @tab:components.

#figure(
  table(
    columns: (1.8fr, 0.7fr, 0.6fr, 0.9fr, 0.9fr, 0.9fr),
    align: (left, center, center, right, right, right),
    stroke: 0.5pt + luma(180),
    fill: (_, row) => if row == 0 { luma(230) } else if calc.odd(row) { luma(250) } else { none },
    inset: 6pt,
    table.header(
      [*Design Parameter*],
      [*Symbol*],
      [*Unit*],
      [*Stage 1 ($U_"1a"$)*],
      [*Stage 2 ($U_"1b"$)*],
      [*Overall*],
    ),
    [LP prototype coefficient 1], [$a_1$], [--], [--], [--], [--],
    [LP prototype coefficient 2], [$b_1$], [--], [--], [--], [--],
    [Normalized bandwidth], [$Delta omega_"n"$], [--], [--], [--], [--],
    [Staggering factor], [$alpha$], [--], [--], [--], [--],
    [Center / resonant frequency], [$f_0, f_"r"$], [Hz], [--], [--], [--],
    [Quality factor], [$Q, Q_i$], [--], [--], [--], [--],
    [Passband gain (linear)], [$H_0, H_"r"$], [--], [--], [--], [--],
    [Passband gain (logarithmic)], [$G$], [dB], [--], [--], [--],
  ),
  caption: [Calculated filter design parameters for the two staggered-tuned MFB stages and the overall 2#super[nd]-order band-pass filter.],
) <tab:stage_params>

#figure(
  block(above: 0pt, below: 0pt, width: 100%)[
    #table(
      columns: (0.8fr, 0.7fr, 1.1fr, 1.1fr, 0.7fr, 1.1fr, 0.9fr),
      align: (left, center, right, right, center, right, right),
      stroke: 0.5pt + luma(180),
      fill: (_, row) => if row == 0 { luma(230) } else if calc.odd(row) { luma(250) } else { none },
      inset: 6pt,
      table.header(
        [*Stage*],
        [*Comp.*],
        [*Calculated*],
        [*Selected*#super[1)]],
        [*Tol.*],
        [*Measured*#super[2)]],
        [*$delta \/ "%"$*],
      ),
      [Stage 1], [$R_1$], [-- $Omega$], [-- $Omega$], [$1%$], [-- $Omega$], [--],
      [Stage 1], [$R_2$], [-- $Omega$], [-- $Omega$], [$1%$], [-- $Omega$], [--],
      [Stage 1], [$R_3$], [-- $Omega$], [-- $Omega$], [$1%$], [-- $Omega$], [--],
      [Stage 1], [$C_1$], [$10.00 "nF"$], [$10 "nF"$], [$1%$], [-- nF], [--],
      [Stage 1], [$C_2$], [$10.00 "nF"$], [$10 "nF"$], [$1%$], [-- nF], [--],
      [Stage 2], [$R_4$], [-- $Omega$], [-- $Omega$], [$1%$], [-- $Omega$], [--],
      [Stage 2], [$R_5$], [-- $Omega$], [-- $Omega$], [$1%$], [-- $Omega$], [--],
      [Stage 2], [$R_6$], [-- $Omega$], [-- $Omega$], [$1%$], [-- $Omega$], [--],
      [Stage 2], [$C_3$], [$10.00 "nF"$], [$10 "nF"$], [$1%$], [-- nF], [--],
      [Stage 2], [$C_4$], [$10.00 "nF"$], [$10 "nF"$], [$1%$], [-- nF], [--],
      [Supply], [$C_"dec,1"$], [--], [$100 "nF"$], [--], [-- nF], [--],
      [Supply], [$C_"dec,2"$], [--], [$100 "nF"$], [--], [-- nF], [--],
    )
    #v(4pt)
    #align(left, text(size: 9pt)[
      Notes: 1) Resistors chosen from E24 ($1%$) series; filter capacitors are $10 "nF"$ NP0 ($1%$).
      2) Actual component values verified prior to assembly with LCR meter / DMM; relative deviation $delta = (x_"meas" - x_"calc") \/ x_"calc" dot 100%$.
    ])
  ],
  kind: table,
  caption: [Calculated, selected standard (E24 / NP0), and measured passive component values for the 2#super[nd]-order band-pass filter.],
) <tab:components>

== Tables with Measurement Results <sec:tables>

The measured frequency response of the assembled filter prototype is listed in @tab:freq_response. Measurement data were acquired using the ratio and phase measurement functions of the oscilloscope @Keysight2019. If the complete measurement sweep exceeds a concise page layout, the full dataset can be placed in @sec:appendix_measurements while keeping the key characteristic frequency points here.

#figure(
  block(above: 0pt, below: 0pt, width: 100%)[
    #table(
      columns: (1.1fr, 1.2fr, 1.2fr, 1.2fr, 1.0fr, 1.1fr, 1.0fr),
      align: (_, row) => if row < 2 { center + horizon } else { right + horizon },
      stroke: 0.5pt + luma(180),
      fill: (_, row) => if row < 2 { luma(230) } else if calc.odd(row) { luma(250) } else { none },
      inset: 6pt,
      table.vline(x: 2, stroke: 1.6pt + black),
      table.vline(x: 5, stroke: 1.6pt + black),
      table.header(
        table.cell(colspan: 2)[*adjusted*],
        table.cell(colspan: 3)[*measured*],
        table.cell(colspan: 2)[*calculated*],
        [$f \/ "Hz"$],
        [$U_"in(pp)" \/ "mV"$#super[1)]],
        [$U_"out(pp)" \/ "V"$],
        [$G_"meas" \/ "dB"$#super[2)]],
        [$phi_"meas" \/ degree$],
        [$G_"calc" \/ "dB"$#super[3)]],
        [$Delta G \/ "dB"$#super[4)]],
        table.hline(stroke: 1.0pt + black),
      ),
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
    )
    #v(4pt)
    #align(left, text(size: 9pt)[
      Notes: 1) Sinusoidal input signal, DC-Offset $= 0 "V"$.
      2) Direct readout from oscilloscope ratio measurement function.
      3) Calculated via @eq:gain_db from $U_"out(pp)"$ and $U_"in(pp)"$.
      4) Deviation relative to PSpice AC simulation according to @eq:gain_dev ($Delta G = G_"meas" - G_"sim"$).
    ])
  ],
  kind: table,
  caption: [Frequency response measurement data ($U_"CC" = +5 "V"$, $U_"EE" = -5 "V"$, $T_"A" =$ -- °C).],
) <tab:freq_response>

@tab:filter_summary summarizes the key filter characteristics extracted from calculation, PSpice simulation, and laboratory measurements (including the passband gain at $f_"m"$, the $-3 "dB"$ corner frequencies, and the step response). @tab:sim_noise_mc compiles the cursor readouts from the PSpice noise and Monte Carlo tolerance simulations for subsequent error analysis in @sec:discussion.

#figure(
  block(above: 0pt, below: 0pt, width: 100%)[
    #table(
      columns: (1.8fr, 0.9fr, 1.0fr, 1.0fr, 1.0fr, 1.0fr),
      align: (left, center, right, right, right, right),
      stroke: 0.5pt + luma(180),
      fill: (_, row) => if row == 0 { luma(230) } else if calc.odd(row) { luma(250) } else { none },
      inset: 6pt,
      table.header(
        [*Characteristic*],
        [*Symbol / Unit*],
        [*Calculated*],
        [*Simulated*],
        [*Measured*],
        [*Deviation*#super[1)]],
      ),
      [Center frequency], [$f_"m" \/ "Hz"$], [--], [--], [--], [--],
      [Lower $-3 "dB"$ frequency], [$f_"l" \/ "Hz"$], [--], [--], [--], [--],
      [Upper $-3 "dB"$ frequency], [$f_"u" \/ "Hz"$], [--], [--], [--], [--],
      [$-3 "dB"$ bandwidth], [$B \/ "Hz"$], [$1000$], [--], [--], [--],
      [Quality factor], [$Q$], [--], [--], [--], [--],
      [Passband gain at $f_"m"$], [$G(f_"m") \/ "dB"$], [$20.0$], [--], [--], [--],
      [Phase shift at $f_"m"$], [$phi(f_"m") \/ degree$], [--], [--], [--], [--],
      [Step response peak voltage#super[2)]], [$U_"out,peak" \/ "V"$], [--], [--], [--], [--],
      [Step response settling time#super[2)]], [$t_"s" \/ "ms"$], [--], [--], [--], [--],
    )
    #v(4pt)
    #align(left, text(size: 9pt)[
      Notes: 1) Deviation of measured vs. simulated values according to @eq:gain_dev (absolute) or @eq:rel_dev (relative in %).
      2) Step input amplitude $U_"step" =$ -- V (state exact step height and settling criterion, e.g., $plus.minus 5%$).
    ])
  ],
  kind: table,
  caption: [Comparison of calculated, simulated, and measured filter characteristics ($U_"CC" = +5 "V"$, $U_"EE" = -5 "V"$, $T_"A" =$ -- °C).],
) <tab:filter_summary>

#figure(
  block(above: 0pt, below: 0pt, width: 100%)[
    #table(
      columns: (1.8fr, 1.1fr, 0.8fr, 0.8fr, 0.8fr, 0.8fr, 0.8fr),
      align: (left, center, right, right, right, right, right),
      stroke: 0.5pt + luma(180),
      fill: (_, row) => if row == 0 { luma(230) } else if calc.odd(row) { luma(250) } else { none },
      inset: 6pt,
      table.header(
        [*Simulation Metric*],
        [*Symbol / Unit*],
        [*Nominal*],
        [*Mean $mu$*],
        [*Std. $sigma$*],
        [*Min*],
        [*Max*],
      ),
      [Output noise density at $f_"m"$], [$e_"n,out" \/ ("nV" \/ sqrt("Hz"))$], [--], [--], [--], [--], [--],
      [Total output noise voltage#super[1)]], [$U_"n,out,rms" \/ (upright(mu)"V"_"rms")$], [--], [--], [--], [--], [--],
      [Monte Carlo: $-3 "dB"$ bandwidth#super[2)]], [$B \/ "Hz"$], [--], [--], [--], [--], [--],
      [Monte Carlo: center frequency#super[2)]], [$f_"m" \/ "Hz"$], [--], [--], [--], [--], [--],
      [Monte Carlo: passband gain#super[2)]], [$G(f_"m") \/ "dB"$], [--], [--], [--], [--], [--],
    )
    #v(4pt)
    #align(left, text(size: 9pt)[
      Notes: 1) Integrated over frequency range $f =$ -- Hz to -- Hz (PSpice `V(ONOISE)` / `V(INOISE)` cursor readout).
      2) Monte Carlo analysis with $1%$ resistor and $1%$ capacitor tolerances ($N_"runs" =$ -- runs).
    ])
  ],
  kind: table,
  caption: [Summary of PSpice AC noise analysis and Monte Carlo tolerance simulation results.],
) <tab:sim_noise_mc>

== Curves & Diagrams

=== PSpice Simulation Results

The transient, AC noise, and Monte Carlo simulation results obtained with PSpice are presented in @fig:sim_tran_sine through @fig:sim_mc_gain.

#figure(
  // image("../assets/graphics/fig1_pspice_tran_sine.png", width: 100%),
  fig-placeholder(
    [PSpice Transient Analysis -- Sine Wave Input/Output (Task {Figure 1})],
    notes: [
      Export directly from PSpice (Copy to Clipboard / vector graphic, no snipping tool).
      Display cursors verifying input/output amplitudes and passband gain at center frequency $f_"m"$.
    ],
    height: 6.5cm,
  ),
  kind: image,
  caption: [PSpice transient simulation of the filter response to a sinusoidal input signal at the center frequency $f_"m"$.],
) <fig:sim_tran_sine>

#figure(
  // image("../assets/graphics/fig2_pspice_tran_step.png", width: 100%),
  fig-placeholder(
    [PSpice Transient Analysis -- Unit Step Response (Task {Figure 2})],
    notes: [
      Export directly from PSpice (no snipping tool).
      Position cursors to show peak output voltage and settling behavior for the unit step input.
    ],
    height: 6.5cm,
  ),
  kind: image,
  caption: [PSpice transient simulation of the filter unit-step response.],
) <fig:sim_tran_step>

#figure(
  // image("../assets/graphics/fig3_pspice_noise_density.png", width: 100%),
  fig-placeholder(
    [PSpice AC Noise Analysis -- Output Noise Voltage Spectral Density (Task {Figure 3})],
    notes: [
      Export directly from PSpice (no snipping tool).
      Position cursors to highlight the output noise voltage spectral density $e_"n,out"$ at the passband peak / center frequency $f_"m"$.
    ],
    height: 6.5cm,
  ),
  kind: image,
  caption: [PSpice AC noise simulation showing the output noise voltage spectral density over frequency.],
) <fig:sim_noise_density>

#figure(
  // image("../assets/graphics/fig4_pspice_noise_total.png", width: 100%),
  fig-placeholder(
    [PSpice AC Noise Analysis -- Total Output Noise Voltage (Task {Figure 4})],
    notes: [
      Export directly from PSpice (no snipping tool).
      Position the cursor on the upper plateau to display the total integrated RMS output noise voltage $U_"n,out,rms"$.
    ],
    height: 6.5cm,
  ),
  kind: image,
  caption: [PSpice AC noise simulation showing the cumulative total RMS output noise voltage over frequency.],
) <fig:sim_noise_total>

#figure(
  // image("../assets/graphics/fig5_pspice_mc_bandwidth.png", width: 100%),
  fig-placeholder(
    [PSpice Monte Carlo Analysis -- 3 dB Bandwidth Histogram (Task {Figure 5})],
    notes: [
      Monte Carlo histogram with $1%$ E24 resistor and $1%$ NP0 capacitor tolerances.
      Include statistical readout (mean, standard deviation, min/max) visibly in the plot.
    ],
    height: 6.5cm,
  ),
  kind: image,
  caption: [PSpice Monte Carlo histogram of the $-3 "dB"$ bandwidth considering $1%$ component tolerances.],
) <fig:sim_mc_bw>

#figure(
  // image("../assets/graphics/fig6_pspice_mc_center_freq.png", width: 100%),
  fig-placeholder(
    [PSpice Monte Carlo Analysis -- Center Frequency Histogram (Task {Figure 6})],
    notes: [
      Monte Carlo histogram with $1%$ E24 resistor and $1%$ NP0 capacitor tolerances.
      Include statistical readout (mean, standard deviation, min/max) visibly in the plot.
    ],
    height: 6.5cm,
  ),
  kind: image,
  caption: [PSpice Monte Carlo histogram of the center frequency $f_"m"$ considering $1%$ component tolerances.],
) <fig:sim_mc_fm>

#figure(
  // image("../assets/graphics/fig7_pspice_mc_gain.png", width: 100%),
  fig-placeholder(
    [PSpice Monte Carlo Analysis -- Passband Gain Variation Histogram (Task {Figure 7})],
    notes: [
      Monte Carlo histogram with $1%$ E24 resistor and $1%$ NP0 capacitor tolerances.
      Include statistical readout (mean, standard deviation, min/max) visibly in the plot.
    ],
    height: 6.5cm,
  ),
  kind: image,
  caption: [PSpice Monte Carlo histogram of the passband gain variation considering $1%$ component tolerances.],
) <fig:sim_mc_gain>

=== Combined Frequency Response (Bode Diagram)

The simulated PSpice AC frequency response and the laboratory measurements from @tab:freq_response are plotted together in @fig:bode_combined using the provided MATLAB function `Bodplot_Spice_Xlsx.m` @Okorn2026Lab.

#figure(
  // image("../assets/graphics/bode1_sim_vs_meas.pdf", width: 100%),
  fig-placeholder(
    [Combined Simulated and Measured Bode Diagram (Task {Bode 1})],
    notes: [
      Generate with MATLAB `Bodplot_Spice_Xlsx.m` and export as vector graphic (PDF/SVG/EMF, do not resize in MATLAB).
      Verify: logarithmic frequency axis, DIN 461 axis markings (no square brackets), main and auxiliary grids,
      measured points marked with symbols (circles/stars), distinguishable curves in B/W, and author name + date displayed.
    ],
    height: 10.5cm,
  ),
  kind: image,
  caption: [Combined Bode diagram comparing the simulated (PSpice) and measured magnitude and phase frequency responses of the 2#super[nd]-order band-pass filter.],
) <fig:bode_combined>

=== Laboratory Oscilloscope Measurements

The oscilloscope captures for the passband gain at center frequency and the filter step response are shown in @fig:meas_passband and @fig:meas_step. Both captures are arranged vertically to fit two oscilloscope plots cleanly on one A4 page.

#figure(
  // image("../assets/graphics/fig8_osc_passband_gain.png", width: 88%),
  fig-placeholder(
    [Oscilloscope Capture -- Passband Gain at Center Frequency (Task {Figure 8})],
    notes: [
      Import PNG directly from Keysight oscilloscope (no snipping tool, never crop header).
      Verify visible: Keysight header (model, serial number, date/time), student name annotation,
      channel trace labels (`in`, `out`), vertical/horizontal scales, and automatic measurements (Freq, Ampl/Pk-Pk, Ratio, Phase).
    ],
    height: 7.5cm,
  ),
  kind: image,
  caption: [Oscilloscope measurement of the input and output signals at the center frequency $f_"m"$ showing the passband gain and phase shift.],
) <fig:meas_passband>

#figure(
  // image("../assets/graphics/fig9_osc_step_response.png", width: 88%),
  fig-placeholder(
    [Oscilloscope Capture -- Filter Step Response (Task {Figure 9})],
    notes: [
      Import PNG directly from Keysight oscilloscope (no snipping tool, never crop header).
      Verify visible: Keysight header (model, serial number, date/time), student name annotation,
      channel trace labels (`in`, `out`), time/vertical resolution, and cursor / measurement readouts.
    ],
    height: 7.5cm,
  ),
  kind: image,
  caption: [Oscilloscope measurement of the band-pass filter step response.],
) <fig:meas_step>

== Short Discussion of Measurement Results <sec:discussion>

=== Evaluation and Error Analysis

#prep-note("To Do: Concise Quantitative Evaluation of Measurement Results")[
  Comment briefly and objectively on the agreement between calculated, simulated, and measured results (@tab:filter_summary, @fig:bode_combined, @fig:sim_tran_step vs. @fig:meas_step):
  - Quantify deviations in passband gain $G(f_"m")$, center frequency $f_"m"$, corner frequencies $f_"l", f_"u"$, bandwidth $B$, and phase response $phi(f)$.
  - *Avoid generic statements* such as "deviations are caused by component tolerances and measurement errors." Instead, justify deviations quantitatively:
    - Compare observed deviations against the PSpice Monte Carlo $1%$ tolerance bounds in @tab:sim_noise_mc (@fig:sim_mc_bw to @fig:sim_mc_gain) and the actually measured component values in @tab:components.
    - Estimate oscilloscope measurement uncertainty (vertical gain accuracy, ratio/phase resolution, probe attenuation tolerance @Keysight2019).
    - Assess physical prototype influences (e.g., breadboard parasitic capacitances, finite OpAmp gain-bandwidth product at high $Q$, supply decoupling).
  - Explain any unexpected discontinuities or out-of-tolerance deviations (or document verification measurements).
]

=== Measurement of Output Noise Voltage

#prep-note("To Do: Answer Mandatory Lab Question")[
  *Question (@Okorn2026Lab):* _How could the output noise voltage be measured?_
  Provide a clear, justified engineering answer addressing:
  - Input termination (grounding the filter input via a defined low-impedance source / $50 Omega$ termination and shielding against $50 "Hz"$ mains hum / EMI).
  - Why direct measurement with a standard laboratory oscilloscope is typically limited by the oscilloscope's own input noise floor (compare the simulated total output noise $U_"n,out,rms"$ from @tab:sim_noise_mc against typical DSO-X 3014G vertical noise floor).
  - Practical measurement setups:
    1. Cascading a well-characterized, ultra-low-noise auxiliary preamplifier (high known gain $A_"aux"$, defined noise bandwidth) before an oscilloscope in normal acquisition mode using the RMS measurement function, then referring the measured RMS voltage back to the filter output ($U_"n,out" = U_"n,meas" \/ A_"aux"$, correcting for auxiliary amplifier noise if non-negligible).
    2. Using a dynamic signal analyzer / audio spectrum analyzer (or FFT with calibrated resolution bandwidth and power spectral density integration over the relevant frequency band).
]
