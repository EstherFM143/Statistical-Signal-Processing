%% Parameters
MC = 10000;      % Monte Carlo loops
N = 20;          % number of samples
sigma2 = 1.5;    % noise variance
theta = 10;      


n = 0:N-1;
denom = sum(n.^2);            % denominator of estimator

theta_hat = zeros(MC,1);    % store MC estimates

%% Monte Carlo simulation
for k = 1:MC
    w = sqrt(sigma2)*randn(1,N);  % white Gaussian noise
    x = theta*n + w;              % 1 x N
    theta_hat(k) = sum(x .* n) / denom;
end

%% task 1
% estimator efficiency by MC

emp_mean = mean(theta_hat);
emp_var  = var(theta_hat);          %theta_hat from MC simulations
CRLB_theor = sigma2 / denom;        % Cramer-Rao lower bound theoretical

eff_ratio = emp_var / CRLB_theor;   %check efficiency
disp("Sample mean of estimator")
disp(emp_mean)
disp("Empirical variance")
disp(emp_var)
disp("Theoretical CRLB")
disp(CRLB_theor)
disp("Efficiency ratio (close to 1)")
disp(eff_ratio)

%% task 2
% simulated vs theoretical PDF
figure

% theoretical PDF = Gaussian with mean theta, var = CRLB
x_theor = linspace(min(theta_hat),max(theta_hat),1000);
pdf_theor = normpdf(x_theor, theta, sqrt(CRLB_theor));  %normal pdf

% estimated PDF using kernel desnity estimation
[pdf_emp, x_emp] = ksdensity(theta_hat);

plot(x_emp, pdf_emp, 'b-', 'LineWidth', 2, 'DisplayName', 'Empirical PDF');
hold on;
plot(x_theor, pdf_theor, 'r--', 'LineWidth', 2, 'DisplayName', 'Theoretical PDF');
xline(theta, 'w-', 'LineWidth', 2, 'DisplayName', 'True \theta');
xlabel('Estimator Value {theta_hat}');
ylabel('Probability Density Function');
title('Theoretical vs Empirical PDF of the Estimator');
legend('Location', 'best');
grid on;

