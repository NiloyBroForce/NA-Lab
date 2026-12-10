
xn = input("Enter approximation point: ");
h = input("Enter step size: ");

x=0;
y=1;

f = @(x, y) x + y;


n=round((xn-x)/h);

for i = 1:n

    k1 = h * f(x, y);

    k2 = h * f(x + h, y + k1);

    y = y + (k1 + k2) / 2;

    x = x + h;

endfor

fprintf("Approximate value at x = %.4f is y = %.6f\n", x, y);
