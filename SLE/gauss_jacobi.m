1;
n = input("Enter number of variables: ");

A = zeros(n,n);
b = zeros(n,1);

A = input("Enter coefficient matrix A: ");
disp(A)
b = input("Enter constant vector b: ");
disp(b)

tol = input("Enter tolerance: ");
max_it = input("Enter maximum iterations: ");

x_old      = zeros(n, 1);
x_new      = zeros(n, 1);
err_jacobi = [];

for k = 1:max_it
    for i = 1:n
        s = 0;
        for j = 1:n
            if i != j
                s = s + A(i, j) * x_old(j);
            endif
        endfor
        x_new(i) = (b(i) - s) / A(i, i);
    endfor

    err = max(abs(x_new - x_old));
    err_jacobi(k) = err;
    x_old = x_new;

    if err < tol
        break;
    endif
endfor

disp("Solution:");
disp(x_new);

fprintf("Error: %g\n", err);
