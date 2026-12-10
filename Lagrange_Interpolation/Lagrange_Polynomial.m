1;

function [result, polynomial]=lagrange(x,xp,yp)

    n=length(xp);


    polynomial=zeros(1,n);

    for i=1:n

        product=yp(i);
        term=1;

        for j=1:n

            if i!=j
                term=conv(term,[1 -xp(j)])/(xp(i)-xp(j));
            endif

        endfor

        polynomial=polynomial+product*term;

    endfor

    result=polyval(polynomial,x);

endfunction

xp=input("Enter x values: ");
yp=input("Enter y values: ");

    if n!=length(yp)
        error("Point arrays must be equal length");
    endif
    
x=input("Enter x to interpolate: ");

[result,polynomial]=lagrange(x,xp,yp);

disp("Interpolation polynomial coefficients:");
disp(polynomial);

disp("Interpolated polynomial value:");
fprintf("y(%.4f) = %.6f\n",x,result);
