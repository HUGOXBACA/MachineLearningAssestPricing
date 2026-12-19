# Machine Learning for Asset Pricing and Management (MLAP)

## What's This?

A repository dedicated to **Machine Learning for Asset Pricing and Management**, implementing quantitative models, statistical estimators, and numerical solvers **mostly from scratch** with minimal external dependencies. Grounded in the mathematical rigor of Henry Shellhorn's *Machine Learning for Asset Pricing and Management*, the codebase pairs **Python 3.11** and **C++20** to emphasize first-principles derivations, numerical stability, and verifiable invariants.

## Contributing

Read [CONTRIBUTING.md](CONTRIBUTING.md) before opening an issue or pull request for standards on from-scratch math, Python 3.11 and C++20 style/tooling, commit conventions, and AI disclosure.

---

## Project Layout

```text
MLAP/
├── .github/
│   └── workflows/           # CI pipelines for Python 3.11 and C++20 checks
├── cpp/
│   ├── include/mlap/        # C++20 public headers and numerical kernels
│   ├── src/                 # C++20 implementation files
│   ├── tests/               # C++20 unit, invariant, and differential tests
│   └── CMakeLists.txt       # CMake build configuration (-std=c++20)
├── python/
│   ├── mlap/                # Python 3.11 packages, models, and bindings
│   └── tests/               # Python unit, invariant, and differential tests
├── scripts/                 # Dev utilities, benchmark runners, and lint wrappers
├── .gitignore
├── CONTRIBUTING.md
├── Makefile                 # Unified entry points for build, test, and lint targets
├── pyproject.toml           # Python 3.11 tooling config (mypy, pylint, flake8, pytest)
└── README.md

