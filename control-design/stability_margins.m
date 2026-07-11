% Bode plot with margins for G(s) = 20 / (s*(s+5))

s = tf('s');
G = 20/(s*(s+5));

% Plot Bode with margins
figure;
margin(G);
grid on;
title('Bode Plot with Stability Margins for G(s)');

% Extract margin values and name their frequencies by the margins they support.
% MATLAB returns the phase-crossover frequency (for gain margin) third and the
% gain-crossover frequency (for phase margin) fourth.
[GM, PM, phaseCrossover, gainCrossover] = margin(G);

fprintf('Stability Margins for G(s) = 20/(s*(s+5)) \n');
fprintf('Gain Margin (dB): %g\n', 20*log10(GM));     % GM is ratio → convert to dB
fprintf('Phase Margin (deg): %g\n', PM);
fprintf('Phase Crossover Frequency (rad/s): %g\n', phaseCrossover);
fprintf('Gain Crossover Frequency (rad/s): %g\n', gainCrossover);

% Check closed-loop stability
CL = feedback(G,1);
if isstable(CL)
    fprintf('Closed Loop Stable?  Yes\n');
else
    fprintf('Closed Loop Stable?  No\n');
end
