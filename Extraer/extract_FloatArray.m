function out = extract_FloatArray(folder_name, topic_name)
    % Extracts float array data from a ROS 2 topic of type std_msgs/msg/Float32MultiArray
    %
    % Inputs:
    %   folder_name - name of the folder containing the ROS 2 bag
    %   topic_name  - name of the topic to extract data from (must be Float32MultiArray)
    %
    % Output:
    %   out - matrix with columns:
    %         [value1, value2, value3, value4, value5, value6, value7, time], where:
    %           value1..value7 -> first 7 float elements from the MultiArray message
    %           time           -> timestamp in seconds since epoch

    % Build full path to the bag folder
    folderPath = fullfile(pwd, folder_name);
    bag = ros2bagreader(folderPath);

    % Select the specified topic
    bagSel = select(bag, "Topic", topic_name);
    data = readMessages(bagSel);

    % Initialize vector
    num_messages = length(data);
    value1 = zeros(num_messages, 1);
    value2 = zeros(num_messages, 1);
    value3 = zeros(num_messages, 1);
    value4 = zeros(num_messages, 1);
    value5 = zeros(num_messages, 1);
    value6 = zeros(num_messages, 1);
    value7 = zeros(num_messages, 1);


    % Extract float data from each message
    for i = 1:num_messages
        value1(i) = data{i}.data(1);
        value2(i) = data{i}.data(2);
        value3(i) = data{i}.data(3);
        value4(i) = data{i}.data(4);
        value5(i) = data{i}.data(5);
        value6(i) = data{i}.data(6);
        value7(i) = data{i}.data(7);
    end

    % Extract timestamps
    time = double(bagSel.MessageList{:,1}); % seconds since epoch
    % time = time/1e9;

    % Create output matrix
    out = [value1, value2, value3, value4, value5, value6, value7, time];
end
