1;

function y=f(x)
    y=1/(1+x^2);
endfunction

function integration=integral13(l,u,interval)

    step_size=(u-l)/interval;

integration=0

  for i = 0:interval

    k = l + i * step_size;

    if i == 0 || i == interval
        integration = integration + f(k);

    elseif mod(i,2)==0
            integration=integration+2*f(k);
        else
            integration=integration+4*f(k);
        endif

    end

    integration=integration*step_size/3;

endfunction

l=input("Enter lower limit of integration: ");
u=input("Enter upper limit of integration: ");
interval=input("Enter number of sub intervals: ");

if mod(interval,2)!=0
    interval=interval+1;
endif

ans=integral13(l,u,interval);
disp(ans);