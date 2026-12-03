1;

 function y=f( x)

    y= x * x * x +   x * x - 1;
 end

 function res=secant( l,  r)
     fl = f(l);
     fr = f(r);

    res= (r * fl - l * fr) / (fl - fr);
 end

 function res=false_position( l,  r,  eps)

    iterations = 0;
    res = secant(l, r);

    while (abs(f(res)) > eps && iterations < 1e6)

        iterations++;
    
        if (f(l) * f(res) < 0)
        
            r = res;
        
        else
        
            l = res;
        endif
            res = secant(l, r);
 
    endwhile


    end
    
    l = 0;
    r = 1;
    eps = 1e-6;
    root_x = false_position(l, r, eps);

    fprintf("root occurs at x = %.6f\n", root_x);
    fprintf("root value f(x) = %.6f\n", f(root_x));