import Testimony.Logic.Positions
import Testimony.Checks.Coverage
import Testimony.Checks.Fixture

/-!
# Testimony.Checks.Standings — every table of positions, and how each pair stands

Every table of positions (`Testimony.Logic.PositionTable`) declared under a
namespace the check is given is read here: each position's allowed rows, and for
every pair of positions how they stand (the same, narrower, wider, overlapping
or apart) and the rows where they part. The check finds the tables itself, so
one added tomorrow is read tomorrow, and it fails the build if a table has a
test about a claim that is not one of its columns, because a row could not then
say whether the test holds. The report is pinned, so a change to a test that
moves how two positions stand is a change a reviewer sees.

What each standing means in logic is proved once, in `PositionTable.standing_sound`:
"narrower" is an entailment, "overlapping" two countermodels and a shared model,
"apart" a set of tests with no model. The library runs the check over its own
fixture (`Testimony.Checks.Fixture`); a package built on the library runs it
over its arguments.
-/

namespace Testimony.Checks

open Lean Elab Command Meta

/-- Whether a constant's type is a table of positions. -/
def isPositionTable (ty : Expr) : Bool := ty.isAppOfArity ``Testimony.Logic.PositionTable 1

/-- One table's report, and whether it covers its claims. -/
def standingsLine {α : Type} [DecidableEq α] (t : Testimony.Logic.PositionTable α) :
    String × Bool :=
  (t.report, t.covers)

/-- Read every table of positions under `root`; see the module docstring. -/
def checkStandings (root : Name) : CommandElabM Unit := do
  let env ← getEnv
  let mut reports : Array (String × String) := #[]
  let mut uncovered : Array Name := #[]
  for (name, info) in env.constants.toList do
    unless root.isPrefixOf name do continue
    unless info matches .defnInfo _ do continue
    unless isPositionTable info.type do continue
    let r? ← liftTermElabM do
      try
        let e ← mkAppM ``standingsLine #[mkConst name]
        some <$> unsafe evalExpr (String × Bool) (toTypeExpr (String × Bool)) e
      catch _ => pure none
    match r? with
    | some (report, ok) =>
      reports := reports.push ((name.replacePrefix root .anonymous).toString, report)
      unless ok do uncovered := uncovered.push name
    | none => throwError m!"#check_standings could not read {name}"
  unless uncovered.isEmpty do
    throwError m!"tables of positions with a test about a claim they have no column for;\n\
      add the claim to the table's claims, or write the test over its columns:\n{
      MessageData.joinSep (uncovered.toList.map toMessageData) "\n"}"
  if reports.isEmpty then
    throwError "#check_standings found no table of positions"
  recordChecked `standings root
  let sorted := reports.qsort (·.1 < ·.1)
  logInfo m!"every table of positions, and how each pair stands:\n{
    "\n".intercalate (sorted.toList.map fun (n, r) => n ++ ":\n" ++ r)}"

/-- `#check_standings under N` reads every table of positions declared under
the namespace `N`, and fails if one has a test about a claim it has no column
for. -/
syntax (name := checkStandingsCmd) "#check_standings" " under " ident : command

elab_rules : command
  | `(#check_standings under $root) => checkStandings root.getId

/--
info: every table of positions, and how each pair stands:
readings:
The minutes allows:
  2, 6
The clock allows:
  3, 11
Undecided allows:
  2, 3, 4, 6, 7, 8, 10, 11, 12, 14, 15, 16
The minutes is apart from The clock.
only The minutes:
  2, 6
only The clock:
  3, 11
The minutes is narrower than Undecided.
only The minutes:
  none
only Undecided:
  3, 4, 7, 8, 10, 11, 12, 14, 15, 16
The clock is narrower than Undecided.
only The clock:
  none
only Undecided:
  2, 4, 6, 7, 8, 10, 12, 14, 15, 16
-/
#guard_msgs in
#check_standings under Testimony.Checks.Fixture

end Testimony.Checks
