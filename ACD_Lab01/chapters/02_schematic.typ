#import "../helpers/lib.typ": *

= Schematic <sec:schematic>

@fig:schematic_butterworth and @fig:schematic_chebyshev show the circuit schematics of the 2#super[nd]-order Butterworth and $1 "dB"$ passband-ripple Chebyshev active band-pass filters, respectively. The amplifiers operate from symmetric supply rails ($V_"CC" = +5 "V"$, $V_"EE" = -5 "V"$). Each supply pin is decoupled to ground with a $100 "nF"$ ceramic capacitor (omitted in the simulation schematics).

#figure(
  image("/assets/graphics/schematics/acd_lab01_2ndorderbandpass_butterworth.svg", width: 100%),
  kind: image,
  caption: [Schematic of the 2#super[nd]-order Butterworth active band-pass filter],
) <fig:schematic_butterworth>

#figure(
  image("/assets/graphics/schematics/acd_lab01_2ndorderbandpass_chebyshev.svg", width: 100%),
  kind: image,
  caption: [Schematic of the 2#super[nd]-order Chebyshev ($1 "dB"$ ripple) active band-pass filter],
) <fig:schematic_chebyshev>
