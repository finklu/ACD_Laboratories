# ACD Lab 03 — Switched Capacitor Filter

**Course:** Analog Circuit Design Laboratory (FH JOANNEUM — ECE Master)  
**Reference:** `ACD_Laboratory.pdf`, Chapter 2.5 (*Switched capacitor filter*)

## Objective

Build and characterize an 8th-order, clock-tunable switched-capacitor (SC) low-pass filter (**MAX292** or **MAX295**, dual ±5 V supply) preceded by a non-inverting **LM4562** preamplifier (gain = 100), and measure its output noise using a two-stage **RC4580** post-amplifier.

## Specifications

- **SC-Filter Clock Frequencies:** `500 kHz + 20 kHz * lab_place` and `1000 kHz + 20 kHz * lab_place`
- **Preamplifier:** Non-inverting LM4562, gain = 100 (simulated for `Rg = 50 Ω` and `100 kΩ`)
- **Noise Measurement Amplifier:** Two-stage inverting RC4580 (`fcl = 100 Hz`, `fcu = 40 kHz`, `gain1 = -10`, `gain2 = -100` for `Rg = 51 Ω` / `-10` for `Rg = 10 kΩ`)

## Key Tasks

- **Pre-lab:** Simulate preamplifier noise spectral density and total output noise (`Rg = 50 Ω`, `100 kΩ`) as well as the two-stage amplifier AC response.
- **Lab & Evaluation:** Measure SC-filter magnitude and phase responses at both clock frequencies and plot them together. Observe behavior near the tuning frequency and inspect switching-frequency feedthrough. Measure RMS output noise at 1 MHz clock frequency, determine total input noise voltage and noise voltage density (`Rg = 51 Ω` and `10 kΩ`), and calculate **SNR** and **ENOB** at the SC-filter output.

## Report Template

Edit [`main.typ`](main.typ) and the chapter files under [`chapters/`](chapters/) using VS Code with the [Tinymist](https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist) extension.
