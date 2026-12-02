import Lean

/-!
# Testimony.Tools.Docs — what the documentation generators share

The generators that present a package's arguments to a reader — its pages, its
PDF, its status table — need the same two things, and neither is derivable
from the source.

**Which arguments there are, and what to call them.** An argument's title is
prose about what it argues from, and is not recoverable from the names of its
theorems. A package keeps one catalogue of them (a list of `Argument`), so that
adding an argument is one edit, and its generators `#guard` that every
namespace carrying a result appears in it.

**How a statement is spelled.** A type pretty-printed from outside its own
namespace is spelled with the namespace in front, `SolaFide.reformed`; inside
the file it is `reformed`. Stripping the namespaces back off is what makes a rendered
statement match the source a reader would go on to open.
-/

namespace Testimony.Doc

open Lean

/-- One chapter of an argument set as a book: a page of the site and a section
of the PDF, made of the prose of the modules it names, with their declarations
behind it.

A chapter answers one reader's question, so its title is that question, or its
subject, in the reader's words. The modules are set in the order given, which
need not be the order they are imported in. -/
structure Chapter where
  /-- The page's file name, without the extension. The first chapter of an
  argument is its landing page and takes the argument's own slug instead. -/
  slug : String
  /-- The chapter's title. -/
  title : String
  /-- The modules whose prose and declarations it is made of. -/
  modules : List Name
  /-- Whether the table of numbered claims is set here. One chapter of an
  argument carries it, usually an appendix, and every formula links to it. -/
  legend : Bool := false
  /-- The title of the part this chapter opens, when the argument's chapters
  are grouped in parts, such as the story told in order and the questions
  taken one at a time. The part runs until the next chapter that opens one.
  Empty for a chapter that opens none. -/
  part : String := ""
  /-- Whether this chapter is a draft, open for review: its page and its section
  of the PDF open with the draft notice (`draftNotice`), and the summary marks it.
  Every chapter of a draft argument is a draft already, so this marks one chapter
  of an argument that is otherwise finished. -/
  draft : Bool := false
deriving Inhabited, Repr

/-- One worked argument, as the generated documentation presents it. -/
structure Argument where
  /-- The namespace its declarations live in. -/
  ns : Name
  /-- The generated page's file name under `docs/src/arguments/`, without the
  extension. -/
  slug : String
  /-- The heading it appears under. Editorial, and deliberately so: *why* an
  argument is worth making is not derivable from its statements. -/
  title : String
  /-- The chapters it is set in, in reading order. Empty for an argument set as
  one page. Every module the argument is built from belongs to exactly one, and
  the generators check it. -/
  chapters : List Chapter := []
  /-- The abstract: one paragraph, in Markdown, for a reader with little time,
  saying what the argument asks, what it turns on, and what the checker found,
  in the words the argument's own pages use. It is set under the title of the
  argument's own document and under its heading in the book. Empty for none.

  Editorial, as the title is, and held to what the results say: an abstract
  that reports a verdict the results do not reach is the failure the library
  exists to rule out, so it names verdicts only as the argument's prose does. -/
  abstract : String := ""
  /-- Whether the argument is a draft, open for review. A draft is built and
  checked as every argument is, and goes on the site; its pages and its PDF open
  with the draft notice (`draftNotice`), and the summary and the maturity page
  mark it, so that a reader sent to it knows its claims, sources and ratings may
  still change. -/
  draft : Bool := false
deriving Inhabited, Repr


/-- The notice a draft argument or chapter opens with, in Markdown. It says what
a draft is here: checked as everything else is, with its premises still open to
change. -/
def draftNotice (chapter : Bool) : String :=
  "**Draft.** This " ++ (if chapter then "chapter" else "argument") ++
  " is open for review. The build checks it as it checks every other page, so each " ++
  "result follows from the claims as they now stand, but those claims, their sources " ++
  "and their ratings may still change."

/-- The notice an argument's page or a chapter opens with: the argument's when the
whole argument is a draft, the chapter's when only the chapter is, and none
otherwise. -/
def Argument.noticeFor (a : Argument) (c : Option Chapter := none) : Option String :=
  if a.draft then some (draftNotice false)
  else match c with
    | some c => if c.draft then some (draftNotice true) else none
    | none => none

/-- Whether a chapter of an argument is a draft: marked so itself, or one chapter
of a draft argument. -/
def Argument.chapterIsDraft (a : Argument) (c : Chapter) : Bool := a.draft || c.draft

/-- The title as a list of pages shows it: with "(draft)" after it when it is
one. -/
def draftTitle (title : String) (draft : Bool) : String :=
  if draft then title ++ " (draft)" else title

#guard draftTitle "One king" true == "One king (draft)"
#guard draftTitle "One king" false == "One king"

/-- Namespaces every statement is spelled with, whichever argument it belongs
to. An argument's own namespace is not listed here — it is taken from the
declaration, so a new argument needs no entry. -/
def sharedPrefixes : List String :=
  [ "Testimony.Logic.", "Testimony.People.", "Testimony.", "Logic.", "People." ]

/-- The longest namespace two names share, component by component. -/
def commonPrefix (a b : Name) : Name :=
  let rec go : List String → List String → Name → Name
    | x :: xs, y :: ys, acc => if x == y then go xs ys (acc.str x) else acc
    | _, _, acc => acc
  go (a.components.map (·.toString)) (b.components.map (·.toString)) .anonymous

/-- Strip the namespaces from a pretty-printed statement, so that it reads as
it does in the source file rather than as the pretty-printer spells it from
outside the argument's namespace.

`within` is the namespace the statement was printed in: the pretty-printer
shortens a name by the namespaces it shares with it, so a package built on the
library, harvesting from its own namespace, passes that.

The argument's own namespace comes first and in both forms — fully qualified,
and as the pretty-printer shortens it inside `within` — because
`sharedPrefixes` would otherwise eat a `Testimony.` in front of it and leave
the rest of the namespace standing. -/
def stripNamespaces (ns : Name) (s : String) (within : Name := `Testimony.Doc) : String :=
  let qualified := ns.toString ++ "."
  let shortened := (ns.replacePrefix (commonPrefix ns within) .anonymous).toString ++ "."
  (qualified :: shortened :: sharedPrefixes).foldl (fun acc p => acc.replace p "") s

end Testimony.Doc
