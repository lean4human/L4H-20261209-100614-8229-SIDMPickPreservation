import Mathlib.Data.Real.Basic
import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse

open Matrix

/-- Strong infinite divisibility from Definition 3.25. Over ℝ a unit determinant
is equivalent to invertibility. -/
def sidmPickIsSIDM {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : Prop :=
  (∀ i j, 0 ≤ A i j) ∧ IsUnit A.det ∧
    ∀ m : ℕ, 0 < m → ∃ K : Matrix (Fin n) (Fin n) ℝ,
      (∀ i j, 0 ≤ K i j) ∧ K ^ m = A

/-- The real-axis values in the finite-support case of Lemma 2.8. -/
noncomputable def sidmPickFun {k : ℕ} (a b : ℝ) (t w : Fin k → ℝ) (x : ℝ) : ℝ :=
  a + b * x + ∑ i, w i * ((t i * x - 1) / (t i + x))

/-- The corresponding matrix function in Remark 2.9. -/
noncomputable def sidmPickCalc {n k : ℕ} (a b : ℝ) (t w : Fin k → ℝ)
    (A : Matrix (Fin n) (Fin n) ℝ) : Matrix (Fin n) (Fin n) ℝ :=
  a • (1 : Matrix (Fin n) (Fin n) ℝ) + b • A +
    ∑ i, w i •
      (t i • (1 : Matrix (Fin n) (Fin n) ℝ) -
        (1 + t i ^ 2) • (A + t i • (1 : Matrix (Fin n) (Fin n) ℝ))⁻¹)

/-- Table 2, row 12, restricted to finite-support positive Pick functions
and upper-triangular matrices with positive diagonal. -/
def wishpool_target_prop : Prop :=
  ∀ (k : ℕ) (a b : ℝ) (t w : Fin k → ℝ), 0 ≤ b → (∀ i, 0 < t i) → (∀ i, 0 ≤ w i) →
    (∀ x : ℝ, 0 < x → 0 < sidmPickFun a b t w x) →
    ∀ (n : ℕ) (A : Matrix (Fin n) (Fin n) ℝ), sidmPickIsSIDM A →
      (∀ i j, j < i → A i j = 0) → (∀ i, 0 < A i i) →
      sidmPickIsSIDM (sidmPickCalc a b t w A)
