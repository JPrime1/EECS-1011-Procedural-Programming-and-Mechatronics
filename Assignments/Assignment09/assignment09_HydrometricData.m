% Name: James Prime
% Student ID: 215028657
% Assignment 9: Hydrometric Engineering Data

% Goal: To access, process, and analyze online hydrometric data
%       from four different water monitoring stations.
%       Calculate the mean and standard deviation of each station's
%       water level data and visualize the results.

% Procedure:
%   1. Define the URL components required to access hydrometric data.
%   2. Define the station IDs for the four assigned water monitoring stations.
%   3. Construct the URL for each station using string concatenation.
%   4. Retrieve the hydrometric data using webread().
%   5. Extract the water level data from each dataset.
%   6. Remove invalid data (NaN values).
%   7. Calculate the mean and standard deviation of each station.
%   8. Generate a plot displaying the original data, mean and standard deviation.
%   9. Repeat the process for all four stations.
%  10. Display the four plots for the assignment report.

% Challenges:
%   1. Constructing URLs using string concatenation.
%   2. Accessing online datasets using webread().
%   3. Extracting the required data from table/structure variables.
%   4. Handling invalid data (NaN values).
%   5. Calculating statistical properties of the datasets.
%   6. Displaying meaningful plots of the hydrometric data.

% Clear the workspace and command window
clear; clc;

% ========================================================================
% Main Portion
% ========================================================================

% Define URL components
baseUrl = 'https://dd.weather.gc.ca/today/hydrometric/csv/';
frequency = 'daily';
fileType = 'csv';

% Load data necessary from each station and extracting from stationIds
stationIds = {'02HC028', '04CB001', '02HC024', '04FC001'};
stationURL = 'https://dd.weather.gc.ca/today/hydrometric/doc/hydrometric_StationList.csv';
webStationData = webread(stationURL);
stations = webStationData(ismember(webStationData.ID, stationIds), :);

% reorder station data to match assignment requirement
[~, stationOrder] = ismember(stationIds, stations.ID);
stations = stations(stationOrder, :);

% Initialize variables for storing hydrometric data
allData = table(strings(0, 1), ...
                zeros(0, 1), ...
                'VariableNames', {'ID', 'WaterLevel'});

% Initialize variables for storing mean and standard deviation values
stationStats =  table(stationIds(:), ...
                    zeros(length(stationIds), 1), ...
                    zeros(length(stationIds), 1), ...
                    'VariableNames', {'ID', 'Mean', 'StdDev'});

% ========================================================================
% Data Collection and Analysis
% ========================================================================

% Iterate through each of the four hydrometric stations and collect, clean, and analyze the data
for i = 1:length(stationIds)

    % STEP 1: collect data for the current station
    station = stations(i, :);
    stationData = collectStationData(station, baseUrl, frequency, fileType);

    % STEP 2: Extract water level data
    waterLevel = stationData.WaterLevel_NiveauD_eau_m_;

    % STEP 3: clean data by removing invalid entries (NaN values)
    waterLevel = removeInvalidData(waterLevel);

    % STEP 4: analyze data
    [meanValue, stdValue] = analyzeStationData(waterLevel);

    % STEP 5: Append data generated
    stationTable = table(repmat(station.ID, height(waterLevel), 1), ...
                         waterLevel, ...
                         'VariableNames', {'ID', 'WaterLevel'});
    allData = [allData; stationTable];

    % Step 6: Store mean and standard deviation values
    stationStats.ID(i)      = station.ID;
    stationStats.Mean(i)    = meanValue;
    stationStats.StdDev(i)  = stdValue;
end

% ========================================================================
% Plot Results
% ========================================================================

% Plot all data within 2X2 tile grid of subplots
plotAllStations(allData, stations, stationStats);

% ========================================================================
% Plotting Functions
% ========================================================================

% Create a function for generating the hydrometric data plot
function plotAllStations(allData, stations, stationStats)

    % Create 2x2 tiled subplot layout
    figure;
    layout = tiledlayout(2, 2);

    % Iterate through each station and create subplots
    for i = 1:height(stations)
        
        % Extract station measurments
        stationData = allData(strcmp(allData.ID,stations.ID(i)), :);

        % Extract stats
        stats = stationStats(strcmp(stationStats.ID,stations.ID(i)), :);

        % Plot the table
        plotStationData(stationData, stations(i, :), ...
                        stats.Mean, stats.StdDev);

    end

    % Adjust global title of layout
    title(layout, 'Daily Hydrometric Water Levels')
end

% Plot individual tile
function plotStationData(data, station, mean, std)
    
    % Create subplot
    nexttile;
    
    % Generate sample numbers
    samples = 1:height(data);

    % Plot waterlevel measurements
    plot(samples, data.WaterLevel);
    hold on;

    % Plot mean line, WITHIN sample range as visualized within the assignment
    line([1,length(samples)], [mean, mean], 'Color', 'r');

    % Plot standard deviation variation polygon
    upper = data.WaterLevel + std;
    lower = data.WaterLevel - std;
    patch(  [samples, fliplr(samples)], ...
            [upper', fliplr(lower')], ...
            'b', 'FaceAlpha', 0.05, ...
            'EdgeColor', 'r', ...
            'EdgeAlpha', 0.05);

    hold off;

    % Add labels and title
    xlabel('Historical Daily Water Level (Day)');
    ylabel('Water Level (m)');
    titleString = sprintf("Daily Water Level at\n%s\nID:\n%s", string(station.Name_Nom), string(station.ID));
    title(titleString);

end

% ========================================================================
% Data Collection Functions
% ========================================================================
function hydrometricData = collectStationData(station, baseUrl, frequency, fileType)
    % construct the URL for the current station
    stationURL = baseUrl + string(station.Prov_Terr) + "/" + frequency + "/" + ...
             string(station.Prov_Terr) + "_" + string(station.ID) + ...
             "_" + frequency + "_hydrometric." + fileType;

    % retrieve the hydrometric dataset using webread()
    hydrometricData = webread(stationURL);
end

function [meanValue, stdValue] = analyzeStationData(data)
    meanValue = mean(data);
    stdValue = std(data);
end

function cleanData = removeInvalidData(data)
    cleanData = data(~isnan(data));
end