1;%run as script

function result = f(n)
  if n <= 0
    result = 1;
  else
    result = n * f (n - 1);
  endif
end


x = input("Enter number: ");
ans = f(x);

disp(ans);
