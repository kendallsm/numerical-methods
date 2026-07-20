function [I, n, m] = Int_Simpson_2D_adapt_variable(f, a, b, c, d, tol)
  

    
    n = 2; 
    m = 2; 
    It = 0;
    tolt = 1;

    while tol <= tolt
        P0 = 0; 
        P1 = 0; 
        P2 = 0; 

        hx = (b - a) / n; 
        for i = 0:n
            x = a + i * hx;
            S0 = f(x, c(x)) + f(x, d(x));
            S1 = 0;
            S2 = 0;
            hy = (d(x) - c(x)) / m; 
            for j = 1:m - 1
                y = c(x) + j * hy;
                if mod(j, 2) == 0
                    S2 = S2 + f(x, y);
                else
                    S1 = S1 + f(x, y);
                end
            end
            Iy = (hy / 3) * (S0 + 2 * S2 + 4 * S1);
            if (i == 0) || (i == n)
                P0 = P0 + Iy;
            elseif mod(i, 2) == 0
                P2 = P2 + Iy;
            else
                P1 = P1 + Iy;
            end
        end

        I = (hx / 3) * (P0 + 2 * P2 + 4 * P1);
        tolt = abs(It - I);
        It = I;
        n = n + 2;
        m = m + 2;
    end
end


