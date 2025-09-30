/-
# Definitions: Partial fixpoints

Definition of (possibly) non-terminating functions via domain theory.
-/

def f91 (n : Nat) : Option Nat :=
  if n > 100
    then pure (n - 10)
    else f91 (n + 11) >>= f91
partial_fixpoint

def Nat.find (P : Nat → Bool) (x : Nat) : Option Nat :=
  if P x then
    some x
  else
    Nat.find P (x + 1)
partial_fixpoint

theorem find_spec (h : Nat.find P n = some m) : P m := by
  apply Nat.find.partial_correctness _ _ _ _ _ h
  grind

theorem find_spec2 (h : Nat.find P n = some m) : ∀ k, n ≤ k → k < m → ¬ P k := by
  apply Nat.find.partial_correctness _ _ _ _ _ h
  intros _ ih _ _ heq k _ _
  split at heq
  · grind
  · specialize ih _ _ heq k
    grind
