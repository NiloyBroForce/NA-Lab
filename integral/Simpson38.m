1;

function y=f(x)
    y=1/(1+x^2);
endfunction

function integration=integral38(l,u,interval)

    step_size=(u-l)/interval;

integration=0

  for i = 0:interval

    k = l + i * step_size;

    if i == 0 || i == interval
        integration = integration + f(k);

    elseif mod(i,3)==0
            integration=integration+2*f(k);
        else
            integration=integration+3*f(k);
        endif

    end

    integration=integration*3*step_size/8;

endfunction

l=input("Enter lower limit of integration: ");
u=input("Enter upper limit of integration: ");
interval=input("Enter number of sub intervals: ");

while mod(interval,3)!=0
    interval=interval+1;
end

ans=integral38(l,u,interval);
disp(ans);