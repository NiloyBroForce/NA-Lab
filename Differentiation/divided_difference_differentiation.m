1;

function T = divided_diff(x, y)

    n = length(x);

    T = NaN(n,n);
    T(:,1) = y(:);

    for j = 2:n
        for i = 1:n-j+1

            T(i,j) = (T(i+1,j-1) - T(i,j-1)) ...
                     / (x(i+j-1) - x(i));

        endfor
    endfor

endfunction

    pkg load symbolic;

    n = input("Enter number of data points: ");

    if n < 2 || n ~= fix(n)
        error("Number of points must be an integer >= 2");
    endif

    x = input("Enter x values: ");
    y = input("Enter y values: ");

    x = x(:);
    y = y(:);

    if length(x) != n || length(y) != n
        error("Number of x and y values must match n");
    endif

    if length(unique(x)) != n
        error("Duplicate x values are not allowed");
    endif

    T = divided_diff(x, y);

    printf("\nDIVIDED DIFFERENCE TABLE\n");
    disp([x T]);

    % Construct Newton interpolation polynomial
    syms X;

    P = sym(sprintf("%.17g", T(1,1)));
    term = sym(1);

    for j = 2:n

        term = term * (X - sym(sprintf("%.17g", x(j-1))));

        coeff = sym(sprintf("%.17g", T(1,j)));

        P = P + coeff * term;

    endfor

    P = expand(P);

    % Display interpolation polynomial
    printf("\nNEWTON INTERPOLATION POLYNOMIAL:\n");
    disp(P);

    % Calculate derivatives
    d1 = diff(P, X);
    d2 = diff(P, X, 2);
    d3 = diff(P, X, 3);

    printf("\nFIRST DERIVATIVE:\n");
    disp(d1);

    printf("\nSECOND DERIVATIVE:\n");
    disp(d2);

    printf("\nTHIRD DERIVATIVE:\n");
    disp(d3);

    x_value = input("\nEnter x value for differentiation: ");

    result1 = double(subs(d1, X, x_value));
    result2 = double(subs(d2, X, x_value));
    result3 = double(subs(d3, X, x_value));

    % Display results
    printf("\nDERIVATIVE RESULTS AT x = %g\n", x_value);

    printf("First derivative  = %g\n", result1);
    printf("Second derivative = %g\n", result2);
    printf("Third derivative  = %g\n", result3);