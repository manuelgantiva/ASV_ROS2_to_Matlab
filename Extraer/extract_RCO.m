function out = extract_RCO(folder_name, topic_name)
    % Extracts RC override values (channels 10 and 11) from a ROS 2 topic of type mavros_msgs/msg/OverrideRCIn
    %
    % Inputs:
    %   folder_name - name of the folder containing the ROS 2 bag
    %   topic_name  - name of the topic to extract data from (must be OverrideRCIn)
    %
    % Output:
    %   out - matrix with columns:
    %         [RC_L, RC_R, time], where:
    %           RC_L  -> override value for channel 10
    %           RC_R  -> override value for channel 11
    %           time  -> timestamp in seconds since epoch

    % Build full path to the bag folder
    folderPath = fullfile(pwd, folder_name);
    bag = ros2bagreader(folderPath);

    % Select the specified topic
    bagSel = select(bag, "Topic", topic_name);
    data = readMessages(bagSel);

    % Initialize vectors
    num_messages = length(data);
    RC_L = zeros(num_messages, 1);
    RC_R = zeros(num_messages, 1);

    % Extract RC override channels
    for i = 1:num_messages
        RC_L(i) = data{i}.channels(10); % Channel 10 override
        RC_R(i) = data{i}.channels(11); % Channel 11 override
    end

    % Extract timestamps
    time = double(bagSel.MessageList{:,1}); % seconds since epoch
    % time = time/1e9;

    % Create output matrix
    out = [RC_L, RC_R, time];
end
