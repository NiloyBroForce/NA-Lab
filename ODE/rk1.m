xn = input("Enter approximation point: ");
h = input("Enter step size: ");

x0 = 0;
y0 = 1;

f = @(x, y) x + y;

n = round((xn - x0) / h);

x = x0;
y = y0;

for i = 1:n

    y = y + h * f(x, y);

    x = x + h;

endfor

% Display result
fprintf("Approximate value at x = %.4f is y = %.6f\n", x, y);
