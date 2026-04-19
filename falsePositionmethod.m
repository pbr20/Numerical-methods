clear all; clc;

f = @(x) x^2-2*x-1;
u = 0; l = -1;

if f(u)*f(l) > 0
    fprintf("Invalid Upper limit and lower limit")
    return
end

new_xr = (u*f(l)-l*f(u))/(f(l)-f(u));
max_iter = 1;
tol = 1e-4;
if(f(new_xr)*f(l)<0)
    u = new_xr;
else
    l = new_xr;
end
error = 100;
while max_iter<=50
   fprintf("Iteration No: %d\n",max_iter);
   fprintf("U = %.4f | L = %.4f | f(U) = %.4f | f(L) = %.4f\n",u,l,f(u),f(l));
   fprintf("Root R%d = %.4f, f(Xr) = %.4f",max_iter,new_xr,f(new_xr));
   if max_iter ~= 1
      fprintf(", Error = %.4f\n",error);
   else
       fprintf("\n");
   end;
   fprintf("----------------------------------------------------\n");
    if(tol>=error)
       break;
    end
   old_xr = new_xr;
   new_xr = (u*f(l)-l*f(u))/(f(l)-f(u));
   if(f(new_xr)*f(l)<0)
      u = new_xr;
   else
      l = new_xr;
   end
   if new_xr ~= 0
      error = abs((old_xr-new_xr)/new_xr);
   else
      error = 0;
   end
  
   max_iter = max_iter + 1;

end