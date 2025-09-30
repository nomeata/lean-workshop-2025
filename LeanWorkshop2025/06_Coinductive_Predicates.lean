/-
# Definitions: Coinductive predicates
-/

/--
Starting points of infinite sequences in `R`,
defined coinductively
-/
def infseq {α} (R : α → α → Prop) : α → Prop :=
  fun x => ∃ y, R x y ∧ infseq R y
coinductive_fixpoint

theorem cycle_infseq {R : α → α → Prop} :
    ∀ x, R x x → infseq R x := by
  apply infseq.coinduct R (λ m => R m m)
  intro x hRxx
  apply Exists.intro x
  exact ⟨hRxx, hRxx⟩

/-
-- Coming soon: convenient `coinductive` syntax

coinductive infseq' {α} (R : α → α → Prop) : α → Prop
  | step (hR : R x y) (hinf : infseq' R y) : infseq' R x

-/
