function out = extract_ref_llc(folder_name, topic_name)
    % Extracts data from a ROS 2 topic of type asv_msgs/ReferencesLlc
    %
    % Inputs:
    %   folder_name - name of the folder containing the ROS 2 bag
    %   topic_name  - name of the topic to extract data from (must be Vector3 type)
    %
    % Output:
    %   out - matrix with columns [x, y, z, time], where:
    %         x, y, z  -> message data from Vector3 fields
    %         u_tar    -> message data from Float64 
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
    u_t= zeros(num_messages, 1); % u_tar

    % Extract data from each message
    for i = 1:num_messages
        x(i) = data{i}.references(1).x;
        y(i) = data{i}.references(1).y;
        z(i) = data{i}.references(1).z;
        u_t(i) = data{i}.u_tar.data;
    end

    % Extract message timestamps
    time = double(bagSel.MessageList{:,1}); % seconds since epoch
    % time = time/1e9;

    % Create output matrix
    out = [x, y, z, u_t, time];
end