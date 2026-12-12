-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S1.Recurrence.Invariants.RestrictedGrowthLabelOccurrences

open D5.S1.Recurrence.Invariants.RestrictedGrowthLabelOccurrences (maxLabel words T mathar_f2)

private theorem target_words_eq (n : ℕ) :
    MatharA270236F2.words n = words n := by
  induction n with
  | zero =>
    ext w
    simp only [MatharA270236F2.words, words, Finset.mem_singleton]
  | succ n ih =>
    ext w
    simp only [MatharA270236F2.words, words, Finset.mem_biUnion, Finset.mem_image,
      Finset.mem_Icc, MatharA270236F2.maxLabel, maxLabel, ih]

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro n hn
  simpa only [MatharA270236F2.T, T, target_words_eq] using mathar_f2 n hn
