-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S1.Recurrence.Invariants.RestrictedGrowthLabelOccurrences

/- Trureturing revision 5f1bb01d92f79c036c93b564d2a7931573620ef4.
   The target uses the same generator, occurrence sum, and natural arithmetic. -/
theorem wishpool_solution : wishpool_target_prop := by
  change ∀ n : ℕ, 1 < n →
    D5.S1.Recurrence.Invariants.RestrictedGrowthLabelOccurrences.T (n + 1) (n - 1) =
      2 + n * (n + 1) * (3 * n ^ 2 - 5 * n + 26) / 24
  exact D5.S1.Recurrence.Invariants.RestrictedGrowthLabelOccurrences.mathar_f2
