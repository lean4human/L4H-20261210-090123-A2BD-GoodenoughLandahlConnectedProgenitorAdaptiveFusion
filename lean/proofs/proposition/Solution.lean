-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Quantum.Measurements.ConnectedProgenitorPerfectAdaptiveFusion

/-- Transport the upstream strategy and its correctness to the published target. -/
theorem wishpool_solution : wishpool_target_prop := by
  intro V _ _ G _ e hConnected hNeighbor
  obtain ⟨upstreamStrategy, hPerfect⟩ :=
    D5.S3.Quantum.Measurements.ConnectedProgenitorPerfectAdaptiveFusion.result
      V G e hConnected hNeighbor
  let strategy : ConnectedProgenitorFusion.AdaptiveStrategy e :=
    { rank := upstreamStrategy.rank
      rank_inj := upstreamStrategy.rank_inj
      axis := upstreamStrategy.axis
      axis_ne := upstreamStrategy.axis_ne
      causal := upstreamStrategy.causal }
  refine ⟨strategy, ?_⟩
  intro outcomes hSuccess
  rintro ⟨letters, ⟨generators, hLetters, hEncoding⟩, hAxes⟩
  exact hPerfect outcomes hSuccess ⟨letters, ⟨generators, hLetters, hEncoding⟩, hAxes⟩
