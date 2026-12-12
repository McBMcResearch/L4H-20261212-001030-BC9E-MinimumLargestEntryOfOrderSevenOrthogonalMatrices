import Mathlib

def wishpool_target_prop : Prop :=
  IsLeast
    {r : ℝ | ∃ M : Matrix (Fin 7) (Fin 7) ℝ,
      M * M.transpose = 1 ∧
      (∀ i j : Fin 7, |M i j| ≤ r) ∧
      (∃ i j : Fin 7, |M i j| = r)}
    ((1 : ℝ) / 7 + 3 * Real.sqrt 2 / 14)
