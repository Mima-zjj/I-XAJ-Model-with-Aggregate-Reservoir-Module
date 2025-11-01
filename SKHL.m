function [QX] = SKHL(xxx,Qz,SS,SZZ,Vr0)

t=24;
SZ=length(Qz);
Vr=zeros(SZ,1);
V=zeros(SZ,1);
Q_skout=zeros(SZ,1);
Q_skin=zeros(SZ,1);
Q_out=zeros(SZ,1);
Q=zeros(SZ,1);
A=xxx(1);
m=xxx(2);
n=xxx(3);


Vsk=SS*1000*1000/3*5;
Q_in=Qz*10*SS/SZZ;
VM=Vsk;
V0=Vr0*VM;
for I = 1:SZ
 if I ==1
          if Vr0 < A
               
               if Vr0*VM+Q_in(I)*t*3600<A*VM
                   Q_skin(I)=A*VM/(1+m).*(1-Vr0/A).^(1+m)-A*VM/(1+m).*(1-(Vr0*VM+Q_in(I)*t*3600)/(A*VM)).^(1+m);%水库入流量
               else
                   Q_skin(I)=A*VM-Vr0*VM;
               end
               V(I)=Vr0*VM+Q_skin(I);
               Q_out(I)=Q_in(I)-Q_skin(I)/3600/24;

          elseif Vr0 > A
              VLIUSHI=Vr0*VM+Q_in(I)*t*3600;
              Q_out(I)=n*(VLIUSHI.^(1/3)-(A*VM).^(1/3)).^(3/2);
               V(I)=VLIUSHI-Q_out(I)*t*3600;
              
          elseif Vr0 == A
               V(I)=Vr0*VM;
               Q_skout(I)=0;
               Q_out(I)=Q_in(I)+Q_skout(I);
          end
          Vr(I)=V(I)/VM;
          Q(I)=Q_out(I);

 elseif I >1
       if Vr(I-1) < A
               if Vr0*VM+Q_in(I)*t*3600<A*VM
                   Q_skin(I)=A*VM/(1+m).*(1-Vr0/A).^(1+m)-A*VM/(1+m).*(1-(Vr0*VM+Q_in(I)*t*3600)/(A*VM)).^(1+m);%水库入流量
               else
                   Q_skin(I)=A*VM-Vr0*VM;
               end
               V(I)=Vr(I-1)*VM+Q_skin(I);
               Q_out(I)=Q_in(I)-Q_skin(I)/3600/24;
       elseif Vr(I-1) > A
                VLIUSHI=Vr(I-1)*VM+Q_in(I)*t*3600;
              Q_out(I)=n*(VLIUSHI.^(1/3)-(A*VM).^(1/3)).^(3/2);

               V(I)=VLIUSHI-Q_out(I)*t*3600;
       elseif Vr(I-1) == A
               V(I)=Vr(I-1)*VM;
               Q_skout(I)=0;
               Q_out(I)=Q_in(I)+Q_skout(I);
       end
               Vr(I)=V(I)/VM;
               Q(I)=Q_out(I);
 end

end


QX=Qz-Q_in+Q;
QX(1)=Qz(1);
end
