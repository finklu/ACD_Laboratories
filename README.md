# Analog Circuit Design Laboratory (`ACD_Laboratories`)

Repository containing the laboratory reports for the **Analog Circuit Design Laboratory** (Electronic & Computer Engineering Master, **FH JOANNEUM**), based on the laboratory script *ACD_Laboratory.pdf* (Rev. 4.4 / WS2027, R. Okorn).

Each subfolder is scaffolded from [`typst-ECE-template`](https://github.com/finklu/typst-ECE-template) (`salloker` branch) and corresponds to an exercise in Chapter 2 (*Electronic lab*) of the script.

## Repository Structure

| Folder | Chapter | Topic | Key Devices / Concepts |
| :--- | :--- | :--- | :--- |
| [`ACD_Lab01/`](ACD_Lab01/) | 2.3 | Active band pass filter | 2nd-order staggered-tuned MFB filter (LM4562), Butterworth & Chebyshev, Monte Carlo & Bode comparison |
| [`ACD_Lab02/`](ACD_Lab02/) | 2.4 | ADC-Driver and anti-aliasing filter | Single-ended to differential AD7626 driver + 2nd-order LP filter (LM4562), SNR & ENOB |
| [`ACD_Lab03/`](ACD_Lab03/) | 2.5 | Switched capacitor filter | 8th-order clock-tunable SC filter (MAX292/MAX295), LM4562 preamplifier, RC4580 noise measurement, SNR & ENOB |
| [`ACD_Lab04/`](ACD_Lab04/) | 2.6 | Optimized Preamplifier Circuit | Low-noise 1-OpAmp & parallel 2-OpAmp LM4562 preamplifier, FFT THD2/THD3 & RMS noise measurement |

## General Lab Workflow

1. **Preparation (Pre-lab):** Literature review, mathematical circuit analysis, hand dimensioning, SPICE simulations (including Bode plots and noise analysis), prototype assembly on a plug-in board, and draft report preparation.
2. **Laboratory Measurement:** Circuit commissioning, measurements (frequency response, step response, distortion, noise), and data recording.
3. **Evaluation & Finalization:** Measurement vs. simulation comparison (combined Bode plots), answering all script questions with justification, and finalizing the report according to the Moodle *Guidelines for the preparation of laboratory reports*.

## Working with the Typst Templates

- Open the repository in **VS Code** with the [Tinymist](https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist) extension for live preview, linting, and PDF export.
- In each lab folder, configure metadata in `main.typ` and author content in `chapters/`.
- Installing the [Latin Modern Roman](https://www.gust.org.pl/projects/e-foundry/latin-modern/download) font is recommended for the original IEE template appearance.
