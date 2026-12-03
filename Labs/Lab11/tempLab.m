% Name: James Prime
% Student ID: 215028657
% TA: Miodrag Tasic

% Lab 11: Insurance Data Analysis
% Lab Goal: load and investigate relationships between 5 fields within a structure array named house
% INPUT: Load in house insurance data from a CSV file
% OUTPUT: Display results and plot data

% Setup Lab
clear; clc;

% Load and extract data from mat file
data = load('house_insurance.mat');
houses = data.house;
errors = zeros(3,3); % initialize errors vector for 3 polynomial orders
bestOrder = zeros(3,1); % initialize best polynomial order vector
bestP = zeros(3,5); % initialize best polynomial coefficients vector


% extract 3 fields into separate vectors: construction years, number of claims and total claim cost.
constructionYears = [houses.year];
numberOfClaims = [houses.numClaims];
totalClaimCost = [houses.totalCost];

% using bestFit, to analyze 3 relationships
yearOffset = 1950; % NOTE: offset to make x values smaller and easier to work with
% Construction Year vs Number of Claims
[bestOrder(1), bestP(1, :), errors(1, :)] = bestFit(constructionYears - yearOffset, numberOfClaims);
% Number of claims vs Total Claim Cost
[bestOrder(2), bestP(2, :), errors(2, :)] = bestFit(numberOfClaims, totalClaimCost);
% Construction Year vs Total Claim Cost
[bestOrder(3), bestP(3, :), errors(3, :)] = bestFit(constructionYears - yearOffset, totalClaimCost);

% Display results
% Loop through each relationship, display the following:
%   1. squared error for each polynomial order (2,3,4)
%   2. best polynomial order
%   3. equation coefficients to 4 decimals and identify meaning

for i = 1:3
    % display relationship being analyzed
    switch i
        case 1
            fprintf("Relationship: Construction Year vs Number of Claims\n");
        case 2
            fprintf("Relationship: Number of Claims vs Total Claim Cost\n");
        case 3
            fprintf("Relationship: Construction Year vs Total Claim Cost\n");
    end

    % display squared errors, best polynomial order and coefficients
    fprintf("========================================\n");
    fprintf("Squared Errors for Polynomial Orders 2, 3, 4: %.4f, %.4f, %.4f\n", errors(i, :));
    fprintf("Best Polynomial Order: %d\n", bestOrder(i));
    fprintf("Equation Coefficients: %.4f, %.4f, %.4f, %.4f, %.4f\n", bestP(i, :));
    
    % display full mathematical equation for each relationship
    fprintf("Equation: y = ");
    for j = 1:bestOrder(i)
        fprintf("%.4f*x^%d + ", bestP(i, j), bestOrder(i) - (j - 1));
    end
    fprintf("%.4f\n", bestP(i, end)); % print the constant term

    % display meaning of coefficients for each relationship
    switch i
        case 1
            fprintf("Meaning: Relationship between construction year and number of claims.\n\n");
        case 2
            fprintf("Meaning: Relationship between number of claims and total claim cost.\n\n");
        case 3
            fprintf("Meaning: Relationship between construction year and total claim cost.\n\n");
    end
end

% Plot the data and best fit polynomial for each relationship

% loop through each relationship and plot the data and best fit polynomial
for i = 1:3
    % display relationship being analyzed
    switch i
        case 1
            xData = constructionYears;
            yData = numberOfClaims;
        case 2
            xData = numberOfClaims;
            yData = totalClaimCost;
        case 3
            xData = constructionYears;
            yData = totalClaimCost;
    end

    % plot the data and best fit polynomial
    figure(i);
    scatter(xData, yData, 'filled');
    hold on;
    xAxis = linspace(min(xData), max(xData), 200);
    switch i
        case 2
            plot(xAxis, polyval(bestP(i, :), xAxis), 'r-', 'LineWidth', 2);
        otherwise
            plot(xAxis, polyval(bestP(i, :), xAxis - yearOffset), 'r-', 'LineWidth', 2);
    end
    % labeling
    switch i
        case 1
            xlabel('Construction Year');
            ylabel('Number of Claims');
            title('Construction Year vs Number of Claims');
            legend('Original Data', sprintf('Best Fit Polynomial Order %d', bestOrder(1)), 'Location', 'best');
        case 2
            xlabel('Number of Claims');
            ylabel('Total Claim Cost');
            title('Number of Claims vs Total Claim Cost');
            legend('Original Data', sprintf('Best Fit Polynomial Order %d', bestOrder(2)), 'Location', 'best');
        case 3
            xlabel('Construction Year');
            ylabel('Total Claim Cost');
            title('Construction Year vs Total Claim Cost');
            legend('Original Data', sprintf('Best Fit Polynomial Order %d', bestOrder(3)), 'Location', 'best');
    end
    hold off;
end
