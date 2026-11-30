import Testimony.Logic.Positions
import Testimony.Checks.Coverage
import Testimony.Checks.Fixture

/-!
# Testimony.Checks.Standings — every table of positions, and how each pair stands

Every table of positions (`Testimony.Logic.PositionTable`) declared under a
namespace the check is given is read here: each position's allowed rows, and for
every pair of positions how they stand (the same, narrower, wider, overlapping
or apart) and the rows where they part. The check finds the tables itself, so
one added tomorrow is read tomorrow. It fails the build if a table has a test
about a claim that is not one of its columns, because a row could not then say
whether the test holds, and if a table has no theorem that settles it
(`PositionTable.Settles`): every row each position allows and every pair's
standing, written out in the theorem's statement and checked by the kernel.

The report is read from that statement, not computed beside it, so it says only
what the kernel checked; and it is pinned, so a change to a test that moves how
two positions stand is a change a reviewer sees. What each standing means in
logic is proved once, in `PositionTable.settles_sound`: "narrower" is an
entailment, "overlapping" two countermodels and a shared model, "apart" a set of
tests with no model. The library runs the check over its own
fixture (`Testimony.Checks.Fixture`); a package built on the library runs it
over its arguments.
-/

namespace Testimony.Checks

open Lean Elab Command Meta

/-- Whether a constant's type is a table of positions. -/
def isPositionTable (ty : Expr) : Bool := ty.isAppOfArity ``Testimony.Logic.PositionTable 1

/-- The table a theorem says settles what, if its statement is
`PositionTable.Settles t s` with `t` a declared table: `t`'s name, and `s`. -/
def settlesOf (ty : Expr) : Option (Name × Expr) :=
  if ty.isAppOfArity ``Testimony.Logic.PositionTable.Settles 4 then
    match ty.getAppArgs[2]!, ty.getAppArgs[3]! with
    | .const t _, s => some (t, s)
    | _, _ => none
  else none

/-- Read every table of positions under `root`; see the module docstring. -/
def checkStandings (root : Name) : CommandElabM Unit := do
  let env ← getEnv
  let mut tables : Array Name := #[]
  let mut settled : Std.HashMap Name (Name × Expr) := {}
  for (name, info) in env.constants.toList do
    unless root.isPrefixOf name do continue
    match info with
    | .defnInfo _ => if isPositionTable info.type then tables := tables.push name
    | .thmInfo _ =>
      -- `decide +kernel` leaves auxiliary lemmas of the same statement; the
      -- theorem a reader names is the one written in the source.
      if name.isInternal then continue
      if let some (t, s) := settlesOf info.type then settled := settled.insert t (name, s)
    | _ => pure ()
  let mut uncovered : Array Name := #[]
  for t in tables do
    let ok? ← liftTermElabM do
      try
        let e ← mkAppM ``Testimony.Logic.PositionTable.covers #[mkConst t]
        some <$> unsafe evalExpr Bool (toTypeExpr Bool) e
      catch _ => pure none
    match ok? with
    | some true => pure ()
    | some false => uncovered := uncovered.push t
    | none => throwError m!"#check_standings could not read {t}"
  unless uncovered.isEmpty do
    throwError m!"tables of positions with a test about a claim they have no column for;\n\
      add the claim to the table's claims, or write the test over its columns:\n{
      MessageData.joinSep (uncovered.toList.map toMessageData) "\n"}"
  let unsettled := tables.filter (!settled.contains ·)
  unless unsettled.isEmpty do
    throwError m!"tables of positions with no theorem that settles them;\n\
      write out what each settles and prove it by `decide +kernel`:\n{
      MessageData.joinSep (unsettled.toList.map toMessageData) "\n"}"
  if tables.isEmpty then
    throwError "#check_standings found no table of positions"
  let mut reports : Array (String × String) := #[]
  for t in tables do
    let (thm, s) := settled[t]!
    let report ← liftTermElabM do
      unsafe evalExpr String (mkConst ``String)
        (mkApp (mkConst ``Testimony.Logic.Settlement.report) s)
    reports := reports.push ((t.replacePrefix root .anonymous).toString,
      "settled by " ++ (thm.replacePrefix root .anonymous).toString ++ ":\n" ++ report)
  recordChecked `standings root
  let sorted := reports.qsort (·.1 < ·.1)
  logInfo m!"every table of positions, and how each pair stands:\n{
    "\n".intercalate (sorted.toList.map fun (n, r) => n ++ ", " ++ r)}"

/-- `#check_standings under N` reads every table of positions declared under
the namespace `N`, and fails if one has a test about a claim it has no column
for. -/
syntax (name := checkStandingsCmd) "#check_standings" " under " ident : command

elab_rules : command
  | `(#check_standings under $root) => checkStandings root.getId

/--
info: every table of positions, and how each pair stands:
readings, settled by readings_settled:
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
