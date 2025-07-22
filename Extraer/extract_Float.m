function out = extract_Float(folder_name, topic_name)
    % Extracts scalar float data from a ROS 2 topic of type std_msgs/msg/Float64
    %
    % Inputs:
    %   folder_name - name of the folder containing the ROS 2 bag
    %   topic_name  - name of the topic to extract data from (must be Float64)
    %
    % Output:
    %   out - matrix with columns:
    %         [value, time], where:
    %           value -> float data from the message
    %           time  -> timestamp in seconds since epoch

    % Build full path to the bag folder
    folderPath = fullfile(pwd, folder_name);
    bag = ros2bagreader(folderPath);

    % Select the specified topic
    bagSel = select(bag, "Topic", topic_name);
    data = readMessages(bagSel);

    % Initialize vector
    num_messages = length(data);
    value = zeros(num_messages, 1);

    % Extract float data from each message
    for i = 1:num_messages
        value(i) = data{i}.data;
    end

    % Extract timestamps
    time = double(bagSel.MessageList{:,1}); % seconds since epoch
    % time = time/1e9;

    % Create output matrix
    out = [value, time];
end
