/-
# Definitions: Nested well-founded recursion
-/

inductive Tree (α : Type) where
  | leaf : α → Tree α
  | node : Array (Tree α) → Tree α

def Tree.map {α β} (f : α → β) : Tree α → Tree β
  | .leaf x => .leaf (f x)
  | .node ts => .node (Array.map (Tree.map f) ts)

-- Extensible:

def Tree.map' {α β} [SizeOf α]: (t : Tree α) → (f : (x : α) → sizeOf x < sizeOf t → β) → Tree β
  | .leaf x, f => .leaf <| f x (by simp)
  | .node ts, f => .node <| ts.attach.map fun ⟨t, ht⟩ =>
    Tree.map' t fun x hx =>
      f x (by have := Array.sizeOf_lt_of_mem ht; grind [node.sizeOf_spec])

theorem Tree.map_eq_map' {α β} [SizeOf α] (f : α → β) (t : Tree α) :
    Tree.map f (wfParam t) = Tree.map' t (fun x _ => f (wfParam x)) := by
  unfold wfParam; fun_induction Tree.map <;> simp [Tree.map'] <;> grind

inductive TreeTree (α : Type) where
  | leaf : α → TreeTree α
  | node : Tree (Tree (TreeTree α)) → TreeTree α

attribute [wf_preprocess] Tree.map_eq_map'

def TreeTree.map {α β} (f : α → β) : TreeTree α → TreeTree β
  | .leaf x => .leaf (f x)
  | .node ts => .node (Tree.map (Tree.map (TreeTree.map f)) ts)
