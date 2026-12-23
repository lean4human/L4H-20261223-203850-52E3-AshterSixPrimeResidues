import Mathlib.Data.Nat.Prime.Defs

def wishpool_target_prop : Prop :=
  (∀ p : ℕ, p.Prime → 3 < p → (2 * p + 1).Prime → p % 3 = 2) ∧
  (∀ q : ℕ, q.Prime → 3 < q → (4 * q + 1).Prime → q % 3 = 1) ∧
  (∀ p q : ℕ, p.Prime → q.Prime → 3 < p → 3 < q →
    (2 * p + 1).Prime → (4 * q + 1).Prime → 6 ∣ p + q)
