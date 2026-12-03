import numpy as np
import matplotlib.pyplot as plt
from scipy.stats import norm

#data point given
x = np.array([-0.5, 0.2, 0.7, 1.3, 2.1])
y = np.array([2.3, 3.5, 3.9, 4.5, 5.3])
N = len(x)

#design matrix
X = np.column_stack((np.ones(N), x))

#least square estimation formular
w_LS = np.linalg.inv(X.T @ X) @ X.T @ y

b_est = w_LS[0]       #estimates of line y = ax + b
a_est = w_LS[1]

print(f"Estimated parameters: a (slope) = {a_est:.4f}, b (intercept) = {b_est:.4f}")

# task 2 - using basic fitting
plt.figure(figsize=(10, 5))
plt.scatter(x, y, color='red', label='Data Points')
x_plot = np.linspace(min(x)-1, max(x)+1, 100)
y_plot = a_est * x_plot + b_est
plt.plot(x_plot, y_plot, 'b-', label='LS Fit')
plt.xlabel('x')
plt.ylabel('y')
plt.title('Linear Least Squares Fit')
plt.legend()
plt.grid(True)
plt.show()

# task 3
x0 = 0.8
sigma2 = 1
mu1 = np.array([1, x0]) @ w_LS # Predicted mean at x = 0.8

y_range = np.linspace(mu1 - 5, mu1 + 5, 500)
pdf1 = norm.pdf(y_range, mu1, np.sqrt(sigma2))

plt.figure(figsize=(10, 5))
plt.plot(y_range, pdf1, 'k-', label=f'x=0.8, σ²=1')

# task 4 - comparison
x02 = 0.1
mu2 = np.array([1, x02]) @ w_LS
pdf2 = norm.pdf(y_range, mu2, np.sqrt(sigma2))

# Effect of sigma^2 = 2
sigma2_2 = 2
pdf3 = norm.pdf(y_range, mu1, np.sqrt(sigma2_2))

plt.plot(y_range, pdf2, 'r--', label=f'x=0.1, σ²=1')
plt.plot(y_range, pdf3, 'b:', label=f'x=0.8, σ²=2')
plt.xlabel('y')
plt.ylabel('p(y | x)')
plt.title('Conditional PDF Analysis')
plt.legend()
plt.grid(True)
plt.show()
