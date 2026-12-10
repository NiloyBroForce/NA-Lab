# NA-Lab

Numerical Analysis lab programs written in GNU Octave, with a few C++ equivalents for the root-finding methods.

> **Programs were tested with Octave 11.3.**

## Contents

| Topic | Folder |
|---|---|
| [Root Finding](#root-finding-methods) | [`Root-Finding-Methods/`](Root-Finding-Methods) |
| [Linear Equations (SLE)](#systems-of-linear-equations) | [`SLE/`](SLE) |
| [Differences & Interpolation](#differentiation--difference-tables) | [`Differentiation/`](Differentiation) |
| [Lagrange Interpolation](#lagrange-interpolation) | [`Lagrange_Interpolation/`](Lagrange_Interpolation) |
| [Numerical Integration](#numerical-integration) | [`Numerical_Integration/`](Numerical_Integration) |
| [Ordinary Differential Equations](#ordinary-differential-equations) | [`ODE/`](ODE) |
| [Miscellaneous](#miscellaneous) | [`factorial.m`](factorial.m) |

## Root Finding Methods

| Program | Description |
|---|---|
| [`bisection.m`](Root-Finding-Methods/bisection.m) | Bisection method with hardcoded values |
| [`input_bisection.m`](Root-Finding-Methods/input_bisection.m) | Interactive bisection that prompts for its inputs |
| [`false_pos.m`](Root-Finding-Methods/false_pos.m) | False position (regula falsi) method |
| [`secant.m`](Root-Finding-Methods/secant.m) | Secant method |
| [`newton_rhapson.m`](Root-Finding-Methods/newton_rhapson.m) | Newton–Raphson method with a hard-coded function and derivative |
| [`newton_rhapson_polynomial.m`](Root-Finding-Methods/newton_rhapson_polynomial.m) | Newton–Raphson for a polynomial (uses the `symbolic` package) |
| [`Convergence.m`](Root-Finding-Methods/Convergence.m) | Plots the convergence of bisection, false position and Newton–Raphson for `x^3 - 2x - 5` |
| [`bisection.cpp`](Root-Finding-Methods/bisection.cpp), [`false_pos.cpp`](Root-Finding-Methods/false_pos.cpp), [`newton_rhapson.cpp`](Root-Finding-Methods/newton_rhapson.cpp) | C++ versions of the same methods |

## Systems of Linear Equations

| Program | Description |
|---|---|
| [`gauss-elimination_REF.m`](SLE/gauss-elimination_REF.m) | Gaussian elimination (row echelon form) with back substitution |
| [`gauss-jordan-RREF.m`](SLE/gauss-jordan-RREF.m) | Gauss–Jordan elimination (reduced row echelon form) |
| [`gauss_jacobi.m`](SLE/gauss_jacobi.m) | Gauss–Jacobi iterative method |
| [`gauss-seidel.m`](SLE/gauss-seidel.m) | Gauss–Seidel iterative method |
| [`jacobi_vs_seidel.m`](SLE/jacobi_vs_seidel.m) | Compares the error of Jacobi and Seidel on a sample 3×3 system (plot) |

## Differentiation & Difference Tables

| Program | Description |
|---|---|
| [`difference_table.m`](Differentiation/difference_table.m) | Forward, backward and divided difference tables |
| [`forward_interpolation.m`](Differentiation/forward_interpolation.m) | Newton's forward interpolation for equally spaced points |
| [`forward_difference_differentiation.m`](Differentiation/forward_difference_differentiation.m) | Numerical differentiation using forward differences |
| [`divided_difference_differentiation.m`](Differentiation/divided_difference_differentiation.m) | Newton divided-difference polynomial and its 1st–3rd derivatives (uses the `symbolic` package) |

## Lagrange Interpolation

| Program | Description |
|---|---|
| [`Direct_Lagrange_interpolation.m`](Lagrange_Interpolation/Direct_Lagrange_interpolation.m) | Evaluates the Lagrange interpolant directly at a point |
| [`Lagrange_Polynomial.m`](Lagrange_Interpolation/Lagrange_Polynomial.m) | Builds the polynomial coefficients and evaluates it |

## Numerical Integration


| Program | Description |
|---|---|
| [`Trapezoidal.m`](Numerical_Integration/Trapezoidal.m) | Trapezoidal rule |
| [`Simpson13.m`](Numerical_Integration/Simpson13.m) | Simpson's 1/3 rule |
| [`Simpson38.m`](Numerical_Integration/Simpson38.m) | Simpson's 3/8 rule |

## Ordinary Differential Equations

| Program | Description |
|---|---|
| [`rk1.m`](ODE/rk1.m) | Euler method (RK1) |
| [`rk2.m`](ODE/rk2.m) | Second-order Runge–Kutta (RK2) |
| [`rk3.m`](ODE/rk3.m) | Third-order Runge–Kutta (RK3) |
| [`rk4.m`](ODE/rk4.m) | Fourth-order Runge–Kutta (RK4) for `y' = x + y^2` |
| [`rk_plot.m`](ODE/rk_plot.m) | Plots RK1, RK2 and RK4 against the exact solution of `y' = x + y` |

## Miscellaneous

| Program | Description |
|---|---|
| [`factorial.m`](factorial.m) | Recursive factorial |

## Running the Programs

Octave programs: from the repository root, run a script directly:

```bash
octave Root-Finding-Methods/bisection.m
```

C++ programs:

```bash
g++ Root-Finding-Methods/bisection.cpp -o bisection && ./bisection
```

### Requirements

- GNU Octave 11.3
- Octave `symbolic` package (needs Python with SymPy) for `newton_rhapson_polynomial.m` and `divided_difference_differentiation.m`:

  ```octave
  pkg install -forge symbolic
  ```
- A C++ compiler (e.g. `g++`) for the `.cpp` files
