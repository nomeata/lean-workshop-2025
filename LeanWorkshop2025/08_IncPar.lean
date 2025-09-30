/-
# Incrementality and parallelism
-/

theorem three_truths : True ∧ True ∧ True := by
  repeat' apply And.intro
  · sleep 1000
    trivial
  · sleep 1000
    trivial
  · sleep 1000
    trivial

theorem two_truths : True ∧ True := by
  constructor
  · exact three_truths.1
  · exact three_truths.1

def unrelated := 1
