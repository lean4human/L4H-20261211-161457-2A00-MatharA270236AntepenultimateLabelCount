import Mathlib

def MatharA270236F2.maxLabel (w : List ℕ) : ℕ := w.foldr max 0

/-- Restricted-growth words stored with the most recent label first. -/
def MatharA270236F2.words : ℕ → Finset (List ℕ)
  | 0 => {[]}
  | n + 1 => (MatharA270236F2.words n).biUnion fun w =>
      (Finset.Icc 1 (MatharA270236F2.maxLabel w + 1)).image fun x => x :: w

def MatharA270236F2.T (n p : ℕ) : ℕ :=
  (MatharA270236F2.words n).sum fun w => w.count p

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 < n →
    MatharA270236F2.T (n + 1) (n - 1) =
      2 + n * (n + 1) * (3 * n ^ 2 - 5 * n + 26) / 24
