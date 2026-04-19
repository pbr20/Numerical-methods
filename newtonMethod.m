clear all; clc;

f = @ (x) x^2 - 2*x - 1;
g = @ (x) 2*x - 2;

itr = 1;
tol = 1e-4;
x0 = 3;

fprintf("itr |    x0    |   f(x0)  |   g(x0)  |   x1  \n");
fprintf("-------------------------------------------------------------\n");

while itr<=50
    x1 = x0 - (f(x0)/g(x0));

    fprintf("%d   | %.4f | %.4f | %.4f | %.4f \n",itr,x0,f(x0),g(x0),x1);
    fprintf("-------------------------------------------------------------\n");

    if g(x0) == 0 || abs(x1-x0) < tol
        break;
    end

    x0 = x1;
    itr = itr + 1;    
end