% problema_4.m Kendall Salazar Molina C17155
clearvars;

% Parámetros dados
m = 0.01; % kg
k = 5; % N/m
x0 = 0.1; % m
v0 = 0; % m/s
tf = 5; % tiempo final en segundos
h = 5e-4; % paso (N = 1e4 implica h = tf / N)

% Caso a) R = 0(Es decir sin amortiguamiento)
R = 0;
[t, x_a, v_a] = RK4(m, k, R, x0, v0, tf, h);

% Caso b) R = 0.01(Con un "leve" amortiguamiento)
R = 0.01;
[t, x_b, v_b] = RK4(m, k, R, x0, v0, tf, h);%Invocamos el metodo RK4 del archivo adjunto

% Graficamos las soluciones(En rojo el caso amortiguado en azul sin
% amortiguamiento
%Se logra observar que sin amortiguamiento corresponde a MAS
figure;
plot(t, x_a, 'b', 'LineWidth', 1.5);
hold on;
plot(t, x_b, 'r', 'LineWidth', 1.5);
grid on;
xlabel('t (s)');
ylabel('x(t) (m)');
title('Solución de la ecuación de movimiento del sistema masa-resorte');
legend('R = 0', 'R = 0.01');
hold off;