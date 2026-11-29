# ACD Lab 01 — Active Band Pass Filter

**Course:** Analog Circuit Design Laboratory (FH JOANNEUM — ECE Master)  
**Reference:** `ACD_Laboratory.pdf`, Chapter 2.3 (*Active band pass filter*)

## Objective

Design, simulate, build, and characterize a 2nd-order active band pass filter using the dual OpAmp **LM4562** (±5 V supply) by cascading two staggered-tuned 1st-order multi-feedback filter stages.

## Specifications

- **Types:** Butterworth and Chebyshev (1 dB ripple)
- **Gain:** 20 dB
- **Lower / Upper Corner Frequencies:** `fl = 4000 + 50 * lab_place Hz`, `fu = 5000 + 50 * lab_place Hz`
- **Components:** E24 resistors (1% tolerance), 10 nF NP0 capacitors (1% tolerance), 100 nF supply decoupling capacitors

## Key Tasks

- **Pre-lab:** Hand-derive the single-stage transfer function and component values (solving for `α`), and run PSpice simulations (transient sine & unit step, AC Bode, noise voltage density, total output noise, and Monte Carlo histograms for 3 dB bandwidth, center frequency, and gain variation).
- **Lab & Evaluation:** Build the circuit on a prototype board, measure frequency response (magnitude & phase), passband gain, 3 dB corner frequencies, and step response. Plot simulated vs. measured responses in a combined Bode diagram and explain how output noise voltage can be measured.

## Report Template

Edit [`main.typ`](main.typ) and the chapter files under [`chapters/`](chapters/) using VS Code with the [Tinymist](https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist) extension.
