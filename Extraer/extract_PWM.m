function out = extract_PWM(folder_name, topic_name)
    % Extracts PWM command values from a ROS 2 topic of type asv_interfaces/msg/PWMValues
    %
    % Inputs:
    %   folder_name - name of the folder containing the ROS 2 bag
    %   topic_name  - name of the topic to extract data from (must be PWMValues)
    %
    % Output:
    %   out - matrix with columns:
    %         [PWM_L, PWM_R, time], where:
    %           PWM_L -> PWM signal to the left thruster
    %           PWM_R -> PWM signal to the right thruster
    %           time  -> timestamp in seconds since epoch

    % Build full path to the bag folder
    folderPath = fullfile(pwd, folder_name);
    bag = ros2bagreader(folderPath);

    % Select the specified topic
    bagSel = select(bag, "Topic", topic_name);
    data = readMessages(bagSel);

    % Initialize vectors
    num_messages = length(data);
    PWM_L = zeros(num_messages, 1);
    PWM_R = zeros(num_messages, 1);

    % Extract PWM values from each message
    for i = 1:num_messages
        PWM_L(i) = data{i}.t_left;
        PWM_R(i) = data{i}.t_righ;
    end

    % Extract timestamps
    time = double(bagSel.MessageList{:,1}); % seconds since epoch
    % time = time/1e9;

    % Create output matrix
    out = [PWM_L, PWM_R, time];
end
