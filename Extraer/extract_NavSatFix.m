function out = extract_NavSatFix(folder_name, topic_name)
    % Extracts GPS data from a ROS 2 topic of type sensor_msgs/msg/NavSatFix
    %
    % Inputs:
    %   folder_name - name of the folder containing the ROS 2 bag
    %   topic_name  - name of the topic to extract data from (must be NavSatFix)
    %
    % Output:
    %   out - matrix with columns:
    %         [latitude, longitude, altitude, time], where:
    %           latitude  -> degrees
    %           longitude -> degrees
    %           altitude  -> meters
    %           time      -> timestamp in seconds since epoch

    % Build full path to the bag folder
    folderPath = fullfile(pwd, folder_name);
    bag = ros2bagreader(folderPath);

    % Select the specified topic
    bagSel = select(bag, "Topic", topic_name);
    data = readMessages(bagSel);

    % Initialize vectors
    num_messages = length(data);
    lat = zeros(num_messages, 1);
    lon = zeros(num_messages, 1);
    alt = zeros(num_messages, 1);

    % Extract GPS data from each message
    for i = 1:num_messages
        lat(i) = data{i}.latitude;
        lon(i) = data{i}.longitude;
        alt(i) = data{i}.altitude;
    end

    % Extract timestamps
    time = double(bagSel.MessageList{:,1}); % seconds since epoch
    % time = time/1e9;

    % Create output matrix
    out = [lat, lon, alt, time];
end