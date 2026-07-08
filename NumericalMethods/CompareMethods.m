function [y, x_euler, x_rk2, x_rk3, x_rk4, x_true] = multi_solver()
    f = @(x,y) y - x^2 + 1;
    h = 0.5;
    y = 0:h:2;
    steps = length(y)-1;
    
    % Initialize arrays
    x_euler = zeros(1, length(y)); x_euler(1) = 0.5;
    x_rk2 = x_euler; x_rk3 = x_euler; x_rk4 = x_euler;

    for i = 1:steps
        % Euler
        k1_e = h * f(y(i), x_euler(i));
        x_euler(i+1) = x_euler(i) + k1_e;

        % RK2
        k1_2 = h * f(y(i), x_rk2(i));
        k2_2 = h * f(y(i) + h, x_rk2(i) + k1_2);
        x_rk2(i+1) = x_rk2(i) + (1/2) * (k1_2 + k2_2);

        % RK3
        k1_3 = h * f(y(i), x_rk3(i));
        k2_3 = h * f(y(i) + h/2, x_rk3(i) + k1_3/2);
        k3_3 = h * f(y(i) + h, x_rk3(i) + k2_3);
        x_rk3(i+1) = x_rk3(i) + (k1_3 + 4*k2_3 + k3_3) / 6;

        % RK4
        k1_4 = h * f(y(i), x_rk4(i));
        k2_4 = h * f(y(i) + h/2, x_rk4(i) + k1_4/2);
        k3_4 = h * f(y(i) + h/2, x_rk4(i) + k2_4/2);
        k4_4 = h * f(y(i) + h, x_rk4(i) + k3_4);
        x_rk4(i+1) = x_rk4(i) + (k1_4 + 2*(k2_4 + k3_4) + k4_4) / 6;
    end
    
    % Exact Solution logic from your source
    x_true = y.^2 + 2*y + 1.0 - 0.5 * exp(y);
end