function H = hamiltonian(J,g)

    sx = [0 1 ; 1 0];   % Matriz de Pauli en 'x'
    sz = [1 0 ; 0 -1];  % Matriz de Pauli en 'z'
    iden = eye(2);      % Matriz identidad 2x2
    
    % Defino los sigma
    sigma_z0 = kron(sz, iden);  
    sigma_z1 = kron(iden, sz);
    sigma_x0 = kron(sx, iden);
    sigma_x1 = kron(iden,sx);
    
    % Calculo el Hamiltoniano, como solo hay dos espines, se puede hacer
    % la sumatoria a mano sin un ciclo for:

    % La primera sumatoria del hamiltoniano es sobre la interacción entre
    % los espines, como las condiciones son periódicas, el espín 1 
    % interacciona con el espín 2 y viceversa:

    h_first = J * (sigma_z0 * sigma_z1 + sigma_z1 * sigma_z0);

    %Segunda sumatoria:
    h_second = g * (sigma_x0 + sigma_x1);

    % Hamiltoniano:
    H = h_first + h_second;
end