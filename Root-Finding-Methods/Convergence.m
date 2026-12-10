1;

% Function and derivative
f = @(x) x^3 - 2*x - 5;
df = @(x) 3*x^2 - 2;

eps = 1e-6;
max_iter = 100;


% Bisection
a = 2;
b = 3;
iter = 0;

while iter < max_iter

    c = (a+b)/2;
    error = abs(f(c));

    iter++;
    error_bis(iter) = error;

    if error < eps
        break;
    end

    if f(a)*f(c) < 0
        b = c;
    else
        a = c;
    end
end

% False Position
a = 2;
b = 3;
iter = 0;

while iter < max_iter

    c = (a*f(b)-b*f(a))/(f(b)-f(a));
    error = abs(f(c));

    iter++;
    error_false(iter) = error;

    if error < eps
        break;
    end

    if f(a)*f(c) < 0
        b = c;
    else
        a = c;
    end
end

% Newton-Raphson
x0 = 2;
iter = 0;

while iter < max_iter

    error = abs(f(x0));

    iter++;
    error_newton(iter) = error;

    if error < eps
        break;
    end

    x0 = x0 - f(x0)/df(x0);
end

% Plot convergence
semilogy(1:length(error_bis), error_bis, 'r-o', 'LineWidth', 2);
hold on;

semilogy(1:length(error_false), error_false, 'b-s', 'LineWidth', 2);

semilogy(1:length(error_newton), error_newton, 'g-^', 'LineWidth', 2);

grid on;

xlabel('Iteration');
ylabel('Absolute Error |f(x)|');
title('Convergence Comparison');

legend('Bisection', 'False Position', 'Newton-Raphson');

hold off;