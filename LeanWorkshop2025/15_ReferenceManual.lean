/-
# Reference manual

So much to learn about -- finally there is a reference manual!
        <https://lean-lang.org/doc/reference/latest>

* interactive
* automatically checked and kept up-to-date
* built using Verso, a Lean library to write
  documentation, blog posts, books, etc.

-/

/- Named error explanation -/

#guard_msgs(drop error) in -- remove
def seconds : List (List α) → List α
  | [] => []
  | _ :: xss => seconds xss
  | (_ :: x :: _) :: xss => x :: seconds xss
