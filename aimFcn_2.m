function [fit, result] = aimFcn_2(x, option, data)
    x1=x(1);
    x(1)=[];
    x2=x;
    numC=round((data.BC(2)-data.BC(1))*x1+data.BC(1));
    index=find(data.node(:,8)==1);
    [~,S]=sort(x2);
    index=index(S);
    noC=index(1:numC);
    recording=[];
    q=84;
    phi=0.6;
    net0=data.net;
    net0=[net0,net0(:,1:3)*0];
    % 计算管道流量
    for i=1:length(data.noN)
        noN=data.noN(i);
        F=data.node(noN,9);
        Q=q*phi*F;
        D=data.D(noN,noC);
        path=data.path{noN,noC};
        [~,no]=min(D);
        recording=[recording;noN,noC(no),D(no)];
        for j=1:length(path)-1
            no1=path(j);
            no2=path(j+1);
            index=find(net0(:,1)==no1 & net0(:,2)==no2);
            net0(index,4)=net0(index,4)+Q;
        end
    end
    %% 计算每个子路径的管道和成本
    for i=1:length(net0(:,1))
        if net0(i,4)~=0
            Q=net0(i,4);
            p=find(data.QL(:,1)<=Q & data.QL(:,2)>=Q); 
            if isempty(p)
                p=length(data.QL(:,1));   
            end
            p=max(p);
            net0(i,5)=p;
            net0(i,6)=data.QL(p,4)*net0(i,3);
        end 
    end
    fit=sum(net0(:,6))+length(noC)*data.B;
    if nargout > 1
        result.noC=noC;
        result.recording=recording;
        result.net0=net0; %每个子路径的流量和选取的管径以及管径成本
    end
end