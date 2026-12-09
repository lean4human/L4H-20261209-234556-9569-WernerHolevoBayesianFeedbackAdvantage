import Mathlib

open Matrix
open scoped BigOperators ComplexOrder MatrixOrder

abbrev WernerHolevoFeedback.Mat := Matrix (Fin 3) (Fin 3) ℂ

/-- The qutrit Werner–Holevo channel on complex matrices. -/
noncomputable def WernerHolevoFeedback.channel (X : WernerHolevoFeedback.Mat) :
    WernerHolevoFeedback.Mat :=
  (1 / 2 : ℂ) • (X.trace • 1 - Xᵀ)

/-- A finite Kraus family represents the same channel at its step. -/
def WernerHolevoFeedback.IsKrausDecomposition {m : ℕ}
    (K : Fin m → WernerHolevoFeedback.Mat) : Prop :=
  ∀ X : WernerHolevoFeedback.Mat,
    (∑ a, K a * X * (K a)ᴴ) = WernerHolevoFeedback.channel X

/-- Two-step entanglement fidelity with Markovian corrections. -/
noncomputable def WernerHolevoFeedback.markovFidelity {m₁ m₂ : ℕ}
    (K : Fin m₁ → WernerHolevoFeedback.Mat) (L : Fin m₂ → WernerHolevoFeedback.Mat) : ℝ :=
  (1 / 9 : ℝ) * ∑ a, ∑ b,
    ((CFC.abs (L b) * CFC.abs (K a)).trace.re) ^ 2

/-- Two-step entanglement fidelity with Bayesian corrections. -/
noncomputable def WernerHolevoFeedback.bayesFidelity {m₁ m₂ : ℕ}
    (K : Fin m₁ → WernerHolevoFeedback.Mat) (L : Fin m₂ → WernerHolevoFeedback.Mat) : ℝ :=
  (1 / 9 : ℝ) * ∑ a, ∑ b,
    ((CFC.abs (L b * CFC.abs (K a))).trace.re) ^ 2

/-- Every finite Markovian pair has fidelity at most one half, and some pair of
three-operator Kraus families gives Bayesian fidelity strictly above one half. -/
def wishpool_target_prop : Prop :=
  (∀ (m₁ m₂ : ℕ) (K : Fin m₁ → WernerHolevoFeedback.Mat)
      (L : Fin m₂ → WernerHolevoFeedback.Mat),
    WernerHolevoFeedback.IsKrausDecomposition K →
    WernerHolevoFeedback.IsKrausDecomposition L →
      WernerHolevoFeedback.markovFidelity K L ≤ 1 / 2) ∧
  (∃ (K : Fin 3 → WernerHolevoFeedback.Mat) (L : Fin 3 → WernerHolevoFeedback.Mat),
    WernerHolevoFeedback.IsKrausDecomposition K ∧
    WernerHolevoFeedback.IsKrausDecomposition L ∧
      1 / 2 < WernerHolevoFeedback.bayesFidelity K L)
