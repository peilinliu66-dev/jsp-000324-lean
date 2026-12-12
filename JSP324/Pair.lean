import JSP324.Main
import Mathlib.Data.Nat.Choose.Factorization
import Mathlib.Analysis.SpecificLimits.Normed

noncomputable section

open Filter Finset ABC Erdos393Proof
open scoped Nat

namespace Erdos393

/-- A uniform integral consequence of abc for two nearby positive integers. -/
theorem pair_bound : ∃ C : ℕ, 0 < C ∧ ∀ x y n : ℕ, 0 < x → x < y → y - x ≤ n →
    y ≤ C * n^3 * (radical x * radical y)^2 := by
  obtain ⟨K, hK⟩ := abc_dichotomy OAI.NumberTheory.ABC.abc 1 zero_lt_one
  refine ⟨K+1, by omega, ?_⟩
  intro x y n hx hxy hdiff
  let g := Nat.gcd x (y-x)
  have hg : 0 < g := Nat.gcd_pos_of_pos_left _ hx
  have hd : 0 < y - x := by omega
  have h₁ : g ∣ x := Nat.gcd_dvd_left _ _
  have h₂ : g ∣ y-x := Nat.gcd_dvd_right _ _
  have h₃ : g ∣ y := by simpa [Nat.add_sub_of_le hxy.le] using dvd_add h₁ h₂
  have hgn := (Nat.le_of_dvd hd h₂).trans hdiff
  have hn : 0 < n := hg.trans_le hgn
  have hsum : x / g + (y-x) / g = y / g := by
    rw [← Nat.add_div_of_dvd_right h₁, Nat.add_sub_of_le hxy.le]
  have hr : radical (x/g * ((y-x)/g) * (y/g)) ≤ n * (radical x * radical y) := by
    have hr₁ := radical_le_of_dvd (Nat.div_dvd_of_dvd h₁) hx.ne'
    have hr₂ := (radical_le_of_dvd (Nat.div_dvd_of_dvd h₂) hd.ne').trans
      ((radical_le_self hd.ne').trans hdiff)
    have hr₃ := radical_le_of_dvd (Nat.div_dvd_of_dvd h₃) (hx.trans hxy).ne'
    exact (radical_mul_le _ _).trans ((Nat.mul_le_mul
      ((radical_mul_le _ _).trans (Nat.mul_le_mul hr₁ hr₂)) hr₃).trans_eq (by ring))
  have hW : y/g ≤ (K+1) * (n * (radical x * radical y))^2 := by
    rcases hK _ _ _ (Nat.div_pos (Nat.le_of_dvd hx h₁) hg)
        (Nat.div_pos (Nat.le_of_dvd hd h₂) hg) (Nat.coprime_div_gcd_div_gcd hg) hsum with hk|hb
    · have hp : 0 < n * (radical x * radical y) :=
        Nat.mul_pos hn (Nat.mul_pos (radical_pos _) (radical_pos _))
      exact hk.trans ((Nat.le_succ _).trans (Nat.le_mul_of_pos_right _ (by positivity)))
    · rw [show (1+1:ℝ) = ↑(2:ℕ) by norm_num, Real.rpow_natCast] at hb
      exact (show y/g ≤ (radical (x/g * ((y-x)/g) * (y/g)))^2 by exact_mod_cast hb).trans
        ((Nat.pow_le_pow_left hr 2).trans (Nat.le_mul_of_pos_left _ (by omega)))
  calc
    y = g * (y/g) := (Nat.mul_div_cancel' h₃).symm
    _ ≤ n * ((K+1) * (n * (radical x * radical y))^2) := Nat.mul_le_mul hgn hW
    _ = _ := by ring

/-- A fixed polynomial is eventually smaller than 2^n. -/
theorem absorb (C k : ℕ) : ∀ᶠ n : ℕ in atTop, C * n^k ≤ 2^n := by
  have h := (isLittleO_pow_const_const_pow_of_one_lt (R := ℝ) k (by norm_num : (1:ℝ) < 2)).const_mul_left (C : ℝ)
  filter_upwards [h.bound (by norm_num : (0:ℝ) < 1)] with n hn
  simp only [Real.norm_eq_abs, abs_of_nonneg (by positivity : (0:ℝ) ≤ C * (n:ℝ)^k),
    abs_of_nonneg (by positivity : (0:ℝ) ≤ 2^n), one_mul] at hn
  exact_mod_cast hn

end Erdos393

