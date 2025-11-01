function dcz=JGR(x,dataZ)
year=dataZ(:,7);
DCA=0;
dcz=zeros(19,1);
for I=2000:2021
    DCA=DCA+1;
    index1=find(year==I);
    index2=find(year==I+1);
    A=[index1' index2']';
    data=dataZ(A,:);
    su=length(index2);
    dcz(DCA)=XXXajfit(x,data,su);
end
DC=sum(dcz)/14;


