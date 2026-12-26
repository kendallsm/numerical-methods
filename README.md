# Numerical Methods

**MATLAB** implementations of numerical methods applied to physics: integration, ordinary and partial differential equations, finite elements, and the dynamics of a two-spin quantum system. Most methods are written from scratch.

## Highlight: two coupled spins

[`proyecto/`](proyecto) solves the time-dependent Schrödinger equation with a 4th-order Runge-Kutta integrator written for the quantum state. The Hamiltonian couples two spins with periodic conditions in a transverse field:

$$H = J \sum_{i} \sigma^z_i \sigma^z_{i+1} + g \sum_{i} \sigma^x_i$$

Starting from the state "up, down", `schrodinger_2espines.m` plots the expectation value of each spin over time.

## Contents

| Folder | Topic | Examples |
|---|---|---|
| [`integracion_numerica/`](integracion_numerica) | Numerical integration | Adaptive 2D Simpson with variable limits, 3D Monte Carlo, moments of inertia |
| [`edos_runge_kutta/`](edos_runge_kutta) | Ordinary differential equations (RK4) | Van der Pol oscillator, damped oscillator, electron in a magnetic field |
| [`edps_diferencias_finitas/`](edps_diferencias_finitas) | Partial differential equations (finite differences) | 2D Laplace and Poisson equations, 1D heat equation |
| [`electrostatica_elementos_finitos/`](electrostatica_elementos_finitos) | Finite elements with the PDE Toolbox | Dielectric sphere in 2D and 3D, coaxial capacitor, ion gun, Cu–Fe–Cu bar |
| [`caso_estudio_comsol/`](caso_estudio_comsol) | COMSOL case study | Magnetic field and sphere models, CAD geometry, results in PDF |
| [`proyecto/`](proyecto) | Quantum dynamics | Two-spin system |

## Usage

Open a script in MATLAB from its own folder and press **Run**. Some scripts call functions or load geometry files (`RK4.m`, `*.stl`) from the same folder.

| Requirement | Needed for |
|---|---|
| MATLAB | All `.m` scripts |
| PDE Toolbox | `electrostatica_elementos_finitos/` |
| COMSOL Multiphysics | `.mph` files (one is about 12 MB) |

Code comments are in Spanish.
