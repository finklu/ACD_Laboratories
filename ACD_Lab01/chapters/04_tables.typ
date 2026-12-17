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
The frequency response measurement results of the 2#super[nd]-order active band-pass filter are recorded in @tab:freq_response. Key filter parameters extracted from PSpice simulation and laboratory measurement are summarized in @tab:key_parameters.

#figure(
  stack(
    dir: ttb,
    spacing: 4pt,
    text(size: 9pt, table(
      columns: (1fr, 1fr, 1fr, 1fr, 1fr),
      align: center,
      stroke: 0.5pt + luma(180),
      fill: (_, row) => if row < 3 { luma(230) } else if calc.even(row) { luma(250) } else { none },
      inset: 3.5pt,
      table.vline(x: 1, stroke: 1.5pt + black),
      table.vline(x: 3, stroke: 1.2pt + black),
      table.header(
        table.cell(rowspan: 2, align: center + horizon)[*adjusted*],
        table.cell(colspan: 4, align: center)[*measured*],
        table.cell(colspan: 2, align: center)[*Butterworth*],
        table.cell(colspan: 2, align: center)[*Chebyshev ($1 "dB"$)*],
        align(center)[$f \/ "Hz"$],
        align(center)[$G \/ "dB"$],
        align(center)[$phi \/ degree$],
        align(center)[$G \/ "dB"$],
        align(center)[$phi \/ degree$],
      ),
      table.hline(y: 3, stroke: 1pt + black),
      [1000], [$-32.0$], align(center)[--], [$-34.7$], align(center)[--],
      [1500], [$-24.5$], align(center)[--], [$-28.2$], align(center)[--],
      [2000], [$-17.9$], [$167.18$], [$-21.2$], [$172.50$],
      [2500], [$-11.6$], [$157.25$], [$-14.6$], [$168.56$],
      [3000], [$-4.6$], [$157.51$], [$-7.7$], [$163.71$],
      [3250], [$-1.0$], [$154.28$], [$-3.7$], [$162.47$],
      [3500], [$3.2$], [$145.69$], [$0.9$], [$156.19$],
      [3750], [$8.0$], [$134.27$], [$6.3$], [$144.75$],
      [4000], [$13.6$], [$116.75$], [$13.5$], [$120.42$],
      [4100], [$16.1$], [$103.94$], [$16.6$], [$100.90$],
      [4200], [$18.2$], [$86.88$], [$18.4$], [$72.79$],
      [4300], [$20.1$], [$65.81$], [$18.5$], [$47.25$],
      [4400], [$21.8$], [$45.06$], [$17.9$], [$26.19$],
      [4500], [$22.4$], [$21.13$], [$17.5$], [$10.71$],
      [4600], [$22.6$], [$-2.12$], [$17.3$], [$-0.94$],
      [4700], [$22.3$], [$-26.79$], [$17.6$], [$-12.59$],
      [4800], [$21.3$], [$-49.06$], [$18.1$], [$-26.38$],
      [4900], [$20.2$], [$-69.08$], [$18.7$], [$-46.03$],
      [5000], [$18.4$], [$-86.10$], [$18.6$], [$-70.15$],
      [5100], [$16.3$], [$-98.25$], [$17.5$], [$-92.64$],
      [5200], [$14.8$], [$-111.04$], [$15.3$], [$-112.72$],
      [5300], [$12.8$], [$-117.15$], [$12.9$], [$-126.10$],
      [5400], [$11.2$], [$-124.72$], [$10.5$], [$-135.29$],
      [5500], [$9.4$], [$-129.76$], [$8.5$], [$-140.82$],
      [6000], [$3.3$], [$-147.38$], [$1.0$], [$-156.22$],
      [10000], [$-16.3$], [$-174.54$], [$-19.6$], [$-186.16$],
    )),
    align(left, text(size: 9pt)[Notes: DC offset $= 0 "V"$; "--" indicates phase could not be reliably measured due to high attenuation]),
  ),
  kind: table,
  caption: [Frequency response measurement results ($V_"CC" = +5 "V"$, $V_"EE" = -5 "V"$, $hat(u)_"in" = 100 "mV"$).],
) <tab:freq_response>
#figure(
  stack(
    dir: ttb,
    spacing: 4pt,
    text(size: 9.5pt, table(
      columns: (2.3fr, 1.35fr, 1.35fr),
      align: (left, right, right),
      stroke: 0.5pt + luma(180),
      fill: (_, row) => if row == 0 { luma(225) } else { none },
      inset: 4.5pt,
      table.vline(x: 1, stroke: 1.2pt + black),
      table.vline(x: 2, stroke: 1.2pt + black),
      table.header(
        [*Parameter*],
        align(center)[*Butterworth*],
        align(center)[*Chebyshev ($1 "dB"$)*],
      ),
      table.hline(y: 1, stroke: 0.8pt + black),
      table.cell(colspan: 3, fill: luma(240), align: center)[*Transient Analysis*],
      [Sine output amplitude $hat(u)_"out" \/ "V"$], [$1.362$], [$0.734$],
      [Steady-state sine gain $G_"tran" \/ "dB"$], [$22.7$], [$17.3$],
      [Step peak-to-peak swing $Delta u_"step,pp" \/ "mV"$], [$202.6$], [$170.4$],
      table.cell(colspan: 3, fill: luma(240), align: center)[*AC Sweep Analysis*],
      [Passband gain $G(f_0) \/ "dB"$], [$22.68$], [$17.29$],
      [Maximum gain $G_"max" \/ "dB"$], [$22.68$], [$19.20$],
      [Center frequency $f_0 \/ "Hz"$], [$4565.9$], [$4591.9$],
      [Lower $-3 "dB"$ corner frequency $f_l \/ "Hz"$], [$4238.0$], [$4006.0$],
      [Upper $-3 "dB"$ corner frequency $f_u \/ "Hz"$], [$4919.2$], [$5263.5$],
      [Bandwidth $B \/ "Hz"$], [$681.1$], [$1257.5$],
      table.cell(colspan: 3, fill: luma(240), align: center)[*Noise Analysis*],
      [Peak noise spectral density $u_"n,out,max" \/ (upright(mu)"V" \/ sqrt("Hz"))$], [$1.79$], [$2.51$],
      [Integrated noise ($1 "Hz"$ to $100 "kHz"$) $U_"n,out" \/ upright(mu)"V"$], [$51.6$], [$79.8$],
      [Integrated noise ($1 "Hz"$ to $10 "MHz"$) $U_"n,out" \/ upright(mu)"V"$], [$485.0$], [$480.4$],
      table.cell(colspan: 3, fill: luma(240), align: center)[*Monte Carlo Analysis* ($N_"runs" = 100$)],
      [Bandwidth $B \/ "Hz"$ ($mu plus.minus sigma$)], [$683.5 plus.minus 37.1$], [$1117.5 plus.minus 39.5$],
      [Center frequency $f_0 \/ "Hz"$ ($mu plus.minus sigma$)], [$4578.9 plus.minus 19.4$], [$4625.2 plus.minus 17.9$],
      [Gain $G \/ "dB"$ ($mu plus.minus sigma$)], [$22.66 plus.minus 0.44$], [$17.33 plus.minus 0.59$],
    )),
    align(left, text(size: 9pt)[
      Notes: Sine transient excited at $hat(u)_"in" = 100 "mV"$; AC $f_0 = sqrt(f_l f_u)$; Monte Carlo gain refers to $G_"max"$ (Butterworth) and $G(f_0)$ (Chebyshev).
    ]),
  ),
  kind: table,
  caption: [Summary of key PSpice simulation results for the Butterworth and Chebyshev ($1 "dB"$) band-pass filters],
) <tab:sim_results>

#figure(
  stack(
    dir: ttb,
    spacing: 4pt,
    text(size: 9.5pt, table(
      columns: (2.15fr, 0.9fr, 0.9fr, 1.0fr, 0.9fr, 0.9fr, 1.0fr),
      align: (left, right, right, right, right, right, right),
      stroke: 0.5pt + luma(180),
      fill: (_, row) => if row < 2 { luma(230) } else if calc.odd(row) { luma(250) } else { none },
      inset: 5pt,
      table.vline(x: 1, stroke: 1.5pt + black),
      table.vline(x: 4, stroke: 1.5pt + black),
      table.header(
        table.cell(rowspan: 2, align: center + horizon)[*Parameter*],
        table.cell(colspan: 3, align: center)[*Butterworth*],
        table.cell(colspan: 3, align: center)[*Chebyshev ($1 "dB"$)*],
        align(center)[*Sim.*],
        align(center)[*Meas.*],
        align(center)[*Dev.*],
        align(center)[*Sim.*],
        align(center)[*Meas.*],
        align(center)[*Dev.*],
      ),
      table.hline(y: 2, stroke: 1pt + black),
      [Passband gain $G(f_0) \/ "dB"$], [$22.7$], [$22.6$], [$-0.1 "dB"$], [$17.3$], [$17.5$], [$+0.2 "dB"$],
      [Center frequency $f_0 \/ "Hz"$], [$4565.9$], [$4549.7$], [$-0.35%$], [$4591.9$], [$4630.7$], [$+0.84%$],
      [Lower $-3 "dB"$ freq. $f_l \/ "Hz"$], [$4238.0$], [$4216.4$], [$-0.51%$], [$4006.0$], [$4033.4$], [$+0.68%$],
      [Upper $-3 "dB"$ freq. $f_u \/ "Hz"$], [$4919.2$], [$4937.5$], [$+0.37%$], [$5263.5$], [$5236.6$], [$-0.51%$],
      [Bandwidth $B \/ "Hz"$], [$681.1$], [$721.1$], [$+5.87%$], [$1257.5$], [$1203.2$], [$-4.32%$],
    )),
    align(left, text(size: 9pt)[
      Notes: $f_l, f_u$ at $G(f_0) - 3 "dB"$; $B = f_u - f_l$
    ]),
  ),
  kind: table,
  caption: [Comparison of simulated and measured key band-pass filter parameters],
) <tab:key_parameters>
