%% 情景4 最低成本 有限制
clc;
clear all;
close all;
warning off
%%
noRng=1;
rng('default')
rng(noRng)
%% 载入数据
data.node=xlsread("data.xlsx",1);
data.net0=xlsread("data.xlsx",2); 
data.BC=[5,10]; %%出水口数量限制
data.numAC=sum(data.node(:,8));
data.numN=length(data.node(:,1));
%%
data.net=[];
for i=1:length(data.net0(:,1))
    index=find(data.net0(i,2:end)>0);
    for j=1:length(index)
        no1=i;
        no2=data.net0(i,1+index(j));
        D=norm(data.node(no1,4:5)-data.node(no2,4:5));
        data.net=[data.net;no1,no2,D];
    end
end
%% 计算任意节点间的距离(最短路径)
data.G=graph(data.net(:,1),data.net(:,2),data.net(:,3));
for i=1:data.numN
    for j=1:data.numN
        [i,j]
        [path{i,j},D(i,j)]=shortestpath(data.G,i,j);
    end
end
data.D=D;
data.path=path;
data.noN=find(data.node(:,7)>0); %节点编号
%% 流量
data.Q=[
   0,23;
  23,52;
  52,95;
  95,145;
 145,290;
 210,350;
 290,600;
 395,875;
 500,1250;
 600,1400;
 670,1700;
 740,2300;
 900,2700;
1100,3000;
1300,3600;
1500,4000;
1700,5500;
2000,7000;
];
% 管径和成本
data.QL=[
150	3
200	4
300	6
400	9
500	12
600	16
700	22
800	30
900	36
1050	40
1100	43
1250	60
1300	87
1350	93
1450	100
1500	110
1600	143
1800	192    
];
data.QL=[data.Q,data.QL];
data.B=0; %出水口的成本
%%
figure
hold on
plot(data.node(:,4),data.node(:,5),'o','MarkerFaceColor','b')
for i=1:length(data.net(:,1))
    path=data.net(i,1:2);
    plot(data.node(path,4),data.node(path,5),'-k','LineWidth',2);
end
%% 算法参数设置
lb=0;
ub=1;
dim=1+data.numAC;
option.lb=lb;
option.ub=ub;
option.dim=dim;
if length(option.lb)==1
    option.lb=ones(1,option.dim)*option.lb;
    option.ub=ones(1,option.dim)*option.ub;
end
option.fobj=@aimFcn_2;
option.showIter=0;

%% 算法参数设置 Parameters
% 基本参数
option.numAgent=100;        %种群个体数 size of population
option.maxIteration=100;    %最大迭代次数 maximum number of interation
%% 遗传算法
option.p1_GA=0.8;
option.p2_GA=0.2;
%% 粒子群
option.w_pso=0.01;
option.c1_pso=1;
option.c2_pso=1;
%%
str_legend=[{'GA'},{'PSO'}];
aimFcn=[{@GA},{@PSO}];
%%
%% 初始化
rng(noRng)
x=ones(option.numAgent,option.dim);
y=ones(option.numAgent,1);
for i=1:option.numAgent
    x(i,:)=rand(size(option.lb)).*(option.ub-option.lb)+option.lb;
    y(i)=option.fobj(x(i,:),option,data);
end
%% 使用算法求解
bestX=x;
%%
for i=1:length(aimFcn)
    rng(noRng)
    tic
    [bestY(i,:),bestX(i,:),recording(i)]=aimFcn{i}(x,y,option,data);
    tt(i)=toc;
end

%% 绘制迭代曲线
figure
hold on
for i=1:length(aimFcn)
    plot(recording(i).bestFit,'LineWidth',2)
end
legend(str_legend)
xlabel('t')
ylabel('目标函数值')
title('收敛曲线')
%% 计算结果
rng(1)
for i=1:length(str_legend)
    str=[str_legend{i},'优化后方案'];
    disp(['算法运行时间:',num2str(tt(i))])
    [~,result0(i)]=option.fobj(bestX(i,:),option,data);
    drawPC1(result0(i), option, data, str)
end
