A=input('Enter coefficient matrix: ');
b=input('Enter constant vector: ');
xold=input('Enter initial guess vector: ');
tol=input('Enter tolerance: ');
max_iter=input('Enter max number of iterations: ');

% Check matrix dimensions
[n,m]=size(A);

if n!=m
    error('Coefficient matrix is not square');
endif


for i=1:n
    if A(i,i)==0
        error('Diagonal elements must be nonzero');
    endif
endfor

b=b(:);
xold=xold(:);

xnew=xold;
err_seidel = [];

iter=0;

for k=1:max_iter

    iter++;

    for i=1:n

        s=0;

        for j=1:n
            if i!=j
                s=s+A(i,j)*xnew(j);
            endif
        endfor

        xnew(i)=(b(i)-s)/A(i,i);

    endfor

    err=max(abs(xnew-xold));
    err_seidel(k) = err;

    fprintf('Iteration %d, Error = %f\n',iter,err);

    if err<tol
        break;
    endif

    xold=xnew;

endfor

disp('Final approximate solution:');
disp(xnew);

fprintf('Total iterations = %d\n',iter);
fprintf("Error: %g\n", err);

