%Kendall Salazar  Molina C17155
%(Problema 3)
clearvars; close all; clc;

% Definimos nuestra región
L=0.10;  % m
n=40; m=40;
hx=L/n; hy=L/m;
x=linspace(0,L,n+1);
y=linspace(0,L,m+1);

U=zeros(m+1,n+1);

% Condiciones Dirichlet
U(:,1)=100;  % u(0,y)=100V
U(:,end)=25; % u(L,y)=25V

% Iteración
tol=1e-6; error=1; iter=0;
while error>tol
    Uold=U;
    for j=2:m
        for i=2:n
            if j==1
                U(j-1,i)=U(j+1,i); % Neumann en y=0
            elseif j==m+1
                U(j+1,i)=U(j-1,i); % Neumann en y=L
            end
            U(j,i)=0.25*(U(j,i+1)+U(j,i-1)+U(j+1,i)+U(j-1,i));
        end
    end
    error=max(max(abs(U-Uold)));
    iter=iter+1;
end
fprintf('Problema 3: Convergencia en %d iteraciones, error = %.2e\n',iter,error);

% Graficamos
figure;
surf(x,y,U);
title('Solución (Problema 3)');
xlabel('x'); ylabel('y'); zlabel('u(V)');
shading interp; colorbar;
