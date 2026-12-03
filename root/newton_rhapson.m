
1;%run as script
function y=f(x)

    y= x * x * x - 2 * x * x - 4;

end
function y= f1(x)

    y= 3 * x * x - 4 * x;
end

function res = newton_step( x)

     derivative = f1(x);
    if (abs(derivative) < 1e-12)
        res= x+1e4;%nudge value
    endif
    res= x - (f(x) / derivative);
end
function res= newton_rhapson( x,  eps)

     iterations = 0;
     res = x;
    while (abs(f(res)) > eps && iterations < 1e6)
    
        res = newton_step(res);
        iterations++;
    endwhile
    y= res;
end


     l = 1;
     r = 3;
     mid = (l + r) / 2;
     eps = 1e-6;
     root_x = newton_rhapson(mid, eps);

    fprintf("root occurs at x = %.6f\n", root_x);
    fprintf("root value f(x) = %.9f\n", f(root_x));
