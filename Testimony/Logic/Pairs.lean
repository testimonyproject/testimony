import Mathlib.Data.List.Defs
import Lean

/-!
# Testimony.Logic.Pairs — a table of pairs, written as the sets it is made of

A dispute's defeat table is a list of pairs: `(i, j)` when `i` defeats `j`.
Most defeats in the library are returned, and most run between two sides, so
written pair by pair the table says every pair twice and every side's members
over and over. The Reformation's table is fifty-six pairs, and it is two
statements: Luther, Calvin, Calvin's letter to Farel and the answer proposed
here each meet the Confutation, Cajetan, Sadoleto and Contarini, both ways; and
the Confutation and Eck each meet Melanchthon, Tyndale, the Augsburg
Confession, the *Apology*, Barnes and Zwingli, both ways.

`Pairs.holds both oneWay i j` says that: `(i, j)` or `(j, i)` is in `both`,
which is written as products `A ×ˢ B` (every member of A paired with every
member of B), or `(i, j)` is one of the pairs that run one way only.
`declare_dispute` states its defeat table in this form: as its source writes it,
with `both A × B, … oneWay [...]`, or, from a list, as `Pairs.compact` finds it.
Either way the kernel checks every cell of it.
-/

namespace Testimony.Logic.Pairs

/-- A pair in a table given as the pairs that run both ways and those that run
one way only: `(i, j)` or `(j, i)` is in `both`, or `(i, j)` is in `oneWay`. -/
def holds {ι : Type} (both oneWay : List (ι × ι)) (i j : ι) : Prop :=
  (i, j) ∈ both ∨ (j, i) ∈ both ∨ (i, j) ∈ oneWay

instance {ι : Type} [DecidableEq ι] (both oneWay : List (ι × ι)) (i j : ι) :
    Decidable (holds both oneWay i j) := by
  unfold holds; infer_instance

open Lean in
/-- **A table of pairs, set out compactly**: the pairs that run both ways, as
products `A × B`, and the pairs that run one way only, as they are.

The products are found greedily: for each party, the parties it meets both
ways, and every party that meets all of them; the product that covers most
pairs not yet covered is taken, less any member none of whose pairs is new,
until none is left. Each product holds only pairs that run both ways, so the
products and the one-way pairs together say exactly what the list says; the
kernel checks that again, cell by cell, wherever the form is stated. Each
product is written with its smaller set first. `none` when no pair runs both
ways, or the products would be no shorter than the list. -/
def compact (ps : List (Name × Name)) :
    Option (List (List Name × List Name) × List (Name × Name)) := Id.run do
  let both := ps.filter fun (a, b) => ps.contains (b, a)
  let oneWay := ps.filter fun (a, b) => !ps.contains (b, a)
  let verts := (ps.flatMap fun (a, b) => [a, b]).eraseDups
  let meets (v w : Name) : Bool := both.contains (v, w)
  let mut remaining := both
  let mut prods : Array (List Name × List Name) := #[]
  for _ in [0 : both.length + 1] do
    if remaining.isEmpty then break
    let mut best : Option (List Name × List Name × Nat) := none
    for u in verts do
      let bs := verts.filter (meets u)
      if bs.isEmpty then continue
      let as := verts.filter fun v => bs.all (meets v)
      let new := (remaining.filter fun (a, b) => as.contains a && bs.contains b).length
      match best with
      | some (_, _, n) => if new > n then best := some (as, bs, new)
      | none => if new > 0 then best := some (as, bs, new)
    let some (as, bs, _) := best | return none
    -- Leave out a member whose every pair is already covered, so products
    -- overlap as little as they can.
    let isNew (a b : Name) := remaining.contains (a, b)
    let as := as.filter fun a => bs.any (isNew a)
    let bs := bs.filter fun b => as.any (isNew · b)
    prods := prods.push (if bs.length < as.length then (bs, as) else (as, bs))
    remaining := remaining.filter fun (a, b) =>
      !((as.contains a && bs.contains b) || (as.contains b && bs.contains a))
  if both.isEmpty || !remaining.isEmpty || 2 * prods.size ≥ both.length / 2 then return none
  return some (prods.toList, oneWay)

open Lean in
#guard (compact [(`a, `x), (`x, `a), (`b, `x), (`x, `b), (`a, `y), (`y, `a),
    (`b, `y), (`y, `b), (`c, `a)]) ==
  some ([([`a, `b], [`x, `y])], [(`c, `a)])
open Lean in
#guard compact [(`a, `x), (`c, `a)] == none

/-- The form checked on a small table: two sides, each member of one meeting
each member of the other both ways, and one pair that runs one way. -/
example : ∀ i j : Fin 5, holds ([0, 1] ×ˢ [2, 3]) [(4, 0)] i j ↔
    (i, j) ∈ [(0, 2), (2, 0), (0, 3), (3, 0), (1, 2), (2, 1), (1, 3), (3, 1), (4, 0)] := by
  decide

end Testimony.Logic.Pairs
