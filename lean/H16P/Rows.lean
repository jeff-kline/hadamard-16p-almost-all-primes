import Mathlib

/-! Sums and differences of rows, and of matrices, with disjoint supports. -/

namespace H16P

open Matrix

variable {n : Type*} [Fintype n]

theorem rows_sum_diff (u v : n → ℝ) (w : ℝ) (hu : u ⬝ᵥ u = w) (hv : v ⬝ᵥ v = w)
    (h : ∀ i, u i * v i = 0) :
    (u + v) ⬝ᵥ (u + v) = 2 * w ∧ (u - v) ⬝ᵥ (u - v) = 2 * w ∧ (u + v) ⬝ᵥ (u - v) = 0 := by
  have huv : u ⬝ᵥ v = 0 := Finset.sum_eq_zero fun i _ => h i
  have hvu : v ⬝ᵥ u = 0 := by rw [dotProduct_comm, huv]
  refine ⟨?_, ?_, ?_⟩ <;>
    simp only [add_dotProduct, dotProduct_add, sub_dotProduct, dotProduct_sub, hu, hv, huv, hvu] <;>
    ring

/-- Matrix form. The hypotheses `A Bᵀ = 0` and `B Aᵀ = 0` are assumed directly; entrywise
disjointness of the supports is not used and does not by itself imply them. -/
theorem stacked_gram {m : Type*} [Fintype m] [DecidableEq m] (A B : Matrix m n ℝ) (w : ℝ)
    (hA : A * Aᵀ = w • (1 : Matrix m m ℝ)) (hB : B * Bᵀ = w • (1 : Matrix m m ℝ))
    (hAB : A * Bᵀ = 0) (hBA : B * Aᵀ = 0) :
    fromRows (A + B) (A - B) * (fromRows (A + B) (A - B))ᵀ
      = (2 * w) • (1 : Matrix (m ⊕ m) (m ⊕ m) ℝ) := by
  have h11 : (A + B) * (A + B)ᵀ = (2 * w) • (1 : Matrix m m ℝ) := by
    simp only [transpose_add, Matrix.add_mul, Matrix.mul_add, hA, hB, hAB, hBA, add_zero,
      zero_add, ← add_smul, two_mul]
  have h22 : (A - B) * (A - B)ᵀ = (2 * w) • (1 : Matrix m m ℝ) := by
    simp only [transpose_sub, Matrix.sub_mul, Matrix.mul_sub, hA, hB, hAB, hBA, sub_zero,
      zero_sub, sub_neg_eq_add, ← add_smul, two_mul]
  have h12 : (A + B) * (A - B)ᵀ = 0 := by
    simp [transpose_sub, Matrix.add_mul, Matrix.mul_sub, hA, hB, hAB, hBA]
  have h21 : (A - B) * (A + B)ᵀ = 0 := by
    simp [transpose_add, Matrix.sub_mul, Matrix.mul_add, hA, hB, hAB, hBA]
  rw [transpose_fromRows, fromRows_mul_fromCols, h11, h12, h21, h22, ← fromBlocks_one,
    fromBlocks_smul, smul_zero]

end H16P
