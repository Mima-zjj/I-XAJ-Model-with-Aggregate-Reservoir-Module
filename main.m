
MaxIteration=400;
PopSize=200;
ElitistCheck=1; Rpower=1;
Dim=n;
Up=zeros(1,dim)+1;
Low=zeros(1,dim);
t=4;
data=xlsread('data.xlsx');
x=xlsread('x.xlsx');
ikai=xlsread('ikai.xlsx');
iend=xlsread('iend.xlsx');
L=getcodelen(Low, Up, t);         
f=randi([0,1],PopSize,m);  
for aa=1:30
XX=zeros(PopSize,Dim);
 for i=1:PopSize
        U=f(i,:);              
        XX(i,:)=decode(U,Low,Up,L);
 end 
 XX=round(XX,3);     
XX(aa,:) =QBestX;
 [QBestX,QBestF,QHisBestF]=QIO(MaxIteration,PopSize,XX,Low,Up,Dim,dataZ,x,ikai,iend);  
 
end




    