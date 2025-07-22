function out = extract_Pose(folder_name, topic_name)
    % Extracts 2D position and Heading angle from a ROS 2 topic of type geometry_msgs/msg/PoseStamped
    %
    % Inputs:
    %   folder_name - name of the folder containing the ROS 2 bag
    %   topic_name  - name of the topic to extract data from (must be PoseStamped)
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

    % Extract position and orientation from each message
    for i = 1:num_messages
        % Position
        x(i) = data{i}.pose.position.x;
        y(i) = data{i}.pose.position.y;

        % Orientation (quaternion to yaw conversion)
        o_x = data{i}.pose.orientation.x;
        o_y = data{i}.pose.orientation.y;
        o_z = data{i}.pose.orientation.z;
        o_w = data{i}.pose.orientation.w;
        quat = [o_w o_x o_y o_z];
        eul = quat2eul(quat, "XYZ"); % [roll pitch yaw]
        psi(i) = eul(3); % yaw
    end

    % Extract timestamps
    time = double(bagSel.MessageList{:,1}); % seconds since epoch
    % time = time/1e9;

    % Create output matrix
    out = [x, y, psi, time];
end
