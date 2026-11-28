## 2026-11-28 - Kickoff
- Objective: choose toolchain, repository visibility and data sources.
- What happened: Nasdaq index now lists Nov–Dec 2025 files besides 2019–2021; Reg NMS tick/fee changes (Nov 2025) split the data into two regimes.
- Decision: WSL2 + CLion, public repo from first commit, C++20, Catch2 v3; synthetic data for tests only.
- Would do differently: n/a



## Environment
```text
$ g++ --version
g++ (Ubuntu 13.3.0-6ubuntu2~24.04.1) 13.3.0
$ clang++ --version
Ubuntu clang version 18.1.3 (1ubuntu1)
$ cmake --version
cmake version 3.28.3
$ ninja --version
1.11.1