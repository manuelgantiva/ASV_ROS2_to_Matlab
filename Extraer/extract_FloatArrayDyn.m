function out = extract_FloatArrayDyn(folder_name, topic_name)
    % Extracts float array data from a ROS 2 topic of type std_msgs/msg/Float32MultiArray
    %
    % Inputs:
    %   folder_name - name of the folder containing the ROS 2 bag
    %   topic_name  - name of the topic to extract data from (must be Float32MultiArray)
    %
    % Output:
    %   out - matrix with columns:
    %         [value1, value2, ..., valueN, time], where:
    %           value1..valueN -> all float elements from the MultiArray message
    %           time           -> timestamp in seconds since epoch

    % Build full path to the bag folder
    folderPath = fullfile(pwd, folder_name);
    bag = ros2bagreader(folderPath);

    % Select the specified topic
    bagSel = select(bag, "Topic", topic_name);
    data = readMessages(bagSel);

    % Check if there are messages
    num_messages = length(data);
    if num_messages == 0
        out = [];
        warning('No messages found in topic: %s', topic_name);
        return;
    end

    % Determine the number of elements in the array from the first message
    num_elements = length(data{1}.data);
    fprintf('Detected %d elements per message in topic: %s\n', num_elements, topic_name);

    % Initialize matrix for all values
    values = zeros(num_messages, num_elements);

    % Extract float data from each message
    for i = 1:num_messages
        current_data = data{i}.data;
        if length(current_data) ~= num_elements
            warning('Message %d has %d elements (expected %d). Using NaN for missing values.', ...
                    i, length(current_data), num_elements);
            % Handle variable-sized arrays by padding with NaN
            if length(current_data) < num_elements
                current_data(end+1:num_elements) = NaN;
            else
                current_data = current_data(1:num_elements);
            end
        end
        values(i, :) = current_data;
    end

    % Extract timestamps
    time = double(bagSel.MessageList{:,1}); % seconds since epoch

    % Create output matrix
    out = [values, time];
end