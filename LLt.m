clear all
clc
%A = input('Enter matrix: ');
A = [4 12 -16; 12 37 -43; -16 -43 98];

n = size(A, 1);
L = zeros(n, n);
for i = 1:n
L(i, i) = sqrt(A(i, i) - sum(L(i, 1:i-1).^2));
for j = i+1:n
L(j, i) = (A(j, i) - sum(L(j, 1:i-1).*L(i, 1:i-1)))/L(i, i);
end
end
LT = L';
disp('L = ');
disp(L);
disp('LT = ');
disp(LT);
