import Mathlib

/-! Fixed-point freeness of signed permutation matrices that square to `-1`. -/

namespace H16P

open Matrix

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- A matrix with `M * M = -1` in which every row has at most one nonzero entry has zero diagonal. -/
theorem diag_eq_zero_of_sq_neg_one (M : Matrix n n ℝ)
    (hrow : ∀ i j k, M i j ≠ 0 → M i k ≠ 0 → j = k)
    (hM : M * M = -1) (i : n) : M i i = 0 := by
  by_contra h
  have h1 : (M * M) i i = M i i * M i i := by
    rw [Matrix.mul_apply]
    refine Finset.sum_eq_single i (fun k _ hk => ?_) (by simp)
    have : M i k = 0 := by
      by_contra hk'
      exact hk (hrow i k i hk' h)
    simp [this]
  rw [hM] at h1
  simp only [Matrix.neg_apply, one_apply_eq] at h1
  nlinarith [mul_self_nonneg (M i i)]

/-- Two anticommuting square roots of `-1` have a product which is a square root of `-1`. -/
theorem prod_sq_neg_one (S₁ S₂ : Matrix n n ℝ) (h1 : S₁ * S₁ = -1) (h2 : S₂ * S₂ = -1)
    (h12 : S₁ * S₂ = -(S₂ * S₁)) : (S₁ * S₂) * (S₁ * S₂) = -1 := by
  have h21 : S₂ * S₁ = -(S₁ * S₂) := by rw [h12, neg_neg]
  calc (S₁ * S₂) * (S₁ * S₂) = S₁ * (S₂ * S₁) * S₂ := by simp only [Matrix.mul_assoc]
    _ = -((S₁ * S₁) * (S₂ * S₂)) := by
          rw [h21]; simp only [Matrix.mul_neg, Matrix.neg_mul, Matrix.mul_assoc]
    _ = -1 := by rw [h1, h2]; simp

/-- Hence the product of the two switches also has zero diagonal, provided its rows have at most
one nonzero entry. -/
theorem diag_prod_eq_zero (S₁ S₂ : Matrix n n ℝ)
    (hrow : ∀ i j k, (S₁ * S₂) i j ≠ 0 → (S₁ * S₂) i k ≠ 0 → j = k)
    (h1 : S₁ * S₁ = -1) (h2 : S₂ * S₂ = -1) (h12 : S₁ * S₂ = -(S₂ * S₁)) (i : n) :
    (S₁ * S₂) i i = 0 :=
  diag_eq_zero_of_sq_neg_one _ hrow (prod_sq_neg_one S₁ S₂ h1 h2 h12) i

omit [DecidableEq n] in
/-- Rows with at most one nonzero entry are preserved by matrix multiplication. -/
theorem row_unique_mul (A B : Matrix n n ℝ)
    (hA : ∀ i j k, A i j ≠ 0 → A i k ≠ 0 → j = k)
    (hB : ∀ i j k, B i j ≠ 0 → B i k ≠ 0 → j = k) :
    ∀ i j k, (A * B) i j ≠ 0 → (A * B) i k ≠ 0 → j = k := by
  intro i j k hj hk
  rw [Matrix.mul_apply] at hj hk
  obtain ⟨a, _, ha⟩ := Finset.exists_ne_zero_of_sum_ne_zero hj
  obtain ⟨b, _, hb⟩ := Finset.exists_ne_zero_of_sum_ne_zero hk
  have hab : a = b := hA i a b (left_ne_zero_of_mul ha) (left_ne_zero_of_mul hb)
  subst hab
  exact hB a j k (right_ne_zero_of_mul ha) (right_ne_zero_of_mul hb)

end H16P
