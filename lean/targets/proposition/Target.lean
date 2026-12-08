import Mathlib.Data.Nat.Choose.Basic
import Mathlib.RingTheory.PowerSeries.Exp
import Mathlib.RingTheory.PowerSeries.Substitution

open scoped BigOperators

/-- The logarithm in OEIS A181070, with its terms grouped by total degree. -/
noncomputable def A181070.logarithm : PowerSeries ℚ :=
  PowerSeries.mk fun m =>
    ∑ n ∈ Finset.range (m + 1),
      ∑ k ∈ Finset.range (n + 1),
        if 0 < n ∧ n + k = m then
          ((n.choose k : ℕ) : ℚ) ^ (k + 1) / (n : ℚ)
        else 0

/-- The ordinary formal exponential of the logarithm. -/
noncomputable def A181070.series : PowerSeries ℚ :=
  PowerSeries.subst A181070.logarithm (PowerSeries.exp ℚ)

/-- Hanna's integrality conjecture for OEIS A181070. -/
def wishpool_target_prop : Prop :=
  ∀ m : ℕ, ∃ z : ℤ, PowerSeries.coeff m A181070.series = (z : ℚ)
