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
```
---

## Branching: Chapter vs. Module Branches & Safe Navigation

Choose your branch type based on whether your work belongs to a specific book chapter or shared repository infrastructure:

* **Chapter branches (`ch<NN>-<slug>`):** Use for self-contained implementations, worked examples, and exercises tied to a specific chapter or topic (for example, `ch03-factor-models`).
* **Module branches (`<type>/<module>-<slug>`):** Use for shared math kernels, Python/C++20 bindings, build/CI changes, or cross-chapter fixes (for example, `feat/cpp-linalg-solvers` or `fix/python-rng-seed`).

### Navigating and Creating Branches Safely

Always start new work from an updated `main` branch:

```bash
# 1. Switch to main and pull latest remote commits
git switch main
git pull --ff-only origin main

# 2. Create and switch to a chapter or module branch
git switch -c ch03-factor-models
# or: git switch -c feat/cpp-linalg-solvers
```

To inspect branches, switch contexts, or keep a branch synced with `main`:

```bash
# List local and remote branches
git branch -a

# Switch to another branch (ensure working tree is clean or stashed first)
git switch <branch-name>

# Rebase current branch onto latest main
git rebase main
```

---

## Build Steps

### Prerequisites

* **Python 3.11** (`python3.11` and `venv`)
* **C++20 compiler** (GCC, Clang, or MSVC supporting `-std=c++20`) and **CMake** (3.20+)
* **Make** (optional convenience wrapper; direct `cmake`, `ctest`, and Python commands work standalone)

### Python 3.11 Setup

Create and activate an isolated Python 3.11 virtual environment, then install the project in editable mode along with development tools:

```bash
python3.11 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
pip install -e . --no-build-isolation
```

Install the Python test, typing, and linting packages configured in `pyproject.toml` (`pytest`, `mypy`, `pylint`, `flake8`) into `.venv` before running local checks.

### C++20 Build

Build via `Make` or run CMake directly with `compile_commands.json` enabled (for `clang-tidy` and `cppcheck`):

```bash
make build-cpp
```

Or directly with CMake:

```bash
cmake -S cpp -B build/cpp -DCMAKE_BUILD_TYPE=Release -DCMAKE_EXPORT_COMPILE_COMMANDS=ON
cmake --build build/cpp -j
```

---

## Testing & Quality Checks

You can run the full suite or individual checks using the `Makefile` targets (`make check`, `make test`, `make lint`) or invoke the underlying tools directly.

### Running Tests

Run both Python and C++20 test suites via `make test`:

```bash
make test
```

Or run the suites directly:

```bash
pytest python/tests
ctest --test-dir build/cpp --output-on-failure
```

### Static Analysis & Style Checks

Run all linters, formatters, type checkers, and static analyzers via `make lint`—or run `make check` to run `lint` followed by `test`:

```bash
make lint
make check
```

Or run the underlying commands directly:

* **Python 3.11:** Run `mypy`, `pylint` (target score >= 8.0/10), and `flake8` against `python/`, enforcing the 80-character line limit, type hints, and `CONTRIBUTING.md` style rules.
* **C++20:** Run `clang-format --dry-run --Werror`, `clang-tidy -p build/cpp`, `cppcheck --project=build/cpp/compile_commands.json`, and `cpplint` before opening a pull request.
MD
EOF
bash write_readme.sh && rm write_readme.sh
```

*(Note: Because `README.md` itself contains triple-backtick code fences, using `<<'MD'` as the inner delimiter avoids closing the outer block early.)*
