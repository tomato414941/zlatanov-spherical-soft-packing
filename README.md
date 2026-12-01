# Spherical soft-packing energy in the orthoplex-bound range (Zlatanov Conjecture 1)

This repository contains a standalone Lean 4.35.0 formalization of the asymptotic minimum Gaussian soft-packing energy of `n + k` unit vectors in `R^n` throughout the orthoplex-bound range `2 <= k <= n`. It proves Conjecture 1 (Eq. 92) of Nikola Zlatanov ([arXiv:2608.25805v1](https://arxiv.org/abs/2608.25805v1), August 2026) for every `n >= 4` and `3 <= k <= n - 1`, and recovers both endpoints (`k = 2` and `k = n`) by the same proof.

## Main statements

For integers `M, n >= 1`, a spherical codebook `C = (c_1, ..., c_M)` of unit vectors in `R^n`, and `t : R`, define

```text
softPackingEnergy t C = sum_{i != h} exp (t * <c_i, c_h>),
minSoftPackingEnergy M n t = inf_{C in (S^{n-1})^M} softPackingEnergy t C.
```

In `arXiv:2608.25805v1`, Theorem 2 identifies the optimal high-SNR leading error coefficient `K*_{n+k, n}` for AWGN spherical codes with `lim_{t -> +inf} minSoftPackingEnergy (n + k) n t` under `t = n gamma / 4`. The formal Lean theorems in `Challenge.lean` and `Solution.lean` directly prove the Gaussian soft-packing energy limit; the AWGN error-probability reduction remains Theorem 2 of Zlatanov v1.

The two compared theorems in `comparator.json` are:

1. `SphericalSoftPacking.zlatanov_conjecture_1`: for all `n >= 4` and `3 <= k <= n - 1`, `minSoftPackingEnergy (n + k) n t` converges to `4 * k * (k - 1)` as `t -> +inf`.
2. `SphericalSoftPacking.orthoplex_soft_packing_limit`: for all `2 <= k <= n`, `minSoftPackingEnergy (n + k) n t` converges to `4 * k * (k - 1)` as `t -> +inf`.

## Repository layout

- `Challenge.lean`: minimal Mathlib-only statement module (core definitions and the two compared theorems with `sorry`).
- `Solution.lean`: imports `SphericalSoftPacking` and supplies complete, sorry-free proofs using only standard Lean axioms (`propext`, `Quot.sound`, `Classical.choice`).
- `SphericalSoftPacking/Defs.lean`: verbatim core definitions and basic inner-product and infimum lemmas.
- `SphericalSoftPacking/GramEnergy.lean`: auxiliary convex-kernel Gram energy inequality (`convex_kernel_gram_energy_lower_bound`) and minimum-norm helper lemmas used by the proof modules.
- `SphericalSoftPacking/NegativeGram.lean`: elementary Z-matrix nullity and balanced-component decomposition for unit-vector families with nonpositive off-diagonal Gram matrices.
- `SphericalSoftPacking/UpperBound.lean`: explicit constructive upper bound for `2 <= k <= n` using the cross-polytope (`k = n`) and Zlatanov's multiscale family (`2 <= k < n`, `q(t) = t^(-3/4)`).
- `SphericalSoftPacking/SubspacePeeling.lean`: finite-dimensional orthonormal frames, elementary Gordan separation via minimum-norm simplex projection, and Case A vertex peeling.
- `SphericalSoftPacking/LowerBound.lean`: full asymptotic converse via sequential compactness along a common subsequence, the `delta`-perturbed cross-cut log inequality, Case B adjoint dimension boosting, and peeling induction.
- `SphericalSoftPacking/Main.lean`: combines the upper bound and converse into `orthoplex_soft_packing_limit` and `zlatanov_conjecture_1`.
- `comparator.json`: Palomar Comparator configuration.
- `formalization.yaml`: structured provenance, scope, automation, and review metadata (`version: v0.4`).
- `PROOF.md`: self-contained mathematical proof note with Lean declaration cross-references.

## Proof overview

See [PROOF.md](PROOF.md) for a self-contained mathematical exposition of the complete proof. The central difficulty in the intermediate range `3 <= k <= n - 1`, especially in the rank-drop regime `3 <= k <= n - 2` beginning at `(n, k) = (5, 3)`, is that the limiting nonpositive-Gram configuration `u` can have strictly more than `k` balanced components (`s > k`) and a limiting kernel subspace `U_0 <= R^s` of dimension `d < s` that contains no nonzero nonnegative vector on the active subset `I` (Case B).

1. Along any sequence `(t_j, C_j)` with bounded energy and `t_j -> +inf`, compactness gives a common subsequence along which `C_j -> u` with `<u_i, u_h> <= 0` (`i != h`) and `exp (t_j <c_i^{(j)}, c_h^{(j)}>) -> L_{ih} >= 0`. The strictly-negative-correlation graph splits `Fin (n + k)` into mutually orthogonal components whose dependent components carry unique strictly positive probability vectors `p_a` with `p_a i <= 1 / 2`.
2. For any `delta > 0`, define `H_delta(a, b) = log ((M_{ab} + delta) / 4)` where `M_{ab} = sum_{i in V_a, h in V_b} L_{ih}`. For every sign-changing `alpha in U_I`, lifting `w^{(j)} -> sum_a alpha_a p_a` and applying blockwise concavity of `log` using `p_a(i) p_b(h) <= 1 / 4` gives the cross-cut inequality `0 <= sum_{a, b in I} max 0 (alpha a) * max 0 (-alpha b) * H_delta(a, b)`.
3. When `U_I` has no nonzero nonnegative vector (Case B), elementary Gordan separation produces a separating vector orthogonal to `U_0` that is strictly positive on `I`. Pulling back through the surjective adjoint `A_j*` extracts a new orthogonal direction raising `dim ker A_j` by 1 while remaining in `ker C_0`.
4. Since `dim U_0` increases by 1 at each Case B step and reaches Case A automatically at `d = s`, the inner loop terminates on `s - d`. In Case A, vertex peeling removes an active vertex contributing at least `dim(U_I) - 1` to the off-diagonal exponential sum. Inducting on `k` and letting `delta -> 0+` gives `sum_{i != h} L_{ih} >= 4 k (k - 1)`.

## Prior art and provenance

This package was extracted from [tomato414941/truth-mines](https://github.com/tomato414941/truth-mines/tree/8d7a88029169339bd9ba112b90cd84ccedefecaf/TruthMines/SphericalSoftPacking) (commit `8d7a88029169339bd9ba112b90cd84ccedefecaf`) and ported to Lean 4.35.0 module syntax for Palomar Registry verification.

- Nikola Zlatanov ([arXiv:2608.25805v1](https://arxiv.org/abs/2608.25805v1), August 2026) posed Conjecture 1 (Eq. 92), proved Theorem 2 (the AWGN error-probability reduction), established both endpoints (`k = 2` and `k = n`, including finite-`t` `k = n` in Theorem 4, Eq. 78), and constructed the multiscale upper-bound family for `2 <= k < n`.
- Xiaojian Zeng ([ArtificialZeng/AI-Has-Taste](https://github.com/ArtificialZeng/AI-Has-Taste), `reproducible_source_code/BigWIN2/BW2-B40-P04`, September 2026) gave an unformalized proof of the single smallest intermediate case `(n, k) = (4, 3)` (`K*_{7, 4} = 24`). The full-rank argument extends along `k = n - 1` but does not cover the rank-drop regime `3 <= k <= n - 2` beginning at `(n, k) = (5, 3)`.

## Building and verifying

```sh
lake exe cache get
lake build Challenge Solution
lake comparator --config comparator.json --paranoid
```
