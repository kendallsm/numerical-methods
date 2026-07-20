%Problema_3 Kendall Salazar Molina, C17155
clearvars;
clc,
q = -1.602e-19; % carga del electrón en coulombs
m_e = 9.109e-31; % masa del electrón en kg
B_z = 1.0; % campo magnético en dirección del ejez(Teslas)
E_c = 20e3 * 1.602e-19; % energía cinética inicial
v_0 = sqrt(2 * E_c / m_e); % velocidad inicial del electrón
%%%Todas estas variables se extraen del cófigo visto en clase
% Dirección inicial del electrón, definimos este vector de tres entradas,
% es decir x,y,z
n = [1, 1, 1] / sqrt(3);

% Definimos condiciones iniciales
t_0 = 0;
t_f = 1e-9;
h = t_f / 1e5;
N = (t_f - t_0) / h;

% Creamos los vectores sobre los cuales aplicar el RK4 como lo visto en la
% clase 19
t = linspace(t_0, t_f, N+1);
x = zeros(1, N+1);
y = zeros(1, N+1);
z = zeros(1, N+1);
vx = v_0 * n(1);
vy = v_0 * n(2);
vz = v_0 * n(3);

% Aplicamos RK4
for i = 1:N
    %Definimos la fuerza de lorentz
    ax = (q/m_e) * (vy * B_z - vz * 0);
    ay = (q/m_e) * (vz * 0 - vx * B_z);
    az = (q/m_e) * (vx * 0 - vy * 0);

    % RK4 para x,y,z
    k1x = h * vx;
    k1y = h * vy;
    k1z = h * vz;
    k2x = h * (vx + 0.5 * h * ax);
    k2y = h * (vy + 0.5 * h * ay);
    k2z = h * (vz + 0.5 * h * az);
    k3x = h * (vx + 0.5 * h * ax);
    k3y = h * (vy + 0.5 * h * ay);
    k3z = h * (vz + 0.5 * h * az);
    k4x = h * (vx + h * ax);
    k4y = h * (vy + h * ay);
    k4z = h * (vz + h * az);

    x(i+1) = x(i) + (k1x + 2*k2x + 2*k3x + k4x) / 6;
    y(i+1) = y(i) + (k1y + 2*k2y + 2*k3y + k4y) / 6;
    z(i+1) = z(i) + (k1z + 2*k2z + 2*k3z + k4z) / 6;

    % Distribución de las velocidades
    vx = vx + h * ax;
    vy = vy + h * ay;
    vz = vz + h * az;
end

% Graficamos la solución en 3D
figure;
plot3(x, y, z, 'k');
xlabel('x');
ylabel('y');
zlabel('z');
title('Problema 3: Trayectoria del electrón');

% Ajustamos la enrgía cinética para definir el radio del ciclotrón
Rc = 2.0e-5; % radio del ciclotrón 
B_c = B_z; % campo magnético
Eajustado = (q^2 * B_c^2 * Rc^2) / (2 * m_e); % nuevo valor de la energía cinética, en el sistema SI

% Frecuencia del ciclotrón
fciclo = -q * B_c / (2 * pi * m_e); % frecuencia en Hz
fprintf('Frecuencia del ciclotrón: %.1e Hz\n', fciclo);
%%%Este valor de la frecuencia será reportado en la ventana de comandos