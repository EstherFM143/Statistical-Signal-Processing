clear; clc; close all;

%% parameters
N  = 5;
A0 = 1;              
f0 = 1/4;               
phi0 = pi/3;            
sigma2 = 0.001;
MC = 100000;

n = 0:N-1;

% store MC estimates
A_hat   = zeros(MC,1);
f_hat   = zeros(MC,1);
phi_hat = zeros(MC,1);

%% MLE Function - given (used AI on eqn, to implement given function in MATLAB code)
J = @(theta,x) sum( (x - theta(1)*cos(2*pi*theta(2)*n + theta(3))).^2 );

% options for fminsearch --- stops optimizer. when parameters stops
% changing at scale of 1e-8, and cost fucntion is smaller than 1e-8
opt = optimset('TolX',1e-8,'TolFun',1e-8,'Display','off');

%% Monte Carlo simulation
for k = 1:MC
    
    w = sqrt(sigma2)*randn(1,N);   %generates noise
    x = A0*cos(2*pi*f0*n + phi0) + w;
    
    % Initial guess
    theta0 = [0.9, 0.24, 0];   % [A, f0, phi]
    
    % Solve MLE by minimizing J
    theta_hat = fminsearch(@(th) J(th,x), theta0, opt);
    
    A_hat(k)   = theta_hat(1);  %store results
    f_hat(k)   = theta_hat(2);
    phi_hat(k) = theta_hat(3);
end

%% empirical variances
varA_emp   = var(A_hat);
varf_emp   = var(f_hat);
varphi_emp = var(phi_hat);

disp('Empirical Var(A)')
disp(varA_emp)
disp('Empirical Var(f0)')
disp(varf_emp)
disp('Empirical Var(phi)') 
disp(varphi_emp)

%% CRLB
% Fisher-information from Kay (Example 3.14)
S1 = sum(cos(2*pi*f0*n + phi0).^2);
S2 = sum(n.^2 .* A0^2 .* sin(2*pi*f0*n + phi0).^2);
S3 = sum(A0^2 .* sin(2*pi*f0*n + phi0).^2);

CRLB_A   = sigma2 / S1;
CRLB_f0  = sigma2 / (4*pi^2 * S2);
CRLB_phi = sigma2 / S3;

disp('CRLB(A)')
disp(CRLB_A)
disp('CRLB(f0)')
disp(CRLB_f0)
disp('CRLB(phi)')
disp(CRLB_phi)

%% plot histograms vs CRLB gaussian
figure;
subplot(3,1,1); hold on;
histogram(A_hat,'Normalization','pdf');
xA = linspace(min(A_hat),max(A_hat),200);
plot(xA, normpdf(xA,A0,sqrt(CRLB_A)), 'r','LineWidth',2);
title('A estimate PDF'); legend('Simulated','CRLB Gaussian');

subplot(3,1,2); hold on;
histogram(f_hat,'Normalization','pdf');
xf = linspace(min(f_hat),max(f_hat),200);
plot(xf, normpdf(xf,f0,sqrt(CRLB_f0)), 'r','LineWidth',2);
title('f_0 estimate PDF'); legend('Simulated','CRLB Gaussian');

subplot(3,1,3); hold on;
histogram(phi_hat,'Normalization','pdf');
xp = linspace(min(phi_hat),max(phi_hat),200);
plot(xp, normpdf(xp,phi0,sqrt(CRLB_phi)), 'r','LineWidth',2);
title('\phi estimate PDF'); legend('Simulated','CRLB Gaussian');