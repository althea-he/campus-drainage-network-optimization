function [fit, result] = aimFcn_1(x, option, data)
    x1=x(1);
    x(1)=[];
    x2=x;
    numC=round((data.BC(2)-data.BC(1))*x1+data.BC(1));
    index=find(data.node(:,8)==1);
    [~,S]=sort(x2);
    index=index(S);
    noC=index(1:numC);
    recording=[];
    for i=1:length(data.noN)
        noN=data.noN(i);
        D=data.D(noN,noC);
        [~,no]=min(D);
        recording=[recording;noN,noC(no),D(no)];
    end
    fit=sum(recording(:,3));
    if nargout > 1
        result.noC=noC;
        result.recording=recording;
    end
end