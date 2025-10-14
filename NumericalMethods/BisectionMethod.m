clc;
clear all;
f = @(x) x.^3 - x - 1;
a = 0;
b = 2;
c = 0;
e = 10^-3;
n = 1000;
er = zeros(1, n);
if f(a) * f(b) < 0
    for i = 1:n
        p = c;
        c = (a + b) / 2;
        er(i) = (f(c) - f(p));
        fprintf('P%d = %.4f\n', i, c);
        if abs(b - c) < e || abs(c - a) < e
            break
        end
        if f(c) > 0
            b = c;
        else 
            a = c;
        end
    end
else 
    disp('No Root Found')
end
fprintf('The Root found in %d iteration(s) is %.4f\n', i, c);
plot(er);
title('Error Plot');
xlabel('Number of Iterations');
ylabel('Error');
grid on