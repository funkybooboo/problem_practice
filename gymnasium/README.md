# Gymnasium

Reinforcement-learning problem practice with the
[Gymnasium](https://gymnasium.farama.org/) library -- one directory per
environment (currently `CartPole-v1/`; see
[CartPole-v1/problem.md](CartPole-v1/problem.md) for the task).

No test suites here by design: these are open-ended control problems,
not fixed input/output puzzles.

This is the only directory in the repo with third-party dependencies
(gymnasium, pygame, notebook, matplotlib), so it keeps its own project:

```
python3 -m venv .venv
.venv/bin/pip install -e .
```
