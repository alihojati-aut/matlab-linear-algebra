clear all
clc
A = input('First matrix : ');
[m,n]=size(A);
I = eye(n);
for i = 1:n
  A(:,n+i)=I(:,i);
end
for k=1: n-1
    for i = k+1: n
        m(i,k) = -A(i,k)/A(k,k);
        for j=k+1: n*2
            A(i,j) = A(i,j) + m(i,k)*A(k,j);            
        end
        A(i,k)=0;
    end
end
A
for i=1:n
    B( :,i)=A( :,n+i);
end
B
for l= 1:n
    for i = n:-1:1
      x(i,l) = B(i,l);
      for j = i+1:n
        x(i,l) = x(i,l) - A(i,j)*x(j,l);
      end
      x(i,l) = x(i,l)/A(i,i);
    end
end
x