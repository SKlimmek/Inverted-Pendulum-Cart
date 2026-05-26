# Inverted Pendulum on a Cart – MATLAB Simulation

Small MATLAB project for simulating an inverted pendulum on a cart. The repository contains:

- a nonlinear cart-pendulum model
- an uncontrolled simulation
- a pole-placement controller
- an LQR controller
- a simple MATLAB animation of the cart and pendulum

## Demo video



![Inverted pendulum LQR demo](media/demo_lqr.gif)


## Project structure

```text
.
├── src/
│   ├── cartpend_nonlinear.m          # nonlinear state-space dynamics
│   ├── drawcartpend.m                # animation drawing function
│   ├── simulate_pendulum.m           # uncontrolled pendulum simulation
│   ├── sim_controlled_pendulum.m     # pole-placement controller
│   ├── sim_controlled_pend_lqr.m     # LQR controller
│   ├── Matr.m                        # helper for finite matrix sums
│   └── mpc_example.m                 # small MPC-style example
├── media/
│   └── .gitkeep
├── docs/
│   └── notes.md
├── .gitignore
└── README.md
```

## Requirements

- MATLAB
- Control System Toolbox for `lqr` and `place`
- No Simulink required

## How to run

Open MATLAB in the repository root and add the source folder to the path:

```matlab
addpath("src")
```

Run the uncontrolled simulation:

```matlab
simulate_pendulum
```

Run the pole-placement controlled simulation:

```matlab
sim_controlled_pendulum
```

Run the LQR controlled simulation:

```matlab
sim_controlled_pend_lqr
```

## Model

The state vector is

```matlab
x = [cart_position; cart_velocity; pendulum_angle; pendulum_angular_velocity]
```

The nonlinear dynamics are implemented in `cartpend_nonlinear.m`. The controlled examples linearize around the upright equilibrium and apply a feedback law of the form:

```matlab
F = -K * (x - x_ref)
```

where `x_ref = [0; 0; pi; 0]`.

## Notes

This is a compact educational project. The focus is on visualizing stabilization of the inverted pendulum and comparing a pole-placement controller with an LQR controller.

## Possible improvements

- Add plots for states and input force
- Add a parameter section for easier tuning
- Clean up sign conventions for gravity and pendulum angle
- Add a short explanation of the linearized model
