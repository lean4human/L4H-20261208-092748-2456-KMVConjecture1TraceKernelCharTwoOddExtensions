-- trureturing-ref: 319003fd4fb142c40fd66dcc33ac1295944461b1
import Target
import D5.S3.QuadraticForms.EvolutionAlgebras.CharTwoOddExtension

open D5.S3.QuadraticForms.EvolutionAlgebras

theorem wishpool_solution : wishpool_target_prop := by
  intro K L _ _ _ _ _ hodd hdegree
  obtain ⟨hdim, hpos, μ, hevolution, hperfect, hfield, hscalar⟩ :=
    CharTwoOddExtension.exists_perfect_evolution_algebra (K := K) (L := L) hodd hdegree
  exact ⟨hdim, hpos, μ, ⟨hevolution, hperfect⟩, hfield, hscalar⟩
