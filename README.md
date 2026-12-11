# Level-26 Fourier certificate for the Collatz densities 1/2^2^2^72 and 1/2^2^2^94

Part of [collatz-density](https://github.com/anotb/collatz-density), which collects the paper, its verification scripts and all the Lean packages for these bounds.

This repository holds the computational certificate behind the stopped Fourier estimate in

> Rahil Banthia, *An improved explicit positive-density theorem for the Collatz problem* (2026).

The paper proves that for every integer N ≥ 1, at least ⌊N / 2^2^2^72⌋ odd positive integers n < N reach 1 within ⌊10.46 log n⌋ ordinary Collatz steps and within ⌊3.4881 log n⌋ Syracuse steps (and ⌊N / 2^2^2^94⌋ with an elementary seed). Both bounds use the hybrid chain. Its Section 3 closes the base case of Lau's bootstrap Fourier induction with certified computations through level 26. This repository contains those computations and the scripts that check them.

## Contents

- `anc/hybrid/` and `anc/levers/`: the scripts that accompany the paper, in the same layout as its source ([collatz-density](https://github.com/anotb/collatz-density)).
  - `verify.py`, `rational_budget.py`: the fixed-binary-time budget at the hybrid conductor q = 410709819408663962432901207164 and the seed at a = 93 (output: `verify_out.txt`).
  - `verify_korobov.py`: an optional check of the exponent 75 under Korobov's 1972 estimate (output: `verify_korobov_out.txt`). The finite-window certificate for 72, `anc/verify_korfree.py`, uses only the Python standard library and lives in the paper repository.
  - `base_certificate.py`: replays the rational base certificate from the level 1 to 26 block-sum tables (output: `base_out.txt`).
  - `build_tables.py`, `anc/levers/exact-fourier/fourier2.cu`: regenerate the tables on a CUDA GPU.
- `anc/hybrid/tables/`: `SHA256SUMS`, the generated CUDA source `certified.cu`, the build script and the sweep log `run26.log` (the level-26 pointwise maximum is recorded there).
- Release asset `tables-level1-26.tar.gz`: the 26 binary block-sum tables `bsum_01.bin` to `bsum_26.bin` (about 261 MB) and the reference executable `certified.exe`. Extract it into `anc/hybrid/tables/`.

## Replay (portable)

Requires Python 3.11 or later, NumPy and mpmath.

```
cd anc/hybrid/tables
tar -xzf /path/to/tables-level1-26.tar.gz
sha256sum -c SHA256SUMS
cd ../../..
python anc/hybrid/base_certificate.py anc/hybrid/tables
python anc/hybrid/verify.py
python anc/hybrid/verify_korobov.py
```

`base_certificate.py` should reproduce `anc/hybrid/base_out.txt`, and the other two scripts their saved outputs.

## Regeneration (reference build)

`build_tables.py` regenerates the tables. The reference build used Windows with the Visual Studio 2019 host compiler, CUDA `nvcc` targeting `sm_120`, and took about 45 minutes on one GPU at level 26. Paths in `build.bat` are specific to that machine.

Rahil Banthia, with assistance from Anthropic's Claude (via Claude Code), OpenAI's GPT (via Codex) and Google's Gemini (via Antigravity). [Apache-2.0](LICENSE).
