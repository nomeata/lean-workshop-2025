/-
# Tactic usability
-/

/-
## Suggestions in error messages
-/

structure S where
  fieldA : Nat
  fieldB : Nat

#guard_msgs(drop error) in -- remove
def v : S := { fieldA := 24 }

#guard_msgs(drop error) in -- remove
def List_all (xs : List Bool) : Bool :=
  xs.foldl (aintit := true) (fun acc x => acc && x)

#guard_msgs(drop warning) in -- remove
example : True := by simp [Nat.add_comm]

/-
## better error messages in general
-/

#guard_msgs(drop error) in -- remove
example (h : true = false) (A : (b : Bool) → if b then Prop else Nat) : A true :=
  by rw [h]

/-
## Tactic configuration syntax
-/

axiom P : Nat → Prop
axiom f : Nat → Nat
@[simp] axiom f_p : ∀ n, P n → f n = n

example (xs : List { n : Nat // P n }) :
    xs.map (fun ⟨n,_⟩ => f n) = xs.unattach := by
  -- before:
  -- simp (config := {contextual := true})
  simp +contextual
