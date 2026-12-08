import Mathlib.Data.Nat.Choose.Basic
import Mathlib.RingTheory.PowerSeries.Derivative

open scoped BigOperators

/-- The inclusive binomial sum in the definition of OEIS A386829. -/
def A386829.a (n : ℕ) : ℤ :=
  ∑ k ∈ Finset.range (n + 1), (3 : ℤ) ^ k * 2 ^ (n - k) *
    ((2 * n + 1).choose k : ℤ) * ((2 * n - k).choose (n - k) : ℤ)

/-- The ordinary formal generating series of the integer sequence. -/
noncomputable def A386829.series : PowerSeries ℚ :=
  PowerSeries.mk fun n => (A386829.a n : ℚ)

/-- Mathar's recurrence and D-finiteness conjecture for OEIS A386829. -/
def wishpool_target_prop : Prop :=
  (∀ n : ℕ, 2 ≤ n →
    2 * (n : ℤ) * A386829.a n + (20 - 31 * (n : ℤ)) * A386829.a (n - 1) +
      90 * (1 - 2 * (n : ℤ)) * A386829.a (n - 2) = 0) ∧
  (∃ r : ℕ, ∃ p : ℕ → Polynomial ℚ,
    (∃ j ∈ Finset.range (r + 1), p j ≠ 0) ∧
    ∑ j ∈ Finset.range (r + 1), (p j : PowerSeries ℚ) *
      (PowerSeries.derivative (R := ℚ))^[j] A386829.series = 0)
