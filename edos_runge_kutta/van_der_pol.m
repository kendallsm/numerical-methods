% Problema_2 Kendall Salazar Molina, C17155
f = @(t, y, dy) [dy; (1-y^2)*dy - y]; %Función anonima, esta es la ecuación diferencial a resolver

%Se definen las condiciones iniciales especificadas en el problema
t_0 = 0;
y_0 = 1;
dy_0 = 1;
t_f = 10;

%Definimos parametros para RK4

itera = 10000; %definimos el número de iteraciones
h = (t_f -t_0)/itera;%Tamaño de los pasos para el RK4
t = t_0:h:t_f;%definimos limites
y = zeros(1, itera+1); %Creamos el vector de ceros sobre cual iterar
dy = zeros(1, itera+1); %Creamos el vector de ceros sobre cual iterar
y(1) = y_0;%condicion inicial
dy(1) = dy_0;%condicion inicial

%Aplicamos RK4
for i = 1:itera
    k1 = h * f(t(i), y(i), dy(i));
    k2 = h * f(t(i) + h/2, y(i) + k1(1)/2, dy(i) + k1(2)/2);
    k3 = h * f(t(i) + h/2, y(i) + k2(1)/2, dy(i) + k2(2)/2);
    k4 = h * f(t(i) + h, y(i) + k3(1), dy(i) + k3(2));
    y(i+1) = y(i) + (k1(1) + 2*k2(1) + 2*k3(1) + k4(1)) / 6;
    dy(i+1) = dy(i) + (k1(2) + 2*k2(2) + 2*k3(2) + k4(2)) / 6;
end

%Graficamos la solución
figure;
plot(t, y, 'g', 'DisplayName','Solución RK4');
xlabel('t');
ylabel('y');
legend;
title('Solución ecuación diferencial');

%se observa un comportamiento variable en la soución numérica
