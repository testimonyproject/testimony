import Testimony.Checks.Prose
import Testimony.Checks.FallacyCases

/-!
# Testimony.Checks.ProseCases — what the prose check must pass, and what it must refuse

The case is Scripture's own reasoning from Genesis 15:6 to Romans 4:5, from the
fallacy checks' cases (`Testimony.Checks.FallacyCases.Scriptural`). Set out as a
reader's line, it needs "count" to keep its sense between the two places and does
not say so; a line that only restates its ground needs nothing.

The prose here says of each what is true of it, and the check passes it. The
refused case says of the second what is true only of the first, and the build
must fail on it.
-/

namespace Testimony.Checks.ProseCases

open Testimony Testimony.Logic Testimony.Semantics
open Testimony.Checks.FallacyCases.Scriptural (Claim aReaderFromGenesis)

/-- Paul's step from Genesis 15:6, set out as a reader's line. It leaves a need
unstated (`leavesANeed`): that "count" keeps one sense from Genesis to Romans. -/
def leavesANeed : Line Claim := aReaderFromGenesis

/-- A line that restates its ground, and so needs nothing. -/
def needsNothing : Line Claim :=
  { name := "Genesis 15:6, restated"
  , grounds := [p .genesisSays]
  , step := p .genesisSays ➝ p .genesisSays
  , delivers := p .genesisSays
  , inference := aReaderFromGenesis.inference }

/-- That the reader's line can be read by the fallacy checks, and the
restatement too. Nothing is left unstated by the second; an unstated sameness of
"count" is what the first leaves (`readable`). -/
theorem readable :
    lineLeavesUnstated leavesANeed = some true ∧
      lineLeavesUnstated needsNothing = some false := by
  decide

/-- info: each sentence calling a need unstated, borne out: 2 -/
#guard_msgs in
#check_prose under Testimony.Checks.ProseCases

end Testimony.Checks.ProseCases

namespace Testimony.Checks.ProseCases.Refused

open Testimony Testimony.Logic Testimony.Semantics
open Testimony.Checks.FallacyCases.Scriptural (Claim aReaderFromGenesis)

/-- A line that restates its ground, and so needs nothing. -/
def needsNothing : Line Claim :=
  { name := "Genesis 15:6, restated"
  , grounds := [p .genesisSays]
  , step := p .genesisSays ➝ p .genesisSays
  , delivers := p .genesisSays
  , inference := aReaderFromGenesis.inference }

/-- **Refused: prose that says the opposite of the logic.** The restatement
leaves a need unstated (`needsNothing`). The check finds it needs nothing. -/
theorem restated : needsNothing.delivers = p .genesisSays := rfl

/--
error: prose that calls a need unstated, against the logic:
Testimony.Checks.ProseCases.Refused.restated: needsNothing states every need it has:
    The restatement leaves a need unstated (`needsNothing`).
-/
#guard_msgs in
#check_prose under Testimony.Checks.ProseCases.Refused

end Testimony.Checks.ProseCases.Refused
