nb = 3;
D = [1 2 0.2 0.4 0;
2 3 0.1 0.3 0;
1 3 0.25 0.5 0;
];

Y = zeros(nb, nb);

num_lines = size(D, 1);

for k = 1:num_lines
from = D(k, 1);
to = D(k, 2);
resistance = D(k, 3);
reactance = D(k, 4);
susceptance = D(k, 5);

y_series = 1 / (resistance + 1i * reactance);

Y(from, to) = Y(from, to) - y_series;
Y(to, from) = Y(to, from) - y_series;

Y(from, from) = Y(from, from) + y_series;
Y(to, to) = Y(to, to) + y_series;

Y(from, from) = Y(from, from) + (1i * susceptance / 2);
Y(to, to) = Y(to, to) + (1i * susceptance / 2);
end

disp('Y-bus matrix:');
disp(Y);