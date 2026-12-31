import Mathlib

/-! The Gram identity for the bordered block matrix `Z`. -/

namespace H16P

open Matrix

variable {n : Type*} [Fintype n] [DecidableEq n]

theorem Z_gram (H L R : Matrix n n ℝ) (s : ℝ)
    (hH : H * Hᵀ = s • (1 : Matrix n n ℝ)) (hH' : Hᵀ * H = s • (1 : Matrix n n ℝ))
    (hL : Lᵀ * L = (4 : ℝ) • (1 : Matrix n n ℝ)) (hR : Rᵀ * R = (4 : ℝ) • (1 : Matrix n n ℝ)) :
    fromBlocks H Lᵀ Rᵀ (-(1/4 : ℝ) • (Rᵀ * Hᵀ * Lᵀ)) *
      (fromBlocks H Lᵀ Rᵀ (-(1/4 : ℝ) • (Rᵀ * Hᵀ * Lᵀ)))ᵀ
    = (s + 4) • (1 : Matrix (n ⊕ n) (n ⊕ n) ℝ) := by
  have hT : (-(1/4 : ℝ) • (Rᵀ * Hᵀ * Lᵀ))ᵀ = -(1/4 : ℝ) • (L * H * R) := by
    simp [transpose_mul, Matrix.mul_assoc]
  have hLX : ∀ X : Matrix n n ℝ, Lᵀ * (L * X) = (4 : ℝ) • X := by
    intro X; rw [← Matrix.mul_assoc, hL, smul_mul, Matrix.one_mul]
  have hHX : ∀ X : Matrix n n ℝ, Hᵀ * (H * X) = s • X := by
    intro X; rw [← Matrix.mul_assoc, hH', smul_mul, Matrix.one_mul]
  -- top right
  have h12 : H * R + Lᵀ * (-(1/4 : ℝ) • (L * H * R)) = 0 := by
    rw [Matrix.mul_smul, Matrix.mul_assoc L, hLX, smul_smul]
    norm_num
  -- bottom left
  have h21 : Rᵀ * Hᵀ + (-(1/4 : ℝ) • (Rᵀ * Hᵀ * Lᵀ)) * L = 0 := by
    rw [smul_mul, Matrix.mul_assoc (Rᵀ * Hᵀ), hL, Matrix.mul_smul, Matrix.mul_one, smul_smul]
    norm_num
  -- bottom right
  have h22 : Rᵀ * R + (-(1/4 : ℝ) • (Rᵀ * Hᵀ * Lᵀ)) * (-(1/4 : ℝ) • (L * H * R))
      = (s + 4) • (1 : Matrix n n ℝ) := by
    have : (Rᵀ * Hᵀ * Lᵀ) * (L * H * R) = (16 * s) • (1 : Matrix n n ℝ) := by
      simp only [Matrix.mul_assoc]
      rw [hLX, Matrix.mul_smul, Matrix.mul_smul, hHX, Matrix.mul_smul, hR, smul_smul, smul_smul]
      congr 1; ring
    rw [smul_mul, Matrix.mul_smul, this, hR, smul_smul, smul_smul, ← add_smul]
    congr 1; ring
  have h11 : H * Hᵀ + Lᵀ * L = (s + 4) • (1 : Matrix n n ℝ) := by
    rw [hH, hL, ← add_smul]
  rw [fromBlocks_transpose, fromBlocks_multiply, transpose_transpose, transpose_transpose, hT,
    h11, h12, h21, h22, ← fromBlocks_one, fromBlocks_smul, smul_zero]

/-- The same identity with the hypothesis on `R` stated as `R Rᵀ = 4 I`. -/
theorem Z_gram' (H L R : Matrix n n ℝ) (s : ℝ)
    (hH : H * Hᵀ = s • (1 : Matrix n n ℝ)) (hH' : Hᵀ * H = s • (1 : Matrix n n ℝ))
    (hL : Lᵀ * L = (4 : ℝ) • (1 : Matrix n n ℝ)) (hR : R * Rᵀ = (4 : ℝ) • (1 : Matrix n n ℝ)) :
    fromBlocks H Lᵀ Rᵀ (-(1/4 : ℝ) • (Rᵀ * Hᵀ * Lᵀ)) *
      (fromBlocks H Lᵀ Rᵀ (-(1/4 : ℝ) • (Rᵀ * Hᵀ * Lᵀ)))ᵀ
    = (s + 4) • (1 : Matrix (n ⊕ n) (n ⊕ n) ℝ) := by
  refine Z_gram H L R s hH hH' hL ?_
  have h1 : R * ((1/4 : ℝ) • Rᵀ) = 1 := by
    rw [Matrix.mul_smul, hR, smul_smul]; norm_num
  have h2 := mul_eq_one_comm.mp h1
  rw [smul_mul] at h2
  have h3 := congrArg (fun M => (4 : ℝ) • M) h2
  simpa [smul_smul] using h3

end H16P
