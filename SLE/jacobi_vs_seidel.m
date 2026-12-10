A = [10, -1,  2;
     -1, 11, -1;
      2, -1, 10];
b = [6; 25; -11];

n      = 3;
tol    = 1e-6;
max_it = 25;

% --- 1. Gauss-Jacobi ---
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

% --- 2. Gauss-Seidel ---
x_old      = zeros(n, 1);
x_new      = zeros(n, 1);
err_seidel = [];

for k = 1:max_it
    for i = 1:n
        s = 0;
        for j = 1:n
            if i != j
                s = s + A(i, j) * x_new(j);
            endif
        endfor
        x_new(i) = (b(i) - s) / A(i, i);
    endfor

    err = max(abs(x_new - x_old));
    err_seidel(k) = err;
    x_old = x_new;

    if err < tol
        break;
    endif
endfor

% --- 3. Comparison Plot ---
plot(1:length(err_jacobi), err_jacobi, '--s', 'LineWidth', 1.5);
hold on;
plot(1:length(err_seidel), err_seidel, '-o',  'LineWidth', 1.5);
hold off;

grid on;
xlabel('Iteration');
ylabel('Max Absolute Error');
title('Gauss-Jacobi vs. Gauss-Seidel Convergence');
legend('Gauss-Jacobi', 'Gauss-Seidel');
