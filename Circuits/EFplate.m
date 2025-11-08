% Define constants
epsilono = 8.6540e-12; % Permittivity (F/m)
plateSeparation = 0.01; % Plate separation (m)
plateVoltage = 100; % Plate voltage (V)
plateWidth = 0.1; % Plate width (m)
plateLength = 0.2; % Plate length (m)
numPoints = 50; % Number of points

% Define grid for field calculation
x = linspace(-plateLength/2, plateLength/2, numPoints);
y = linspace(-plateWidth/2, plateWidth/2, numPoints);
[X, Y] = meshgrid(x, y);

% Calculate electric field components
Ex = zeros(size(X));
Ey = zeros(size(Y));

for i = 1:numel(X)
    if abs(X(i)) <= plateLength/2 && abs(Y(i)) <= plateWidth/2
        Ex(i) = plateVoltage / (plateWidth * epsilono);
    end
end

% Plot the electric field distribution
quiver(X, Y, Ex, Ey);
title('Electric Field Distribution between Parallel Plates');
xlabel('X-axis (m)');
ylabel('Y-axis (m)');
axis equal;
grid on;
