
clc
clear
poolSize=8;
p=parpool('local',poolSize);
tic
 xunhuan=[];
 parfor cc=1:30
 fitness=[]
 yyidwpso=[]
 
c1=0.1
c2=0.1
maxgen=5000
sizepop=50
D=1000
ub=32
lb=-32

x=[] 
tmp1 = [1: D]'*ones(1, sizepop);
Ind = [1: sizepop];
prime1 = primes(100*sizepop);
[p,q]=find(prime1 >= (2*sizepop+3));
tmp2 = (2*pi.*Ind)/prime1(1,q(1));
tmp2 = 2*cos(tmp2);
tmp2 = ones(D,1)*tmp2;
GD = tmp1.*tmp2;
GD = mod(GD,1);
x=lb+GD*(ub-lb)
V=rands(D,sizepop)
V1=rands(D,sizepop)

for i=1:sizepop
    fitness(i)=0
  fitness1=0
 fitness2=0
 for j=1:D
     fitness1=fitness1+x(j,i)*x(j,i)
     fitness2=fitness2+cos(2*pi*x(j,i))
 end
  fitness(i)=(-20)*exp(-0.2*sqrt( fitness1/D))-exp(fitness2/D)+20+exp(1) 
end

zbest=[]
fitnesszbest=[]
gbest=x
fitnessgbest=fitness

count1=0
meanfitness1=sum(fitness)/sizepop
for i=1:sizepop
    if fitness(i)<=meanfitness1
     count1=count1+1
    end
end
jingyingnumber1=ceil(count1/2)
[B1,index1]=sort(fitness) 

for jj=1:jingyingnumber1
     zbest(:,jj)=x(:,index1(jj))
     fitnesszbest(jj)=fitness(index1(jj))
end
 
for t=1:maxgen
     count=0
meanfitness=sum(fitness)/sizepop

for i=1:sizepop
    if fitness(i)<=meanfitness
     count=count+1
    end
end
jingyingnumber=ceil(count/2)
[B,index]=sort(fitness) 
for jj=1:jingyingnumber 
     x(:,index(jj)) =lb+(ub-x(:,index(jj)));
end

jiaochanumber=ceil((sizepop-count)/2)

for jj=sizepop-jiaochanumber:sizepop
x(:,index(jj))=lb+rand()*(ub-x(:,index(jj)))
end

zhidaonum=0

if t>=11
if (yyidwpso(t-1)==yyidwpso(t-2)==yyidwpso(t-3)==yyidwpso(t-4)==yyidwpso(t-5)==yyidwpso(t-6)==yyidwpso(t-7)==yyidwpso(t-8)==yyidwpso(t-9)==yyidwpso(t-10))
    zhidaonum=ceil(rand*jingyingnumber1)
else
 [fitnesszbestbest,indexbest]=min(fitnesszbest)
    zhidaonum=indexbest
end
else
   [fitnesszbestbest,indexbest]=min(fitnesszbest)
zhidaonum=indexbest
end

for j=1:sizepop
w=0.4*(0.9/0.4)^(sqrt(1-(t/maxgen)^2))
V(:,j)=w*V(:,j)+c1*rand*(gbest(:,j)-x(:,j))+c2*rand*( zbest(:,zhidaonum)-x(:,j))
x(:,j)=x(:,j)+V(:,j)

for ii=1:D
    if x(ii,j)<lb
        x(ii,j)=lb
        elseif x(ii,j)>ub
            x(ii,j)=ub
    end
end

fitness(j)=0
  fitness1=0
 fitness2=0
 for ii=1:D
       fitness1=fitness1+x(ii,j)*x(ii,j)
     fitness2=fitness2+cos(2*pi*x(ii,j))
 end
  fitness(j)=(-20)*exp(-0.2*sqrt( fitness1/D))-exp(fitness2/D)+20+exp(1) 
end    
 for j=1:sizepop
 if fitness(j)<fitnessgbest(j)
  gbest(:,j)=x(:,j)
  fitnessgbest(j)=fitness(j)
end

[bestfitness2,bestindex2]=max(fitnesszbest)
 if bestfitness2>fitness(j)
 zbest(:,bestindex2)=x(:,j)
fitnesszbest(bestindex2)=fitness(j)
 end 
end

yyidwpso(t)=min(fitnesszbest)
end    
xunhuan(cc,:)=yyidwpso   
end
toc
delete(p)


