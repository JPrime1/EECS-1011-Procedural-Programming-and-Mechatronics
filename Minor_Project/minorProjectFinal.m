
% Name: James Prime
% Student ID: 215028657
% Minor Project: Automated Watering System

% Goal: To continuously monitor soil moisture using an Arduino board
%       and automatically water a plant when its soil is too dry.

% Procedure:
%   1. Modify Assignment 8 to continuously monitor soil moisture.
%   2. Establish communication with the Arduino board.
%   3. Define pins, moisture threshold and timing variables.
%   4. Continuously read and display soil moisture with date and time.
%   5. Determine whether the plant needs water.
%   6. Activate the water pump if the soil is too dry.
%   7. Allow water to reach the soil.
%   8. Read and display the updated soil moisture.
%   9. Repeat watering until satisfactory moisture is reached.
%   10. Wait until the next scheduled moisture check.

% Challenges:
%   1. Establishing communication between MATLAB and Arduino.
%   2. Determining an appropriate moisture threshold.
%   3. Managing automatic watering and moisture monitoring.
%   4. Preventing excessive watering.

% Clear the workspace and command window
clear; clc;

% ========================================================================
% Main Portion
% ========================================================================

% Establish communication with the Arduino board
a = arduino('COM19', 'Uno');

% Define pins
moisturePin = 'A1';
pumpPin = 'D3';

% Define moisture properties
moistureVoltage = 0;
moistureThreshold = 3.0;    % Voltage threshold (V)

% Define timing properties
pumpDuration = 1;           % Pump activation duration (seconds)
pauseAfterWatering = 15;    % Allow water to reach the soil (seconds)
min = 60;                   % Time between moisture checks (minutes)
checkInterval   = 60*min;   % Time between moisture checks (seconds)
running = true;             % Flag to control the continuous monitoring loop

% Initialize pump to OFF state in case it was left ON
writeDigitalPin(a, pumpPin, 0);

% Display instructions
fprintf("AUTOMATED PLANT WATERING SYSTEM\n");
fprintf("========================================\n");

% Recieve input to continue
input("Press Enter to Continue...\n")
fprintf("Continuous moisture monitoring started...\n");

% Continuously monitor the plant while running
while running

    % STEP 1: Read Initial Moisture Voltage
    moistureVoltage = readVoltage(a, moisturePin);

    % Display moisture level with date and time
    displayMoisture(moistureVoltage);

    % STEP 2: Determine Plant Condition
    if moistureVoltage > moistureThreshold
        
        % display condition of the plant
        fprintf("The plant is thirsty.\n");

        % Continue watering until satisfactory moisture is reached
        while moistureVoltage > moistureThreshold

            % STEP 3: Activate Water Pump
            fprintf("Activating water pump...\n");
            water(a, pumpPin, pumpDuration);

            % STEP 4: Allow Water to Reach the Soil
            fprintf("Allowing water to reach the soil...\n");
            pause(pauseAfterWatering);

            % STEP 5: Read Updated Moisture Voltage
            moistureVoltage = readVoltage(a, moisturePin);

            % Display updated moisture level with date and time
            displayMoisture(moistureVoltage);

            % STEP 6: Check Updated Plant Condition
            if moistureVoltage > moistureThreshold
                fprintf("The plant is still thirsty.\n");
            else
                fprintf("The plant is now fine.\n");
            end
        end

    else
        fprintf("The plant is fine.\n");
    end

    % STEP 7: Wait Until Next Moisture Check
    fprintf("\nNext moisture check in %.1f minutes.\n", checkInterval/60);
    pause(checkInterval);
end


% ========================================================================
% Arduino Functions
% ========================================================================

% Activate the water pump for a specified duration
function output = water(board, pumpPin, duration)

    % Turn on the water pump
    writeDigitalPin(board, pumpPin, 1);

    % Allow the pump to operate for the specified duration
    pause(duration);

    % Turn off the water pump
    writeDigitalPin(board, pumpPin, 0);

    output = 1;
end

% Display soil moisture voltage with the current date and time
function output = displayMoisture(moistureVoltage)

    % Get current date and time
    currentTime = datetime('now', 'Format', 'yyyy-MM-dd HH:mm:ss');

    % Display moisture level
    fprintf("\nDate: %s moisture level of the plant is: %.2f V\n", ...
        char(currentTime), moistureVoltage);

    output = 1;
end