/-
# Tactics -- grind

`grind` brings SMT-inspired techniques natively to Lean,
no encoding and no external tools needed.
-/

/- Core idea: A white board of equivalences -/

example (P : Nat → Nat → Prop) (g : Nat → Nat) (a b : Nat)
    (h1 : ∀ x, P x x) (h2: ∀ x, g (g x) = x) (h3 : g b = a) :
    P (g a) b := by
  intros; grind

-- (clear h3 to show diagnostis)

/- API can come with annotations -/

def f n := if n = 2025 then "yay" else "nay"

theorem f_2025 : f 2025 = "yay" := by rfl

example : f (1^3 + 2^3 + 3^3 + 4^3 + 5^3 + 6^3 + 7 ^3 + 8^3 + 9^3) = "yay" := by
  sorry

/- many variants to control the activating patterns -/

/-
Additionally, satellite solvers read from and write to the white board:
* linear integer arithmetic (“cutsat”), subsuming omega
* linear arithmetic (e.g. reals)
* commutative rings and fields
* AC
* you can write your own!
-/

example : 2 ∣ a + 1 → 2 ∣ b + a → ¬ 2 ∣ b + 2 * a := by grind

example [Lean.Grind.CommRing α] (a b c : α)
  : a + b + c = 3 →
    a^2 + b^2 + c^2 = 5 →
    a^3 + b^3 + c^3 = 7 →
    a^4 + b^4 + c^4 = 9 := by
  grind

example (a b c : Nat) : max a (max b c) = max (max b 0) (max a c) := by
  grind only
