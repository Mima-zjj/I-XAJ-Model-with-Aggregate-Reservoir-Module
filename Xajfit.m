function DC=Xajfit(xxx,data,x,ikai,iend)
QZ=data(:,1);                       
E0=data(:,3);  
F=[20 391 392];
FS=[0.751713	4.178836	4.843197];
 PALL1=data(:,4);
   PALL2=data(:,5);
    PALL3=data(:,6);
t=24;
PALL=data(:,2);
SZ=length(ikai);
DCZ=zeros(SZ,1);
for i=1:SZ
    index=[ikai(i):iend(i)];
    indexcs=[ikai(i)-120:ikai(i)-1];
    CSZT=CSTR(x(1:7),E0(indexcs),PALL(indexcs));
    Q0=QZ(ikai(i));
    Q00=Q0*20/803;
    Q01=Q0*391/803;
    Q02=Q0*392/803;
    x1=x(1:16);
   CSZT1=CSTR(x(1:7),E0(indexcs),PALL1(indexcs));
    Q1=Ziliuyu(x1,E0(index),F(1),PALL1(index),Q00,CSZT1);
   Vr1=xxx(9+i);
    Q1X=SKHL(xxx(1:3),Q1,FS(1),F(1),Vr1);    
    x2(1:7)=x(1:7);x2(8:16)=x(17:25);
  CSZT2=CSTR(x(1:7),E0(indexcs),PALL2(indexcs));
    Q2=Ziliuyu(x,E0(index),F(2),PALL2(index),Q01,CSZT2);
     Vr2=xxx(40+i);
    Q2X=SKHL(xxx(4:6),Q2,FS(2),F(2),Vr2);
    x3(1:7)=x(1:7);x3(8:16)=x(26:34);
   CSZT3=CSTR(x(1:7),E0(indexcs),PALL3(indexcs));
    Q3=Ziliuyu(x,E0(index),F(3),PALL3(index),Q02,CSZT3);
      Vr3=xxx(71+i);
    Q3X=SKHL(xxx(7:9),Q3,FS(3),F(3),Vr3);
    Q=Q1X+Q2X+Q3X;
    DCZ(i)=1-jsdc(Q,QZ(index));
end
DC=sum(DCZ);



