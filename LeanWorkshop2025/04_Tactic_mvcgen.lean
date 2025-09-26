/-
# Tactics -- mvcgen and Std.Do
-/

import Std
open Std Do

/-
Lean's do notation is often very convenient
(“mutable” state, loops, early returns)
-/

def nodup (l : List Int) : Bool := Id.run do
  let mut seen : HashSet Int := ∅
  for x in l do
    if x ∈ seen then
      return false
    seen := seen.insert x
  return true

/-
But verification is really hard and tedious, with  “monadic verification generation”
-/

theorem nodup_correct (l : List Int) (h : nodup l = r) : r = true ↔ l.Nodup := by
  apply Id.of_wp_run_eq h
  mvcgen
  case inv1 =>
    exact Invariant.withEarlyReturn
      (onReturn := fun ret seen => ⌜ret = false ∧ ¬l.Nodup⌝)
      (onContinue := fun traversalState seen =>
        ⌜(∀ x, x ∈ seen ↔ x ∈ traversalState.prefix) ∧ traversalState.prefix.Nodup⌝)
  all_goals mleave; grind
