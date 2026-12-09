-- trureturing-ref: 150fa8326d7ceb83d193426db10090878718f520
import Target
import D5.S0.Certificates.Combinatorics.LiangSaganPinnacle.OrderedPinnacleLogConcavity

open D5.S0.Certificates.Combinatorics.LiangSaganPinnacle.OrderedPinnacleLogConcavity
  (positive_logConcave)

theorem wishpool_solution : wishpool_target_prop := by
  intro σ _ _ m hm
  exact positive_logConcave σ m hm
