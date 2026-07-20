%Problema_1 Kendall Salazar Molina, C17155
clearvars;
clc;
f = @(t, y) -t*y + (4*t)/y; %Función anonima, esta es la ecuación diferencial a resolver
f1 = @(t) sqrt(4 - 3*exp(-t.^2)); % función comparativa dada por el profesor

%Se definen las condiciones iniciales especificadas en el problema
y_0 = 1;
t_0 = 0;
t_f = 1;

%Definimos parametros para RK4
iteraciones = 1000 ; %definimos el número de iteraciones
h = (t_f-t_0)/iteraciones; %Tamaño de los pasos para el RK4
t = t_0:h:t_f; %definimos limites
t1 = t_0:0.01:t_f; %definimos limites
y = zeros(size(t)); %Creamos el vector de ceros sobre cual iterar
y(1) = y_0; %condicion inicial

%Aplicamos RK4
for i = 1:iteraciones
    k1 = h*f(t(i), y(i));
    k2 = h*f(t(i) + h/2, y(i) + k1/2);
    k3 = h*f(t(i) + h/2, y(i) + k2/2);
    k4 = h*f(t(i) + h, y(i) + k3);
    y(i+1) = y(i) + (k1 + 2*k2 + 2*k3 + k4) / 6;
end

%Resultado
figure;
plot(t, y, 'b', 'DisplayName', 'Solución RK4');
hold on;
plot(t1, f1(t1), '--r', 'DisplayName', 'Función dada');
xlabel('t');
ylabel('y');
legend;
title('Solución ecuación diferencial');
hold off;


% Se observa que la solución es la misma que la función dada por el
% profesor