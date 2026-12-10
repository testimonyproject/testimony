import Testimony.Semantics.Rebuttal
import Testimony.Checks.Coverage
import Testimony.Checks.Fixture

/-!
# Testimony.Checks.Rebuttals — every rebuttal, read and pinned

Every rebuttal declared under a namespace the check is given
(`Testimony.Semantics.Rebuttal`) is listed here: who reads what, and why it is
wrong. A rebuttal cannot be declared unless its reason rules its reading out,
because the kernel checks that when it is written; so this check fails nothing
the declaration has not already refused. What it adds is the list, pinned
beside each argument, so a reviewer sees a rebuttal added or dropped, and the
coverage record (`#check_coverage`), so no argument's rebuttals go unlisted.
-/

namespace Testimony.Checks

open Lean Elab Command Meta

/-- Whether a constant's type is a rebuttal. -/
def isRebuttal (ty : Expr) : Bool := ty.isAppOfArity ``Testimony.Semantics.Rebuttal 2

/-- List every rebuttal under `root`; see the module docstring. -/
def checkRebuttals (root : Name) : CommandElabM Unit := do
  let env ← getEnv
  let mut lines : Array String := #[]
  for (name, info) in env.constants.toList do
    unless root.isPrefixOf name && !name.isInternal && isRebuttal info.type do continue
    let r? ← liftTermElabM do
      try
        let e ← mkAppOptM ``Testimony.Semantics.Rebuttal.report
          #[none, none, none, some (mkConst name)]
        some <$> unsafe evalExpr String (toTypeExpr String) e
      catch _ => pure none
    match r? with
    | some s => lines := lines.push ("  " ++ name.getString! ++ " (" ++ s ++ ")")
    | none => throwError m!"#check_rebuttals could not read {name}"
  recordChecked `rebuttals root
  let sorted := lines.qsort (· < ·)
  logInfo m!"rebuttals, each checked against the reading it answers: {lines.size}{
    String.join (sorted.toList.map ("\n" ++ ·))}"

/-- `#check_rebuttals under N` lists every rebuttal declared under the
namespace `N`, each with who reads what and why it is wrong. -/
syntax (name := checkRebuttalsCmd) "#check_rebuttals" " under " ident : command

elab_rules : command
  | `(#check_rebuttals under $root) => checkRebuttals root.getId

end Testimony.Checks

namespace Testimony.Checks.Fixture

open Testimony.Semantics

/-- **The clock's reading is wrong, because the minutes rule it out.** The
clock's two hours and the minutes' one hour cannot both be held, by what "lasts"
means (`Testimony.Ontology.Time.oneLength`), and the kernel checks that the one
excludes the other when the rebuttal is written. Which of the two is right is
not settled here: that is the dispute's, by the witnesses' ratings. -/
def clockRebutted : Rebuttal Claim :=
  { reading := .lastedTwoHours, readBy := "the clock", grounds := .excludedBy .lastedAnHour }

/-- **A reason that does not touch the reading cannot rebut it.** That the
clock's reading is against an author's usage of a Greek verb is no reason at
all, since the reading names no verb, so a rebuttal on those grounds could not
be declared: its check is false. -/
theorem usage_does_not_rule_the_clock :
    (Grounds.againstUsage : Grounds Claim).rules .lastedTwoHours = false := by decide

/--
info: rebuttals, each checked against the reading it answers: 1
  clockRebutted (the clock: lastedTwoHours, excluded by lastedAnHour)
-/
#guard_msgs in
#check_rebuttals under Testimony.Checks.Fixture

end Testimony.Checks.Fixture
