#import "../helpers/lib.typ": *

= Short Discussion of Measurement Results <sec:discussion>

== Evaluation of Measurement Results and Deviations <sec:discussion_results>
/*
#prep-note(
  "Report Preparation Notes (Guideline Section 1.6)",
  [
    - Comment concisely on the measured frequency response, passband gain at $f_0$, $3 "dB"$ corner frequencies ($f_l$, $f_u$), bandwidth $B$, phase response, and step response in comparison with PSpice simulations and calculations.
    - Explain deviations quantitatively using concrete error estimation (instrument measurement accuracy, reading uncertainty, and the actual component tolerance bounds obtained from the Monte Carlo analysis in @fig:sim_mc_bandwidth, @fig:sim_mc_center_freq, and @fig:sim_mc_gain).
    - Avoid generic statements such as _"deviations are caused by component tolerances and/or measurement errors"_; identify which specific parameter or tolerance actually accounts for any observed shift.
    - Note any discontinuities or out-of-tolerance values and state whether measurements were verified or repeated.
  ],
)
*/
== Measurement of Output Noise Voltage <sec:discussion_noise>
/*
#prep-note(
  "Lab Script Question (Section 2.3): How could the output noise voltage be measured?",
  [
    Answer and justify how the small output noise voltage of the active band-pass filter can be measured practically in the laboratory:
    - Compare the expected integrated RMS output noise voltage from PSpice (@fig:sim_total_noise) against the oscilloscope's intrinsic noise floor and minimum vertical sensitivity.
    - Explain why direct oscilloscope measurement is typically limited by instrument noise/quantization, and describe practical solutions (e.g., cascading an additional low-noise post-amplifier stage with known gain and well-defined measurement bandwidth to raise the noise well above the oscilloscope noise floor, grounding the filter input, using RMS measurement with adequate timebase/acquisition settings, and avoiding $50 "Hz"$ mains hum / shielding against interference, or using a spectrum/FFT analyzer).
  ],
)
*/