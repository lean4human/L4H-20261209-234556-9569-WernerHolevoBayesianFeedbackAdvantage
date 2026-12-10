-- trureturing-ref: b253d330cf4d798996da941c53ba792e34f46e40
import Target
import D5.S3.Quantum.Recovery.WernerHolevoBayesianFeedbackAdvantage

open D5.S3.Quantum.Recovery.WernerHolevoBayesianFeedbackAdvantage
open D5.S3.Quantum.QuantumChannels.NoisyWernerHolevoLindbladEmbedding (wernerHolevo)

private theorem krausDecomposition_iff {m : ℕ} (K : Fin m → WernerHolevoFeedback.Mat) :
    WernerHolevoFeedback.IsKrausDecomposition K ↔ IsKrausDecomposition K := by
  have channel_eq (X : WernerHolevoFeedback.Mat) :
      wernerHolevo 1 X = WernerHolevoFeedback.channel X := by
    simp [wernerHolevo, WernerHolevoFeedback.channel] <;> module
  simp only [WernerHolevoFeedback.IsKrausDecomposition, IsKrausDecomposition, channel_eq]

theorem wishpool_solution : wishpool_target_prop := by
  obtain ⟨markovBound, bayesWitness⟩ :=
    D5.S3.Quantum.Recovery.WernerHolevoBayesianFeedbackAdvantage.result
  unfold wishpool_target_prop
  constructor
  · intro m₁ m₂ K L hK hL
    exact markovBound m₁ m₂ K L
      ((krausDecomposition_iff K).mp hK) ((krausDecomposition_iff L).mp hL)
  · obtain ⟨K, L, hK, hL, fidelity⟩ := bayesWitness
    exact ⟨K, L, (krausDecomposition_iff K).mpr hK, (krausDecomposition_iff L).mpr hL,
      fidelity⟩
