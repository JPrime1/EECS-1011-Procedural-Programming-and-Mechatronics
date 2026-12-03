function [bestOrder, bestP, errors] = bestFit(x, y)
%   BESTFIT Find the best polynomial fit of orders 2 through 4.
%   [bestOrder, bestP, errors] = bestFit(x, y) returns the lowest
%   squared-error polynomial order and its coefficients padded to five
%   coefficients for use in the caller.

polynomialOrders = 2:4;
errors = zeros(size(polynomialOrders));

for i = 1:numel(polynomialOrders)
    order = polynomialOrders(i);
    p = polyfit(x, y, order);
    yFit = polyval(p, x);
    errors(i) = sum((y - yFit).^2); % Sum of squared errors
end

[~, bestIndex] = min(errors);
bestOrder = polynomialOrders(bestIndex);
bestP = polyfit(x, y, bestOrder);

% Pad with leading zeros so coefficients fit bestP(:, :) in tempLab.m.
bestP = [zeros(1, 5 - numel(bestP)), bestP];
end
