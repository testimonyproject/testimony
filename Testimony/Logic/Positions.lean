import Testimony.Logic.TruthTable

/-!
# Testimony.Logic.Positions — positions set as truth tables, and where they part

A debate is often a quarrel over a few yes-or-no questions about one person.
Did the thief on the cross believe? Was he baptised? Did he desire baptism? Was
he justified? Each side answers with rules: Trent says that no one is justified
without the water or the desire for it, the Reformed that whoever believes is
justified. Set every way the questions could be answered as a row, and each
side's rules strike some rows and allow the rest. Two sides then agree exactly
when they allow the same rows, and they part at the rows one allows and the
other strikes.

A `PositionTable` is that, written down: the claims, one column each; the tests
every side holds (`shared`); and the positions, each a name, who holds it, and
its own tests, every test with the `Source` it rests on. For every pair of
positions the library computes how they stand (`Standing`):

* **the same**: each allows exactly the rows the other allows;
* **narrower** or **wider**: every row one allows, the other allows too, and
  the other allows more;
* **overlapping**: each allows a row the other strikes, and some row both allow;
* **apart**: no row passes both, so the two cannot be held together.

Each standing is a fact of logic, not of counting rows. A position that allows
only rows another allows *entails* every test of the other (`entails_of_within`),
by the table's own theorem (`TruthTable.entails_of_checked`); a row one allows
and the other strikes is a countermodel, so it does not
(`not_entails_of_not_within`); and positions that share no row have no model
together (`not_satisfiable_of_apart`). The page reads the standing in words,
and names the rows where each pair parts, so a reader can find them.

The tests are written by hand from each side's cited words, so the matrix is as
true as those tests; whether a test says what its holder says is a reader's
check, made when the claims are read back, and not one the matrix can make.

An argument declares the table and proves what it settles (`Settles`) by
`decide +kernel`: the rows each position allows and every pair's standing,
written out in the theorem's statement, so the kernel checks each entry and
`settles_sound` makes each standing the fact of logic it names. The page and the
pinned report (`Settlement.report`) are read from that statement, not computed
again beside it. Sola fide's tables of the thief and baptism and of faith and
charity are the first.
-/

namespace Testimony.Logic

variable {α : Type} [DecidableEq α]

/-- One side of a debate, as a truth table reads it: its name, who holds it, in
words, and the tests it adds to those every side holds. -/
structure Position (α : Type) where
  /-- The position's name, as a page heads its column ("Trent"). -/
  name : String
  /-- Who holds it and where, in words ("the Council of Trent, Session VI"). -/
  holder : String
  /-- The tests this position adds to the shared ones, each with its source. -/
  tests : List (TableColumn α)

/-- **Positions set as truth tables**: the claims, one column each; the tests
every position holds; and the positions, each with its own tests. -/
structure PositionTable (α : Type) where
  /-- The claims, one column each, in order. -/
  claims : List (TableClaim α)
  /-- The tests every position holds. -/
  shared : List (TableColumn α)
  /-- The positions, in the order a page lists them. -/
  positions : List (Position α)

/-- How two positions stand to each other, row by row. -/
inductive Standing
  /-- Each allows exactly the rows the other allows. -/
  | same
  /-- Every row the first allows, the second allows, and the second allows more. -/
  | narrower
  /-- Every row the second allows, the first allows, and the first allows more. -/
  | wider
  /-- Each allows a row the other strikes, and some row passes both. -/
  | overlapping
  /-- No row passes both: the two cannot be held together. -/
  | apart
  deriving DecidableEq, Repr

namespace Standing

/-- The standing in words, with the two names in place. -/
def words (s : Standing) (a b : String) : String :=
  match s with
  | .same => a ++ " and " ++ b ++ " allow exactly the same rows."
  | .narrower => a ++ " allows only rows that " ++ b ++ " allows, and " ++ b ++ " allows more."
  | .wider => b ++ " allows only rows that " ++ a ++ " allows, and " ++ a ++ " allows more."
  | .overlapping => a ++ " and " ++ b ++
      " can be held together, and each allows rows the other strikes."
  | .apart => a ++ " and " ++ b ++ " cannot be held together: no row passes both."

end Standing

/-- **How one pair of positions stands**, as the report and the page give it: the
two names, the standing, the rows both allow, and the rows each allows that the
other strikes, numbered as the table numbers them. -/
structure PairStanding where
  /-- The first position's name. -/
  first : String
  /-- The second position's name. -/
  second : String
  /-- How they stand. -/
  standing : Standing
  /-- The rows both allow. -/
  both : List Nat
  /-- The rows the first allows and the second strikes. -/
  onlyFirst : List Nat
  /-- The rows the second allows and the first strikes. -/
  onlySecond : List Nat
  deriving DecidableEq, Repr

/-- **What a table of positions settles**: the rows each position allows, by
its name, and how each pair stands. An argument writes it out in full, and a
theorem that the table settles it (`PositionTable.Settles`) has the kernel check
every entry. -/
structure Settlement where
  /-- Each position's name and the rows it allows, numbered from 1. -/
  allows : List (String × List Nat)
  /-- How each pair of positions stands, each pair once, in the table's order. -/
  pairs : List PairStanding
  deriving DecidableEq, Repr

namespace PositionTable

/-- A column that no row passes, so a table that "derives" it has no allowed
row. -/
def nothing : TableColumn α := { label := "⊥", words := "Nothing.", formula := .falsum }

/-- Every test a position holds: the shared tests, then its own. -/
def testsOf (t : PositionTable α) (p : Position α) : List (TableColumn α) := t.shared ++ p.tests

/-- A position's tests, as a premise list. -/
def premisesOf (t : PositionTable α) (p : Position α) : List (Formula α) :=
  (t.testsOf p).map (·.formula)

/-- **A position as its own truth table**: the claims, and its tests. -/
def tableOf (t : PositionTable α) (p : Position α) : TruthTable α :=
  { claims := t.claims, tests := t.testsOf p, follows := [] }

/-- **One position heard against another**: the first's tests as the tests, and
the second's as what is to follow. It is checked exactly when every row the
first allows passes every test of the second. -/
def under (t : PositionTable α) (p q : Position α) : TruthTable α :=
  { claims := t.claims, tests := t.testsOf p, follows := t.testsOf q }

/-- **Two positions heard together**: both sets of tests, and nothing to follow
but a contradiction. It is checked exactly when no row passes both. -/
def joint (t : PositionTable α) (p q : Position α) : TruthTable α :=
  { claims := t.claims, tests := t.testsOf p ++ t.testsOf q, follows := [nothing] }

/-- Whether every row `p` allows, `q` allows. -/
def within (t : PositionTable α) (p q : Position α) : Bool := (t.under p q).derives

/-- Whether no row passes both `p` and `q`. -/
def apart (t : PositionTable α) (p q : Position α) : Bool := (t.joint p q).derives

/-- The rows `p` allows, numbered from 1. -/
def allowedRows (t : PositionTable α) (p : Position α) : List Nat :=
  ((t.tableOf p).rows.zipIdx.filter fun (r, _) => (t.tableOf p).allowed r).map (·.2 + 1)

/-- **How `p` stands to `q`**, computed from the two tests of entailment and
the test of a shared row. -/
def standing (t : PositionTable α) (p q : Position α) : Standing :=
  if t.apart p q then .apart
  else match t.within p q, t.within q p with
    | true, true => .same
    | true, false => .narrower
    | false, true => .wider
    | false, false => .overlapping

/-- **One pair, as the report gives it.** -/
def pair (t : PositionTable α) (p q : Position α) : PairStanding :=
  let a := t.allowedRows p
  let b := t.allowedRows q
  { first := p.name, second := q.name, standing := t.standing p q
  , both := a.filter (b.contains ·)
  , onlyFirst := a.filter (!b.contains ·)
  , onlySecond := b.filter (!a.contains ·) }

/-- **Every pair from a list of positions**, each once, in the order listed. -/
def pairsOf (t : PositionTable α) : List (Position α) → List PairStanding
  | [] => []
  | p :: ps => ps.map (t.pair p) ++ t.pairsOf ps

/-- **Every pair of the table's positions**, each once, in the order the table
lists them. -/
def pairs (t : PositionTable α) : List PairStanding := t.pairsOf t.positions

/-- Whether every test, shared or a position's own, is about the table's
claims. -/
def covers (t : PositionTable α) : Bool :=
  (t.shared ++ t.positions.flatMap (·.tests)).all fun c =>
    (atomsOf c.formula).all (t.claims.map (·.claim)).contains

/-- **A checked table of positions**: every test is about its own claims.
Decidable; proved by `decide +kernel`. -/
def Checked (t : PositionTable α) : Prop := t.covers = true

instance (t : PositionTable α) : Decidable t.Checked := by
  unfold Checked; infer_instance

/-- The standing in a few words, for a pinned report: "narrower than". -/
def _root_.Testimony.Logic.Standing.short : Standing → String
  | .same => "the same as"
  | .narrower => "narrower than"
  | .wider => "wider than"
  | .overlapping => "overlapping with"
  | .apart => "apart from"

/-- Row numbers for a pinned report, twelve to a line, each line indented. -/
def rowLines (ks : List Nat) : List String :=
  if ks.isEmpty then ["  none"]
  else (ks.toChunks 12).map fun c => "  " ++ ", ".intercalate (c.map toString)

/-- **What the table settles**, computed: the rows each position allows, and
every pair. -/
def settlement (t : PositionTable α) : Settlement :=
  { allows := t.positions.map fun p => (p.name, t.allowedRows p), pairs := t.pairs }

/-- **The table settles `s`**: it is checked, and `s` is exactly the rows each
position allows and how each pair stands. Decidable; an argument proves it by
`decide +kernel`, so every row number and every standing it writes out is
checked by the kernel, and `settles_sound` makes each standing the fact of logic
it names. -/
def Settles (t : PositionTable α) (s : Settlement) : Prop := t.Checked ∧ t.settlement = s

instance (t : PositionTable α) (s : Settlement) : Decidable (t.Settles s) := by
  unfold Settles; infer_instance

/-- The settlement a proof of `Settles` is about: what a page and a report read,
so that they set out only what the kernel checked. -/
def Settles.settlement {t : PositionTable α} {s : Settlement} (_ : t.Settles s) : Settlement := s

end PositionTable

/-- The report a checks module pins: the rows each position allows, then each
pair's standing and the rows where it parts, every line short enough to pin. -/
def Settlement.report (s : Settlement) : String :=
  "\n".intercalate <|
    s.allows.flatMap (fun (n, ks) => (n ++ " allows:") :: PositionTable.rowLines ks) ++
    s.pairs.flatMap fun pr =>
      (pr.first ++ " is " ++ pr.standing.short ++ " " ++ pr.second ++ ".") ::
        ("only " ++ pr.first ++ ":") :: PositionTable.rowLines pr.onlyFirst ++
        ("only " ++ pr.second ++ ":") :: PositionTable.rowLines pr.onlySecond

namespace PositionTable

section Sound

variable {t : PositionTable α} {p q : Position α}

/-- A test is about the table's claims when it is a shared test or one of a
listed position's own. -/
private theorem covers_testsOf (h : t.Checked) (hp : p ∈ t.positions) :
    ∀ c ∈ t.testsOf p, (atomsOf c.formula).all (t.claims.map (·.claim)).contains = true := by
  intro c hc
  refine List.all_eq_true.mp h c ?_
  rcases List.mem_append.mp hc with hc | hc
  · exact List.mem_append_left _ hc
  · exact List.mem_append_right _ (List.mem_flatMap.mpr ⟨p, hp, hc⟩)

/-- The table of one position heard against another is about its own claims. -/
theorem under_covers (h : t.Checked) (hp : p ∈ t.positions) (hq : q ∈ t.positions) :
    (t.under p q).covers = true := by
  refine List.all_eq_true.mpr fun c hc => ?_
  rcases List.mem_append.mp hc with hc | hc
  · exact covers_testsOf h hp c hc
  · exact covers_testsOf h hq c hc

/-- The table of two positions heard together is about its own claims. -/
theorem joint_covers (h : t.Checked) (hp : p ∈ t.positions) (hq : q ∈ t.positions) :
    (t.joint p q).covers = true := by
  refine List.all_eq_true.mpr fun c hc => ?_
  rcases List.mem_append.mp hc with hc | hc
  · rcases List.mem_append.mp hc with hc | hc
    · exact covers_testsOf h hp c hc
    · exact covers_testsOf h hq c hc
  · obtain rfl : c = nothing := List.mem_singleton.mp hc
    rfl

/-- **What one position allows only where another does, it entails.** If every
row `p` allows passes `q`'s tests, then `p`'s tests entail each of `q`'s, over
every valuation. -/
theorem entails_of_within (h : t.Checked) (hp : p ∈ t.positions) (hq : q ∈ t.positions)
    (hw : t.within p q = true) : ∀ c ∈ t.testsOf q, Entails (t.premisesOf p) c.formula :=
  TruthTable.entails_of_checked ⟨under_covers h hp hq, hw⟩

/-- **A row one position allows and another strikes is a countermodel.** If
some row `p` allows fails a test of `q`, then `p`'s tests do not entail all of
`q`'s. -/
theorem not_entails_of_not_within (hw : t.within p q = false) :
    ¬ ∀ c ∈ t.testsOf q, Entails (t.premisesOf p) c.formula :=
  TruthTable.not_entails_of_not_derives hw

/-- **Positions that share no row cannot be held together**: their tests,
heard together, have no model. -/
theorem not_satisfiable_of_apart (h : t.Checked) (hp : p ∈ t.positions)
    (hq : q ∈ t.positions) (ha : t.apart p q = true) :
    ¬ Satisfiable (t.premisesOf p ++ t.premisesOf q) := by
  classical
  intro hs
  have hent := TruthTable.entails_of_checked (t := t.joint p q) ⟨joint_covers h hp hq, ha⟩
    nothing (List.mem_singleton_self _)
  obtain ⟨w, hw⟩ := satisfiable_iff.mp hs
  have hprem : ∀ φ ∈ (t.joint p q).premises, w ⊧ φ := by
    intro φ hφ
    apply hw
    simpa [TruthTable.premises, joint, premisesOf, List.map_append] using hφ
  have hb : ∀ a, w a ↔ decide (w a) = true := fun a => by simp
  have := (models_iff_holdsB hb nothing.formula).mp (entails_iff.mp hent w hprem)
  simp [nothing, holdsB] at this

/-- **Positions that are not apart can be held together**: some row passes both,
and it is a model of their tests together. -/
theorem satisfiable_of_not_apart (ha : t.apart p q = false) :
    Satisfiable (t.premisesOf p ++ t.premisesOf q) := by
  classical
  by_contra hs
  apply TruthTable.not_entails_of_not_derives ha
  intro c _
  have := entails_of_unsatisfiable hs c.formula
  simpa [TruthTable.premises, joint, premisesOf, List.map_append] using this

/-- **What a standing says in logic**, of `p` and `q`: the same, when each
entails every test of the other; narrower, when the first entails the second's
tests and not the reverse; wider, the converse; overlapping, when neither
entails the other and they can be held together; apart, when they cannot. -/
def Means (t : PositionTable α) (p q : Position α) : Standing → Prop
  | .same => (∀ c ∈ t.testsOf q, Entails (t.premisesOf p) c.formula) ∧
      (∀ c ∈ t.testsOf p, Entails (t.premisesOf q) c.formula)
  | .narrower => (∀ c ∈ t.testsOf q, Entails (t.premisesOf p) c.formula) ∧
      ¬ (∀ c ∈ t.testsOf p, Entails (t.premisesOf q) c.formula)
  | .wider => ¬ (∀ c ∈ t.testsOf q, Entails (t.premisesOf p) c.formula) ∧
      (∀ c ∈ t.testsOf p, Entails (t.premisesOf q) c.formula)
  | .overlapping => ¬ (∀ c ∈ t.testsOf q, Entails (t.premisesOf p) c.formula) ∧
      ¬ (∀ c ∈ t.testsOf p, Entails (t.premisesOf q) c.formula) ∧
      Satisfiable (t.premisesOf p ++ t.premisesOf q)
  | .apart => ¬ Satisfiable (t.premisesOf p ++ t.premisesOf q)

/-- **The standing is sound.** For two positions of a checked table, the
standing computed from the rows is the fact of logic it names (`Means`). -/
theorem standing_sound (h : t.Checked) (hp : p ∈ t.positions) (hq : q ∈ t.positions) :
    t.Means p q (t.standing p q) := by
  unfold standing
  by_cases ha : t.apart p q = true
  · simp only [ha, if_true]
    exact not_satisfiable_of_apart h hp hq ha
  · have ha' : t.apart p q = false := by simpa using ha
    simp only [ha', Bool.false_eq_true, if_false]
    cases hpq : t.within p q <;> cases hqp : t.within q p <;> simp only
    · exact ⟨not_entails_of_not_within hpq, not_entails_of_not_within hqp,
        satisfiable_of_not_apart ha'⟩
    · exact ⟨not_entails_of_not_within hpq, entails_of_within h hq hp hqp⟩
    · exact ⟨entails_of_within h hp hq hpq, not_entails_of_not_within hqp⟩
    · exact ⟨entails_of_within h hp hq hpq, entails_of_within h hq hp hqp⟩

/-- Every pair a list of positions gives is the pair of two of them. -/
theorem mem_pairsOf : ∀ {ps : List (Position α)} {pr : PairStanding},
    pr ∈ t.pairsOf ps → ∃ a ∈ ps, ∃ b ∈ ps, t.pair a b = pr
  | [], _, h => by simp [pairsOf] at h
  | a :: ps, pr, h => by
    simp only [pairsOf, List.mem_append, List.mem_map] at h
    rcases h with ⟨b, hb, rfl⟩ | h
    · exact ⟨a, by simp, b, by simp [hb], rfl⟩
    · obtain ⟨c, hc, d, hd, e⟩ := mem_pairsOf h
      exact ⟨c, by simp [hc], d, by simp [hd], e⟩

/-- **Every standing a settled table writes out is a fact of logic.** If a
table settles `s`, then for each pair `s` lists there are two positions of the
table, with those names, that stand to each other as the pair says, in the
sense of `Means`: an entailment for "narrower", two countermodels and a shared
model for "overlapping", no model for "apart". -/
theorem settles_sound {s : Settlement} (h : t.Settles s) :
    ∀ pr ∈ s.pairs, ∃ a ∈ t.positions, ∃ b ∈ t.positions,
      a.name = pr.first ∧ b.name = pr.second ∧ t.Means a b pr.standing := by
  obtain ⟨hc, rfl⟩ := h
  intro pr hpr
  obtain ⟨a, ha, b, hb, rfl⟩ := mem_pairsOf hpr
  exact ⟨a, ha, b, hb, rfl, rfl, standing_sound hc ha hb⟩

end Sound

/-! ### Common ground

A reader often asks less than how two positions stand: can these sides agree on
anything at all, and can they agree about this case? A group of positions has
*common ground* when some row passes every test any of them holds, and *none*
when no row does. A question narrows it: given the thief confessed, had no water
and was saved, is there a row the group all allows? The question is written as
columns (`given`), each with a label and its words, so the prose can say what was
asked. For two positions and no question, no common ground is the standing
"apart".

Each claim is stated as a theorem an argument proves by `decide +kernel`, with a
docstring that gives the rationale, so the page states it and cites it. Common
ground names its row, which `commonGround_sound` makes a model of every test
together; no common ground is proved, by `noCommonGround_sound`, to leave the
tests together with no model at all, over every valuation, not only the rows. -/

/-- **A group of positions heard together on a question**: the shared tests,
every test of each position in `ps`, and the columns of `given`, with nothing to
follow but a contradiction. -/
def groupOf (t : PositionTable α) (ps : List (Position α)) (given : List (TableColumn α)) :
    TruthTable α :=
  { claims := t.claims, tests := t.shared ++ ps.flatMap (·.tests) ++ given
  , follows := [nothing] }

/-- Every test the group holds, and the question, as one premise list. -/
def premisesOfAll (t : PositionTable α) (ps : List (Position α))
    (given : List (TableColumn α)) : List (Formula α) :=
  (t.groupOf ps given).premises

/-- **No common ground**: every test is about the table's claims, and no row
passes every test of every position in `ps` together with the question `given`.
Decidable; proved by `decide +kernel`, so the kernel reads every row. -/
def NoCommonGround (t : PositionTable α) (ps : List (Position α))
    (given : List (TableColumn α) := []) : Prop :=
  (t.groupOf ps given).Checked

instance (t : PositionTable α) (ps : List (Position α)) (given : List (TableColumn α)) :
    Decidable (t.NoCommonGround ps given) := by
  unfold NoCommonGround; infer_instance

/-- **Common ground, at row `k`**: row `k` (numbered from 1) passes every test of
every position in `ps`, and the question `given`. Decidable; proved by
`decide +kernel`. -/
def CommonGround (t : PositionTable α) (ps : List (Position α)) (k : Nat)
    (given : List (TableColumn α) := []) : Prop :=
  (t.groupOf ps given).allowedRow k = true

instance (t : PositionTable α) (ps : List (Position α)) (k : Nat)
    (given : List (TableColumn α)) : Decidable (t.CommonGround ps k given) := by
  unfold CommonGround; infer_instance

/-- **Common ground is a model.** If row `k` passes the group's tests and the
question, the tests and the question can all be true at once: the row is a
reading on which every position in the group holds. -/
theorem commonGround_sound {t : PositionTable α} {ps : List (Position α)} {k : Nat}
    {given : List (TableColumn α)} (h : t.CommonGround ps k given) :
    Satisfiable (t.premisesOfAll ps given) :=
  TruthTable.satisfiable_of_allowedRow h

/-- **No common ground means no model.** If no row passes the group's tests and
the question, then no valuation at all makes them true together: the positions
cannot all be held on that question, whatever else is true. -/
theorem noCommonGround_sound {t : PositionTable α} {ps : List (Position α)}
    {given : List (TableColumn α)} (h : t.NoCommonGround ps given) :
    ¬ Satisfiable (t.premisesOfAll ps given) := by
  classical
  intro hs
  have hent := TruthTable.entails_of_checked h nothing (List.mem_singleton_self _)
  obtain ⟨w, hw⟩ := satisfiable_iff.mp hs
  have hb : ∀ a, w a ↔ decide (w a) = true := fun a => by simp
  have := (models_iff_holdsB hb nothing.formula).mp (entails_iff.mp hent w hw)
  simp [nothing, holdsB] at this

end PositionTable

end Testimony.Logic
