/-
# Tactics -- bv_decide
-/

import Std.Tactic.BVDecide

def popcount_spec (x : UInt32) : UInt32 :=
  go x 0 32
where
  go (x pop : UInt32) : Nat → UInt32
  | 0 => pop
  | n + 1 => go (x >>> 1) (pop + (x &&& 1)) n

/--
popcount implementation from Hacker's Delight
Second Edition, by Henry S. Warren, Jr.  Figure 5-2 on p. 82.
-/
def popcount (x : UInt32) : UInt32 := Id.run do
  let mut x := x - ((x >>> 1) &&& 0x55555555)
  x := (x &&& 0x33333333 : UInt32) + ((x >>> 2) &&& 0x33333333)
  x := (x + (x >>> 4)) &&& 0x0F0F0F0F
  x := x + (x >>> 8)
  x := x + (x >>> 16)
  return x &&& 0x0000003F

example : popcount_spec x = popcount x := by
  simp only [popcount_spec, popcount_spec.go, popcount, Id.run, pure]
  bv_decide

/-
bv_decide is developed primarily by Henrik Boving,
based on a verified LRAT proof checker developed by
Josh Clune during internship at AWS.

Integrates external SAT-solvers (cadical) and verifies
the resulting LRAT certificate with a verified checker.

Simplify → Reflect → Bit-blast → AIG → CNF
  → SAT-solver → LRAT Proof → Verified checker

Can store the LRAT proof (to save time).
Can produce counterexamples.
-/
