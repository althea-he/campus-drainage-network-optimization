function drawPc(result, option, data, str)
    % 绘制出水口和节点匹配关系
    figure
    hold on
    plot(data.node(:,4),data.node(:,5),'o','MarkerFaceColor','b')
    for i=1:length(data.net(:,1))
        path=data.net(i,1:2);
        plot(data.node(path,4),data.node(path,5),'-k','LineWidth',1);
    end
    plot(data.node(result.noC,4),data.node(result.noC,5),'h','MarkerFaceColor','r','MarkerSize',15)
    plot(data.node(data.noN,4),data.node(data.noN,5),'o','MarkerSize',20)
    for i=1:length(result.recording(:,1))
        path=result.recording(i,1:2);
        plot(data.node(path,4),data.node(path,5),'--g','LineWidth',2)
    end
    % 排水管道管径
    figure
    hold on
    plot(data.node(:,4),data.node(:,5),'o','MarkerFaceColor','b')

    
    plot(data.node(data.noN,4),data.node(data.noN,5),'o','MarkerSize',20)
    for i=1:length(result.net0(:,1))
        path=result.net0(i,1:2);
        p=result.net0(i,5);
        if p~=0;
            ZJ=data.QL(p,3);
            plot(data.node(path,4),data.node(path,5),'-k','LineWidth',ZJ/100);
        end
    end
    plot(data.node(result.noC,4),data.node(result.noC,5),'h','MarkerFaceColor','r','MarkerSize',15)
end
