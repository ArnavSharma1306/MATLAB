% Golden Section

clc
clear all

figure; hold on;

a = -3;
b = 4;
error = 0.01;
max_iter = 50;
k = 0;

f = @(x) x^2 + 2*x;

x1 = a + ((b - a)/2.6179);
x2 = b - ((b - a)/2.6179);

f_x1 = f(x1);
f_x2 = f(x2);

while ((abs(b - a) > error) && (k < max_iter))
    k = k + 1;
    
    if (f_x1 < f_x2)
        b = x2;
        x2 = x1;
        
        x1 = a + ((b - a)/2.6179);
        
        f_x1 = f(x1);
        f_x2 = f(x2);
        
        plot(x1, f_x1, 'rx');
    else
        a = x1;
        x1 = x2;
        x2 = b - ((b - a)/2.6179);
        
        f_x1 = f(x1);
        f_x2 = f(x2);
        
        plot(x2, f_x2, 'rx');
    end
end

solution = (x1 + x2) / 2;

fprintf('Number of Iterations is %d\n', k);
fprintf('Interval x1 is %.4f\n', x1);
fprintf('Interval x2 is %.4f\n', x2);
fprintf('Solution is: %.4f\n', solution);
fprintf('Minimum value of function at the point is %.4f\n', f(solution));
