1;

function result=lagrangeinterpolation(x,xp,yp)

    n=length(xp);

    result=0;

    for i=1:n

        product=yp(i);

        for j=1:n

            if i!=j
                product=product*(x-xp(j))/(xp(i)-xp(j));
            endif

        endfor

        result=result+product;

    endfor

endfunction

xp=input("Enter x values: ");
yp=input("Enter y values: ");

  if length(xp)!=length(yp)
        error("Point arrays must be equal length");
    endif
    
x=input("Enter interpolation value: ");

ans=lagrangeinterpolation(x,xp,yp);

fprintf("Interpolated y value = %.6f at x = %.6f\n",ans,x);
