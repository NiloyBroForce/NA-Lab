
n = input("Enter number of variables: ");

A = input("Enter coefficient matrix A: ");
b = input("Enter constant vector b: ");

x = zeros(n,1);

% Forward Elimination
for k = 1:n-1

    for i = k+1:n

        ratio = A(i,k) / A(k,k);

        for j = k:n
            A(i,j) = A(i,j) - ratio * A(k,j);
        end

        b(i) = b(i) - ratio * b(k);

    end

end

% Back Substitution
for i = n:-1:1

    sum = 0;

    for j = i+1:n
        sum = sum + A(i,j) * x(j);
    end

    x(i) = (b(i) - sum) / A(i,i);

end

disp("Upper triangular matrix:");
disp(A);

disp("Updated constant vector:");
disp(b);

disp("Solution:");
disp(x);
