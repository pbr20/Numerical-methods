clear all; clc;
X = input("Enter the list of abscissas: ");
Y = input("Enter the list of ordinates: ");
n = length(X);
L = zeros(n,n);
Value = input("Enter the point at which you want approximation: ");
for i = 1:n
    V = 1;
    for j = 1:n
        if i ~= j
            V = conv(V,poly(X(j))) / (X(i)-X(j));
        end
    end
    L(i,:) = V*Y(i);
end

L
P = sum(L)

fprintf("Approximate value at given data point: %.4f",polyval(P,Value));

