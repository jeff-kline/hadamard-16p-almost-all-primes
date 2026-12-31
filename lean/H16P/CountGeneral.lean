import Mathlib

/-! The order count for general `s₀`. -/

namespace H16P

/-- The identity holds for every `s₀`; the cases used are `s₀ ∈ {1, 2, 4}`. -/
theorem order_count_general (s₀ P : ℕ) (hP : 1 ≤ P) :
    2 * (s₀ * (P - 1)) + 2 * s₀ * (P + 1) = 4 * s₀ * P := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hP
  rw [Nat.add_sub_cancel_left]; ring

theorem order_count_four (P : ℕ) (hP : 1 ≤ P) :
    2 * (4 * (P - 1)) + 2 * 4 * (P + 1) = 16 * P :=
  order_count_general 4 P hP

end H16P
