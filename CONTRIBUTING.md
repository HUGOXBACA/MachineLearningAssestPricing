# Contributing to MLAP (Machine Learning for Asset Pricing and Management)

Welcome to **MLAP**. This repository implements machine learning, statistical estimation, numerical optimization, and asset pricing / portfolio management methods **from scratch**, grounded in the mathematical rigor of Henry Shellhorn's *Machine Learning for Asset Pricing and Management* with minimal or zero external dependencies.

These guidelines set the engineering bar for contributions across Python 3.11 and C++20.

---

## 1. Core Philosophy: From-Scratch Rigor

* **First-principles implementation:** Build core mathematical algorithms, linear algebra routines, estimators, and pricing/portfolio solvers from first principles rather than delegating core math to third-party ML, numerical, or dataframe libraries.
* **Dependency discipline:**
  * Keep core production modules (`src/`) free of unapproved third-party dependencies.
  * When using the Python standard library or the C++20 standard library, prefer clear, explicit, well-tested code over clever or opaque tricks.
  * Any proposed external library or wrapper requires an explicit technical justification in the pull request (PR) explaining why a from-scratch implementation is unsuitable and how its mathematical behavior is verified.
* **Equation-to-code traceability:** Docstrings and comments on core modules, classes, and functions should document:
  * The mathematical formulation, variables, and dimensions/shapes.
  * Domain and conditioning assumptions (e.g., positive semi-definiteness, full column rank, non-negativity, stationarity).
  * Reference theorem, section, or equation from the text where applicable.

---

## 2. General Rules (All Languages)

* **Indentation & whitespace:**
  * Indent code blocks with **4 spaces** (no tabs).
  * Avoid **trailing whitespace** on lines and avoid **blank/invisible Unicode characters**.
  * Do **not** include **trailing parentheses** or stray punctuation on statements or expressions.
  * Use **blank lines sparingly**—do not leave consecutive empty lines or excessive vertical padding, while still honoring language style rules around top-level definitions where required.
* **Determinism & reproducibility:** Any stochastic routine (Monte Carlo simulation, random projections, bootstrap, cross-validation splits, stochastic optimization) must accept an explicit random seed or random number generator (RNG) state rather than relying on hidden global state.
* **AI usage disclosure:** If you use an AI tool to draft code, tests, documentation, or mathematical derivations, disclose it in your PR/commit notes:
  * State the **model name and version**.
  * Describe **what it assisted with** (e.g., scaffolding, test cases, docstrings, math derivation).
  * Confirm that **you audited the math and ran all required checks and tests locally**.

---

## 3. Numerical & Asset Pricing Standards

Subtle numerical errors distort factor exposures, pricing kernels, covariance matrices, and portfolio weights.

* **Floating-point precision:** Default to IEEE-754 double precision (`float64` in Python; `double` in C++20) for numerical estimation, pricing, and portfolio optimization. Do not use `float32` or `float` in core financial calculations unless explicitly benchmarked and justified for a specific kernel.
* **Numerical stability & conditioning:**
  * Guard against overflow, underflow, division by zero, and catastrophic cancellation (for example, compute in log-space or use shift/log-sum-exp stabilization where appropriate).
  * Explicitly document conditioning assumptions, regularization/shrinkage parameters, and convergence tolerances (`tol`, `max_iter`, `eps`).
  * Avoid naive matrix inversion when solving linear systems or quadratic forms; state and test the chosen numerical method and its stability properties.
* **Mathematical invariant & differential testing:**
  * Test mathematical properties and invariants (such as symmetry, positive semi-definiteness, pricing bounds/no-arbitrage consistency, weight/probability constraints, and monotonicity/idempotence) alongside fixture tests.
  * Include differential tests comparing C++20 and Python implementations (or small-scale reference/analytical cases) to ensure numerical agreement within documented tolerances.
* **Financial & data hygiene:** When working with historical or simulated asset/panel data, prevent look-ahead bias, align timestamps/point-in-time information strictly, and document how missing values or edge cases are handled.

---

## 4. Python 3.11 Standards

* **Target runtime:** **Python 3.11**.
* **Style guides:** Follow **PEP 8** and the **Google Python Style Guide**, using **type hints** across public and internal functions, methods, and attributes.
* **Line length:** Maximum **80 characters** per line.
* **Quality targets & static checks:**
  * **`mypy`:** Run type checking (ideally `mypy --strict`) and aim for **zero type errors** (strictly check all type annotations).
  * **`pylint`:** Aim for a score of at least **8.0 / 10** on target modules.
  * **`flake8`:** Pass style and lint checks within the 80-character line limit.
  * **Tests:** Aim for at least **80% test success / pass rate** on your test suite, with zero regressions in existing passing tests.

---

## 5. C and C++20 Standards

* **Target standard:** **C++20** (`-std=c++20`) for C++ code, and **PEP 7** / **NumPy C Style Guide** where C code or C-API boundaries are used.
* **Style guide:** Follow the **Google C++ Style Guide** for C++20 code.
* **Memory & modern C++20 practices:**
  * Use RAII, value semantics, smart pointers, and non-owning views (`std::span`, `std::string_view`) where appropriate; avoid raw owning `new`/`delete` and manual memory leaks.
  * Mark non-mutating parameters and member functions `const`, and use `noexcept` where contracts guarantee no throwing.
  * Define clear ownership and memory layout (e.g., contiguous buffers, row-major vs. column-major ordering) across Python/C++ boundaries.
* **Compilers, linters & static analyzers:**
  * Compile with strict warnings enabled (e.g., `-std=c++20 -Wall -Wextra -Wpedantic` and `-Werror` in CI).
  * Format with **`clang-format`**.
  * Analyze with **`clang-tidy`**, **`cppcheck`**, **`cpplint`**, and **`oclint`** (where available in your toolchain), resolving real bugs, undefined behavior, and style violations before requesting review.

---

## 6. Development & Commit Workflow

Follow the **NumPy Development Workflow** for branching, PR hygiene, and commit messages.

### Commit Message Format

```text
[module.submodule/file] STDACRO: string message.

---
## Branching & Navigation

Use **chapter branches** for work tied to a specific chapter or topic in Henry Shellhorn's *Machine Learning for Asset Pricing and Management*, and **module/feature branches** for shared code, C++20/Python bindings, build/CI changes, or cross-chapter fixes.

### Branch Naming Conventions

* **Chapter branches:** `ch<NN>-<short-kebab-topic>` (for example, `ch02-empirical-asset-pricing`, `ch07-state-space-models`).
* **Module / engineering branches:** `<type>/<module>-<short-kebab-topic>` using types such as `feat`, `fix`, `bld`, `ci`, `doc`, or `bench` (for example, `feat/cpp-matrix-decompositions`, `fix/mlap-numerical-stability`).

### Creating and Navigating Branches

Always start new branches from an up-to-date `main`:

```bash
git switch main
git pull --ff-only origin main
git switch -c ch02-empirical-asset-pricing

