function D=jsR(Q,QZ)
d=0;dz=0;
SZ=length(Q); 
for I=1:SZ
    d=d+Q(I);
    dz=dz+QZ(I);
end
D=(d-dz)/dz;            %计算年径流深相对误差
