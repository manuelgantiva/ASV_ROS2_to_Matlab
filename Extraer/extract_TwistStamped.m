function out = extract_TwistStamped(folder_name, topic_name)
    % Extracts velocity data from a ROS 2 topic of type geometry_msgs/msg/TwistStamped
    %
    % Inputs:
    %   folder_name - name of the folder containing the ROS 2 bag
    %   topic_name  - name of the topic to extract data from (must be TwistStamped)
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

    % Extract velocity data from each TwistStamped message
    for i = 1:num_messages
        msg = data{i};
        vx(i) = msg.twist.linear.x;
        vy(i) = msg.twist.linear.y;
        vz(i) = msg.twist.linear.z;

        p(i) = msg.twist.angular.x;
        q(i) = msg.twist.angular.y;
        r(i) = msg.twist.angular.z;
    end

    % Extract timestamps
    time = double(bagSel.MessageList{:,1}); % seconds since epoch

    % Combine into output matrix
    out = [vx, vy, vz, p, q, r, time];
end
