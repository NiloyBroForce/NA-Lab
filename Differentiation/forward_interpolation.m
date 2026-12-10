n=input('Enter number of data points: ');
x=input('Enter x values: ');
y=input('Enter y values: ');
point=input('Enter interpolation point: ');

h=x(2)-x(1);

for i=2:n-1
    if abs((x(i+1)-x(i))-h)>1e-10
        error('X values are not equally spaced');
    endif
endfor

t=zeros(n,n);

t(:,1)=y(:);

for j = 2:n
        for i = 1:n-j+1
                        t(i,j) = (t(i+1,j-1) - t(i,j-1));

        endfor
    endfor

    h=x(2)-x(1);

    u=(point-x(1))/h;
    u_term=1;
    y_res=y(1,1);
    for i=1:n-1
        u_term=u_term*(u-(i-1));
        y_res=y_res+(u_term*t(1,i+1))/factorial(i);
    endfor
   disp('Interpolation point:');
disp(point);

disp('Interpolated value:');
disp(y_res);

disp('Forward Difference Table:');
disp(t);


