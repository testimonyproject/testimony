import Testimony.Logic.Export
import Testimony.Checks.Fixture

/-!
# Testimony.Checks.ExportCases — the export says what the page says

The export (`Testimony.Logic.Export`) is written from the same items as the
page, so it cannot drift from it in what it lists. What can go wrong is the
data each kind carries: a field renamed, a standing written as the wrong word,
a row numbered from 0. These cases pin it on the fixture's table of positions
(`Testimony.Checks.Fixture.readings`), whose standings `#check_standings`
already pins: the minutes and the clock are apart, and each is narrower than
the undecided reader.
-/

namespace Testimony.Checks.ExportCases

open Lean Testimony.Logic Testimony.Logic.Export Testimony.Checks.Fixture

/-- The fixture's table of positions, exported as the page would export it. -/
def exported : Json :=
  argument "Testimony.Checks.Fixture" ([] : List Claim) none
    [.standings "readings" "The fixture's readings." (Page.standingsView readings)]

/-- A field of an object, or `null`. -/
def field (j : Json) (k : String) : Json := (j.getObjVal? k).toOption.getD .null

/-- The `k`th entry of an array, or `null`. -/
def entry (j : Json) (k : Nat) : Json := (j.getArrVal? k).toOption.getD .null

/-- The first item's pairs. -/
def pairs : Json := field (entry (field exported "items") 0) "pairs"

#guard field exported "schema" == Json.str "testimony-argument/1"
#guard field (entry (field exported "items") 0) "kind" == Json.str "standings"
#guard field (entry pairs 0) "standing" == Json.str "apart"
#guard field (entry pairs 0) "firstAlone" == Json.arr #[2, 6]
#guard field (entry pairs 1) "standing" == Json.str "narrower"
#guard field (entry pairs 1) "firstAlone" == Json.arr #[]
#guard field (entry (field exported "items") 0) "totalRows" == (16 : Json)

end Testimony.Checks.ExportCases
