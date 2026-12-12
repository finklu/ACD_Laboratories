#import "../helpers/lib.typ": *

= Schematic

The complete measuring circuit of the two-stage staggered-tuned MFB active band-pass filter is shown in @fig:schematic. Stage 1 ($U_"1a"$, components $R_1, R_2, R_3, C_1, C_2$) and Stage 2 ($U_"1b"$, components $R_4, R_5, R_6, C_3, C_4$) are implemented using a single LM4562 dual operational amplifier. Each supply pin ($U_"CC" = +5 "V"$, $U_"EE" = -5 "V"$) is decoupled to ground with a $100 "nF"$ capacitor. The marked measurement nodes $U_"in"$ and $U_"out"$ correspond directly to the voltage designations used in 

#figure(
  // Replace placeholder with final schematic (SVG/PDF/high-res PNG):
  // image("../assets/graphics/schematic_bandpass.pdf", width: 100%),
  fig-placeholder(
    "Circuit Schematic of the 2nd-Order Active Band-Pass Filter",
    notes: [
      Insert complete measuring circuit schematic with standardized symbols, final E24/NP0 component values,
      LM4562 pin numbers, $100 "nF"$ supply decoupling capacitors, and clearly labeled measurement nodes
      ($U_"in"$, $U_"out"$) with voltage reference arrows matching
    ],
    height: 8cm,
  ),
  kind: image,
  caption: [Schematic of the 2#super[nd]-order staggered-tuned MFB active band-pass filter with marked measurement points.],
) <fig:schematic>
