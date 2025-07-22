function out = extract_vector3(folder_name, topic_name)
    % Extracts data from a ROS 2 topic of type geometry_msgs/Vector3
    %
    % Inputs:
    %   folder_name - name of the folder containing the ROS 2 bag
    %   topic_name  - name of the topic to extract data from (must be Vector3 type)
    %
    % Output:
    %   out - matrix with columns [x, y, z, time], where:
    %         x, y, z  -> message data from Vector3 fields
    %         time     -> message timestamps in seconds since epoch

    % Build full path to the bag folder
    folderPath = fullfile(pwd, folder_name);
    bag = ros2bagreader(folderPath);

    % Select the specified topic from the bag
    bagSel = select(bag, "Topic", topic_name);
    data = readMessages(bagSel);

    % Initialize vectors
    num_messages = length(data);
    x = zeros(num_messages, 1); % x position
    y = zeros(num_messages, 1); % y position
    z  = zeros(num_messages, 1); % orientation (or z)

    % Extract data from each message
    for i = 1:num_messages
        x(i) = data{i}.x;
        y(i) = data{i}.y;
        z(i)  = data{i}.z;
    end

    % Extract message timestamps
    time = double(bagSel.MessageList{:,1}); % seconds since epoch
    % time = time/1e9;

    % Create output matrix
    out = [x, y, z, time];
end