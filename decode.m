function x=decode(code,a,b,L)

n = length(a);
x=zeros(1,n);
rear=0;
for i=1:n
    front=rear+1;
    rear=front+L(i)-1;
    x(i)=a(i)+binary2decimal(code(front:rear)).*(b(i)-a(i))/(2.^L(i)-1);  
end
end
    