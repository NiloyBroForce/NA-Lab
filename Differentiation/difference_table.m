1;

function res = forward_diff(x,y)

    n = length(x);

    res = NaN(n,n);
    res(:,1) = y(:);

    for j = 2:n
        for i = 1:n-j+1

            res(i,j) = (res(i+1,j-1) - res(i,j-1))

        endfor
    endfor

endfunction

function res = backward_diff(x,y)

    n = length(x);

    res = NaN(n,n);
    res(:,1) = y(:);

    for j = 2:n
        for i = j:n

            res(i,j) = (res(i,j-1) - res(i-1,j-1))

        endfor
    endfor

endfunction

function res = divided_diff(x,y)

    n = length(x);

    res = NaN(n,n);
    res(:,1) = y(:);

    for j = 2:n
        for i = 1:n-j+1

            res(i,j) = (res(i+1,j-1) - res(i,j-1)) ...
                       / (x(i+j-1) - x(i));

        endfor
    endfor

endfunction


x = input("Enter x values: ");
y = input("Enter y values: ");

if length(x) != length(y)
    error("Point arrays must be equal length");
endif

res = forward_diff(x,y);
disp(res);
res = backward_diff(x,y);
disp(res);
res = divided_diff(x,y);
disp(res);
