%Kendall Salazar Molina C17155
%(Problema 1)
clearvars; close all; clc;

% Definimos nuestra region
x0 = 0; xn = 1;
y0 = 0; yn = 1;
n = 40; m = 40;
%Definimos nuestros vectores
hx = (xn - x0)/n;
hy = (yn - y0)/m;
x = linspace(x0, xn, n+1);
y = linspace(y0, yn, m+1);

% Definimos la matriz
U = zeros(m+1, n+1);

% Condiciones de frontera
U(:,1)   = 0;     % u(0,y)
U(:,end) = y';    % u(1,y)
U(1,:)   = 0;     % u(x,0)
U(end,:) = x;     % u(x,1)

% Iteración Gauss-Seidel(pág 472 del Burden)
tol = 1e-6; error = 1; iter = 0;
while error > tol
    Uold = U;
    for j = 2:m
        for i = 2:n
            U(j,i) = 0.25*(U(j,i+1)+U(j,i-1)+U(j+1,i)+U(j-1,i));
        end
    end
    error = max(max(abs(U - Uold)));
    iter = iter + 1;
end
fprintf('Problema 1: Convergencia en %d iteraciones, error = %.2e\n', iter, error);

% Gráficamos
figure;
surf(x,y,U);
title('Solución Problema 1');
xlabel('x'); ylabel('y'); zlabel('u');
shading interp; colorbar;
