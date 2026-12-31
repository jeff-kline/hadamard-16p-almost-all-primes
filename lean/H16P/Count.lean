import Mathlib

/-! The order count. -/

namespace H16P

theorem order_count (P : ℕ) (hP : 1 ≤ P) : 2 * (4 * (P - 1)) + 8 * (P + 1) = 16 * P := by
  omega

end H16P
