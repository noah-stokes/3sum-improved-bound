/- Includes an adaptation of Max Petersen’s weighted_solved_above_internal, Apache-2.0. See UPSTREAM.md. -/
import Submission

/- The target and the previous exponent are exact rationals. Compare with
   the theorem in mvp593/math at bca770d235e891cfa4f7e40911107f7daeb7d502. -/
namespace ThreeSum
open Light WeightedGlobalConcreteProfile

/-- Any positive rational slack over the internal runtime exponent suffices. -/
theorem weighted_solved_above_internal (r : ℚ)
    (hr : (1920279408184742288404000000000000006 / 1000000000000000000000000000000000000 : ℚ) < r) :
    EndStatement.ThreeSum.SolvedInTime r := by
  have hr0 : 0 ≤ r := le_trans (by norm_num) hr.le
  apply TernaryEndBridge.endStatement_of_solvers hr0
  intro κ
  let P := profile κ
  refine ⟨P.hybridProgram, P.hybridMain, P.hybridTime, P.hybridNeed,
    weighted_ternary_hybrid_solves P, P.hybrid_polyNeed, ?_⟩
  apply TernaryHybridCosts.timeUpTo_eventually P.fast_powerBound
  · norm_num [WeightedGlobalActualColoredRuntime.exponent]
  · unfold WeightedGlobalActualColoredRuntime.exponent
    simpa only [Rat.cast_div, Rat.cast_ofNat] using (Rat.cast_lt (K := ℝ)).mpr hr

end ThreeSum

namespace ThreeSumAudit

/-- One further unit in the 36th decimal place above the internal runtime exponent. -/
theorem tighter :
    EndStatement.ThreeSum.SolvedInTime
      (1920279408184742288404000000000000007 / 1000000000000000000000000000000000000 : Rat) :=
  ThreeSum.weighted_solved_above_internal _ (by norm_num)

theorem tighter_lt_target :
    (1920279408184742288404000000000000007 / 1000000000000000000000000000000000000 : Rat)
      < 19202794081847423 / 10000000000000000 := by norm_num

#print axioms ThreeSum.weighted_solved_above_internal
#print axioms tighter
#print axioms tighter_lt_target

theorem strict_improvement :
    EndStatement.ThreeSum.SolvedInTime (19202794081847423 / 10000000000000000 : Rat) ∧
    (19202794081847423 / 10000000000000000 : Rat) <
      960139704092371426224159088170913167 / 500000000000000000000000000000000000 :=
  ⟨Race.bound, by norm_num⟩

theorem exact_gap :
    (960139704092371426224159088170913167 / 500000000000000000000000000000000000 : Rat)
        - 19202794081847423 / 10000000000000000 =
      552448318176341826334 / 1000000000000000000000000000000000000 := by
  norm_num

theorem tighter_gap :
    (960139704092371426224159088170913167 / 500000000000000000000000000000000000 : Rat)
        - 1920279408184742288404000000000000007 / 1000000000000000000000000000000000000 =
      564044318176341826327 / 1000000000000000000000000000000000000 := by
  norm_num

#print axioms tighter_gap
#print Race.bound
#print axioms Race.bound
#print axioms strict_improvement
#print axioms exact_gap

end ThreeSumAudit
