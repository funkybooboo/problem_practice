# CartPole-v1

The classic CartPole balancing environment from
[Gymnasium](https://gymnasium.farama.org/environments/classic_control/cart_pole/):
a pole is attached to a cart that moves along a frictionless track; the
goal is to keep the pole balanced by applying left/right forces to the
cart.

- Observation space (4 floats): cart position, cart velocity, pole
  angle, pole angular velocity
- Action space (2): push left, push right
- Reward: +1 per timestep the pole stays within balance tolerances

The task here: write a control policy in `solution.py` that balances the
pole for as long as possible (the env's 500-step limit is the target).
Unlike the other platforms, this one is an open-ended control problem
rather than a fixed input/output puzzle -- no test suite by design.

Run it:

```
cd gymnasium && .venv/bin/python CartPole-v1/solution.py
```
