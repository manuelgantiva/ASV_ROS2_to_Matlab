function out = extract_IMU(folder_name, topic_name)
    % Extracts IMU data from a ROS 2 topic of type sensor_msgs/msg/Imu
    %
    % Inputs:
    %   folder_name - name of the folder containing the ROS 2 bag
    %   topic_name  - name of the topic to extract data from (must be sensor_msgs/Imu)
    %
    % Output:
    %   out - matrix with columns:
    %         [ax, ay, az, p, q, r, roll, pitch, yaw, time], where:
    %           ax, ay, az     -> linear acceleration (m/s²)
    %           p, q, r     -> angular velocity (rad/s)
    %           roll, pitch, yaw -> orientation in radians
    %           time           -> timestamp in seconds since epoch

    % Build full path to the bag folder
    folderPath = fullfile(pwd, folder_name);
    bag = ros2bagreader(folderPath);

    % Select the specified topic
    bagSel = select(bag, "Topic", topic_name);
    data = readMessages(bagSel);

    % Initialize vectors
    num_messages = length(data);
    ax = zeros(num_messages, 1);
    ay = zeros(num_messages, 1);
    az = zeros(num_messages, 1);
    p = zeros(num_messages, 1);
    q = zeros(num_messages, 1);
    r = zeros(num_messages, 1);
    roll  = zeros(num_messages, 1);
    pitch = zeros(num_messages, 1);
    yaw   = zeros(num_messages, 1);

    % Extract IMU data
    for i = 1:num_messages
        imu = data{i};

        % Linear acceleration
        ax(i) = imu.linear_acceleration.x;
        ay(i) = imu.linear_acceleration.y;
        az(i) = imu.linear_acceleration.z;

        % Angular velocity
        p(i) = imu.angular_velocity.x;
        q(i) = imu.angular_velocity.y;
        r(i) = imu.angular_velocity.z;

        % Orientation (quaternion to euler)
        qx = imu.orientation.x;
        qy = imu.orientation.y;
        qz = imu.orientation.z;
        qw = imu.orientation.w;
        quat = [qw qx qy qz];
        eul = quat2eul(quat, "XYZ"); % [roll, pitch, yaw]
        roll(i)  = eul(1);
        pitch(i) = eul(2);
        yaw(i)   = eul(3);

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
    out = [ax, ay, az, p, q, r, roll, pitch, yaw, time];
end
