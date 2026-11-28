
% Matrices A, B, C y D
A = [-0.5 0.25; 0.5 -1];  B = [0.5; 0];
C = eye(2);               D = [0; 0];

% Modelo en espacio de estados creado a partir de las matrices
sys = ss(A,B,C,D);

% Respuesta al escalón y al impulso
figure; step(sys);    title('Escalón u = 1 m^3/s')
figure; impulse(sys); title('Impulso')

% Respuesta ante una entrada variable en un intervalo de 25 s
t = 0:0.01:25;
u = 2*sin(0.4*t) + 2.5;
figure; lsim(sys,u,t); title('Entrada variable')