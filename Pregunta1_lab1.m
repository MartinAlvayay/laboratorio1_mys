
t = (0:0.01:8)';          % tiempo de 0 a 8 seg con paso de 0.01

%% 1. Armar el modelo en espacio de estados
A = [0   1;               % matriz A (la dinámica del sistema)
    -5  -2];
B = [0; 10];              % matriz B (entrada)
C = [1   0];              % matriz C (salida, toma el estado x1)
D = 0;                    % sin transmisión directa

sys = ss(A, B, C, D);     % se arma el sistema en espacio de estados
x0  = [-2; 4];            % condiciones iniciales [y(0); y'(0)]

%% 2. Sacar RENC (initial) y RESC (step)
y_renc_sim = initial(sys, x0, t);   % RENC: entrada 0, parte desde x0
y_resc_sim = step(sys, t);          % RESC: escalón unitario, sin cond iniciales (x0 = 0)

%% 3. Respuesta total
% como es lineal, se suman las dos por superposición
y_tot_sim = y_renc_sim + y_resc_sim;

%% 4. Ecuaciones analíticas (a mano)
y_renc_teo = exp(-t) .* (-2*cos(2*t) + sin(2*t));      % fórmula RENC
y_resc_teo = 2 - exp(-t) .* (2*cos(2*t) + sin(2*t));   % fórmula RESC
y_tot_teo  = 2 - 4*exp(-t) .* cos(2*t);                % fórmula respuesta total

%% 5. Gráficos comparando MATLAB con lo teórico
figure;               
subplot(3, 1, 1);         % RENC
plot(t, y_renc_sim, 'b', t, y_renc_teo, 'r--', 'LineWidth', 1.5); % se superponen los graficos
grid on;
title('RENC (Entrada Cero)');
xlabel('Tiempo [s]'); ylabel('y_{renc}(t)');
legend('MATLAB (initial)', 'Teórica');

subplot(3, 1, 2);         % RESC
plot(t, y_resc_sim, 'b', t, y_resc_teo, 'r--', 'LineWidth', 1.5);
grid on;
title('RESC (Estado Cero)');
xlabel('Tiempo [s]'); ylabel('y_{resc}(t)');
legend('MATLAB (step)', 'Teórica');

subplot(3, 1, 3);         % Respuesta Total
plot(t, y_tot_sim, 'b', t, y_tot_teo, 'r--', 'LineWidth', 1.5);
grid on;
title('Respuesta Total');
xlabel('Tiempo [s]'); ylabel('y(t)');
legend('MATLAB (Total)', 'Teórica');
