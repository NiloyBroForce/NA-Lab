
1; % Run as script




function res = newton_step(f, f1, x)

    derivative = f1(x);

    if abs(derivative) < 1e-12
        error("Derivative is too close to zero!");
    endif

    res = x - (f(x) / derivative);

endfunction


function res = newton_rhapson(f, f1, x, eps)

    iterations = 0;
    res = x;

    while abs(f(res)) > eps && iterations < 1e6
        res = newton_step(f, f1, res);
        iterations++;
    endwhile

endfunction


% Main script

pkg load symbolic

% Take equation as input
syms x
equation = input("Enter equation: ", "s");

% Convert string into symbolic expression
f_sym = sym(equation);

% Automatically calculate derivative
df_sym = diff(f_sym, x);

% Convert expressions into function handles
f = function_handle(f_sym);
f1 = function_handle(df_sym);

x0 = input("Enter initial guess: ");
eps = 1e-6;

root_x = newton_rhapson(f, f1, x0, eps);

fprintf("Derivative: %s\n", char(df_sym));
fprintf("Root occurs at x = %.6f\n", root_x);
fprintf("Root value f(x) = %.9f\n", f(root_x));

