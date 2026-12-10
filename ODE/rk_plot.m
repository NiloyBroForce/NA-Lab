% Differential equation
f = @(x,y) x + y;

% Initial values
x0 = 0;
y0 = 1;
h  = 0.1;
N  = 10;

% Preallocate arrays
x_arr       = zeros(1, N+1);
y1_arr      = zeros(1, N+1);
y2_arr      = zeros(1, N+1);
y4_arr      = zeros(1, N+1);
y_exact_arr = zeros(1, N+1);

% Set initial conditions
x  = x0;
y1 = y0;
y2 = y0;
y4 = y0;

x_arr(1)       = x;
y1_arr(1)      = y1;
y2_arr(1)      = y2;
y4_arr(1)      = y4;
y_exact_arr(1) = 2*exp(x) - x - 1;

for i = 1:N

    % RK1 (Euler Method)
    k1 = f(x, y1);
    y1 = y1 + h * k1;

    % RK2 (Heun's Method)
    k1 = f(x, y2);
    k2 = f(x + h, y2 + h * k1);
    y2 = y2 + h * (k1 + k2) / 2;

    % RK4 Method
    k1 = f(x, y4);
    k2 = f(x + h/2, y4 + h * k1/2);
    k3 = f(x + h/2, y4 + h * k2/2);
    k4 = f(x + h,   y4 + h * k3);
    y4 = y4 + h * (k1 + 2*k2 + 2*k3 + k4) / 6;

    % Advance x and store step i+1
    x = x + h;
    x_arr(i+1)       = x;
    y1_arr(i+1)      = y1;
    y2_arr(i+1)      = y2;
    y4_arr(i+1)      = y4;
    y_exact_arr(i+1) = 2*exp(x) - x - 1;

endfor

% Display results
disp("Euler (RK1):")
disp(y1_arr)

disp("RK2:")
disp(y2_arr)

disp("RK4:")
disp(y4_arr)

disp("Exact:")
disp(y_exact_arr)

% Plot comparison
plot(x_arr, y_exact_arr, 'k-',  'LineWidth', 2);
hold on;
plot(x_arr, y1_arr,      'ro-', 'LineWidth', 1.2);
plot(x_arr, y2_arr,      'bs-', 'LineWidth', 1.4);
plot(x_arr, y4_arr,      'g^-', 'LineWidth', 1.6);
hold off;

grid on;
xlabel('X values');
ylabel('Y values');
title('Exact vs RK1 vs RK2 vs RK4');
legend('Exact', 'RK1', 'RK2', 'RK4');