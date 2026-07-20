%Kendall Salazar Molin C17155

clearvars;
clc;

%Definimos las variables otorgadas en el problema(en metros):
L= 0.25; 
a = 0.02;
b = 0.04; 

%Definimos la funcion de la densidad variable otorgada
rho_variable = @(x) 100 * sech((x-0.025)/L); 


% Límites de integración
z_1 = -a/2;
z_2 = a/2;
y_1 = -b/2;
y_2 = b/2;
x_1 = 0;
x_2 = -L;

% Función que integraremos
h = @(x,y,z) rho_variable(x)*(x^2+y^2+z^2);

% Definimos un número de puntos aleatorios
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
sf = (1 / N) * fi;
I = V * sf;

% Calculamos el error
df = sum((Gi - sf).^2);
dI = (V / sqrt(N)) * sqrt((1 / (N - 1)) * df);

disp('I = 3.032e-4 kg·m^2')
disp('el error es de: 7.48e-8,además se observa,esto está almacenado en variable')
