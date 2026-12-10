1;%run as script

function mid = midpoint(l, r)
    mid = (l+r)/2;
endfunction


function root = bisection(f, l, r, tolerance)

    iter = 0;
    res = midpoint(l, r);

    while abs(f(res)) > tolerance && iter < 1e6
        iter++;

        if f(l)*f(res) < 0
            r = res;
        else
            l = res;
        endif

        res = midpoint(l, r);
    endwhile

    root = res;
endfunction

equation = input("Enter equation: ", "s");

% Convert equation into function handle
f = str2func(["@(x) " equation]);

l = input("Enter left interval: ");
r = input("Enter right interval: ");
tolerance = input("Enter tolerance eps (e.g., 1e-6): ");


root = bisection(f, l, r, tolerance);

fprintf("Root occurs at x = %.6f\n", root);
fprintf("Root value f(x) = %.6f\n", f(root));