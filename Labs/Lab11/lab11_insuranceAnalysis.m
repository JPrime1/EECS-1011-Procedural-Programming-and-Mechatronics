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

    % display meaning of coefficients for each relationship
    switch i
        case 1
            fprintf("Meaning: The coefficients represent the relationship between construction year and number of claims.\n\n");
        case 2
            fprintf("Meaning: The coefficients represent the relationship between number of claims and total claim cost.\n\n");
        case 3
            fprintf("Meaning: The coefficients represent the relationship between construction year and total claim cost.\n\n");
    end
end

% Plot the data and best fit polynomial for each relationship
% Original Data as scatter plot then selected polynomial as continuous line for 200 points
% original data
xAxis = linspace(min(constructionYears), max(constructionYears), 200);
scatter(constructionYears, numberOfClaims, 'filled');
% best fit polynomial
hold on;
plot(xAxis, polyval(bestP(1, :), xAxis - yearOffset), 'r-', 'LineWidth', 2);
% labeling
xlabel('Construction Year');
ylabel('Number of Claims');
title('Construction Year vs Number of Claims');
grid on;
legend('Original Data', sprintf('Best Fit Polynomial Order %d', bestOrder(1)), 'Location', 'best');









% functions for polynomial fitting
function [bestOrder, bestP, errors] = bestFit(x, y)
    % using polyfit and polyval, we evaluate orders 2,3,4 
    polynomialOrders = 2:4;
    errors = zeros(size(polynomialOrders));
    bestP = zeros(3,5); % initialize best polynomial coefficients vector
    for i = 1:numel(polynomialOrders)
        order = polynomialOrders(i);
        p = polyfit(x, y, order);
        yFit = polyval(p, x);
        errors(i) = sum((y - yFit).^2); % sum squared Error
    end
    [~, bestIndex] = min(errors);

    bestOrder = polynomialOrders(bestIndex);
    bestP = polyfit(x, y, bestOrder);
end