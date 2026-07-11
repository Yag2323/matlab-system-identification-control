% Compensated system, overall transfer function and Bode plot

clear; clc;
s = tf('s');

% Original plant
G = 20/(s*(s+5));

% Lead compensator from Q2(e)
alpha = 5.47;
z = 2.57;
p = 14.0;
Gc = alpha * (s + z) / (s + p);      % Gc(s) = 5.47 (s+2.57)/(s+14)

% Overall open-loop with compensator
L = Gc * G;

% Overall closed-loop transfer function with unity feedback
T = feedback(L, 1);

disp('Overall closed-loop transfer function T(s) = ');
disp(T);

% Bode plot of compensated open-loop with margins
figure;
margin(L);                 % Bode + gain/phase margins for compensated system
grid on;
title('Bode Plot with Margins – Compensated System G_c(s)G(s)');
