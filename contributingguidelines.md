# Contribution guidelines for the repo MLAP
## General 
Indent your code blocks with 4 spaces.
No trailing parenthesis.
use blank lines sparingly. Avoid white space.
Avoid blank characters.
if using ai, note the model.
## Python
Use python3.11, c++ 20. 
Use PEP8 style(url:https://peps.python.org/pep-0008/), google python style (url:https://google.github.io/styleguide/pyguide.html), mypy, pylint, flake8, use type hinting. 
When using python, the maximum line length is 80 characters.
Aim for an 8.0/10 for mypy. 
Aim for a 80% test success.
## C/C++
Use pep7 for c code(url:https://peps.python.org/pep-0007/), c++ use google style (url:https://google.github.io/styleguide/cppguide.html).
clang-format - Formats C/C++ code according to a coding style (Google, LLVM, Mozilla, Webkit, and Chromium available)
clang-tidy - A clang-based C/C++ linter tool to provide an extensible framework for diagnosing and fixing typical programming errors
cppcheck - Cppcheck is a static analysis tool for C/C++ code. It provides unique code analysis to detect bugs and focuses on detecting undefined behaviour and dangerous coding constructs. The goal is to detect only real errors in the code (i.e. have very few false positives).
cpplint - Source code checker for C/C++ files following Google's internal C++ style guide.
oclint - Static analysis for C, C++ and Objective-C. Written in C++.
#Development Workflow
Use the NumPy Development workflow, particluarly for commits (url:https://numpy.org/doc/stable/dev/development_workflow.html#). 
example git commit -m "[module.submodule/file] STDACRO: string message."
Standard Acronyms
API: an (incompatible) API change
BENCH: changes to the benchmark suite
BLD: change related to building numpy
BUG: bug fix
CI: continuous integration
DEP: deprecate something, or remove a deprecated object
DEV: development tool or utility
DOC: documentation
ENH: enhancement
MAINT: maintenance commit (refactoring, typos, etc.)
MNT: alias for MAINT
NEP: NumPy enhancement proposals
REL: related to releasing numpy
REV: revert an earlier commit
STY: style fix (whitespace, PEP8)
TST: addition or modification of tests
TYP: static typing
WIP: work in progress, do not merge
If needed, use NumPy c style guide (url:https://numpy.org/neps/nep-0045-c_style_guide.html).
