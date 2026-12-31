import Mathlib

/-! The 2×2 cells `F C F / 2`. -/

namespace H16P

open Matrix

def F : Matrix (Fin 2) (Fin 2) ℝ := !![1, 1; 1, -1]

def C (a b ε : ℝ) : Matrix (Fin 2) (Fin 2) ℝ := !![a, b; -ε * b, ε * a]

/-- Every entry of `F C F / 2` is `-1` or `1` (no entry vanishes). -/
theorem cell_entries_pm_one (a b ε : ℝ) (ha : a = 1 ∨ a = -1) (hb : b = 1 ∨ b = -1)
    (hε : ε = 1 ∨ ε = -1) (i j : Fin 2) :
    ((1/2 : ℝ) • (F * C a b ε * F)) i j = -1 ∨ ((1/2 : ℝ) • (F * C a b ε * F)) i j = 1 := by
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;> rcases hε with rfl | rfl <;>
    fin_cases i <;> fin_cases j <;> norm_num [F, C, Matrix.mul_apply, Fin.sum_univ_two]

/-- The weaker form: every entry lies in `{-1, 0, 1}`. -/
theorem cell_entries (a b ε : ℝ) (ha : a = 1 ∨ a = -1) (hb : b = 1 ∨ b = -1)
    (hε : ε = 1 ∨ ε = -1) (i j : Fin 2) :
    ((1/2 : ℝ) • (F * C a b ε * F)) i j = -1 ∨ ((1/2 : ℝ) • (F * C a b ε * F)) i j = 0 ∨
      ((1/2 : ℝ) • (F * C a b ε * F)) i j = 1 :=
  (cell_entries_pm_one a b ε ha hb hε i j).imp id Or.inr

/-- `C F / 2` is a signed permutation matrix: there is a permutation `σ` and signs `d` with
`(C F / 2) i j = d i` if `j = σ i` and `0` otherwise. -/
theorem half_CF_signed_perm (a b ε : ℝ) (ha : a = 1 ∨ a = -1) (hb : b = 1 ∨ b = -1)
    (hε : ε = 1 ∨ ε = -1) :
    ∃ σ : Equiv.Perm (Fin 2), ∃ d : Fin 2 → ℝ, (∀ i, d i = 1 ∨ d i = -1) ∧
      ∀ i j, ((1/2 : ℝ) • (C a b ε * F)) i j = if j = σ i then d i else 0 := by
  by_cases hab : a = b
  · subst hab
    refine ⟨Equiv.refl _, ![a, -ε * a], ?_, ?_⟩
    · intro i; fin_cases i <;> rcases ha with rfl | rfl <;> rcases hε with rfl | rfl <;> norm_num
    · intro i j
      fin_cases i <;> fin_cases j <;> simp [F, C] <;> ring
  · have hb' : b = -a := by
      rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;> simp_all
    subst hb'
    refine ⟨Equiv.swap 0 1, ![a, ε * a], ?_, ?_⟩
    · intro i; fin_cases i <;> rcases ha with rfl | rfl <;> rcases hε with rfl | rfl <;> norm_num
    · intro i j
      fin_cases i <;> fin_cases j <;> simp [F, C] <;> ring

end H16P
