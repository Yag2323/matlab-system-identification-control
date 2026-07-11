%% Q1(a–f) Step-by-step printing (20 positive peaks + robust average)
script_dir = fileparts(mfilename('fullpath'));
file_name = fullfile(script_dir, 'data', 'pendulum_acceleration.csv');
g = 9.8;  % m/s^2

if ~isfile(file_name)
    error(['Missing pendulum dataset. Add data/pendulum_acceleration.csv ' ...
           'using the schema documented in data/README.md.']);
end

% --- (b) Load data (skip header if present) ---
A = readmatrix(file_name,'HeaderLines',1);
t = A(:,1); a = A(:,2);

% --- Find positive peaks across 1–20 s ---
win = (t >= 1) & (t <= 20);
t = t(win); a = a(win);

% A conservative separation to avoid shoulder peaks (tune if needed):
[pk, loc] = findpeaks(a, 'MinPeakDistance', 50, 'MinPeakHeight', 0);
assert(numel(loc) >= 20, 'Fewer than 20 positive peaks found in [1,20] s');

% Keep first 20
idx20 = loc(1:20);
tpk = t(idx20);
xpk = a(idx20);

% --- (b) Plot + peaks table ---
pad = 10; sidx = max(1, idx20(1)-pad); eidx = min(numel(t), idx20(end)+pad);
figure; plot(t(sidx:eidx), a(sidx:eidx), 'b-', 'LineWidth',1.3); hold on; grid on;
plot(tpk, xpk, 'ro','MarkerFaceColor','r'); xlabel('Time (s)'); ylabel('a_x (m/s^2)');
title('Damped Pendulum (Selected 20 Positive Peaks)'); legend('Trace','+ peaks','Location','best');

PeakNumber = (1:20).';
PeakData = table(PeakNumber, tpk, xpk, ...
    'VariableNames', {'Peak#','Time_s','AccelPeak_mps2'});
disp('--- Peak table (first 20 positive peaks) ---');
disp(PeakData);

% --- (c) Logarithmic decrement: single-pair (1 vs 20) ---
n = 19;             % cycles between peak #1 and #20
x1 = xpk(1); x20 = xpk(end);
delta_single = (1/n) * log(x1 / x20);

% Damped period and frequencies from same 1..20 set
T_single = (tpk(end) - tpk(1)) / n;
omega_d_single = 2*pi / T_single;
zeta_single = delta_single / sqrt( (2*pi)^2 + delta_single^2 );
omega_n_single = omega_d_single / sqrt(1 - zeta_single^2);

fprintf('\n=== Single-pair method (peaks #1 and #20) ===\n');
fprintf('n = %d cycles\n', n);
fprintf('x1 = %.6g, x20 = %.6g -> delta = (1/%d)*ln(x1/x20) = %.6g\n', x1, x20, n, delta_single);
fprintf('T = (t20 - t1)/%d = (%.6f - %.6f)/%d = %.6f s\n', n, tpk(end), tpk(1), n, T_single);
fprintf('omega_d = 2*pi/T = %.6f rad/s\n', omega_d_single);
fprintf('zeta = delta/sqrt((2*pi)^2 + delta^2) = %.6g\n', zeta_single);
fprintf('omega_n = omega_d/sqrt(1 - zeta^2) = %.6f rad/s\n', omega_n_single);

% --- (c) Robust median-based decrement using many pairs ---
pairs = [];  % [m, k, delta_m]
for m = 1:4     % compare peaks m apart (1..4 cycles)
    for k = 1:(20-m)
        dm = (1/m) * log( xpk(k) / xpk(k+m) );
        pairs = [pairs; m, k, dm]; %#ok<AGROW>
    end
end
delta_med = median(pairs(:,3));
zeta_med = delta_med / sqrt( (2*pi)^2 + delta_med^2 );

% For a matching period, still use the average spacing of same-sign peaks:
T_med = mean(diff(tpk));
omega_d_med = 2*pi / T_med;
omega_n_med = omega_d_med / sqrt(1 - zeta_med^2);

fprintf('\n=== Robust multi-pair method (median over m=1..4) ===\n');
fprintf('delta_m samples (median) = %.6g\n', delta_med);
fprintf('T (mean spacing of 20 same-sign peaks) = %.6f s\n', T_med);
fprintf('omega_d = %.6f rad/s\n', omega_d_med);
fprintf('zeta (from median delta) = %.6g\n', zeta_med);
fprintf('omega_n = %.6f rad/s\n', omega_n_med);

% --- (d) q and l (use the robust set by default) ---
zeta_use   = abs(zeta_med);       % ensure positive damping for physical model
omega_n_use = omega_n_med;

q = 2*zeta_use*omega_n_use;
l = g / (omega_n_use^2);

fprintf('\n=== Derived parameters (using |zeta_med|, omega_n_med) ===\n');
fprintf('q = 2*zeta*omega_n = %.6f 1/s\n', q);
fprintf('l = g/omega_n^2 = %.6f m\n', l);

% --- (f) Simulate equivalent 2nd-order model ---
num = omega_n_use^2;
den = [1, 2*zeta_use*omega_n_use, omega_n_use^2];
sys = tf(num, den);

figure; impulse(sys, 10); grid on;
title('Typical Decaying Response (Equivalent 2nd-Order Model)');
