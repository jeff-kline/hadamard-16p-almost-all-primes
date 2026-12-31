import H16P.Switch

/-! The two switches and their product, modulo signs. -/

namespace H16P

open Matrix

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- If two anticommuting square roots of `-1` have at most one nonzero entry per row, then
`S₁`, `S₂` and `S₁ S₂` all have zero diagonal. The row condition for `S₁ S₂` is derived. -/
theorem switch_group_fixed_point_free (S₁ S₂ : Matrix n n ℝ)
    (hr1 : ∀ i j k, S₁ i j ≠ 0 → S₁ i k ≠ 0 → j = k)
    (hr2 : ∀ i j k, S₂ i j ≠ 0 → S₂ i k ≠ 0 → j = k)
    (h1 : S₁ * S₁ = -1) (h2 : S₂ * S₂ = -1) (h12 : S₁ * S₂ = -(S₂ * S₁)) :
    (∀ i, S₁ i i = 0) ∧ (∀ i, S₂ i i = 0) ∧ (∀ i, (S₁ * S₂) i i = 0) :=
  ⟨diag_eq_zero_of_sq_neg_one S₁ hr1 h1, diag_eq_zero_of_sq_neg_one S₂ hr2 h2,
    diag_prod_eq_zero S₁ S₂ (row_unique_mul S₁ S₂ hr1 hr2) h1 h2 h12⟩

end H16P
