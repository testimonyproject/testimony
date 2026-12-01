import Testimony.Checks.Conditions

/-!
# Testimony.Checks.Prose — the page may not call a stated premise unstated

The fallacy checks find what a line of reason needs and does not say: that a
word keeps one sense between two places, or that one word bears the sense of a
kindred one (`Testimony.Checks.unstatedConditions`). The prose around a line
often reports what they find, and the report can go stale. A line that once
left a need unstated is given a premise that states it, and the paragraph that
said "one need is still unstated" stays as it was. The page then tells its
reader the opposite of what the logic holds, which is the failure this library
exists to rule out.

So every sentence of an argument's prose that calls something **unstated** must
name, in backticks, what it is about, and the build checks the sentence against
it:

- a **line of reason** named there must leave a need unstated, as the fallacy
  checks read it. A line whose every need is stated, or that the checks cannot
  read because a claim on it has no meaning, fails the build: the first because
  the sentence is false, the second because nothing could show it true;
- a **theorem** named there is taken as the proof of what the sentence says,
  as an article's results about one move are (`faithAlone_unstated`); and
- a sentence that names neither fails the build, because nothing checks it.

The check reads every declaration's docstring and every module docstring under
an argument's namespace, sentence by sentence. It reads the word "unstated"
only; "does not state", said of a source, is a claim about what a book says and
is the source-verifier's to check, not this one's.
-/

namespace Testimony.Checks

open Lean Elab Command Meta Testimony.Semantics Testimony.Logic

/-- **Whether a line leaves a need unstated**, as the fallacy checks read it:
`some true` if it does, `some false` if it states every need, and `none` when
it cannot be read, because its step is not an implication or a claim on it has
no meaning. -/
def lineLeavesUnstated {α : Type} [HasMeanings α] [HasSources α] (l : Line α) : Option Bool :=
  ((l.asMove? (α := α)).filter fun m => m.statements.all Statement.analysed).map fun m =>
    !(unstatedConditions m).isEmpty

/-- The sentences of a piece of prose: line breaks read as spaces, and a
sentence ended by a full stop, a question mark or an exclamation mark followed
by a space. -/
def proseSentences (s : String) : List String :=
  let words := (s.splitOn "\n").flatMap (·.splitOn " ") |>.filter (!·.isEmpty)
  let flat := String.intercalate " " words
  let ends := [". ", "? ", "! ", ".\" ", ".) ", ".** "]
  let pieces := ends.foldl (fun acc e => acc.flatMap fun p =>
    let parts := p.splitOn e
    match parts.reverse with
    | [] => []
    | last :: rest => (rest.reverse.map (· ++ e.trimAsciiEnd.toString)) ++ [last]) [flat]
  pieces.map (·.trimAscii.toString) |>.filter (!·.isEmpty)

/-- The identifiers a sentence names in backticks. -/
def backticked (s : String) : List String :=
  ((s.splitOn "`").zipIdx.filterMap fun (part, i) => if i % 2 == 1 then some part else none)

/-- Whether a sentence calls something unstated. -/
def callsUnstated (s : String) : Bool :=
  (s.toLower.splitOn "unstated").length > 1

/-- **Check the prose under `root`**: every sentence that calls something
unstated names a line that leaves a need unstated, or a theorem; see the module
docstring. -/
def checkProse (root : Name) : CommandElabM Unit := do
  let env ← getEnv
  -- What a backticked name can name: each line of reason and each theorem under
  -- `root`, by the last part of its name.
  let mut lines : Std.HashMap String Name := {}
  let mut theorems : Std.HashSet String := {}
  for (name, info) in env.constants.toList do
    unless root.isPrefixOf name && !name.isInternal do continue
    if (lineClaimType? info.type).isSome then
      lines := lines.insert name.getString! name
    if let .thmInfo _ := info then
      theorems := theorems.insert name.getString!
  -- The prose: every declaration's docstring, and every module docstring.
  let mut prose : Array (String × String) := #[]
  for (name, _) in env.constants.toList do
    unless root.isPrefixOf name && !name.isInternal do continue
    if let some d ← findDocString? env name then
      prose := prose.push (name.toString, d)
  for mod in env.header.moduleNames do
    unless root.isPrefixOf mod do continue
    for d in getModuleDoc? env mod |>.getD #[] do
      prose := prose.push (mod.toString, d.doc)
  let mut count : Nat := 0
  let mut problems : Array String := #[]
  for (whereFrom, text) in prose.qsort (·.1 < ·.1) do
    for s in proseSentences text do
      unless callsUnstated s do continue
      count := count + 1
      let named := backticked s
      let namedLines := named.filterMap lines.get?
      let namedTheorem := named.any theorems.contains
      if namedLines.isEmpty && !namedTheorem then
        problems := problems.push
          (whereFrom ++ ": names no line or theorem that shows it:\n    " ++ s)
      for l in namedLines do
        let r? ← liftTermElabM do
          try
            let e ← mkAppOptM ``lineLeavesUnstated #[none, none, none, some (mkConst l)]
            some <$> unsafe evalExpr (Option Bool) (toTypeExpr (Option Bool)) e
          catch _ => pure none
        match r? with
        | some (some true) => pure ()
        | some (some false) =>
          problems := problems.push
            (whereFrom ++ ": " ++ l.getString! ++ " states every need it has:\n    " ++ s)
        | some none =>
          problems := problems.push
            (whereFrom ++ ": " ++ l.getString! ++ " cannot be read, so nothing shows it:\n    " ++
              s)
        | none => throwError m!"#check_prose could not read the line {l}"
  unless problems.isEmpty do
    throwError m!"prose that calls a need unstated, against the logic:\n{
      String.intercalate "\n" problems.toList}"
  recordChecked `prose root
  logInfo m!"each sentence calling a need unstated, borne out: {count}"

/-- `#check_prose under N` fails the build if a sentence of the prose under the
namespace `N` calls something unstated and names no line of reason that leaves a
need unstated, or no theorem that shows it. -/
syntax (name := checkProseCmd) "#check_prose" " under " ident : command

elab_rules : command
  | `(#check_prose under $root) => checkProse root.getId

/-- info: each sentence calling a need unstated, borne out: 0 -/
#guard_msgs in
#check_prose under Testimony.Checks.Fixture

end Testimony.Checks
