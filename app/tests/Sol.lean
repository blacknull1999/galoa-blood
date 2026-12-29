/-- Even number. -/
def Even' (n : Nat) : Prop := ∃ k, n = 2 * k
theorem a1 (n : Nat) : Even' (2 * n) := ⟨n, rfl⟩
theorem a2 (m : Nat) : Even' (2 * m) := a1 m
theorem dead : 1 = 1 := rfl
structure P where
  x : Nat
  h : Even' x
theorem hole (n : Nat) : n = n + 0 := by sorry
theorem goal (a b : Nat) (ha : Even' a) (hb : Even' b) : Even' (a + b) := by
  obtain ⟨k, rfl⟩ := ha; obtain ⟨l, rfl⟩ := hb
  have := a2 0
  exact ⟨k + l, by omega⟩
