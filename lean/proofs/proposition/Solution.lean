import Target

theorem wishpool_solution : wishpool_target_prop := by
  have h1 : ∀ p : ℕ, p.Prime → 3 < p → (2 * p + 1).Prime → p % 3 = 2 := by
    intro p hp hp3 h2p
    have hnd3 : p % 3 ≠ 0 := by
      intro h0
      rcases hp.eq_one_or_self_of_dvd 3 (Nat.dvd_of_mod_eq_zero h0) with h | h <;> omega
    have hne1 : p % 3 ≠ 1 := by
      intro h1'
      have hd : 3 ∣ 2 * p + 1 := Nat.dvd_of_mod_eq_zero (by omega)
      rcases h2p.eq_one_or_self_of_dvd 3 hd with h | h <;> omega
    omega
  have h2 : ∀ q : ℕ, q.Prime → 3 < q → (4 * q + 1).Prime → q % 3 = 1 := by
    intro q hq hq3 h4q
    have hnd3 : q % 3 ≠ 0 := by
      intro h0
      rcases hq.eq_one_or_self_of_dvd 3 (Nat.dvd_of_mod_eq_zero h0) with h | h <;> omega
    have hne2 : q % 3 ≠ 2 := by
      intro h2'
      have hd : 3 ∣ 4 * q + 1 := Nat.dvd_of_mod_eq_zero (by omega)
      rcases h4q.eq_one_or_self_of_dvd 3 hd with h | h <;> omega
    omega
  refine ⟨h1, h2, ?_⟩
  intro p q hp hq hp3 hq3 h2p h4q
  have hp2 : p % 2 ≠ 0 := by
    intro h0
    rcases hp.eq_one_or_self_of_dvd 2 (Nat.dvd_of_mod_eq_zero h0) with h | h <;> omega
  have hq2 : q % 2 ≠ 0 := by
    intro h0
    rcases hq.eq_one_or_self_of_dvd 2 (Nat.dvd_of_mod_eq_zero h0) with h | h <;> omega
  have hp3m : p % 3 = 2 := h1 p hp hp3 h2p
  have hq3m : q % 3 = 1 := h2 q hq hq3 h4q
  exact Nat.dvd_of_mod_eq_zero (by omega)
