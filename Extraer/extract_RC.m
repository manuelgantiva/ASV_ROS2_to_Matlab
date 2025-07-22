function out = extract_RC(folder_name, topic_name)
    % Extracts RC channel data (channels 1 and 3) from a ROS 2 topic of type mavros_msgs/msg/RCIn or RCOut
    %
    % Inputs:
    %   folder_name - name of the folder containing the ROS 2 bag
    %   topic_name  - name of the topic to extract data from (must be RCIn or RCOut)
    %
    % Output:
    %   out - matrix with columns:
    %         [RC_L, RC_R, time], where:
    %           RC_L  -> value from channel 1 (usually throttle or steering)
    %           RC_R  -> value from channel 3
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

    % Extract channels from each message
    for i = 1:num_messages
        RC_L(i) = data{i}.channels(1); % Channel 1
        RC_R(i) = data{i}.channels(3); % Channel 3
    end

    % Extract timestamps
    time = double(bagSel.MessageList{:,1}); % seconds since epoch
    % time = time/1e9;

    % Create output matrix
    out = [RC_L, RC_R, time];
end