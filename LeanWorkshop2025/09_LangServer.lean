/-
# Lots of language server and VSCode plugin features
-/

import Lean

/-
## Inlay hints
-/

theorem two_dvd_add_self : 2 ∣ a + a := by grind


/-
## Gutter decorations
-/

theorem partial_proof : True ∧ True := by
  constructor
  · skip
    skip
    skip
    trivial -- remove the line
  · trivial

-- Icon is configurable!

/-
## Unknown identifier quick fix (Ctrl-.)
-/

#guard_msgs(drop error) in -- remove
#check HashMap

/-
## Signature help
-/

-- def List_all (xs : List Bool) : Bool :=
--   xs.foldl

/-
## Structure field auto completion
-/

#guard_msgs(drop error) in -- remove
def thm : Lean.TheoremVal where
  -- auto-complete here

/-
Also:
* auto-completion performance improvements
* icons for deprecation and for theorems
-/


/-
## Go to defintion for methods
-/

-- Ctrl-click on + below

example (n : Nat) : n + n = 2 * n := by grind


/-
## More

* Module hierarchy (right click, “Show module hierarchy”)
* Better installation experience
* UI to manage toolchains
-/
