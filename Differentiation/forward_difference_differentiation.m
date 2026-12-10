1;

    n = input("Enter number of data points: ");

    if n < 4 || n ~= fix(n)
        error("Number of points must be an integer >= 4");
    endif

    x = input("Enter x values: ");
    y = input("Enter y values: ");

    x = x(:);
    y = y(:);


x_user = input("Enter x value for differentiation: ");


h = x(2) - x(1);
u = (x_user - x(1)) / h;

% Forward difference table
for j = 2:n
    for i = 1:n-j+1
        y(i,j) = y(i+1,j-1) - y(i,j-1);
    end
end

disp("Forward Difference Table:");
disp(y);

d1 = 0;
d2 = 0;
d3 = 0;

% Differentiate Newton forward polynomial
for i = 1:n-1

    p = 1;

    for j = 0:i-1
        q = zeros(1, length(p)+1);

        for k = 1:length(p)
            q(k)   = q(k) - j*p(k);
            q(k+1) = q(k+1) + p(k);
        end

        p = q;
    end

    % Evaluate derivatives at u
    v1 = 0;
    v2 = 0;
    v3 = 0;

    for k = 1:length(p)

        power = k-1;

        % First derivative
        if power >= 1
            v1 = v1 + power*p(k)*u^(power-1);
        end

        % Second derivative
        if power >= 2
            v2 = v2 + power*(power-1)*p(k)*u^(power-2);
        end

        % Third derivative
        if power >= 3
            v3 = v3 + power*(power-1)*(power-2)*p(k)*u^(power-3);
        end

    end

    fact = factorial(i);

    d1 = d1 + y(1,i+1)*v1/fact;
    d2 = d2 + y(1,i+1)*v2/fact;
    d3 = d3 + y(1,i+1)*v3/fact;

end

d1 = d1/h;
d2 = d2/h^2;
d3 = d3/h^3;

fprintf("\nDERIVATIVE RESULTS AT x = %.4f\n", x_user);

fprintf("First derivative  = %.4f\n", d1);
fprintf("Second derivative = %.4f\n", d2);
fprintf("Third derivative  = %.4f\n", d3);
