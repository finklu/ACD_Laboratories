#import "../helpers/lib.typ": *

= Formulas and Calculations <sec:calculations>

== Single-Stage Transfer Function Derivation

Applying Kirchhoff's current law to the OpAmp inverting input and the feedback node of the MFB topology yields the transfer functions of Stage 1 and equally for Stage 2. $C_1 = C_2 = C_3 = C_4$ is assumed.
$ H_1(s) = U_"out"' / U_"in" = -((R_2 R_3) / (R_1 + R_3) s C) / (1 + s 2 C (R_1 R_3) / (R_1 + R_3) + s^2 C^2 (R_1 R_2 R_3) / (R_1 + R_3)) $ <eq:tf_stage1>
$ H_2(s) = U_"out" / (U_"out"') = -((R_5 R_6) / (R_4 + R_6) s C) / (1 + s 2 C (R_4 R_6) / (R_4 + R_6) + s^2 C^2 (R_4 R_5 R_6) / (R_4 + R_6)) $ <eq:tf_stage2>

== Filter Dimensioning and Component Selection

=== Filter Coefficients
Both filter types are derived from the general second-order normalized low-pass prototype and its squared magnitude response:

$ H_"LP" (P) = frac(H_0, 1 + a_1 P + b_1 P^2) $

$ |H_"LP" (j Omega)|^2 = frac(H_0^2, (1 - b_1 Omega^2)^2 + a_1^2 Omega^2) = frac(H_0^2, 1 + (a_1^2 - 2 b_1) Omega^2 + b_1^2 Omega^4) $

==== Butterworth
A maximally flat response depends on the highest frequency power. Setting the filter order to two gives:

$ |H(j Omega)|^2 = frac(H_0^2, 1 + Omega^(2 n)) = frac(H_0^2, 1 + Omega^4) $

Comparing denominator coefficients with the general squared magnitude response yields the normalized Butterworth coefficients:

$ b_1^2 = 1 ==> b_1 = 1 $

$ a_1^2 - 2 b_1 = 0 ==> a_1 = sqrt(2) approx 1.4142 $

==== Chebyshev (1 dB Passband Ripple)
The Chebyshev magnitude response is defined using the ripple factor and the second-order Chebyshev polynomial. For an even order of two the passband minimum equals the nominal gain:

$ |H(j Omega)|^2 = frac(k H_0^2, 1 + epsilon^2 T_2^2(Omega)), wide T_2(Omega) = 2 Omega^2 - 1, wide k = 1 + epsilon^2 $

For a passband ripple of one decibel, the ripple factor is calculated first:

$ epsilon^2 = 10^(1 / 10) - 1 approx 0.25893, wide k = 1 + epsilon^2 approx 1.25893 $

Expanding the squared polynomial and dividing numerator and denominator by the scaling factor gives:

$ |H(j Omega)|^2 = frac(H_0^2, 1 - frac(4 epsilon^2, 1 + epsilon^2) Omega^2 + frac(4 epsilon^2, 1 + epsilon^2) Omega^4) $

Comparing coefficients with the general squared magnitude denominator yields the unnormalized coefficients:

$ (b_1')^2 = frac(4 epsilon^2, 1 + epsilon^2) approx 0.82269 ==> b_1' approx 0.90702 $

$ (a_1')^2 - 2 b_1' = -(b_1')^2 ==> a_1' = sqrt(2 b_1' - (b_1')^2) approx 0.99567 $

Because the unnormalized response ends the ripple band rather than reaching the three-decibel cutoff at unity frequency, the frequency axis is scaled to enforce half-power gain at unity:

$ 1 - (b_1')^2 k_f^2 + (b_1')^2 k_f^4 = 2 $

$ k_f^2 = frac(1 + sqrt(1 + frac(4, (b_1')^2)), 2) approx 1.7106 ==> k_f approx 1.3079 $

Applying this frequency scaling to the unnormalized prototype produces the final three-decibel-normalized Chebyshev coefficients:

$ a_1 = k_f dot a_1' approx 1.3022, wide b_1 = k_f^2 dot b_1' approx 1.5515 $

=== Staggered-Tuning Parameters:
Applying the low-pass to band-pass frequency transformation to the second-order prototype produces the fourth-order band pass transfer function
$ H_"BP" (P) = frac(frac(H_0, b_1) (Delta omega_n)^2 P^2, 1 + frac(a_1, b_1) Delta omega_n P + (2 + frac((Delta omega_n)^2, b_1)) P^2 + frac(a_1, b_1) Delta omega_n P^3 + P^4) $
Factoring this transfer function into two cascaded, detuned first-order stages and comparing denominator coefficients yields a quadratic equation for the detuning factor
:
 $x = alpha + 1 \/ alpha$:
$ x^4 - (4 + (Delta omega_"n"^2) / b_1) x^2 + ((a_1 Delta omega_"n") / b_1)^2 = 0, quad alpha = (x plus.minus sqrt(x^2 - 4)) / 2 $ <eq:alpha_eq>

Selecting a real solution for $alpha$ gives the equal stage quality factor $Q_i$, stage midband gain $H_"r"$, and staggered resonant frequencies $f_"r1"$ and $f_"r2"$:
$ Q_i = ((1 + alpha^2) b_1) / (alpha a_1 Delta omega_"n"), quad H_"r" = Q_i Delta omega_"n" sqrt(H_0 / b_1), quad f_"r1" = f_0 / alpha, quad f_"r2" = alpha f_0 $ <eq:stage_params>

=== Resistor Equations
 Performing coefficient comparison between @eq:tf_stage1 and @eq:tf_stage2 with the standard 1#super[st]-order band-pass transfer function $H(s)$ gives the resistor equations.
$ R_2 = Q_i / (upright(pi) f_"r1" C), quad R_1 = R_2 / (2 |H_"r"|), quad R_3 = (|H_"r"| R_1) / (2 Q_i^2 - |H_"r"|) $ <eq:res_stage1>
$ R_5 = Q_i / (upright(pi) f_"r2" C), quad R_4 = R_5 / (2 |H_"r"|), quad R_6 = (|H_"r"| R_4) / (2 Q_i^2 - |H_"r"|) $ <eq:res_stage2>
#pagebreak()

=== Dimensioning Results <sec:calc_results>

Evaluating @eq:alpha_eq to @eq:res_stage2 yields the staggered-tuning parameters summarized in @tab:filter_params, the exact versus selected E24 ($1%$) resistor values in @tab:resistor_values and the recalculated frequencies in @tab:e24_frequencies.

#figure(
  stack(
    dir: ttb,
    spacing: 4pt,
    text(size: 10pt, table(
      columns: (1.55fr, 0.85fr, 0.85fr, 0.85fr, 0.85fr, 0.8fr, 1.05fr, 1.05fr),
      align: (left, right, right, right, right, right, right, right),
      stroke: 0.5pt + luma(180),
      fill: (_, row) => if row == 0 { luma(230) } else if calc.odd(row) { luma(250) } else { none },
      inset: 5pt,
      table.header(
        [*Filter Type*],
        align(center)[$a_1$],
        align(center)[$b_1$],
        align(center)[$alpha$],
        align(center)[$Q_i$],
        align(center)[$H_"r"$],
        align(center)[$f_"r1" \/ "Hz"$],
        align(center)[$f_"r2" \/ "Hz"$],
      ),
      table.hline(y: 1, stroke: 0.8pt + black),
      [Butterworth], [1.4142], [1.0000], [1.0796], [6.557], [4.485], [4282.03], [4991.20],
      table.hline(y: 2, stroke: 0.8pt + luma(120)),
      [Chebyshev ($1 "dB"$)], [1.3022], [1.5515], [1.0768], [11.046], [6.066], [4293.16], [4978.27],
    )),
    align(left, text(size: 9pt)[
      Notes: Using specifications from @tab:filter_specs. Realizability condition $2 Q_i^2 > H_"r"$ is fulfilled for both filters ($85.99 > 4.49$ and $244.05 > 6.07$).
    ]),
  ),
  kind: table,
  caption: [Calculated prototype coefficients and staggered-tuning parameters for Butterworth and Chebyshev ($1 "dB"$) filter],
) <tab:filter_params>

#figure(
  stack(
    dir: ttb,
    spacing: 4pt,
    text(size: 10pt, table(
      columns: (0.75fr, 1.1fr, 0.9fr, 0.85fr, 1.1fr, 0.9fr, 0.85fr),
      align: (center, right, right, right, right, right, right),
      stroke: 0.5pt + luma(180),
      fill: (_, row) => if row < 2 { luma(230) } else if calc.odd(row) { luma(250) } else { none },
      inset: 5pt,
      table.vline(x: 1, stroke: 0.8pt + luma(100)),
      table.vline(x: 4, stroke: 1.5pt + black),
      table.header(
        table.cell(rowspan: 2, align: center + horizon)[*Comp.*],
        table.cell(colspan: 3, align: center)[*Butterworth*],
        table.cell(colspan: 3, align: center)[*Chebyshev ($1 "dB"$)*],
        align(center)[$R_"calc" \/ upright(Omega)$],
        align(center)[$R_"E24" \/ upright(Omega)$],
        align(center)[$delta_R \/ "%"$],
        align(center)[$R_"calc" \/ upright(Omega)$],
        align(center)[$R_"E24" \/ upright(Omega)$],
        align(center)[$delta_R \/ "%"$],
      ),
      table.hline(y: 2, stroke: 1pt + black),
      [$R_1$], [5433.73], [5600], [$+3.06$], [6750.75], [6800], [$+0.73$],
      [$R_2$], [48743.48], [47000], [$-3.58$], [81902.16], [82000], [$+0.12$],
      [$R_3$], [299.01], [300], [$+0.33$], [172.08], [180], [$+4.60$],
      table.hline(y: 5, stroke: 0.8pt + luma(120)),
      [$R_4$], [4661.68], [4700], [$+0.82$], [5821.72], [5600], [$-3.81$],
      [$R_5$], [41817.80], [43000], [$+2.83$], [70630.83], [68000], [$-3.72$],
      [$R_6$], [256.53], [270], [$+5.25$], [148.40], [150], [$+1.08$],
    )),
    align(left, text(size: 9pt)[
      Notes: All filter capacitors are $C_1 = C_2 = C_3 = C_4 = 10 "nF"$ (NP0, $1%$).
    ]),
  ),
  kind: table,
  caption: [Calculated resistor values, selected E24 ($1%$) standard values and relative deviations for Butterworth and Chebyshev ($1 "dB"$) filter],
) <tab:resistor_values>

#figure(
  text(size: 10pt, table(
    columns: (1.6fr, 1.1fr, 1.1fr, 1.1fr, 1fr, 0.9fr),
    align: (left, right, right, right, right, right),
    stroke: 0.5pt + luma(180),
    fill: (_, row) => if row == 0 { luma(230) } else if calc.odd(row) { luma(250) } else { none },
    inset: 5pt,
    table.header(
      [*Filter Type*],
      align(center)[$f_"r1,E24" \/ "Hz"$],
      align(center)[$f_"r2,E24" \/ "Hz"$],
      align(center)[$f_"0,E24" \/ "Hz"$],
      align(center)[$Delta f_0 \/ "Hz"$],
      align(center)[$delta_(f_0) \/ "%"$],
    ),
    table.hline(y: 1, stroke: 0.8pt + black),
    [Butterworth], [4350.53], [4803.23], [4571.28], [$-51.76$], [$-1.12$],
    table.hline(y: 2, stroke: 0.8pt + luma(120)),
    [Chebyshev ($1 "dB"$)], [4197.11], [5049.63], [4603.68], [$-19.36$], [$-0.42$],
  )),
  kind: table,
  caption: [Recalculated resonant and center frequencies using selected E24 resistors],
) <tab:e24_frequencies>

