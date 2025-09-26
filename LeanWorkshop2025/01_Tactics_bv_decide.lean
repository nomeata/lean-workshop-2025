/-
# Tactics -- bvdecie
-/

import Std.Tactic.BVDecide

def popcount (x : UInt64) : UInt64 :=
  let rec go (x pop : UInt64) : Nat → UInt64
    | 0 => pop
    | n + 1 => go (x >>> 1) (pop + (x &&& 1)) n
  go x 0 64

example (x : UInt64) : popcount ((x &&& (x - 1)) ^^^ x) ≤ 1 := by
  simp only [popcount, popcount.go]
  bv_decide

/-
bv_decide is developed primarily by Henrik Boving,
based on a verified LRAT proof checker developed by
Josh Clune during internship at AWS.

Integrates external SAT-solvers (cadical) and verifies
the resulting LRAT certificate with a verified checker.

Simplify → Reflect → Bit-blast → AIG → CNF → SAT-solver → LRAT Proof → Verified checker

Can store the LRAT proof (to save time).
Can produce counterexamples.
-/
