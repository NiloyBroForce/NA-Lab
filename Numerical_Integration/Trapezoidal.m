1;

function y=f(x)
    y=1/(1+x^2);
endfunction

function integration=integralTrapezoidal(l,u,interval)

    step_size=(u-l)/interval;

integration=0;

  for i = 0:interval

    k = l + i * step_size;

    
        if i==0 || i==interval
            integration=integration+f(k);

        else
            integration=integration+2*f(k);
        endif
    endfor

    integration=integration*step_size/2;

endfunction

l=input("Enter lower limit of integration: ");
u=input("Enter upper limit of integration: ");
interval=input("Enter number of sub intervals: ");


ans=integralTrapezoidal(l,u,interval);
disp(ans);