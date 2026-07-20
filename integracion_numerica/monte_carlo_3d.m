% montecarlo_3d.m
clearvars;
clc;

% Dimensiones de la pieza
a = 0.02;
b = 0.04;
L = 0.25;

% Densidad uniforme
rho_uniform = 100;

% Número de puntos para Monte Carlo
N = 1e7;

% Volumen total de la pieza
V = a * b * L;

% Función de densidad variable en función de x
rho_variable = @(x) 100 * sech((x - 0.025) / L);

% Inicialización de las sumas
fi_uniform = 0;
fi_variable = 0;

% Vector para almacenar valores de f(x, y) para calcular el error
Fi_uniform = zeros(N, 1);
Fi_variable = zeros(N, 1);

% Monte Carlo Integration
for i = 1:N
    x = a * rand(1);
    y = b * rand(1);
    z = L * rand(1);
    
    r2 = x^2 + y^2;
    
    % Densidad uniforme
    fi_uniform = fi_uniform + r2;
    Fi_uniform(i) = r2;
    
    % Densidad variable
    density = rho_variable(x);
    fi_variable = fi_variable + density * r2;
    Fi_variable(i) = density * r2;
end

% Cálculo de la integral
sf_uniform = (1/N) * fi_uniform;
sf_variable = (1/N) * fi_variable;

I_uniform = rho_uniform * V * sf_uniform;
I_variable = V * sf_variable;

% Cálculo del error para la densidad uniforme
df_uniform = 0;
for i = 1:N
    df_uniform = df_uniform + (Fi_uniform(i) - sf_uniform)^2;
end
dI_uniform = (V / sqrt(N)) * sqrt((1 / (N - 1)) * df_uniform);

% Cálculo del error para la densidad variable
df_variable = 0;
for i = 1:N
    df_variable = df_variable + (Fi_variable(i) - sf_variable)^2;
end
dI_variable = (V / sqrt(N)) * sqrt((1 / (N - 1)) * df_variable);

% Resultados
I_uniform
I_variable
dI_uniform
dI_variable
