import Testimony.Checks.Standings

/-!
# Testimony.Checks.StandingCases — what the standings must find, and must not

Three cases over one person and three questions: does he believe (B), is he
baptised (W), is he justified (J)?

* **The near miss**, which a careless comparison would flag: two positions
  that say the same thing in different words. "Whoever believes is justified"
  and "whoever is not justified does not believe" are written differently and
  allow the same rows, so they stand as the same (`sameInOtherWords`).
* **The case it must find**: a position that says faith is enough, and one that
  says no one is justified without the water. They can be held together, and
  each allows a row the other strikes; the believer who is not baptised parts
  them (`faithAgainstWater`).
* **The inputs the build must refuse**: a table whose test is about a claim it
  has no column for (`untabled`), and a table no theorem settles
  (`Unsettled.leftOpen`), whose standings the kernel has therefore not checked.
  `#check_standings` fails on each, with a message that says what to fix.

Each case is a theorem the kernel decides, so a change to how standings are
computed that moves any of them fails the build.
-/

namespace Testimony.Checks.StandingCases

open Testimony Testimony.Logic

/-- The three questions, and one the refused table forgets to give a column. -/
inductive Q
  /-- He believes. -/
  | believes
  /-- He is baptised with water. -/
  | baptised
  /-- He is justified. -/
  | justified
  /-- He is saved: no table below gives it a column. -/
  | saved
  deriving DecidableEq, Repr

/-- The cases' source: the library's own proposal; they argue nothing. -/
def caseSource : Source :=
  { primary := .proposal "A case of the library's own, for its checks; it argues nothing."
  , tradition := .adversarialTrial
  , confidence := .plausible }

/-- The three columns. -/
def columns : List (TableClaim Q) :=
  [⟨.believes, "Believes", "B"⟩, ⟨.baptised, "Baptised", "W"⟩, ⟨.justified, "Justified", "J"⟩]

/-- A test with the cases' source. -/
def test (label words : String) (φ : Formula Q) : TableColumn Q :=
  { label, words, formula := φ, source := some caseSource }

/-- Faith is enough, said forwards. -/
def faithEnough : Position Q :=
  { name := "Faith enough", holder := "the case's first reader"
  , tests := [test "①" "Whoever believes is justified." (p .believes ➝ p .justified)] }

/-- Faith is enough, said backwards: the same rows. -/
def faithEnoughBackwards : Position Q :=
  { name := "Faith enough, backwards", holder := "the case's second reader"
  , tests := [test "②" "Whoever is not justified does not believe."
      (notP .justified ➝ notP .believes)] }

/-- No one is justified without the water. -/
def waterNeeded : Position Q :=
  { name := "Water needed", holder := "the case's third reader"
  , tests := [test "③" "Whoever is justified was baptised." (p .justified ➝ p .baptised)] }

/-- **The near miss**: two positions in different words, with the same rows. -/
def sameInOtherWords : PositionTable Q :=
  { claims := columns, shared := [], positions := [faithEnough, faithEnoughBackwards] }

/-- **The case to find**: faith enough, against the water needed. -/
def faithAgainstWater : PositionTable Q :=
  { claims := columns, shared := [], positions := [faithEnough, waterNeeded] }

/-- **The near miss, settled**: each reading allows rows 1, 3, 5, 6, 7 and 8, so
they stand as the same, and neither allows a row the other strikes. -/
theorem same_in_other_words_settled : sameInOtherWords.Settles
    { allows :=
        [("Faith enough", [1, 3, 5, 6, 7, 8]), ("Faith enough, backwards", [1, 3, 5, 6, 7, 8])]
      pairs :=
        [⟨"Faith enough", "Faith enough, backwards", .same, [1, 3, 5, 6, 7, 8], [], []⟩] } := by
  decide +kernel

/-- **The case to find, settled**: faith enough allows rows 1, 3, 5, 6, 7 and 8,
the water needed rows 1, 2, 4, 5, 6 and 8; they overlap, and part at rows 3 and
7 on one side and 2 and 4 on the other. -/
theorem faith_against_water_settled : faithAgainstWater.Settles
    { allows := [("Faith enough", [1, 3, 5, 6, 7, 8]), ("Water needed", [1, 2, 4, 5, 6, 8])]
      pairs :=
        [⟨"Faith enough", "Water needed", .overlapping, [1, 5, 6, 8], [3, 7], [2, 4]⟩] } := by
  decide +kernel

/-- The near miss stands as the same, not as a conflict. -/
theorem same_in_other_words :
    sameInOtherWords.standing faithEnough faithEnoughBackwards = .same := by decide +kernel

/-- So each entails the other's test. -/
theorem same_in_other_words_entail :
    (∀ c ∈ sameInOtherWords.testsOf faithEnoughBackwards,
      Entails (sameInOtherWords.premisesOf faithEnough) c.formula) ∧
    (∀ c ∈ sameInOtherWords.testsOf faithEnough,
      Entails (sameInOtherWords.premisesOf faithEnoughBackwards) c.formula) := by
  have h := PositionTable.standing_sound (t := sameInOtherWords) (p := faithEnough)
    (q := faithEnoughBackwards) (by decide +kernel) (by simp [sameInOtherWords])
    (by simp [sameInOtherWords])
  rw [same_in_other_words] at h
  exact h

/-- The case to find overlaps: each allows a row the other strikes. -/
theorem faith_against_water :
    faithAgainstWater.standing faithEnough waterNeeded = .overlapping := by decide +kernel

/-- The rows where they part. Faith enough alone allows row 3, the believer
justified unbaptised, and row 7, which it leaves open because it says nothing of
one who does not believe. The water alone allows rows 2 and 4, a believer who is
not justified. -/
theorem where_faith_and_water_part :
    (faithAgainstWater.pair faithEnough waterNeeded).onlyFirst = [3, 7] ∧
    (faithAgainstWater.pair faithEnough waterNeeded).onlySecond = [2, 4] := by decide +kernel

/-- **Common ground, found**: faith enough and the water needed both allow row
1, the believer baptised and justified. -/
theorem faith_and_water_share_ground :
    faithAgainstWater.CommonGround [faithEnough, waterNeeded] 1 := by decide +kernel

/-- The question that parts them: a believer, not baptised, justified. -/
def believerWithoutWater : TableColumn Q :=
  { label := "Ⓠ", words := "He believes, is not baptised, and is justified."
  , formula := p .believes ⋏ notP .baptised ⋏ p .justified }

/-- **No common ground, found**: on the believer justified without the water,
no row passes both, because the water needed strikes it. -/
theorem faith_and_water_part_on_the_unbaptised :
    faithAgainstWater.NoCommonGround [faithEnough, waterNeeded] [believerWithoutWater] := by
  decide +kernel

/-- So, on that question, the two cannot both be held under any valuation. -/
theorem faith_and_water_cannot_both_hold :
    ¬ Satisfiable (faithAgainstWater.premisesOfAll [faithEnough, waterNeeded]
      [believerWithoutWater]) :=
  PositionTable.noCommonGround_sound faith_and_water_part_on_the_unbaptised

/-- **The near miss for common ground**: the same rule said backwards does not
lose ground with itself on the same question; row 3 passes both. -/
theorem same_words_share_the_unbaptised :
    sameInOtherWords.CommonGround [faithEnough, faithEnoughBackwards] 3
      [believerWithoutWater] := by decide +kernel

/-- **The input to refuse**: a test about salvation, which has no column. -/
def untabled : PositionTable Q :=
  { claims := columns, shared := []
  , positions :=
      [ { name := "Saved by faith", holder := "the case's fourth reader"
        , tests := [test "④" "Whoever believes is saved." (p .believes ➝ p .saved)] } ] }

end Testimony.Checks.StandingCases

namespace Testimony.Checks.StandingCases.Unsettled

open Testimony Testimony.Logic

/-- **The other input to refuse**: a table about its own claims that no theorem
settles, so nothing the kernel checked says how its positions stand. -/
def leftOpen : PositionTable Q :=
  { claims := columns, shared := [], positions := [faithEnough, waterNeeded] }

end Testimony.Checks.StandingCases.Unsettled

namespace Testimony.Checks

/--
error: tables of positions with a test about a claim they have no column for;
add the claim to the table's claims, or write the test over its columns:
Testimony.Checks.StandingCases.untabled
-/
#guard_msgs in
#check_standings under Testimony.Checks.StandingCases

/--
error: tables of positions with no theorem that settles them;
write out what each settles and prove it by `decide +kernel`:
Testimony.Checks.StandingCases.Unsettled.leftOpen
-/
#guard_msgs in
#check_standings under Testimony.Checks.StandingCases.Unsettled

end Testimony.Checks
