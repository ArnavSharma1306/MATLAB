clc;
clear all;
f = @(x) x^2-1.5*x;
a=0;
b=5;
L=b-a;
n=10;
fib(1) = 1;
fib(2) = 1;
fprintf('%d %d\t' , fib(1), fib(2));
for i=3:n+1
    fib(i) = (fib(i-1) + fib(i-2));
    fprintf('%d\t' , fib(i));
end
fprintf('\n')
count=2;
syms lk;
L= b-a;
while count <= n
    lk = (fib(n-count+1)*L)/fib(n+1);
    left_bound = f(a+lk);
    right_bound = f(b-lk);
    if left_bound > right_bound
        a = a+lk;
    elseif left_bound < right_bound
        b = b-lk;
    else 
        a = a+lk;
        b = b-lk;
    end
    count = count + 1;
end
fprintf('%.4f %.4f\n' , f(a) , f(b));
fprintf('the final point of uncertainty is between the points %.4f and %.4f\n' ,a,b);
soln = (a+b)/2;
fprintf('minimum value of f(x) is %.4f' , soln);
plot(fib);
