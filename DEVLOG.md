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
```
## 2026-11-28 — Pre-download check
- **Objective:** decide whether data can be downloaded.
- **What happened:** build fixes verified (`-std=c++20`, target warnings with `-Werror`, fatal UBSan, `/data/` anchored). Noted that `PROTOCOL.md` was empty (0 byte) in initial commit `de737d2` and still contained placeholders in `b6761eb`; `clang-release` fails with `-march=native` under `-Werror` on AVX-512 CPUs.
- **Decision:** added Amendment 1 (full roles, exclusions, selection rule, H1–H5) before any download; dropped `-march=native` from Release presets.
- **Would do differently:** fill every field of the protocol and verify `compile_commands.json` before the first commit.
