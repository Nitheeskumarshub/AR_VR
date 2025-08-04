% simulate_task.m
    function simulate_task
        % Define the total processing time in seconds
        totalProcessingTime = 10; % Change this value based on your task

        % Define the intervals for progress messages
        progressIntervals = 10:10:100;        

        % Loop to simulate the task
        for progress = progressIntervals
            % Simulate the task taking a percentage of total processing time
            pause(totalProcessingTime * (progress / 100) / 10); % Reduce pause duration

            % Display progress message
            disp(['Task is ' num2str(progress) '% completed.']);
        end
        
    end
