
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

% Back Elimination
for k = n:-1:2

    for i =1:k-1

        ratio = A(i,k) / A(k,k);

            A(i,:) = A(i,:) - ratio * A(k,:);

        b(i) = b(i) - ratio * b(k);

    endfor

endfor

for i=1:n
x(i)=b(i)/A(i,i);
endfor

disp("Diagonal matrix:");
disp(A);

disp("Updated constant vector:");
disp(b);

disp("Solution:");
disp(x);
