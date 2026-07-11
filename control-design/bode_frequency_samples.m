% Q2(d) - Highlight values on Bode plot AND print them in the Command Window
clear; clc;

s = tf('s');
G = 20/(s*(s+5));

% Required frequencies (rad/s)
w = [0.1 1 10 100];

% Get magnitude & phase at those frequencies
[mag, phase] = bode(G, w);
mag = squeeze(mag);
phase = squeeze(phase);
mag_dB = 20*log10(mag);

% ---- PRINT VALUES IN COMMAND WINDOW ----
fprintf('----------------------------------------------\n');
fprintf('   Frequency (rad/s)   Gain (dB)   Phase (deg)\n');
fprintf('----------------------------------------------\n');

for i = 1:length(w)
    fprintf('      %-7.1f           %7.2f       %7.2f\n', w(i), mag_dB(i), phase(i));
end

fprintf('----------------------------------------------\n');

% ---- CREATE BODE PLOT ----
figure;
h = bodeplot(G);
grid on;
setoptions(h,'FreqUnits','rad/s','PhaseVisible','on');

% Get axes handles: ax(2) magnitude, ax(1) phase
ax = findall(gcf, 'Type','axes');

% ---- MARK POINTS ON MAGNITUDE PLOT ----
axes(ax(2)); hold on;
for i = 1:length(w)
    plot(w(i), mag_dB(i), 'ro', 'MarkerSize', 8, 'LineWidth', 2);
    text(w(i), mag_dB(i), ...
        sprintf('  w=%.1f\n  %.2f dB', w(i), mag_dB(i)), ...
        'Color','yellow','FontSize',10,'FontWeight','bold');
end

% ---- MARK POINTS ON PHASE PLOT ----
axes(ax(1)); hold on;
for i = 1:length(w)
    plot(w(i), phase(i), 'ro', 'MarkerSize', 8, 'LineWidth', 2);
    text(w(i), phase(i), ...
        sprintf('  w=%.1f\n  %.2f°', w(i), phase(i)), ...
        'Color','yellow','FontSize',10,'FontWeight','bold');
end

sgtitle('Bode Plot with Highlighted Frequencies (0.1, 1, 10, 100 rad/s)');
