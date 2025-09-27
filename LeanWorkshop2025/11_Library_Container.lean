/-
# Library: container types

The standard library offers a variety of container types,
with a verified API systematically developed for consistency,
completeness and efficiency (e.g. mutable updates).
-/

import Std -- ← many goodies in here

-- Hash-based containers

section

variable {α : Type} [BEq α] [Hashable α]
variable {β : Type}
variable {γ : α → Type}

#check Std.HashSet α
#check Std.HashMap α β
#check Std.DHashMap α γ
#check Std.ExtHashSet α
#check Std.ExtHashMap α β
#check Std.ExtDHashMap α γ

end

-- Tree-based containers

section

variable {α : Type} [Ord α]
variable {β : Type}
variable {γ : α → Type}

#check Std.TreeSet α
#check Std.TreeMap α β
#check Std.DTreeMap α γ
#check Std.ExtTreeSet α
#check Std.ExtTreeMap α β
#check Std.ExtDTreeMap α γ

end

-- Reference: https://lean-lang.org/doc/reference/latest/Basic-Types/Maps-and-Sets/#maps
