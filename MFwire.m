% Define wire properties
I = 0.01; % Current intensity (Amperes)
mu0 = 4 * pi * 1e-7; % Permeability of free space (H/m)

% Define grid for visualization
x = linspace(-0.1, 0.1, 50);
y = linspace(-0.1, 0.1, 50);
[X, Y] = meshgrid(x, y);

% Calculate magnetic field components
Bx = zeros(size(X));
By = zeros(size(Y));

% Calculate magnetic field intensity
for i = 1:numel(X)
    r = sqrt(X(i)^2 + Y(i)^2); % Radial distance from wire
    if r == 0
        B = [0; 0]; % Magnetic field is zero at the wire
    else
        B = (mu0 * I / (2 * pi * r)) * [-Y(i); X(i)]; % Magnetic field vector
    end
    Bx(i) = B(1);
    By(i) = B(2);
end
% Plot magnetic field vectors
figure;
quiver(X, Y, Bx, By);
xlabel('X (m)');
ylabel('Y (m)');
title('Magnetic Field around a Current-Carrying Wire');
axis equal;
grid on;