clc
f = @(x) x^3 - x - 1;
a = 0;
b = 2;
e = 1.0e-7;
fa = f(a);
fb = f(b);
i = 0;

if fa * fb > 0
    disp('No root in the interval');
else
    c = a - (a - b) * fa / (fa - fb);
    fc = f(c);
    fprintf('a\t\t b\t\t c\t\t f(c)\n');
    fprintf('%f\t%f\t%f\t%f\n', a, b, c, fc);
    
    while abs(fc) > e
        fprintf('%f\t%f\t%f\t%f\n', a, b, c, fc);
        if fa * fc < 0
            b = c;
            fb = f(b);
        else
            a = c;
            fa = f(a);
        end
        
        c = a - (a - b) * fa / (fa - fb);
        fc = f(c);
        i = i + 1;
        error(i) = abs(fc);
    end
    
    fprintf('\nRoot is: %f\n', c);
    fprintf('Value of f(x) at root: %f\n', f(c));
    fprintf('Number of iterations used: %d\n', i);
    
    plot(error)
    grid on
    title('Error Plot');
    xlabel('Iterations');
    ylabel('Error');
end