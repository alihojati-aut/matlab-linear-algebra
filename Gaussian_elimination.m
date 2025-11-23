clear all
clc
a = input('Enter matrix : ');
b = input('R.H.S. Vector  : ');
[m,n]=size(a);
c=max(abs(a),[],2);
for i = 1:n
    for j=1:n
        a(i,j)=a(i,j)/c(i);
       
    end
    b(i)=b(i)/c(i);
end
for k=1: n-1
    mx=max(abs(a(k:n, k:n)), [], 'all');
    [row, col] = find(abs(a) == mx);
    a([k row(1)],:) = a([row(1) k],:);
    temp = b(row(1));b(row(1)) = b(k);b(k) = temp;
    a(:, [k, col(1)]) = a(:, [col(1), k]);
    swap(k,1)=k;
    swap(k,2)=col(1);
    for i = k+1: n
        m(i,k) = -a(i,k)/a(k,k);
        for j=k+1: n
            a(i,j) = a(i,j) + m(i,k)*a(k,j);            
        end
        b(i) = b(i) + m(i,k)*b(k);
        a(i,k)=0;
    end
    
end
disp('Upper triangular matrix :')
disp(a);
disp('R.H.S. Vector :')
disp(b);
for i = n:-1:1
  x(i) = b(i);
  for j = i+1:n
    x(i) = x(i) - a(i,j)*x(j);
  end
  if a(i,i)==0
      disp('this device does not respond')
      exit(0)
  end
  x(i) = x(i)/a(i,i);
  
end
[m,n]=size(swap);
for k=1:n-1
    temp = x(swap(k,1));x(swap(k,1)) = x(swap(k,2));x(swap(k,2)) = temp;
end
disp('Answer : ')
disp(x');