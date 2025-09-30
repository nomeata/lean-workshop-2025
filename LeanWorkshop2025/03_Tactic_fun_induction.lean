/-
# Tactics -- fun_induction and try?
-/

def ack : Nat → Nat → Nat
  | 0, m => m + 1
  | n+1, 0 => ack n 1
  | n+1, m+1 => ack n (ack (n + 1) m)


theorem ack_gt_n : n + m < ack n m := by
  fun_induction ack n m
  · simp
  · simp [*]
  · grind
