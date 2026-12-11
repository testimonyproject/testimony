import Testimony.Checks.Meanings
import Testimony.Checks.Ontology
import Testimony.Semantics.Fallacy
import Testimony.Semantics.Finding

/-!
# Testimony.Checks.Fallacies — the library's own lines, checked as an article's are

An article's moves are checked for equivocation, for begging the question, for
arguing from silence and for answering a straw man (`Testimony.Semantics.Fallacy`).
The library holds its own arguments to the same checks. Every line of reason is one step from its
grounds to what it delivers, and read through its argument's meanings the step
is a move: its antecedent's parts the premises, its consequent the conclusion
(`Testimony.Logic.Line.asMove?`). This check finds every line of every argument
under a namespace it is given, as `Testimony.Checks.Meanings` finds the claim
types, and reports, for each argument:

- how many of its lines it could read, all of whose claims are analysed;
- the lines that read a word in two senses and need it the same;
- the lines a premise of which already asserts what they deliver, and whether a
  claim of the argument denies that premise;
- the lines that argue from a text's silence without the expectation that would
  carry it;
- the lines that rest on one another in a circle: each, through the others,
  resting on what it delivers itself (`Testimony.Semantics.circular`);
- the lines that answer a view its holder does not hold, by the argument's own
  record of that voice (`Testimony.Semantics.Move.strawMen`), and every line that
  attributes a view, with how the attribution stands to the record. A line's
  record of a voice is the argument's other claims about what the voice held or
  how it read a word (`Testimony.Semantics.recordOf`), without the line's own
  claims, which cannot bear themselves out;
- the lines that need a word to keep one sense where a reading among the
  argument's other claims gives it, at one of the places, a sense no reading
  gives it at the other, and that leave the reading unanswered
  (`Testimony.Semantics.Move.univocal`), with the word and the readings;
- the lines that need a word to keep its sense and do not say so, with the
  words. These are conditions, not faults;
- the lines that say so in a premise, where no reader the premise is cited to
  argues the sameness at both places (`Testimony.Semantics.Move.assumedOn`): it is
  cited to no one, to Scripture alone, to the library's own proposal, or to a
  reader of only one of the places. The line holds on the sameness as on one left
  unstated, and these are conditions too. An argument passes its citations on by
  declaring `Testimony.Semantics.HasSources` for its claims;
- the lines that read one word by a kindred one, a verb by its adjective or the
  Greek by the Latin, without a premise saying the one bears on the other
  (`Testimony.Semantics.Move.unbridged`). Conditions too, not faults;
- and the lines that cite a voice for one reading of a word when the record has
  the same voice reading it another way as well
  (`Testimony.Semantics.Move.omissions`). Not a fault either: a reader is owed
  the other reading, and the page should give it;
- and the lines that conclude what a word means from no use or reading of the
  word, as from a doctrine (`Testimony.Semantics.Move.sensesFromElsewhere`).
  Reported, not charged.

Each line is named with the reader its step is cited to, so a finding is always
about someone's reading: Trent's, Schreiner's, Moo's, or the library's own
("proposed here"), or "uncited" where a line cites no one. A line whose step is
cited to Scripture itself sets out Scripture's own reasoning and is never listed
with the findings against readers. What it needs is reported apart, as what a
reader must hold to follow the text (`Testimony.Semantics.Fallacy`, "Whose
reasoning is checked").

The report is pinned. It fails the build if a line equivocates on its own terms,
argues from silence alone, answers a straw man, or reads a word univocally against
a reading it leaves unanswered, and does not declare it: the
library may not do what it checks articles for. A rival's line may declare the
fault it commits, beside it, as `<line>.expected` (`Testimony.Semantics.Finding`),
and the declaration is checked both ways: it fails the build if the checks do not
find exactly what it declares, and it may not go on Scripture's own reasoning or
on the library's own step. A line that carries its conclusion in a premise is reported and does not
fail the build, because a premise that restates what no one denies begs no
question; the report says whom it is addressed to.

A circle does not fail the build either, for a reason of its own. A line does not
record which position holds it, and a circle is a fault only in one position's
reasoning. Two rivals whose lines happen to feed each other are not reasoning in a
circle; and an argument may encode a circle on purpose, as the charge it weighs —
sola scriptura's lines for Geisler's circle are the circle he charges Tradition I
with. So the report names the lines on a circle, and the page that describes them
says whose they are.
-/

namespace Testimony.Checks

open Lean Elab Command Meta Testimony.Semantics Testimony.Logic

/-- A term as the report names it: a concept or a word by its name, a particular
by its own, and an alternative as its two parts joined by "or". -/
def termName : Testimony.Semantics.Term → String
  | .concept c => atomName c
  | .word w _ => atomName w
  | .particular n _ => n
  | .either a b => termName a ++ " or " ++ termName b

/-- **What the fallacy checks find in one argument's lines**: the report's lines,
and how many lines commit what fails the build. Each line is named with the
reader its step is cited to (`Testimony.Logic.Line.drawnBy`). A line that sets
out Scripture's own reasoning (`Testimony.Logic.Line.drawnByScripture`) is never
listed among the findings against readers: what it needs is reported apart, as
what a reader must hold to follow the text. -/
def fallacyReport (α : Type) [HasMeanings α] [HasSources α] [Repr α] [DecidableEq α]
    (lines : List (String × Line α)) (declared : List (String × List (Finding α)) := []) :
    String × Nat :=
  let read := lines.filterMap fun (n, l) =>
    (l.asMove? (α := α)).bind fun m => if m.statements.all Statement.analysed
      then some (n ++ " (" ++ l.drawnBy ++ ")", l, m) else none
  let scriptural := read.filter fun (_, l, _) => l.drawnByScripture
  let moves := (read.filter fun (_, l, _) => !l.drawnByScripture).map fun (n, _, m) => (n, m)
  let named (f : Move → Bool) := moves.filterMap fun (n, m) => if f m then some n else none
  let equivocating := named fun m => !m.equivocates.isEmpty
  let silent := named fun m => !m.fromSilenceAlone.isEmpty
  let carrying := moves.filterMap fun (n, m) =>
    if m.carriers.isEmpty then none else
      let deniers := (m.begsAgainst (α := α)).flatMap (·.2)
      some (n ++ (if deniers.isEmpty then ": denied by no claim of the argument"
        else ": its premise denied by " ++ ", ".intercalate (deniers.map atomName)))
  let onCircle := (circular (moves.map (·.2))).filterMap fun i => (moves[i]?).map (·.1)
  let ownClaims (n : String) : List α :=
    ((lines.find? fun (k, l) => n == k ++ " (" ++ l.drawnBy ++ ")").map fun (_, l) =>
      atomsOf l.step).getD []
  let recordFor (n : String) (v : Voice) : List α :=
    (recordOf α v).filter fun a => !(ownClaims n).contains a
  let readingsFor (n : String) : List α :=
    (HasMeanings.all : List α).filter fun a => !(ownClaims n).contains a
  let names (cs : List α) := ", ".intercalate (cs.map atomName)
  let declaredFor (k : String) : List (Finding α) :=
    ((declared.find? (·.1 == k)).map (·.2)).getD []
  let declOf (n : String) : List (Finding α) :=
    ((lines.find? fun (k, l) => n == k ++ " (" ++ l.drawnBy ++ ")").map fun (k, _) =>
      declaredFor k).getD []
  let showReading : Statement → String
    | .parses _ t v => t.text ++ " " ++ v.name ++ ", tagged " ++
        ((t.voice?.map (·.name)).getD "open") ++ ", spelt " ++
        "/".intercalate (t.formVoices.map (·.name))
    | .denied (.parses _ t v) => t.text ++ " not " ++ v.name ++ ", tagged " ++
        ((t.voice?.map (·.name)).getD "open") ++ ", spelt " ++
        "/".intercalate (t.formVoices.map (·.name))
    | _ => "a reading of the Greek"
  let showTerm := termName
  let showPair : Testimony.Semantics.Term × Testimony.Semantics.Term → String :=
    fun (a, b) => showTerm a ++ " moves " ++ showTerm b
  let reversing := moves.filterMap fun (n, m) =>
    if m.reversals.isEmpty then none else
      some (n ++ ": " ++ "; ".intercalate (m.reversals.map showPair))
  let misreading := moves.filterMap fun (n, m) =>
    if m.misreadings.isEmpty then none else
      some (n ++ ": " ++ "; ".intercalate (m.misreadings.map showReading))
  let showWorker : Statement → String
    | .worksBy _ t a => a ++ " at work in " ++ t.text ++ ";\n        the author's: " ++
        ", ".intercalate (Testimony.Corpus.Greek.agentsNamed t.usage)
    | _ => "a reading of who works"
  let unusual := moves.filterMap fun (n, m) =>
    if m.againstUsages.isEmpty then none else
      some (n ++ ": " ++ "; ".intercalate (m.againstUsages.map showWorker))
  let showContrast : Statement → String
    | .isAlso _ t _ u => t.text ++ " as also " ++ u.text ++
        s!" ({t.book.abbrev} {t.chapter}:{t.verse})"
    | _ => "a word as another"
  let contrasted := moves.filterMap fun (n, m) =>
    if m.againstContrasts.isEmpty then none else
      some (n ++ ": " ++ "; ".intercalate (m.againstContrasts.map showContrast))
  let showFinding : Finding α → String
    | .equivocates ws => "equivocation on " ++ ", ".intercalate (ws.map atomName)
    | .fromSilence ts => s!"argument from the silence of {ts.length} text(s) alone"
    | .strawMan as => "straw man of " ++ ", ".intercalate (as.map fun (a, cs) =>
        ((a.voice?.map atomName).getD "?") ++ ", contradicted by " ++
          (if cs.isEmpty then "nothing" else names cs))
    | .conditionalOn ws => "sense kept, unstated, of " ++ ", ".intercalate (ws.map atomName)
    | .misreadsOriginal rs => "misreading of " ++ "; ".intercalate (rs.map fun
        | .parses _ t v => t.text ++ " as " ++ v.name
        | .denied (.parses _ t v) => t.text ++ " as not " ++ v.name
        | _ => "the Greek")
    | .againstUsage rs => "reading against usage: " ++ "; ".intercalate (rs.map fun
        | .worksBy _ t a => a ++ " at work in " ++ t.text
        | _ => "a word")
    | .againstContrast rs => "against the verse's contrast: " ++
        "; ".intercalate (rs.map showContrast)
    | .reversesCause ps => "reversal of " ++ "; ".intercalate (ps.map showPair)
    | .univocal rs => "univocality on " ++ "; ".intercalate (rs.map fun (w, cs) =>
        atomName w ++ ", against " ++ names cs)
  let showMismatch : Mismatch α → String
    | .absent d => "declares " ++ showFinding d ++ "; not found"
    | .differs d f => "declares " ++ showFinding d ++ ",\n        but finds " ++ showFinding f
    | .undeclared f => showFinding f ++ "; not declared"
    | .twice d => "declares " ++ d.kind ++ " twice"
  let standing : Attribution α → String
    | .fair cs => "borne out by " ++ names cs
    | .unfair cs => "contradicted by " ++ names cs
    | .disputed f u => "disputed: borne out by " ++ names f ++ ", contradicted by " ++ names u
    | .unrecorded => "unrecorded"
  let attributing := moves.filterMap fun (n, m) =>
    match m.attributed (recordFor n) with
    | [] => none
    | as => some (n ++ ": " ++ ";\n        ".intercalate (as.map fun (a, st) =>
        ((a.voice?.map atomName).getD "?") ++ ", " ++ standing st))
  let strawMen := moves.filterMap fun (n, m) =>
    if (m.strawMen (recordFor n)).isEmpty then none else some n
  let mismatched := moves.filterMap fun (n, m) =>
    match m.mismatches (recordFor n) (readingsFor n) (declOf n) with
    | [] => none
    | ms => some (n ++ ":" ++ String.join (ms.map fun x => "\n      " ++ showMismatch x))
  let borneOut := moves.filterMap fun (n, m) =>
    let ds := declOf n
    if ds.isEmpty || n.endsWith "(proposed here)" ||
        !(m.mismatches (recordFor n) (readingsFor n) ds).isEmpty
    then none
    else some (n ++ ": " ++ "; ".intercalate (ds.map showFinding))
  -- A declaration belongs on a reader's step, never the library's own or Scripture's, and
  -- on one the checks can read. That a step cites its reader is `#check_readers`'s to say.
  let misplaced := lines.filterMap fun (k, l) =>
    if (declaredFor k).isEmpty then none
    else if l.drawnByScripture then some (k ++ ": on Scripture's own reasoning")
    else if l.drawnBy == "proposed here" then some (k ++ ": on the library's own step")
    else if !(moves.any fun (n, _) => n == k ++ " (" ++ l.drawnBy ++ ")") then
      some (k ++ ": on a line the checks cannot read")
    else none
  let shiftsOf (m : Move) := m.unbridged.map fun (w, v, k) =>
    atomName w ++ " for " ++ atomName v ++ " (" ++ atomName k ++ ")"
  let shifting := moves.filterMap fun (n, m) =>
    if m.unbridged.isEmpty then none else some (n ++ ": " ++ ", ".intercalate (shiftsOf m))
  let omitting := moves.filterMap fun (n, m) =>
    match m.omissions (recordFor n) with
    | [] => none
    | os => some (n ++ ": " ++ "; ".intercalate (os.map fun (a, others) =>
        ((a.voice?.map atomName).getD "?") ++ ", also " ++ ", ".intercalate
          (others.map fun (s, cs) => atomName s ++ " in " ++ names cs)))
  let fromElsewhere (m : Move) := m.sensesFromElsewhere.map fun (w, _, s) =>
    atomName w ++ " as " ++ atomName s
  let elsewhere := moves.filterMap fun (n, m) =>
    if m.sensesFromElsewhere.isEmpty then none else
      some (n ++ ": " ++ ", ".intercalate (fromElsewhere m))
  let showUnivocal (rs : List (Lexeme × List α)) : String :=
    "; ".intercalate (rs.map fun (w, cs) => atomName w ++ ", against " ++ names cs)
  let univocal := moves.filterMap fun (n, m) =>
    match m.univocal (readingsFor n) with
    | [] => none
    | rs => some (n ++ ": " ++ showUnivocal rs)
  let conditional := moves.filterMap fun (n, m) =>
    if m.unstatedOn.isEmpty then none else
      some (n ++ ": " ++ ", ".intercalate (m.unstatedOn.map fun w => atomName w))
  let assumed := moves.filterMap fun (n, m) =>
    if m.assumedOn.isEmpty then none else
      some (n ++ ": " ++ ", ".intercalate (m.assumedOn.map fun w => atomName w))
  -- Scripture's own reasoning: what a reader must hold to follow it, never a charge.
  let toFollow := scriptural.filterMap fun (n, _, m) =>
    let needs :=
      ((m.univocal (readingsFor n)).map fun (w, cs) =>
        atomName w ++ " kept in one sense, against " ++ names cs) ++
      (m.conditionalOn.map fun w => atomName w ++ " kept in one sense") ++
      (m.equivocates.map fun _ => "the encoding gives a word two senses") ++
      (m.misreadings.map fun _ => "the encoding misreads the Greek") ++
      (m.againstUsages.map fun _ => "the encoding reads a word against its usage") ++
      (m.againstContrasts.map fun _ =>
        "the encoding reads a word as what its author sets it against") ++
      shiftsOf m ++ fromElsewhere m
    if needs.isEmpty then none else some (n ++ ": " ++ ", ".intercalate needs)
  let encodingFaults := (scriptural.filter fun (_, _, m) =>
    !m.equivocates.isEmpty || !m.fromSilenceAlone.isEmpty || !m.misreadings.isEmpty ||
      !m.againstUsages.isEmpty || !m.againstContrasts.isEmpty ||
      !m.reversals.isEmpty).length
  let part (title : String) (xs : List String) : List String :=
    if xs.isEmpty then [] else ("  " ++ title ++ ":") :: xs.map ("    " ++ ·)
  let head := [HasMeanings.argument α,
    s!"  lines: {lines.length}, read: {read.length}, Scripture's own: {scriptural.length}"]
  let body :=
    part "declare a finding the checks do not bear out, or commit a fault undeclared"
      mismatched ++
    part "declare a finding where no declaration may go" misplaced ++
    part "commit what they declare, as declared" borneOut ++
    part "read a word in two senses and need it the same" equivocating ++
    part "carry what they deliver in a premise" carrying ++
    part "argue from silence alone" silent ++
    part "argue from a reading of the Greek its spelling rules out" misreading ++
    part "name as at work in a verb what its author never does" unusual ++
    part "read a word as what its author, in the same verse, sets it against" contrasted ++
    part "conclude that a thing moves what, by their premises, moves it" reversing ++
    part "rest on one another in a circle" onCircle ++
    part "answer a view the argument's record says its holder does not hold" strawMen ++
    part "need a word in one sense where a reading they leave unanswered gives it another"
      univocal ++
    part "attribute a view, against the argument's record" attributing ++
    part "need a word to keep its sense, unstated" conditional ++
    part "state that a word keeps its sense, argued by no reader they cite at both places"
      assumed ++
    part "read one word by a kindred one, the bridge unstated" shifting ++
    part "cite a voice for one reading, leaving out another the record has" omitting ++
    part "conclude a word's sense from no use or reading of the word" elsewhere ++
    part "Scripture's own reasoning, not charged: what a reader must hold to follow it"
      toFollow
  (String.intercalate "\n" (head ++ body),
    mismatched.length + misplaced.length + encodingFaults)

/-- Whether a constant's type is `Line C`, and `C` its argument's claim type. -/
def lineClaimType? (ty : Expr) : Option Name :=
  match ty.getAppFn.constName?, ty.getAppArgs with
  | some ``Testimony.Logic.Line, #[c] => c.constName?
  | _, _ => none

/-- Whether a constant's type is `List (Finding C)`: a step's declared findings,
and `C` its argument's claim type. -/
def findingsClaimType? (ty : Expr) : Option Name :=
  match ty.getAppFn.constName?, ty.getAppArgs with
  | some ``List, #[f] =>
    match f.getAppFn.constName?, f.getAppArgs with
    | some ``Testimony.Semantics.Finding, #[c] => c.constName?
    | _, _ => none
  | _, _ => none

/-- Report what the fallacy checks find in every argument's lines under `root`;
see the module docstring. A line `l` declares its findings as `l.expected`, a
`List (Finding C)` declared beside it. -/
def checkFallacies (root : Name) : CommandElabM Unit := do
  let env ← getEnv
  let mut byType : Std.HashMap Name (Array Name) := {}
  let mut orphans : Array Name := #[]
  for (name, info) in env.constants.toList do
    if name.isInternal then continue
    match lineClaimType? info.type with
    | some c =>
      if isClaimType env c root then byType := byType.insert c ((byType.getD c #[]).push name)
    | none => pure ()
    match findingsClaimType? info.type with
    | some c =>
      if isClaimType env c root then
        let isLine := match name, env.find? name.getPrefix with
          | .str _ "expected", some i => (lineClaimType? i.type).isSome
          | _, _ => false
        unless isLine do orphans := orphans.push name
    | none => pure ()
  unless orphans.isEmpty do
    throwError m!"declared findings that are not a line's `expected`, in:\n{MessageData.joinSep
      (orphans.toList.map toMessageData) "\n"}"
  let mut reports : Array String := #[]
  let mut failing : Array Name := #[]
  for (c, names) in byType.toList do
    let sorted := names.qsort (·.toString < ·.toString)
    let r? ← liftTermElabM do
      try
        let lineTy := mkApp (mkConst ``Testimony.Logic.Line) (mkConst c)
        let pairTy ← mkAppM ``Prod #[mkConst ``String, lineTy]
        let pairs ← sorted.toList.mapM fun n =>
          mkAppM ``Prod.mk #[toExpr n.getString!, mkConst n]
        let lst ← mkListLit pairTy pairs
        let findingTy := mkApp (mkConst ``Testimony.Semantics.Finding) (mkConst c)
        let declTy ← mkAppM ``Prod #[mkConst ``String, mkApp (mkConst ``List [.zero]) findingTy]
        let decls ← (sorted.toList.filter fun n => env.contains (n.str "expected")).mapM fun n =>
          mkAppM ``Prod.mk #[toExpr n.getString!, mkConst (n.str "expected")]
        let declLst ← mkListLit declTy decls
        let e ← mkAppOptM ``fallacyReport
          #[some (mkConst c), none, none, none, none, some lst, some declLst]
        some <$> unsafe evalExpr (String × Nat) (toTypeExpr (String × Nat)) e
      catch _ => pure none
    match r? with
    | some (lines, bad) =>
      reports := reports.push lines
      if bad > 0 then failing := failing.push c
    | none => throwError m!"#check_fallacies could not report on {c}"
  if reports.isEmpty then
    throwError "#check_fallacies found no line to check"
  let sorted := reports.qsort (· < ·)
  unless failing.isEmpty do
    let head := "lines with an undeclared fault, or a declared finding not borne out, in:"
    throwError m!"{head}\n{MessageData.joinSep
      (failing.toList.map toMessageData) "\n"}\n{String.intercalate "\n" sorted.toList}"
  recordChecked `fallacies root
  let head := "the fallacy checks, over every argument's lines, each named with its reader:"
  logInfo m!"{head}\n{String.intercalate "\n" sorted.toList}"

/-- `#check_fallacies under N` reports on the lines of every argument whose
claim type is declared under the namespace `N`. -/
syntax (name := checkFallaciesCmd) "#check_fallacies" " under " ident : command

elab_rules : command
  | `(#check_fallacies under $root) => checkFallacies root.getId

/--
info: the fallacy checks, over every argument's lines, each named with its reader:
The fixture
  lines: 4, read: 2, Scripture's own: 0
  carry what they deliver in a premise:
    byTheHour (proposed here): its premise denied by lastedTwoHours
  rest on one another in a circle:
    byNotTwoHours (proposed here)
    byTheHour (proposed here)
-/
#guard_msgs in
#check_fallacies under Testimony.Checks.Fixture

end Testimony.Checks
