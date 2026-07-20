%%problema3 Kendall Salazar Molina C17155
clear;
clc;
% Escribimos nuestra funcion como la derivada despejada
f = @(t, y) 2*sin(20*t)*y^3 - t^3*y;

% Condiciones iniciales dadas en el problema
y0 = 1;
t0 = 0;
tf = 2;
h = 0.005;

% Número de pasos
N = (tf - t0) / h;


% Inicialización de los vectores de tiempo y solución, guardamos con 0 para
% que se sobreescriba luego con el RK4
t = t0:h:tf;
y = zeros(size(t));
y(1) = y0;

% Método de Runge-Kutta de cuarto orden, como unicamente era necesario el
% for, se hizo qui mismo
for i = 1:N
    k1 = h * f(t(i), y(i));
    k2 = h * f(t(i) + h/2, y(i) + k1/2);
    k3 = h * f(t(i) + h/2, y(i) + k2/2);
    k4 = h * f(t(i) + h, y(i) + k3);
    y(i+1) = y(i) + (1/6) * (k1 + 2*k2 + 2*k3 + k4);
end

% Graficamos la solución(Se comprobo en matemática también)
figure;
plot(t, y, 'LineWidth', 1.2);
grid on;
xlabel('t');
ylabel('y(t)');

