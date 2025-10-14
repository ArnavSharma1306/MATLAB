f = @(x,y) y - x^2 + 1;
x(1) = 0.5;
y(1) = 0;
h = 0.5;

y_true = zeros(1,4);
for i = 1:4
    fprintf('%f\t%f\t\n', x(i), y(i));
    y(i+1) = y(i) + h;

    k1 = h * f(y(i), x(i));
    k2 = h * f(y(i) + h/2, x(i) + k1/2);
    k3 = h * f(y(i) + h/2, x(i) + k2/2);
    k4 = h * f(y(i) + h, x(i) + k3);
    
    k = (k1 + 2*(k2 + k3) + k4) / 6;
    x(i+1) = x(i) + k;
    
    y_true = y.^2 + 2*y + 1.0 - 0.5 * exp(y);
end

plot(y, x, 'k-', y, y_true, 'm+');
title('Runge Kutta (4th order) method');
xlabel('value of x');
ylabel('value of y');
