xn = input("Enter approximation point: ");
h = input("Enter step size: ");

x0 = 0;
y0 = 1;

f = @(x, y) x + y;

n = round((xn - x0) / h);

x = x0;
y = y0;


for i = 1:n

    k1 = h * f(x, y);

    k2 = h * f(x + h/2, y + k1/2);

    k3 = h * f(x + h, y + 2*k2 - k1);

    k = (k1 + 4*k2 + k3) / 6;

    y = y + k;

    x = x + h;

endfor


% Display result
fprintf("Approximate value at x = %.4f is y = %.6f\n", x, y);
