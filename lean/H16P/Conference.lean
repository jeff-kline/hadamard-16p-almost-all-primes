import H16P.Cells

/-! The Gram identity for the conference block `C ⊗ (F ⊗ F)`. -/

namespace H16P

open Matrix Kronecker

variable {m : Type*} [Fintype m] [DecidableEq m]

theorem F_gram : F * Fᵀ = (2 : ℝ) • (1 : Matrix (Fin 2) (Fin 2) ℝ) := by
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [F, Matrix.mul_apply, Fin.sum_univ_two]

theorem conference_gram (C : Matrix m m ℝ) (P : ℝ) (hC : C * Cᵀ = P • (1 : Matrix m m ℝ)) :
    (C ⊗ₖ (F ⊗ₖ F)) * (C ⊗ₖ (F ⊗ₖ F))ᵀ
      = (4 * P) • (1 : Matrix (m × (Fin 2 × Fin 2)) (m × (Fin 2 × Fin 2)) ℝ) := by
  rw [← kroneckerMap_transpose, ← kroneckerMap_transpose, ← mul_kronecker_mul, ← mul_kronecker_mul,
    hC, F_gram]
  simp only [smul_kronecker, kronecker_smul, one_kronecker_one, smul_smul]
  congr 1; ring

end H16P
