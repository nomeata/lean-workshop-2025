/-
# The module system

(As of now still under `-Dexperimental.module=true`.)

Private declarations are properly private
  → better information hiding, more stable interfaces, better recompilation avoidance.
-/

module -- important keyword

import Std.Data.HashSet
import Std.Data.TreeSet

-- private by default
theorem a_private_theorem (m : Std.HashSet String) : m = m := by rfl

-- public is opt-in
#guard_msgs(drop error) in -- remove
public theorem a_public_theorem (m : Std.HashSet String) : m = m := by rfl

-- #print a_public_theorem
-- #with_exporting #print a_public_theorem

-- for definitions, we also have `@[expose]`

def a_private_def : Std.TreeSet String :=
  .insert {} "hello"

#guard_msgs(drop error) in -- remove
public def a_public_def : Std.TreeSet String :=
  .insert a_private_def "hello"

#guard_msgs(drop error) in -- remove
@[expose] public def another_public_def : Std.TreeSet String :=
  .insert a_private_def "hello"

/-

Recompilation avoidance demo!

There is more:
* `import all`
* another layer for `meta` definitions and imports
-/
