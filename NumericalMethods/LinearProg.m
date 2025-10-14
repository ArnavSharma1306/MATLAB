f=[-3,-4];
A=[3 1; 1 2];
B=[8;6];
lb=[0 0];

[x,z]=linprog(f,A,B,[],[],lb);

disp('optimal values of x1 and x2:')
disp(x)

disp('Maximum value of the objective function z:')
disp(-z)
