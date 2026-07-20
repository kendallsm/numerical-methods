%%Problema 2 parte A Kendall Salazar  Molina C17155
clearvars;
clc;

%Por definición tenemos que I = int( r^2 dm ), donde int -> integral. 
%Definimos el diferencial de la siguiente forma: dm = rho dV,con dV = dxdydz y r^2=(x^2+y^2+z^2) 
%r es la distancia del origen al dm

%Definimos las variables otorgadas en el problema(en metros):
L= 0.25; 
a = 0.02;
b = 0.04; 

rho_cte = 100; % kg/m^2

% Límites de integración
z_1 = -a/2;
z_2 = a/2;
y_1 = -b/2;
y_2 = b/2;
x_1 = 0;
x_2 = -L;

% Función que integraremos
h = @(x,y,z) rho_cte*(x^2+y^2+z^2);

% Número de puntos aleatorios
N = 10e6;

% Definimos el volumen
V = (z_1 - z_2) * (y_1 - y_2) * (x_1 - x_2);

% Construimos los vectores en donde se ejecutara el metodo
fi = 0;
Gi = zeros(N, 1);

% Generamos los puntos y evaluamos en el metodo de Montecarlo adaptado a  3
% dimensiones
for i = 1:N
    x = x_1 + (x_2 - x_1) * rand(1);
    y = y_1 + (y_2 - y_1) * rand(1);
    z = z_1 + (z_2 - z_1) * rand(1);
    valor = h(x, y, z);
    fi = fi + valor;
    Gi(i) = valor;
end

% Estimación de la integral
sf = (1 / N) * fi;
I = V * sf;

disp('I = 4.2e-4 kg·m^2, esto esta almacenado en variable')
disp('Al evaluar la integral en matemática se obtiene 0.00042')


