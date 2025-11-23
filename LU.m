A = [4, -2, 1; 20, -7, 12; -8, 13, 17];
n = size(A, 1);
L = eye(n);
U = zeros(n);
for j = 1:n
    for i = 1:j
        sumU = 0;
        for k = 1:i-1
            sumU = sumU + L(i,k) * U(k,j);
        end
        U(i,j) = A(i,j) - sumU;
    end
    for i = j+1:n
        sumL = 0;
        for k = 1:j-1
            sumL = sumL + L(i,k) * U(k,j);
        end
        L(i,j) = (A(i,j) - sumL) / U(j,j);
    end
end
L
U
