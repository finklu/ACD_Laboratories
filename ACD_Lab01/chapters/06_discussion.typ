#import "../helpers/lib.typ": *

= Short Discussion of Measurement Results <sec:discussion>

== Evaluation of Measurement Results and Deviations <sec:discussion_results>

The comparision between measured and simulated bode plots in @fig:bode_combined_butterworth and @fig:bode_combined_chebyshev shows that the measured responses closely track the simulations. At frequencies smaller $1500 "Hz"$ and greater than $10 "kHz"$, stopband attenuation reduces the output to a few millivolts, preventing a reliable measurement of gain and phase.

As summarized in @tab:key_parameters, both filters match the simulated passband gain in @fig:meas_passband_butterworth and @fig:meas_passband_chebyshev and center frequency within $0.2 "dB"$ and $0.84%$. All measured parameters lie within the $plus.minus 1%$ component-tolerance bounds of the Monte Carlo analysis in @tab:sim_results and @fig:sim_mc_bandwidth to @fig:sim_mc_gain.

The measured step responses in @fig:meas_step_butterworth and @fig:meas_step_chebyshev confirm the simulated time-domain behavior from @fig:sim_transient_step. The Butterworth filter shows a smoothly decaying oscillation, whereas the Chebyshev filter shows the characteristic beating envelope of its staggered high-$Q$ stages.

The noise analysis in @fig:sim_noise_density and @fig:sim_total_noise 
shows the low-frequency op-amp noise below $100 "Hz"$, a clear passband peak shaped by the filters transfer function ($1.79 upright(mu)"V"\/ sqrt("Hz")$ for Butterworth and double-peaked up to $2.51 upright(mu)"V"\/ sqrt("Hz")$ for Chebyshev) and a high-frequency rise above $1 "MHz"$. For that reason, the total output noise voltage jumps after the passband to a plateau of $51.6 upright(mu)"V"$ (Butterworth) and $79.8 upright(mu)"V"$ (Chebyshev) up to $100 "kHz"$. The Chebyshev filter produces higher in-band noise due to its wider bandwidth, higher stage $Q_i$ and larger resistor values. Above $1 "MHz"$, integrating the wideband high-frequency floor increases the total RMS noise to $approx 485 upright(mu)"V"$ and $480 upright(mu)"V"$ at $10 "MHz"$.
#pagebreak()
== Measurement of Output Noise Voltage <sec:discussion_noise>

As can be seen in @fig:sim_total_noise, the total output noise voltage up to $100 "kHz"$ is only $U_"n,out" approx 51.6 upright(mu)"V"$ (Butterworth) and $79.8 upright(mu)"V"$ (Chebyshev). Since these low-voltage levels lie below the intrinsic noise floor of the used oscilloscope, a direct measurement would primarily capture instrument noise.

For a valid measurement, the filter input is shorted to ground ($U_"in" = 0 "V"$) and the output is fed into a low-noise post-amplifier with high gain $A_"v"$ (e.g., $A_"v" = 100$ to $1000$). This raises the signal above the noise floor of the  oscilloscope.

By applying superposition, the measured voltage is $u_"n,meas"(t) = A_"v" dot u_"n,out"(t) + u_"n,floor"(t)$, where $u_"n,floor"(t)$ is the intrinsic noise of the measurement setup (recorded with the filter disconnected and the post-amplifier input shorted to ground). Squaring and time-averaging yields the total noise power. Because the filter and setup noise sources are statistically independent (orthogonal, $Psi_(x y)(0) = 0$), the cross-term vanishes and their powers add directly:

$ U_"n,meas"^2 = (A_"v" dot U_"n,out")^2 + U_"n,floor"^2 quad arrow.r.double quad U_"n,out" = sqrt(U_"n,meas"^2 - U_"n,floor"^2) / A_"v" $
