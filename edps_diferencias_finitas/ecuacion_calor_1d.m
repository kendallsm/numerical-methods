%Kendall Salazar Molina C17155
%(Problema 4)
clearvars; close all; clc;

% Parámetros
L = 0.25; % m
alpha = 97e-6; % m^2/s
nx = 100;
nt = 5000;
h = L/nx;
k = 0.25; % s
r = alpha*k/h^2;
%Definimos los vectores
x = linspace(0,L,nx+1);
t = 0:k:(nt*k);

% Definimos la condición inicial dada en el problema
T0 = 150*sin(pi*x/L);
T = T0';

% hacemos la iteración temporal (esquema explícito), como en la de calor
for j=1:nt
    Tnew = T;
    for i=2:nx
        Tnew(i) = T(i) + r*(T(i+1)-2*T(i)+T(i-1));
    end
    % Definimos las condiciones de frontera Neumann
    Tnew(1)  = Tnew(2);
    Tnew(end)= Tnew(end-1);
    T = Tnew;

    if mod(j,200)==0
        plot(x,T,'r','LineWidth',1.5);%Acá graficamos
        title(['Distribución T(x,t) en t = ',num2str(t(j)),' s']);
        xlabel('x (m)'); ylabel('Temperatura (°C)');
        ylim([0 160]); grid on;
        pause(0.02);
    end
end
