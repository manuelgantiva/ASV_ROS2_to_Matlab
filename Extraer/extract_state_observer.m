function out = extract_state_observer(folder_name, topic_name)
    % Extracts state estimation data from a ROS 2 topic of type asv_msgs/msg/StateObserver
    %
    % Inputs:
    %   folder_name - name of the folder containing the ROS 2 bag
    %   topic_name  - name of the topic to extract data from (must be of type StateObserver)
    %
    % Output:
    %   out - matrix with columns:
    %         [x, y, psi, u, v, r, sigma_u, sigma_v, sigma_r, time]
    %         where:
    %           x, y, z       -> estimated positions (m) and heading (rad)
    %           u, v, r       -> estimated velocities in surge, sway, and yaw (m/s and rad/s)
    %           sigma_u,v,r   -> estimated disturbances in surge, sway, and yaw (m/s² or rad/s²)
    %           time          -> timestamp in seconds since epoch
    
    % Build full path to bag folder
    folderPath = fullfile(pwd, folder_name);
    bag = ros2bagreader(folderPath);
    
    % Select messages from the specified topic
    bagSel = select(bag, "Topic", topic_name);
    data = readMessages(bagSel); 
    
    % Initialize output vectors
    num_messages = length(data);
    x = zeros(num_messages, 1);
    y = zeros(num_messages, 1);
    psi = zeros(num_messages, 1);
    u = zeros(num_messages, 1);
    v = zeros(num_messages, 1);
    r = zeros(num_messages, 1);
    sigma_u = zeros(num_messages, 1);
    sigma_v = zeros(num_messages, 1);
    sigma_r = zeros(num_messages, 1);

    % Extract data from each message
    for i = 1:num_messages
        % Position
        x(i) = data{i}.point.x;
        y(i) = data{i}.point.y;
        psi(i) = data{i}.point.z;

        % Velocity
        u(i) = data{i}.velocity.x;
        v(i) = data{i}.velocity.y;
        r(i) = data{i}.velocity.z;

        % Disturbances
        sigma_u(i) = data{i}.disturbances.x;
        sigma_v(i) = data{i}.disturbances.y;
        sigma_r(i) = data{i}.disturbances.z;

        % tiempo
        % format long
        % sec = data{i, 1}.header.stamp.sec;
        % nano = data{i, 1}.header.stamp.nanosec;
        % nano = single(nano)/1e9;
        % sec = double(mod(sec,1e20));
        % time(i,1) = sec + nano;
    end

    % Extract timestamps
    time = double(bagSel.MessageList{:,1}); % Seconds since epoch
    % time = time/1e9;

    % Output matrix: each row is a message, columns are the state values
    out = [x y psi u v r sigma_u sigma_v sigma_r time];
end
