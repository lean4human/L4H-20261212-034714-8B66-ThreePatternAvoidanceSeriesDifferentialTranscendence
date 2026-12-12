import Mathlib

open scoped BigOperators

/-- The ordinary series of the three-pattern avoidance class is differentially
transcendental over the rational function field. -/
def wishpool_target_prop : Prop :=
  let contains (n : ℕ) (π : Equiv.Perm (Fin n)) (pattern : Fin 4 → ℕ) : Prop :=
    ∃ positions : Fin 4 → Fin n, StrictMono positions ∧
      ∀ a b : Fin 4, π (positions a) < π (positions b) ↔ pattern a < pattern b
  let count (n : ℕ) : ℕ :=
    Nat.card {π : Equiv.Perm (Fin n) //
      ¬ contains n π ![4, 2, 3, 1] ∧
      ¬ contains n π ![4, 1, 2, 3] ∧
      ¬ contains n π ![4, 3, 1, 2]}
  let derivative (k : ℕ) : PowerSeries ℚ :=
    PowerSeries.mk fun n =>
      (count (n + k) : ℚ) * (∏ j ∈ Finset.range k, ((n + j + 1 : ℕ) : ℚ))
  ∀ (r : ℕ) (P : MvPolynomial (Option (Fin (r + 1))) ℚ), P ≠ 0 →
    let values : Option (Fin (r + 1)) → PowerSeries ℚ :=
      fun index =>
        match index with
        | none => PowerSeries.X
        | some j => derivative j.val
    MvPolynomial.eval₂ (PowerSeries.C : ℚ →+* PowerSeries ℚ) values P ≠ 0
