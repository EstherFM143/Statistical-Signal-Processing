clear

%parameters
N =16;
M = 1;
a1 = 1;
b1 = 0.7;
sigma2 = 0.001;
MC = 100000;

%feature matrix, X
n = (0:N-1)';  %time index
X = [cos(2*pi*n/N), sin(2*pi*n/N)];

%true parameter vector
w_true =[a1; b1];

%%
%[text] ## task 2
%noiseless and noise signals
y_clean = X * w_true;

noise = sqrt(sigma2) * randn(N, 1);
y_noisy = y_clean + noise;

w_LS_hat = (X' * X) \ ( X' * y_noisy); %given LS formular

disp("LS estimate")
disp(w_LS_hat);

%%
%[text] ## task 3
%theoretical covariance
%given cw_hat formular
cov_theory =  sigma2 * inv(X' * X);

%actual covariance by Monte Carlo simulations
w_hat = zeros(2, MC);
for i = 1:MC
    noise = sqrt(sigma2) * randn(N, 1);
    y_mc = y_clean + noise;
    w_hat(:, i) = ((X' * X) \ (X' * y_mc))';
end

% Empirical Covariance
Cov_empirical = cov(w_hat.');

disp("Theoretical covariance")
disp(cov_theory);

disp("Actual covariance using Monte Carlo")
disp(Cov_empirical);


%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright","rightPanelPercent":9.2}
%---
