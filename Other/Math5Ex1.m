clear
%data point given
x = [-0.5; 0.2; 0.7; 1.3; 2.1];
y = [2.3; 3.5; 3.9; 4.5; 5.3];
N = length(x);

%design matrix X
X = [ones(N,1), x];

%least square estimation formular
w_LS = (X' * X) \ ( X' * y);
b_est = w_LS(1);          %estimates of line y = ax + b
a_est = w_LS(2);

disp("Estimated parameters") %[output:0259d2c2]
disp("a (slope)") %[output:670e3ff4]
disp(a_est); %[output:0f06c156]
disp("b (intercept)") %[output:735cc347]
disp(b_est); %[output:81b27baa]

%%
%[text] ## task 2

figure; %[output:23019ff9]
plot(x, y, 'ro', 'MarkerSize', 8, 'LineWidth', 2); %[output:23019ff9]
hold on; %[output:23019ff9]

% LS fitted line
x_fit = linspace(min(x)-1, max(x)+1, 100);
y_fit = a_est*x_fit + b_est;
plot(x_fit, y_fit, 'b-', 'LineWidth', 2); %[output:23019ff9]

grid on; %[output:23019ff9]
xlabel('x'); ylabel('y'); %[output:23019ff9]
legend('Data points','LS fit','Location','best'); %[output:23019ff9]
title("Linear least square estimation") %[output:23019ff9]

%using the basic fitting gui (in tools) in matlab to verify a&b estimates

%%
%[text] ## task 3
x0 = 0.8;
sigma2 = 1;

mu1 = [1, x0] * w_LS; % Predicted mean at x = 0.8

y_range = linspace(mu1 - 5, mu1 + 5, 500);

% Gaussian PDF
pdf_y = normpdf(y_range, mu1, sqrt(sigma2));

% Plot PDF
figure; %[output:1a12f70f]
plot(y_range, pdf_y, 'r-', 'LineWidth', 2); %[output:1a12f70f]
grid on; %[output:1a12f70f]
xlabel('y'); %[output:1a12f70f]
ylabel('p(y | x = 0.8)'); %[output:1a12f70f]
title('Conditional PDF p(y | x = 0.8) with sigma2 = 1'); %[output:1a12f70f]



%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright","rightPanelPercent":9.2}
%---
%[output:0259d2c2]
%   data: {"dataType":"text","outputData":{"text":"Estimated parameters\n","truncated":false}}
%---
%[output:670e3ff4]
%   data: {"dataType":"text","outputData":{"text":"a (slope)\n","truncated":false}}
%---
%[output:0f06c156]
%   data: {"dataType":"text","outputData":{"text":"    1.1122\n\n","truncated":false}}
%---
%[output:735cc347]
%   data: {"dataType":"text","outputData":{"text":"b (intercept)\n","truncated":false}}
%---
%[output:81b27baa]
%   data: {"dataType":"text","outputData":{"text":"    3.0547\n\n","truncated":false}}
%---
%[output:23019ff9]
%   data: {"dataType":"image","outputData":{"dataUri":"data:image\/png;base64,iVBORw0KGgoAAAANSUhEUgAAAC0AAAAtCAYAAAA6GuKaAAAAAXNSR0IArs4c6QAAAjtJREFUaEPtmT9rwkAYxt8LSghqEEeHgpNrOzm4Oqeb0M3dukm7iJNDLW7WXRdbxCmfwMXBj+BYuzkqIv7BlDcQMTlNjJLjDnLjXaK\/PHnued8kJJVKGSDYIIVCQTzo6XQqHrSQSn8oiqn0jyzDTJKEcDcxAI72QOjXWAzG0SjX8DZoixTBv2WZW\/Cz0EjLMzhBTz8cDvCy2VDKaokEE6tkMhlotVqQTqcphn6\/D+122zZPrOKS3+1AXy5ti+NIBDRVDdwmFvRoNLIBFotFKJfLMBwObfNHaCQ7B\/6UTAaeKpegkalSqYCmaVCr1WAymZgC2qBxQl8sIL\/fH9Vl4W036FwuB\/V6HXq9HgwGA+h2uzQ0evtrtTpCY4ogeJDDDfrcGqW0kNBv6zW8r9fcKO20R7PZ9PZ0U1HgU1GCdAdcuxHn87kZjZ7pwSKrr4086ziuctpZXLbbLXQ6HTM1rIHZTcqxmIGb7zTm8ACem6eLvQcLL9+6UShoVBizOejNdyuwWRGd\/fSzqgZetu8BNqH7smxgY4QK8978WxdLVcR7VWBxfgh9q8puFfH0N7HDy2azdBm\/9Y\/vOe8aaATGUSqVgCSTj0xf1kjSjLo+L2hsmhqNBui6bj7BEACDKXQkMgZV1WzgXtDWOp5UrVbFgEZYS+14PC4O9OmtIZL0y9QekvTn2x7OTcBFTnt52vlELgQ0tRF5+BJw7RsmroqL38LEhT1CaL8KsDo+\/LoVKu2iQJgezOzBQ0X0e7H\/EERt4MI0VyYAAAAASUVORK5CYII=","height":30,"width":30}}
%---
%[output:1a12f70f]
%   data: {"dataType":"image","outputData":{"dataUri":"data:image\/png;base64,iVBORw0KGgoAAAANSUhEUgAAAC0AAAAtCAYAAAA6GuKaAAAAAXNSR0IArs4c6QAAAmlJREFUaEPtWK+LAkEUfltMpr1mEwSzQWx2i0kMJotJbIJFEMEi2MRkMRmMC2bBZvAPWBBstrNosuzxFt4x7u3szq\/zWG+n6b5588033\/sxY9m27UHChvW2oFerFRSLRViv1zCfz\/\/8XISYTkEbOCfreDx62WwW9vs9DAaDUJciTJPN4\/GAxWIBm80Gms0mdLtdyGQy4LoutNvtH\/4rlQpMJhNADLzB+kQby3VdL\/hncLII6CDA8XgMs9kMcrkc3O93GA6HcDgczIG+XC7Q7\/fhfD4rM40Tp9MpVKtV3wcyi8GLIyqAlZmOkgYuKsI02uXz+W92afc8WehI29c07+jIsShotGdlEiULLdCO43hhAcI6lQHNSiROGvhdSR6j0ciLKxiioMMAxLGtBLpWq3lhUa3CNG0OgTqOA41GIzLdKTMt0nuIMN3r9aDVavl7pcBmpWKyBTBSxtkjZtMnm03iZCITmEqgWVZFgk0GkIitNGh0ilqlUo0bYH+LLKprIwV6u91CqVSC2+321Eeg5nHEpU5dsDRfCvRut4NyuexnBjZNItv1ep3bX5gCKwWajLHadTodWC6XfhdH49USEWL6X4H+vF7hw7ZNqwPen2kqIokKRKpwiUh5rCipGlIv8erMgVikNM2mOGqOgmU8eHuJu8qpRKkSaN5CQfnw5KQClJ1jFHSYVHgFSQe4UdDYPxcKhaebPbF9Op247yqyGzAKOqxx+g2JpKBTpiOEblQeiQzERKY8yhR4svigiQNfToO9imyKC9oblQc6T1wZ12VQdL5xpkUX1rFLQeuwJzM3ZVqGLR3bRDL9BcPTYZ3zqv6mAAAAAElFTkSuQmCC","height":30,"width":30}}
%---
