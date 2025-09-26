/-
# Incrementality and partiality
-/

theorem three_truths : True ∧ True ∧ True := by
  repeat' apply And.intro
  · sleep 1000
    trivial
  · sleep 1000
    trivial
  · sleep 1000
    trivial

theorem two_truths : True ∧ True := three_truths.2
