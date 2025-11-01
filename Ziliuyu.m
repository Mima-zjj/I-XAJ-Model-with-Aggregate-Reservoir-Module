function Q=Ziliuyu(x,E0,F,PALL,Q0,CSZT)
 K=x(1);      
 WUM=x(2);            
 WLM=x(3);     
 WDM=x(4);      
 C=x(5);       
 B=x(6);     
 IM=x(7);  
 SM=x(8);
 KG=x(9); 
 CG=x(10);
 CI=x(11);
 CS=x(12);
 EX = x(13);      
 KI = x(14); 
 Km=x(15);
xx =x(16); 
  t = 24;                  


 U=F/(3.6*t);
 WM=WUM+WLM+WDM;
 EP=K*E0; 
 WMM=(1+B)*WM;
SMM=(1+EX)*SM;
SZ=length(E0); 
S1=zeros(SZ,1);S1(1)=0;              
FR=zeros(SZ,1);                     
EU=zeros(SZ,1);                        
EL=zeros(SZ,1);                        
ED=zeros(SZ,1);                        
E=zeros(SZ,1);                         
WU=zeros(SZ,1);                        
WL=zeros(SZ,1);                        
WD=zeros(SZ,1);                       
W=zeros(SZ,1);                       
R=zeros(SZ,1);                        
RS3=zeros(SZ,1);                         
RI3=zeros(SZ,1);                         
RG3=zeros(SZ,1);                         
PE=zeros(SZ,1);                        
QS3=zeros(SZ,1);  
QI3=zeros(SZ,1);                       
QG3=zeros(SZ,1);                        
Q=zeros(SZ,1);
  
                   
WU(1)=CSZT(1);                     
WL(1)=CSZT(2);WD(1)=CSZT(3);        
W(1)=WU(1)+WL(1)+WD(1);              

CSA=WMM*(1-(1-W(1)/WM)^(1/(B+1))); 
FR0=1-(1-CSA/WMM)^B;

P=(1-IM)*PALL;  
RB=IM*PALL;                
for I=1:SZ

if WU(I)+P(I)>=EP(I)
    EU(I)=EP(I);EL(I)=0;ED(I)=0;
else
    if WL(I)>=C*WLM
        EU(I)=WU(I)+P(I);EL(I)=(EP(I)-EU(I))*WL(I)/WLM;ED(I)=0;
    else
        if WL(I)>=C*(EP(I)-(WU(I)+P(I)))
            EU(I)=WU(I)+P(I);EL(I)=C*(EP(I)-EU(I));ED(I)=0;
        else
            EU(I)=WU(I)+P(I);EL(I)=WL(I);ED(I)=C*(EP(I)-EU(I))-EL(I);
        end
    end
end
E(I)=EU(I)+EL(I)+ED(I);PE(I)=P(I)-E(I);

a=WMM*(1-(1-W(I)/WM)^(1/(B+1)));  
if PE(I)<=0
    R(I)=0;
else
    if a+PE(I)<=WMM
    R(I)=PE(I)+W(I)-WM+WM*(1-(PE(I)+a)/WMM)^(B+1);
    else
    R(I)=PE(I)+W(I)-WM;
    end
end

WU(I+1)=WU(I)+P(I)-EU(I)-R(I);
WL(I+1)=WL(I)-EL(I);
WD(I+1)=WD(I)-ED(I);
if WU(I+1)>WUM
    WL(I+1)=WL(I)-EL(I)+WU(I+1)-WUM;
    WU(I+1)=WUM;
end
if WL(I+1)>WLM
    WD(I+1)=WD(I)-ED(I)+WL(I+1)-WLM;
    WL(I+1)=WLM;
end
if WD(I+1)>WDM
    WD(I+1)=WDM;
end
W(I+1)=WU(I+1)+WL(I+1)+WD(I+1);
LH=WMM*(1-(1-W(I+1)/WM)^(1/(B+1)));
FR(I)=1-(1-LH/WMM)^B;

 if I==1
      if R(I)>0
          if (1-(S1(I)*FR0/FR(I))/SM)>1
              AU = SMM;
          else
          AU=SMM*(1-(1-(S1(I)*FR0/FR(I))/SM)^(1/(1+EX)));
          end
          if R(I)/FR(I)+AU<SMM
              RS3(I)=FR(I)*(R(I)/FR(I)+S1(I)*FR0/FR(I)-SM+SM*(1-(R(I)/FR(I)+AU)/SMM)^(EX+1));
              S=S1(I)*FR0/FR(I)+(R(I)-RS3(I))/FR(I);
              RI3(I)=KI*S*FR(I);
              RG3(I)=KG*S*FR(I);
              S1(I+1)=S*(1-KI-KG);
          else
               RS3(I)=FR(I)*(R(I)/FR(I)+S1(I)*FR0/FR(I)-SM );
               S=S1(I)*FR0/FR(I)+(R(I)-RS3(I))/FR(I);
               RI3(I)=KI*S*FR(I);
               RG3(I)=KG*S*FR(I);
               S1(I+1)=S*(1-KI-KG);
          end
      else
          S=S1(I)*FR0/FR(I);
          RS3(I)=0;RI3(I)=KI*S*FR(I);RG3(I)=KG*S*FR(I);S1(I+1)=S*(1-KI-KG);  
      end

 else
     if R(I)>0
          if (1-(S1(I)*FR(I-1)/FR(I))/SM)>1
              AU = SMM;
          else
              AU=SMM*(1-(1-(S1(I)*FR(I-1)/FR(I))/SM)^(1/(1+EX)));
          end
          if R(I)/FR(I)+AU<SMM
              RS3(I)=FR(I)*(R(I)/FR(I)+S1(I)*FR(I-1)/FR(I)-SM+SM*(1-(R(I)/FR(I)+AU)/SMM)^(EX+1));
              S=S1(I)*FR(I-1)/FR(I)+(R(I)-RS3(I))/FR(I);
              RI3(I)=KI*S*FR(I);
              RG3(I)=KG*S*FR(I);
              S1(I+1)=S*(1-KI-KG);
          else
              RS3(I)=FR(I)*(R(I)/FR(I)+S1(I)*FR(I-1)/FR(I)-SM);
              S=S1(I)*FR(I-1)/FR(I)+(R(I)-RS3(I))/FR(I);
              RI3(I)=KI*S*FR(I);
              RG3(I)=KG*S*FR(I);
              S1(I+1)=S*(1-KI-KG);
          end
     else
            S=S1(I)*FR(I-1)/FR(I);
            RS3(I)=0;RI3(I)=KI*S*FR(I);RG3(I)=KG*S*FR(I);S1(I+1)=S*(1-KI-KG);  
     end
 end
              
        
     
        
end


QSS3=(RS3+RB);                            
for I=2:SZ
    QI3(I)=CI*QI3(I-1)+(1-CI)*RI3(I)*U;
    QG3(I)=CG*QG3(I-1)+(1-CG)*RG3(I)*U; 
    QS3(I)=CS*QS3(I-1)+(1-CS)*QSS3(I)*U; 
    
end
QT3=QS3+QI3+QG3;

 

C0 = (0.5*t - Km*xx)/(0.5*t + Km - Km*xx);
C1 = (0.5*t + Km*xx)/(0.5*t + Km - Km*xx);
C2 = (-0.5*t + Km - Km*xx)/(0.5*t + Km - Km*xx);

for I=2:SZ
    Q(I)=C0*QT3(I)+C1*QT3(I-1)+C2*Q(I-1);
end
Q(1)=Q0;