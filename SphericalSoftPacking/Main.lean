module

public import Mathlib.Topology.MetricSpace.Pseudo.Defs
public import SphericalSoftPacking.Defs
public import SphericalSoftPacking.GramEnergy
public import SphericalSoftPacking.UpperBound
public import SphericalSoftPacking.LowerBound

/-!
# Main Theorems for Spherical Soft-Packing Energy

Combines the constructive upper bound (`UpperBound.lean`) and the asymptotic converse
(`LowerBound.lean`) to prove `orthoplex_soft_packing_limit` (`2 ≤ k ≤ n`) and
`zlatanov_conjecture_1` (`n ≥ 4`, `3 ≤ k ≤ n - 1`).
-/

@[expose] public section

namespace SphericalSoftPacking

open Filter Finset

/-- **Full Orthoplex-Bound Limit (`2 ≤ k ≤ n`):**
For every `n, k` with `2 ≤ k ≤ n`, the minimum Gaussian soft-packing energy of `n + k` unit
vectors in `ℝ^n` converges to `4 k (k - 1)` as `t → +∞`. -/
theorem orthoplex_soft_packing_limit (n k : ℕ) (hk2 : 2 ≤ k) (hkn : k ≤ n) :
    Filter.Tendsto (fun t => minSoftPackingEnergy (n + k) n t) Filter.atTop
      (nhds (4 * (k : ℝ) * ((k : ℝ) - 1))) := by
  rw [Metric.tendsto_atTop]
  intro ε hε
  have hup := eventually_minSoftPackingEnergy_le hk2 hkn (ε / 2) (half_pos hε)
  have hlo := eventually_le_minSoftPackingEnergy hk2 hkn (ε / 2) (half_pos hε)
  obtain ⟨T, hT⟩ := Filter.eventually_atTop.mp (hup.and hlo)
  refine ⟨T, fun t ht => ?_⟩
  obtain ⟨h1, h2⟩ := hT t ht
  rw [Real.dist_eq, abs_lt]
  constructor <;> linarith

/-- **Zlatanov's Conjecture 1 (`arXiv:2608.25805v1`, Conjecture 1 / Eq. 92):**
For every `n ≥ 4` and `3 ≤ k ≤ n - 1`, the minimum Gaussian soft-packing energy of `n + k` unit
vectors in `ℝ^n` converges to `4 k (k - 1)` as `t → +∞`. -/
theorem zlatanov_conjecture_1 (n k : ℕ) (hn : 4 ≤ n) (hk3 : 3 ≤ k) (hkn1 : k ≤ n - 1) :
    Filter.Tendsto (fun t => minSoftPackingEnergy (n + k) n t) Filter.atTop
      (nhds (4 * (k : ℝ) * ((k : ℝ) - 1))) :=
  orthoplex_soft_packing_limit n k (by omega) (by omega)

end SphericalSoftPacking
