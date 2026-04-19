clear all; clc;

A = input("Enter the Co-efficient Matrix: ");
B = input("Enter the constant vector: ");
n = length(B);
X = zeros(n,1);

A
B
Aug_Mat = [A B]

for i = 1 : n-1
    for j = i+1 : n   
        m = Aug_Mat(j,i)/Aug_Mat(i,i);
        Aug_Mat(j,:) = Aug_Mat(j,:) - m*Aug_Mat(i,:)  
    end
end

X(n) = Aug_Mat(n,n+1)/Aug_Mat(n,n);
for k = n-1 : -1 :1
    X(k,1) = (Aug_Mat(k,n+1)-Aug_Mat(k,k+1:n)*X(k+1:n,1))/Aug_Mat(k,k);
end
X
