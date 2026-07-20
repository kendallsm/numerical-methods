function [t, x, v] = RK4(m, k, R, x0, v0, tf, h)
    % Parámetros de tiempo
    t = 0:h:tf;
    N = length(t);
    x = zeros(1, N);
    v = zeros(1, N);
    x(1) = x0;
    v(1) = v0;
    f = @(t, x, v) v;
    g = @(t, x, v) - (R/m) * v - (k/m) * x;

    % Método de Runge-Kutta de cuarto orden
    for i = 1:N-1
        k1_x = h * f(t(i), x(i), v(i));
        k1_v = h * g(t(i), x(i), v(i));
        k2_x = h * f(t(i) + h/2, x(i) + k1_x/2, v(i) + k1_v/2);
        k2_v = h * g(t(i) + h/2, x(i) + k1_x/2, v(i) + k1_v/2);
        k3_x = h * f(t(i) + h/2, x(i) + k2_x/2, v(i) + k2_v/2);
        k3_v = h * g(t(i) + h/2, x(i) + k2_x/2, v(i) + k2_v/2);
        k4_x = h * f(t(i) + h, x(i) + k3_x, v(i) + k3_v);
        k4_v = h * g(t(i) + h, x(i) + k3_x, v(i) + k3_v);
        x(i+1) = x(i) + (1/6) * (k1_x + 2*k2_x + 2*k3_x + k4_x);
        v(i+1) = v(i) + (1/6) * (k1_v + 2*k2_v + 2*k3_v + k4_v);
    end
end
