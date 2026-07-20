function new_psi = RK4(func, ham, psi_n, h)

    % func es la ODE a resolver    
    % ham es el Hamiltoniano
    % h es el timestep
    % psi_n es el estado de sistema
    

    % Calculamos los k's, en este caso el Hamiltoniano no depende del
    % tiempo, entonces no hace falta avanzarlo en e tiempo.

    k1 = func( ham, psi_n );
    k2 = func( ham, psi_n + (h/2)*k1 );
    k3 = func( ham, psi_n + (h/2)*k2 );
    k4 = func( ham, psi_n + h*k3 );

    new_psi = psi_n + (h/6) * (k1 + 2*k2 + 2*k3 + k4);
end

