import numpy as np
from scipy.optimize import minimize
import matplotlib.pyplot as plt
from scipy.stats import norm

# parameters
N = 5
A0 = 1.0
f0 = 1/4
phi0 = np.pi/3
sigma2 = 0.001
MC = 10000

n = np.arange(N)

# store MC estimates
A_hat = np.zeros(MC)
f_hat = np.zeros(MC)
phi_hat = np.zeros(MC)

# MLE cost function...given as equation J
def cost(theta, x):
    A, f, phi = theta
    model = A * np.cos(2*np.pi*f*n + phi)
    return np.sum((x - model)**2)

# Monte Carlo simulation
for k in range(MC):
    # generates noise
    w = np.sqrt(sigma2) * np.random.randn(N)
    x = A0 * np.cos(2*np.pi*f0*n + phi0) + w

    # Initial guess
    theta0 = np.array([0.9, 0.24, 0.0])   #[A, f0, phi]

    # Minimize cost.. by minimize J
    res = minimize(cost, theta0, args=(x,), method='Nelder-Mead',
                   options={'maxiter': 200, 'xatol':1e-8, 'fatol':1e-8})
    A_hat[k], f_hat[k], phi_hat[k] = res.x

# empirical variances
varA_emp = np.var(A_hat)
varf_emp = np.var(f_hat)
varphi_emp = np.var(phi_hat)

print("Empirical Var(A)   =", varA_emp)
print("Empirical Var(f0)  =", varf_emp)
print("Empirical Var(phi) =", varphi_emp)

# CRLB (from Kay Example 3.14)
S1  = np.sum(np.cos(2*np.pi*f0*n + phi0)**2)
S2  = np.sum((n**2) * A0**2 * np.sin(2*np.pi*f0*n + phi0)**2)
S3  = np.sum(A0**2 * np.sin(2*np.pi*f0*n + phi0)**2)

CRLB_A   = sigma2 / S1
CRLB_f0  = sigma2 / (4*np.pi**2 * S2)
CRLB_phi = sigma2 / S3

print("CRLB(A)   =", CRLB_A)
print("CRLB(f0)  =", CRLB_f0)
print("CRLB(phi) =", CRLB_phi)

# plot histograms vs CRLB gaussian
fig, axs = plt.subplots(3, 1, figsize=(8, 10))

# A
axs[0].hist(A_hat, bins=60, density=True, alpha=0.6, color='skyblue')
xA = np.linspace(A_hat.min(), A_hat.max(), 300)
axs[0].plot(xA, norm.pdf(xA, A0, np.sqrt(CRLB_A)), 'r', lw=2)
axs[0].set_title("Amplitude A - PDF Comparison")
axs[0].legend(["CRLB Gaussian", "Simulation"])

# f0
axs[1].hist(f_hat, bins=60, density=True, alpha=0.6, color='lightgreen')
xf = np.linspace(f_hat.min(), f_hat.max(), 300)
axs[1].plot(xf, norm.pdf(xf, f0, np.sqrt(CRLB_f0)), 'r', lw=2)
axs[1].set_title("Frequency f0 - PDF Comparison")
axs[1].legend(["CRLB Gaussian", "Simulation"])

# phi
axs[2].hist(phi_hat, bins=60, density=True, alpha=0.6, color='lightcoral')
xp = np.linspace(phi_hat.min(), phi_hat.max(), 300)
axs[2].plot(xp, norm.pdf(xp, phi0, np.sqrt(CRLB_phi)), 'r', lw=2)
axs[2].set_title("Phase φ - PDF Comparison")
axs[2].legend(["CRLB Gaussian", "Simulation"])

plt.tight_layout()
plt.show()