function out = extract_Odometry(folder_name, topic_name)
    % Extracts 2D position and Heading angle from a ROS 2 topic of type nav_msgs/msg/Odometry
    %
    % Inputs:
    %   folder_name - name of the folder containing the ROS 2 bag
    %   topic_name  - name of the topic to extract data from (must be Odometry)
    %
    % Output:
    %   out - matrix with columns:
    %         [x, y, psi, time], where:
    %           x, y   -> position (meters)
    %           psi    -> Heading angle (radians)
    %           time   -> timestamp in seconds since epoch

    % Build full path to the bag folder
    folderPath = fullfile(pwd, folder_name);
    bag = ros2bagreader(folderPath);

    % Select the specified topic
    bagSel = select(bag, "Topic", topic_name);
    data = readMessages(bagSel);

    % Initialize vectors
    num_messages = length(data);
    x   = zeros(num_messages, 1);
    y   = zeros(num_messages, 1);
    psi = zeros(num_messages, 1);

    % Extract position and orientation from each Odometry message
    for i = 1:num_messages
        % Position (note: swapped x and y, check if intentional)
        x(i) = data{i}.pose.pose.position.y;
        y(i) = data{i}.pose.pose.position.x;

        % Orientation (quaternion to yaw)
        o_x = data{i}.pose.pose.orientation.x;
        o_y = data{i}.pose.pose.orientation.y;
        o_z = data{i}.pose.pose.orientation.z;
        o_w = data{i}.pose.pose.orientation.w;
        quat = [o_w o_x o_y o_z];
        eul = quat2eul(quat, "XYZ"); % [roll pitch yaw]
        psi(i) = eul(3); % yaw

        % Time Header
        % format long
        % sec = data{i, 1}.header.stamp.sec;
        % nano = data{i, 1}.header.stamp.nanosec;
        % nano = single(nano)/1e9;
        % sec = double(mod(sec,1e20));
        % time(i,1) = sec + nano;
    end

    % Extract timestamps
    time = double(bagSel.MessageList{:,1}); % seconds since epoch
    % time = time/1e9;

    % Create output matrix
    out = [x, y, psi, time];
end
