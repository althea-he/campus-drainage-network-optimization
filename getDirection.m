function direction = getDirection(R)
    % 获取在三维空间中以原点为中心、半径为R的所有非零方向的数组

    direction = []; % 初始化方向数组

    % 遍历x、y、z的可能取值
    for i = 1:2*R+1
        for j = 1:2*R+1
            for k = 1:2*R+1
                x = i - R - 1; % x坐标相对于中心的偏移
                y = j - R - 1; % y坐标相对于中心的偏移
                z = k - R - 1; % z坐标相对于中心的偏移
                
                % 排除原点
                if ~(x == 0 && y == 0 && z == 0) 
                    direction = [direction; x, y, z]; % 将非零方向添加到数组
                end 
            end
        end
    end
end
