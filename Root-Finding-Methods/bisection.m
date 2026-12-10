l = 2;
r = 3;
tolerance = 1e-4;

f = @(x) x^3 - 2*x^2 - 4;

iter = 0;
root = (l+r)/2;

while abs(f(root)) > tolerance && iter < 1e6

    iter++;

    if f(l)*f(root) < 0
        r = root;
    else
        l = root;
    endif

    root = (l+r)/2;

endwhile

fprintf("Root = %.4f, f(root) = %.4f\n", root, f(root));