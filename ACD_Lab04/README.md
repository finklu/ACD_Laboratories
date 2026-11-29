# ACD Lab 04 — Optimized Preamplifier Circuit

**Course:** Analog Circuit Design Laboratory (FH JOANNEUM — ECE Master)  
**Reference:** `ACD_Laboratory.pdf`, Chapter 2.6 (*Optimized Preamplifier Circuit*)

## Objective

Optimize the non-inverting preamplifier stage from Chapter 2.5 (gain = 101) to minimize total output noise, and achieve further noise reduction by connecting two identical **LM4562** preamplifier stages in parallel.

## Specifications

- **Topology:** Single-OpAmp optimized non-inverting stage (gain = 101) and parallel two-OpAmp **LM4562** low-noise preamplifier
- **Simulation Source Resistances:** `Rg = 50 Ω` and `100 kΩ`
- **Noise Measurement Post-Amplifier:** Two-stage inverting **RC4580** amplifier from Chapter 2.5 (without the multi-feedback low-pass filter)

## Key Tasks

- **Pre-lab:** Simulate both the 1-OpAmp and 2-OpAmp preamplifier stages (AC analysis, noise voltage spectral density, and total output noise voltage for `Rg = 50 Ω` and `100 kΩ`).
- **Lab & Evaluation:** Build the optimized two-OpAmp circuit on a prototype board, measure magnitude and phase responses for both 1-OpAmp and 2-OpAmp circuits, measure **THD2** and **THD3** via oscilloscope FFT (`Uoutpp = max` and `max/2`) and calculate THD, and measure total output noise (input grounded, 20 ms/div, RMS).

## Report Template

Edit [`main.typ`](main.typ) and the chapter files under [`chapters/`](chapters/) using VS Code with the [Tinymist](https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist) extension.
