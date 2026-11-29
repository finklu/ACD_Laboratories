# ACD Lab 02 — ADC-Driver and Anti-Aliasing Filter

**Course:** Analog Circuit Design Laboratory (FH JOANNEUM — ECE Master)  
**Reference:** `ACD_Laboratory.pdf`, Chapter 2.4 (*ADC-Driver and anti-aliasing filter*)

## Objective

Design, simulate, build, and verify a single-ended-to-differential driver for the **AD7626** ADC incorporating a 2nd-order active low-pass anti-aliasing filter based on the **LM4562** dual OpAmp.

## Specifications

- **Corner Frequencies:** `fcl = 100 Hz`, `fcu = 10 kHz + 1 kHz * lab_place`
- **Total Differential Gain:** 20 (`gain1 = -10`, `total gain = -20`)
- **Output DC Offset:** 1 V on both differential outputs
- **Fixed Capacitors:** `C1 = 150 pF`, `C2 = 4.7 nF`

## Key Tasks

- **Pre-lab:** Perform hand calculations and SPICE simulations (AC Bode plot, time-domain sine wave on both outputs, total output noise voltage spectral density, and total output noise voltage with cursors).
- **Lab & Evaluation:** Assemble the prototype circuit, measure differential passband sine-wave output (via oscilloscope math), magnitude/phase frequency response, and step response. Compare measured vs. simulated responses in one Bode plot and calculate **SNR** and **ENOB** for ADC full-scale input.

## Report Template

Edit [`main.typ`](main.typ) and the chapter files under [`chapters/`](chapters/) using VS Code with the [Tinymist](https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist) extension.
