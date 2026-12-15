import Mathlib.Data.Fintype.Powerset
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Analysis.Real.Sqrt

open scoped BigOperators

abbrev Family (n : ℕ) := Finset (Finset (Fin n))

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∀ F G H : Family n,
    (∀ A ∈ F, ∀ B ∈ G, ∀ C ∈ H, (A ∪ B ∪ C).card + 2 ≤ n) →
    (F.card * G.card * H.card ≤ (2 ^ (n - 2)) ^ 3) ∧
    (F.card * G.card * H.card = (2 ^ (n - 2)) ^ 3 ↔
      ∃ Z : Finset (Fin n), Z.card = n - 2 ∧
        F = Z.powerset ∧ G = Z.powerset ∧ H = Z.powerset)
