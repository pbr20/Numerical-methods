clear all; clc;

f  = @(x) x^2 - 2*x;
a = -1; b = 1;
c = (a+b)/2;
max_iter = 1;
tol = 1e-4;

x = linspace(a,b,1000);
y = x.^2 - 2.*x;

figure(1);
plot(x,y);
xlabel('$x$','Interpreter','latex','FontSize',14);
ylabel('$y$','Interpreter','latex','FontSize',14);
title('y = x.^2 - 2.*x' , 'Interpreter','latex','FontSize',16);
grid on;

hold on;

while(max_iter<=50)


    if f(a)*f(b) > 0
         fprintf('Invalid interval f(a) and f(b) must be opposite sign!');
         return;
    end

    fprintf('Iteration No.%d:\n',max_iter);
    fprintf('A = %.4f | B = %.4f | f(a) = %.4f | f(b) = %.4f\n',a,b,f(a),f(b));
    fprintf('Root C%d = %.4f, f(c) = %.4f\n',max_iter,c,f(c));
    fprintf('------------------------------------------\n');
   

   
    if f(c)*f(a) < 0
        b = c;
    else
        a = c;
    end
    
    if tol > abs(f(c)) || f(c) == 0
        break;
    end
    
    max_iter = max_iter + 1;
    c = (a+b)/2;
 end
    
 plot(c,0,'or');



