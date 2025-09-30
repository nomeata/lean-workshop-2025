/-
# Library: iterators

Uniform abstraction for data that can be iterated over
(possibly ad infinitum),
with a focus on convenience and efficiency.
-/

import Std.Data.Iterators

/-- info: [1, 2, 3].iter : Std.Iter Nat -/
#guard_msgs in
#check [1, 2, 3].iter

/-- info: 12 -/
#guard_msgs in
#eval [1, 2, 3].iter |>.map (· * 2) |>.fold (init := 0) (· + ·)
