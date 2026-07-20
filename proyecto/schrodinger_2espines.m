clearvars;
clc;

% Primero definimos un estado inicial arbitrario de nuestro sistema, en
% este caso escojimos el primer espín hacia arriba y el segundo hacia
% abajo, lo cuál se puede representar con el siguiente vector:

psi_0 = [0 1 0 0];

% Ahora definimos la ecuación la cual queremos resolver, en este caso es la
% ecuación de Schrödinger:

Schrodinger = @(hamil, psi) -1j*(psi*hamil);

% Queremos calcular los valores de expectación de la polarización en la
% dirección 'z' de ambos espínes, es decir, el valor de expectación de
% ambos Sigma_z:
sx = [0 1 ; 1 0];   % Matriz de Pauli en 'x'
sz = [1 0 ; 0 -1];  % Matriz de Pauli en 'z'
iden = eye(2);      % Matriz identidad 2x2

Sz1 = kron(sz, iden);  
Sz2 = kron(iden, sz);

% Ahora discretizamos el tiempo de 0 a 10 segundos en 2000 pasos:
ti = 0;
tf = 10;
N = 6000;
h = (tf-ti)/N;      % Timestep
t = (ti:h:tf);      % Tiempo discretizado

% Luego creamos un arreglo para ambos espínes donde guardaremos los 
% valores de expectación para luego graficarlos:

obs1 = zeros(size(t));
obs2 = zeros(size(t));

% Obtenemos el Hamiltoniano del sistema con la función creada por
% nosotros(hamiltonian.m) con valores de J y g arbitrarios.

J = 3.0;
g = 1.5;
Hamiltonian = hamiltonian(J,g);

% Y ahora llamamos iterativamente RK4 para avanzar en el tiempo el estado
% del sistema e ir calculando los valores de expectación:

for i=1:size(t,2)

    valor_exp1 = (psi_0 * Sz1) * ctranspose(psi_0);
    valor_exp2 = (psi_0 * Sz2) * ctranspose(psi_0);

    obs1(i) = valor_exp1;
    obs2(i) = valor_exp2;

    psi_n = RK4(Schrodinger, Hamiltonian, psi_0, h);

    % Ahora asignams psi_n a psi_0, de esta manera en la siguiente 
    % iteración, el estado de esta iteración se convierte en el inicial
    % de la siguiente iteración
    psi_0 = psi_n;
end

% Por último graficamos ambos valores de expectación en función del tiempo: 

figure(1)
plot(t, obs1, '.b')
hold on;
plot(t, obs2, '.', Color='#EDB120')
hold off;
%
%
%   El comportamiento es el esperado para 2 espínes y con condiciones
%   periódicas, un comportamiento ondulatorio.
%
%   Se adjunta este archivo (Proyecto.m), la función que calcula el
%   Hamiltoniano para un sistema de 2 espínes (hamiltonian.m) y la función
%   que aplica la regla de Runge-Kutta 4 (RK4.m).
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%