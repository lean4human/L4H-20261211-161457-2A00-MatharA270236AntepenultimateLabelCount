-- trureturing-ref: b95934a32fb41aa92865f2ff0c3834f999dfbc57
import Target
import D5.S1.Recurrence.Invariants.RestrictedGrowthLabelOccurrences

private theorem mathar_maxLabel_eq (w : List ℕ) :
    MatharA270236F2.maxLabel w =
      D5.S1.Recurrence.Invariants.RestrictedGrowthLabelOccurrences.maxLabel w := by
  rfl

private theorem mathar_words_eq (n : ℕ) :
    MatharA270236F2.words n =
      D5.S1.Recurrence.Invariants.RestrictedGrowthLabelOccurrences.words n := by
  induction n with
  | zero => rfl
  | succ n ih =>
      simp only [MatharA270236F2.words,
        D5.S1.Recurrence.Invariants.RestrictedGrowthLabelOccurrences.words,
        ih, mathar_maxLabel_eq]

private theorem mathar_T_eq (n p : ℕ) :
    MatharA270236F2.T n p =
      D5.S1.Recurrence.Invariants.RestrictedGrowthLabelOccurrences.T n p := by
  simp only [MatharA270236F2.T,
    D5.S1.Recurrence.Invariants.RestrictedGrowthLabelOccurrences.T,
    mathar_words_eq]

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn
  rw [mathar_T_eq]
  exact D5.S1.Recurrence.Invariants.RestrictedGrowthLabelOccurrences.mathar_f2 n hn
