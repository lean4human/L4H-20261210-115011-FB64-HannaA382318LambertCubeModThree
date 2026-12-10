import Mathlib

open PowerSeries

noncomputable def hannaA382318LambertSum (F : PowerSeries ℚ) : PowerSeries ℚ :=
  mk fun m => ∑ n ∈ Finset.Icc 1 m, if n ∣ m then coeff (m / n) F else 0

def hannaA382318IsA (A : PowerSeries ℚ) : Prop :=
  constantCoeff A = 0 ∧ A = X + hannaA382318LambertSum A ^ 3

def hannaA382318IsB (B : PowerSeries ℚ) : Prop :=
  constantCoeff B = 0 ∧ B = X * (1 - X : PowerSeries ℚ)⁻¹ + hannaA382318LambertSum (B ^ 3)

def wishpool_target_prop : Prop :=
  (∃ A B, hannaA382318IsA A ∧ hannaA382318IsB B) ∧
    ∀ A B, hannaA382318IsA A → hannaA382318IsB B →
      (∀ n : ℕ, ∃ u v : ℤ, coeff (3 * n) A = u ∧ coeff n B = v ∧ u ≡ v [ZMOD 3]) ∧
        ∀ n : ℕ, 1 ≤ n → ∃ u v : ℤ, coeff (3 * n + 1) A = u ∧ coeff (3 * n + 2) A = v ∧
          u ≡ 0 [ZMOD 3] ∧ v ≡ 0 [ZMOD 3]
