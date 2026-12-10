1;

function y=f(x)
    y=x*x*x+x*x-1;
endfunction

function [res]=secant(x0,x1,eps)

    iterations=0;

    while iterations < 1e6

        iterations++;

        fx0=f(x0);
        fx1=f(x1);

        if abs(fx1-fx0) < 1e-15
            error("Division by zero");
        endif

        res=x1-(fx1*(x1-x0))/(fx1-fx0);


        if abs(res-x1) < eps
            return;
        endif

        x0=x1;
        x1=res;

    endwhile

endfunction

x0=0;
x1=1;
eps=1e-6;

[root_x]=secant(x0,x1,eps);

fprintf("Root occurs at x = %.6f\n",root_x);
fprintf("Root value f(x) = %.6f\n",f(root_x));
