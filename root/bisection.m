%run as a script
1;

function y=f(x)
    y=x^3-2*x^2-4;
endfunction

function mid=midpoint(l,r)
    mid=(l+r)/2;
endfunction

function root=bisection_method(l,r,tolerance)
    iter=0;
    res=midpoint(l,r);

    while (abs(f(res)) > tolerance && iter < 1e6)
        iter++;

        if f(l)*f(res)<0
            r=res;
        else
            l=res;
        endif

        res=midpoint(l,r);
    endwhile

    root=res;
endfunction

% Main script starts here
l=2;
r=3;
tolerance=1e-4;

root=bisection_method(l,r,tolerance);

fprintf("root occurs at x = %.6f\n",root);
fprintf("root value f(x) = %.6f\n",f(root));
