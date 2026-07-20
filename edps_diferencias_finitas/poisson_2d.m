%Kendall Salazar Molina C17155
%(Problema 2)
clearvars; close all; clc;

% Definimos nuestra region
x0=0; xn=pi;
y0=0; yn=pi/2;
nx=40; ny=40;
hx=(xn-x0)/nx; hy=(yn-y0)/ny;
x=linspace(x0,xn,nx+1);
y=linspace(y0,yn,ny+1);
%Definimos la grilla
[X,Y]=meshgrid(x,y);
f = - (cos(X+Y) + cos(X-Y)); % término fuente

% Matriz solución
U=zeros(ny+1,nx+1);

% Definimos condiciones de frontera
U(:,1)=cos(y);        % u(0,y)
U(:,end)=-cos(y);     % u(pi,y)
U(1,:)=cos(x);        % u(x,0)
U(end,:)=0;            % u(x,pi/2)

% Iteración Gauss-Seidel(pag473 del libro)y diferencias finitas
tol=1e-6; error=1; iter=0;
while error>tol
    Uold=U;
    for j=2:ny
        for i=2:nx
            U(j,i)=0.25*(U(j,i+1)+U(j,i-1)+U(j+1,i)+U(j-1,i)-hx^2*f(j,i));
        end
    end
    error=max(max(abs(U-Uold)));
    iter=iter+1;
end
fprintf('Problema 2: Convergencia en %d iteraciones, error = %.2e\n',iter,error);

% Gráfica
figure;
surf(x,y,U);
title('Solución Problema 2');
xlabel('x'); ylabel('y'); zlabel('u');
shading interp; colorbar;
