%% Active 2nd-Order Band Pass Filter (4th-Order System) - MFB Staggered Tuning
% AI Decleration: Script was written with the help of Google Gemini (Neon,
% November 2026)
clear; clc;

%% 1. USER CONFIGURATION
lab_place   = 3;              % <-- Enter your lab place number (N)
filter_type = 'butterworth';    % <-- Choose: 'butterworth' or 'chebyshev'

ripple_dB   = 1;              % Passband ripple for Chebyshev [dB]
H0_dB       = 20;             % Overall passband gain [dB]
C           = 10e-9;          % Capacitors C1 = C2 = C3 = C4 = 10 nF (NP0)

%% 2. OVERALL FILTER SPECIFICATIONS (Table 2-1)
fl   = 4000 + 50 * lab_place; % Lower -3 dB corner frequency [Hz]
fu   = 5000 + 50 * lab_place; % Upper -3 dB corner frequency [Hz]
B    = fu - fl;               % Bandwidth [Hz]
f0   = sqrt(fl * fu);         % Center frequency [Hz]
d_wn = B / f0;                % Normalized bandwidth (Delta_omega_n)
Q    = 1 / d_wn;              % Overall quality factor
H0   = 10^(H0_dB / 20);       % Linear passband gain

%% 3. 2ND-ORDER LOW-PASS PROTOTYPE COEFFICIENTS (a1, b1, -3 dB normalized)
switch lower(strtrim(filter_type))
    case {'butterworth', 'bw'}
        filter_name = 'Butterworth';
        a1 = sqrt(2);
        b1 = 1.0;

    case {'chebyshev', 'chebychev', 'tcheby', 'cheb'}
        filter_name = sprintf('Chebyshev (%.1f dB Ripple)', ripple_dB);
        eps2  = 10^(ripple_dB / 10) - 1;
        b1p2  = (4 * eps2) / (1 + eps2);
        b1p   = sqrt(b1p2);
        a1p   = sqrt(2 * b1p - b1p2);
        kf2   = (1 + sqrt(1 + 4 / b1p2)) / 2;
        kf    = sqrt(kf2);
        a1    = kf * a1p;
        b1    = kf2 * b1p;

    otherwise
        error('Invalid filter_type. Use ''butterworth'' or ''chebyshev''.');
end

%% 4. STAGGERED TUNING PARAMETERS (Chapter 2.6)
c1 = 4 + (d_wn^2) / b1;
c2 = (a1 * d_wn / b1)^2;
x2 = (c1 + sqrt(c1^2 - 4 * c2)) / 2;
x  = sqrt(x2);

alpha = (x + sqrt(x^2 - 4)) / 2;                     % Detuning factor (real root > 1)
Qi    = ((1 + alpha^2) * b1) / (alpha * d_wn * a1);  % Stage quality factor
Hr    = Qi * d_wn * sqrt(H0 / b1);                   % Stage midband gain (magnitude)
fr1   = f0 / alpha;                                  % Stage 1 center frequency [Hz]
fr2   = f0 * alpha;                                  % Stage 2 center frequency [Hz]

if 2 * Qi^2 <= Hr
    error('Realizability condition failed (2*Qi^2 <= Hr). R3 and R6 would be negative.');
end

%% 5. RESISTOR CALCULATIONS (MFB Topology) & E24 CENTER FREQUENCY
% Stage 1 (fr1)
R2 = Qi / (pi * fr1 * C);
R1 = R2 / (2 * Hr);
R3 = (Hr * R1) / (2 * Qi^2 - Hr);

% Stage 2 (fr2)
R5 = Qi / (pi * fr2 * C);
R4 = R5 / (2 * Hr);
R6 = (Hr * R4) / (2 * Qi^2 - Hr);

R_exact = [R1, R2, R3, R4, R5, R6];
R_e24   = arrayfun(@nearest_e24, R_exact);
R_err   = 100 * (R_e24 - R_exact) ./ R_exact;

% Recalculated stage and overall center frequencies with E24 resistors
fr1_e24 = 1 / (2*pi*C) * sqrt((R_e24(1) + R_e24(3)) / (R_e24(1)*R_e24(2)*R_e24(3)));
fr2_e24 = 1 / (2*pi*C) * sqrt((R_e24(4) + R_e24(6)) / (R_e24(4)*R_e24(5)*R_e24(6)));
f0_e24  = sqrt(fr1_e24 * fr2_e24);

%% 6. DISPLAY RESULTS
fprintf('==============================================================\n');
fprintf('  2nd-Order Active Band Pass (%s) | Lab Place N = %d\n', filter_name, lab_place);
fprintf('==============================================================\n');
fprintf('Overall Specifications:\n');
fprintf('  fl    = %8.2f Hz     |  fu   = %8.2f Hz\n', fl, fu);
fprintf('  f0    = %8.2f Hz     |  B    = %8.2f Hz\n', f0, B);
fprintf('  d_wn  = %8.5f        |  Q    = %8.5f\n', d_wn, Q);
fprintf('  H0    = %8.2f (%.1f dB) |  C    = %8.2f nF\n', H0, H0_dB, C*1e9);
fprintf('--------------------------------------------------------------\n');
fprintf('Prototype & Staggered-Tuning Parameters:\n');
fprintf('  a1    = %8.5f        |  b1   = %8.5f\n', a1, b1);
fprintf('  alpha = %8.6f       |  Qi   = %8.6f\n', alpha, Qi);
fprintf('  Hr    = %8.6f       |  2Qi^2 > Hr: OK (%.2f > %.2f)\n', Hr, 2*Qi^2, Hr);
fprintf('  fr1   = %8.2f Hz     |  fr2  = %8.2f Hz\n', fr1, fr2);
fprintf('--------------------------------------------------------------\n');
fprintf('Resistors (Exact vs. E24 1%% Standard Values):\n');
fprintf('  Comp  |     Exact [Ohm]    |    E24 [Ohm]     |  Error [%%]\n');
fprintf('  ------+--------------------+------------------+-----------\n');
names = {'R1', 'R2', 'R3', 'R4', 'R5', 'R6'};
for k = 1:6
    fprintf('   %s   |  %14.2f    |  %12.2f    |  %+6.2f%%\n', ...
        names{k}, R_exact(k), R_e24(k), R_err(k));
end
fprintf('--------------------------------------------------------------\n');
fprintf('Recalculated Frequencies (E24 Resistors):\n');
fprintf('  fr1_e24 = %7.2f Hz    |  fr2_e24 = %7.2f Hz\n', fr1_e24, fr2_e24);
fprintf('  f0_e24  = %7.2f Hz    |  Error   = %+6.2f Hz (%+.2f%%)\n', ...
    f0_e24, f0_e24 - f0, 100 * (f0_e24 - f0) / f0);
fprintf('==============================================================\n');

%% LOCAL HELPER FUNCTION
function r_std = nearest_e24(r_val)
    % Finds the closest standard E24 resistor value
    e24 = [1.0 1.1 1.2 1.3 1.5 1.6 1.8 2.0 2.2 2.4 2.7 3.0 ...
           3.3 3.6 3.9 4.3 4.7 5.1 5.6 6.2 6.8 7.5 8.2 9.1];
    dec = floor(log10(r_val));
    candidates = [e24 * 10^dec, 10^(dec + 1)];
    [~, idx] = min(abs(candidates - r_val));
    r_std = candidates(idx);
end
