# Just-Infinite Quotients of Pro-$p$ Groups Linear over a Complete Noetherian Local Ring (MathOverflow 443369)

This repository contains a complete, self-contained Lean 4 formalization and companion AMS LaTeX paper resolving [MathOverflow question 443369](https://mathoverflow.net/questions/443369) (*"Just-infinite quotients of pro-$p$ groups that are linear over a complete Noetherian local ring"*, asked March 23, 2023 and edited December 7, 2023 by user [`Nobody`](https://mathoverflow.net/users/149460/nobody); sequel to [MathOverflow question 440941](https://mathoverflow.net/questions/440941)) unconditionally in the negative for **every** prime $p$ (including $p = 2$ and $p = 3$).

## Main Results

1. **Unified all-prime counterexample** (`Mathoverflow443369.counterexample_for_all_primes`): For every prime $p$, let $d = 3$ when $p \neq 3$ and $d = 4$ when $p = 3$ (so $d \ge 3$ and $p \nmid d$). Over the commutative complete Noetherian local integral domain $R = \mathbb{Z}_p[[X]]$ of characteristic $0$ with maximal ideal $\mathfrak{m} = (p, X)$ and finite residue field $\mathbb{F}_p$, the first congruence subgroup $G = \mathrm{SL}_d^1(\mathbb{Z}_p[[X]])$ is an infinite, topologically finitely generated pro-$p$ group continuously linear over $R$ (embedding into $\mathrm{GL}_d(R)$), and its continuous quotient $G / K \cong \mathrm{SL}_d^1(\mathbb{F}_p[[X]])$ under entrywise reduction modulo $p$ is just-infinite, yet admits neither a continuous nor even an abstract injective group homomorphism into $\mathrm{GL}_n(R)$ for any $n \in \mathbb{N}$.
2. **Disproof of MathOverflow 443369** (`Mathoverflow443369.mathoverflow_443369`): A just-infinite continuous quotient of an infinite topologically finitely generated pro-$p$ group linear over a complete Noetherian local ring $R$ need not be linear over $R$. (As discussed in Section 6 of the paper, the quotient $\mathrm{SL}_d^1(\mathbb{F}_p[[X]])$ is linear over the quotient ring $R / (p) = \mathbb{F}_p[[X]]$, while the equal-characteristic subcase $R = \mathbb{F}_p[[t]]$ remains open.)

## Repository Layout

- `Mathoverflow443369.lean` — Single-file 3,357-line Lean 4 proof over 18 fine-grained Mathlib imports (`0` `sorry`, strictly standard axioms `propext`, `Classical.choice`, `Quot.sound`).
- `Challenge.lean` / `Solution.lean` / `comparator.json` — Standalone 87-line pure-Mathlib theorem specification and kernel `comparator` configuration covering both exported theorems.
- `paper/mathoverflow_443369.tex` / `paper/mathoverflow_443369.pdf` — Self-contained AMS LaTeX paper aligned with exact Lean 4 declarations and line numbers.
- `formalization.yaml` — Machine-readable Palomar metadata record (schema `v0.4`).

## Building and Verifying

Using Lean `leanprover/lean4:v4.35.0-rc2` (matching `lean-toolchain` and `lake-manifest.json`):

```bash
lake exe cache get
lake build Mathoverflow443369 Challenge Solution
python3 scripts/check-lean-sources.py
ruby scripts/validate-formalization.rb
```

## Authors and License

- **Authors:** Shubham Milind Phal and Gemini (Google DeepMind)
- **License:** Apache License 2.0 (`LICENSE`)
