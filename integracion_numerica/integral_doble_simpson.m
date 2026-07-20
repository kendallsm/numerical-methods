% Kendall Salazar Molina, C17155
clear;
clc;
% DefiniMOS de la función a integrar en coordenadas cartesianas
f = @(x, y) exp((x^2 / 100^2) + (y^2 / 50^2));

% Límites para x y y (a partir de el contorno x^2 + y^2 = 4)
%Recordando que es una integral doble se utiliza el metodo simpson en 2d,
%además se definen los limites utilizando coordenadas cartesianas
a = -2; % límite inferior para x
b = 2;  % límite superior para x
c = @(x) -sqrt(4 - x^2); % límite inferior para y
d = @(x) sqrt(4 - x^2);  % límite superior para y

% definimos la tolerancia del problema
tol = 1e-5;

% Integración utilizando Simpson adaptativo en 2D
[I, n, m] = Int_Simpson_2D_adapt_variable(f, a, b, c, d, tol);

% SE muestra el resultado
fprintf('El área de la función f(x,y) encerrada en el cilindro x^2 + y^2 = 4 es %.8f\n', I);
%El resultado se guarda en I y además se muestra en la ventana de comandos


