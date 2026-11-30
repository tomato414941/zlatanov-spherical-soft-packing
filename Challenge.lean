module

public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Analysis.SpecialFunctions.ExpDeriv
public import Mathlib.Basic.Real.Basic
public import Mathlib.Order.ConditionallyCompleteLattice.Basic
public import Mathlib.Topology.Order.Real

/-!
# Spherical Soft-Packing Energy in the Orthoplex-Bound Range (Zlatanov Conjecture 1)

For integers `M, n ≥ 1`, a labeled spherical codebook `c = (c_1, ..., c_M)` consists of `M` unit
vectors in `ℝ^n` (represented as `Fin n → ℝ` with the standard Euclidean inner product
`innerProd x y = ∑ i, x i * y i`). For an inverse-temperature parameter `t : ℝ`, its zero-centered
Gaussian soft-packing energy is

  `softPackingEnergy t c = ∑ i, ∑ j ∈ Finset.univ.erase i, Real.exp (t * innerProd (c i) (c j))`,

and the minimum energy over all `M`-point spherical codes in `S^{n-1}` is

  `minSoftPackingEnergy M n t = sInf (Set.range (softPackingEnergy t))`.

In the orthoplex-bound range `M = n + k` (`2 ≤ k ≤ n`), Rankin's orthoplex bound gives optimal
packing correlation `ρ*_{n+k, n} = 0`. In Nikola Zlatanov, *Beyond Minimum Distance: The Optimal
Leading Coefficient in the High-SNR Error-Probability Expansion for AWGN Spherical Codes*
(`arXiv:2608.25805v1`, August 2026), Theorem 2 identifies the optimal high-SNR leading error
coefficient `K*_{n+k, n}` with `lim_{t → +∞} minSoftPackingEnergy (n + k) n t` (under
`t = n γ / 4`), and Conjecture 1 (Eq. 92) conjectures `K*_{n+k, n} = 4 k (k - 1)` for `n ≥ 4` and
`3 ≤ k ≤ n - 1`.

This challenge states two theorems:
1. `zlatanov_conjecture_1`: The exact soft-packing energy limit `4 k (k - 1)` for every `n ≥ 4`
   and `3 ≤ k ≤ n - 1` (Zlatanov `arXiv:2608.25805v1`, Conjecture 1 / Eq. 92; the AWGN
   error-probability reduction itself remains Theorem 2 of that paper).
2. `orthoplex_soft_packing_limit`: The unified limit `4 k (k - 1)` across the full orthoplex-bound
   range `2 ≤ k ≤ n`, recovering both endpoints `k = 2` and `k = n`.
-/

@[expose] public section

namespace SphericalSoftPacking

/-- Standard Euclidean inner product on `Fin n → ℝ`. -/
def innerProd {n : ℕ} (x y : Fin n → ℝ) : ℝ :=
  ∑ i : Fin n, x i * y i

/-- A labeled `M`-point spherical codebook on `S^{n-1} ⊂ ℝ^n`. -/
def SphericalCode (M n : ℕ) : Type :=
  { c : Fin M → (Fin n → ℝ) // ∀ i : Fin M, innerProd (c i) (c i) = 1 }

/-- Gaussian soft-packing energy at scale `t` (with `ρ* = 0`, counting all `M (M - 1)` ordered
off-diagonal pairs): `G_t(C) = ∑_{i ≠ j} exp (t ⟨c_i, c_j⟩)`. -/
noncomputable def softPackingEnergy {M n : ℕ} (t : ℝ) (c : SphericalCode M n) : ℝ :=
  ∑ i : Fin M, ∑ j ∈ Finset.univ.erase i, Real.exp (t * innerProd (c.1 i) (c.1 j))

/-- Minimum Gaussian soft-packing energy `V_t(M, n) = inf_{C ∈ (S^{n-1})^M} G_t(C)`. -/
noncomputable def minSoftPackingEnergy (M n : ℕ) (t : ℝ) : ℝ :=
  sInf (Set.range (softPackingEnergy (M := M) (n := n) t))

/-- **Zlatanov's Conjecture 1 (`arXiv:2608.25805v1`, Conjecture 1 / Eq. 92):**
For every `n ≥ 4` and `3 ≤ k ≤ n - 1`, the minimum Gaussian soft-packing energy of `n + k` unit
vectors in `ℝ^n` converges to `4 k (k - 1)` as `t → +∞`. -/
theorem zlatanov_conjecture_1 (n k : ℕ) (hn : 4 ≤ n) (hk3 : 3 ≤ k) (hkn1 : k ≤ n - 1) :
    Filter.Tendsto (fun t => minSoftPackingEnergy (n + k) n t) Filter.atTop
      (nhds (4 * (k : ℝ) * ((k : ℝ) - 1))) := by
  sorry

/-- **Full Orthoplex-Bound Limit (`2 ≤ k ≤ n`):**
For every `n, k` with `2 ≤ k ≤ n`, the minimum Gaussian soft-packing energy of `n + k` unit
vectors in `ℝ^n` converges to `4 k (k - 1)` as `t → +∞`, uniformly covering both endpoints
`k = 2` and `k = n` as well as the intermediate range `3 ≤ k ≤ n - 1`. -/
theorem orthoplex_soft_packing_limit (n k : ℕ) (hk2 : 2 ≤ k) (hkn : k ≤ n) :
    Filter.Tendsto (fun t => minSoftPackingEnergy (n + k) n t) Filter.atTop
      (nhds (4 * (k : ℝ) * ((k : ℝ) - 1))) := by
  sorry

end SphericalSoftPacking
