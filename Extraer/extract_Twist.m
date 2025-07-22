function out = extract_Twist(folder_name, topic_name)
    % Extracts velocity data from a ROS 2 topic of type geometry_msgs/msg/Twist
    %
    % Inputs:
    %   folder_name - name of the folder containing the ROS 2 bag
    %   topic_name  - name of the topic to extract data from (must be geometry_msgs/Twist)
    %
    % Output:
    %   out - matrix with columns:
    %         [vx, vy, vz, p, q, r, time], where:
    %           vx, vy, vz -> linear velocity components (m/s)
    %           p, q, r -> angular velocity components (rad/s)
    %           time       -> timestamp in seconds since epoch

    % Build full path to the bag folder
    folderPath = fullfile(pwd, folder_name);
    bag = ros2bagreader(folderPath);

    % Select the specified topic
    bagSel = select(bag, "Topic", topic_name);
    data = readMessages(bagSel);

    % Initialize vectors
    num_messages = length(data);
    vx = zeros(num_messages, 1);
    vy = zeros(num_messages, 1);
    vz = zeros(num_messages, 1);
    p = zeros(num_messages, 1);
    q = zeros(num_messages, 1);
    r = zeros(num_messages, 1);

    % Extract Twist data
    for i = 1:num_messages
        msg = data{i};

        % Linear velocity
        vx(i) = msg.linear.x;
        vy(i) = msg.linear.y;
        vz(i) = msg.linear.z;

        % Angular velocity
        p(i) = msg.angular.x;
        q(i) = msg.angular.y;
        r(i) = msg.angular.z;

        % Time Header
        % format long
        % sec = data{i, 1}.header.stamp.sec;
        % nano = data{i, 1}.header.stamp.nanosec;
        % nano = single(nano)/1e9;
        % sec = double(mod(sec,1e20));
        % time(i,1) = sec + nano;
    end

    % Extract timestamps
    time = double(bagSel.MessageList{:,1});
    % time = time/1e9;

    % Combine all into output matrix
    out = [vx, vy, vz, p, q, r, time];
end
