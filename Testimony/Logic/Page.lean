import Testimony.Logic.Line
import Testimony.Logic.TruthTable
import Testimony.Logic.Positions
import Testimony.Argument

/-!
# Testimony.Logic.Page — what a generated page is made of

An argument module is a literate document: a module docstring saying what the
dispute is, `/-! ### … -/` blocks marking its sections, and a docstring on every
package, line, countermodel and result. `Testimony.Tools.Pages` harvests all of
it from the environment in source order; this module is the shape it comes back
in, and `Testimony.Logic.Markdown` and `Testimony.Logic.Latex` are the two
renderings of that shape.

The type sits here rather than in either renderer because neither owns it. The
harvest is medium-independent — a docstring, a package, a pretty-printed
statement — and what differs is only how each is set.
-/

namespace Testimony.Logic.Page

open Testimony

variable {α : Type}

/-- Why one position stands against another, as a page shows it: the data of a
`Because` (`Testimony.Logic.Because`), without its proofs. -/
structure Explanation (α : Type) where
  /-- The position that stands. -/
  holder : String
  /-- The rival it stands against. -/
  rival : String
  /-- Citation and classification for every atom, the holder's. -/
  cite : α → AtomMeta
  /-- The premise the explanation turns on. -/
  crux : Formula α
  /-- Further premises of the holder the break needs. -/
  granted : List (Formula α)
  /-- The premises of the rival that cannot be held with the crux. -/
  core : List (Formula α)
  /-- Whether the holder's conclusion needs the crux, or the crux only answers
  the rival. -/
  derives : Bool
  /-- The citation that rates a crux that is a step rather than a claim, when
  one of the holder's inferences is named as the step's own. -/
  rating : Option Source
  /-- All the holder's cited inferences, which rate its steps together: what a
  page can say of a step whose own rating is not named. -/
  inferences : List Source

namespace Explanation

/-- Whether a formula is a claim or a denied claim, as against a step. -/
def isLiteral : Formula α → Bool
  | .atom _ => true
  | .imp (.atom _) .falsum => true
  | _ => false

/-- The claims an explanation rests on, each once: the crux, when it is a
claim, and the granted grounds. A crux that is a step rests on the step's own
rating instead, not on the claims it mentions — some of which are the rival's. -/
def restsOn [DecidableEq α] (e : Explanation α) : List α :=
  ((if isLiteral e.crux then atomsOf e.crux else []) ++ e.granted.flatMap atomsOf).eraseDups

end Explanation

/-- What happens to one reading of a rival's claim against one position, as a
page shows it: the position, and the explanation if the reading falls to it. -/
structure Fate (α : Type) where
  /-- The position the reading is set against. -/
  against : String
  /-- Why the reading falls, if it does; `none` when the position does not
  reach it. -/
  falls : Option (Explanation α)

/-- One horn of a dilemma, as a page shows it. -/
structure DilemmaHorn (α : Type) where
  /-- The reading, as a phrase. -/
  reading : String
  /-- What the claim commits its holder to, read this way. -/
  commits : Formula α
  /-- What the rival rests the reading on. -/
  grounds : List (Formula α)
  /-- Who reads the claim this way. -/
  source : Source
  /-- What happens to the reading, against each position. -/
  fates : List (Fate α)

/-- Every reading of a rival's claim, answered, as a page shows it: the data
of a `Dilemma` (`Testimony.Logic.Dilemma`), without its proofs. -/
structure Dilemma (α : Type) where
  /-- The rival whose claim is read. -/
  rival : String
  /-- Citation and classification for every atom, the rival's. -/
  cite : α → AtomMeta
  /-- The claim read more than one way. -/
  claim : Formula α
  /-- One horn per reading. -/
  horns : List (DilemmaHorn α)

/-- What an opponent must reject, as a page shows it: the data of an
`OpponentsBurden` (`Testimony.Logic.Burden`), without its proofs. -/
structure Burden where
  /-- The position the burden is on. -/
  holder : String
  /-- What it concludes. -/
  conclusion : String
  /-- Each line's name and the citation rating its reading, in order. -/
  readings : List (String × Option Source)
  /-- The minimal sets of readings whose rejection overturns the case, by
  index into `readings`. -/
  sets : List (List ℕ)

namespace Burden

/-- The readings that belong to no set: rejecting them never helps. -/
def spare (b : Burden) : List String :=
  (b.readings.zipIdx.filter fun (_, i) => !b.sets.any (·.contains i)).map (·.1.1)

end Burden

/-- A dissent, assessed, as a page shows it: the data of an `Assessment`
(`Testimony.Logic.Credibility`), in words. -/
structure Assessed where
  /-- Who dissents. -/
  dissenter : String
  /-- What they dissent from. -/
  against : String
  /-- Whether the checks find a critique: an argued dissent, before any
  standard is applied. -/
  critique : Bool
  /-- What kind of dissent it is, in a sentence. -/
  kind : String
  /-- Under each standard: its name, whether the dissent is credible under it,
  and the claims it asserts that the standard does not admit, by their labels. -/
  standards : List (String × Bool × List String)
  /-- The claims struck because a text refutes them: each claim's label, and what
  the text reads. -/
  struck : List (String × String) := []

/-- A step's rating, computed from its register, as a page shows it: the data
of a `RatedStep` (`Testimony.Logic.Credibility`), in words. -/
structure Rated where
  /-- The step. -/
  step : String
  /-- The citation that rates its support. -/
  support : Source
  /-- Every dissent encoded against it, by who dissents. -/
  register : List String
  /-- The strongest known dissent, if encoded. -/
  steelman : Option String
  /-- Under each standard: its name, the rating, and why, in a phrase. -/
  ratings : List (String × Confidence × String)

/-- A piece of a generated sentence. The renderers set each piece in their own
medium: a party's name in italics, and a defeat with its verb linked to what
explains it. -/
inductive Seg
  /-- Words, written by the generator. -/
  | text (s : String)
  /-- A party, by its package's name. -/
  | party (name : String)
  /-- "*a* defeats *b*", by the two packages' names. -/
  | defeat (a b : String)

/-- A premise a party holds at its weakest link: the claim (or its denial, or
the party's inference), how firmly it is held, and who says so. -/
structure Held where
  /-- What is held. -/
  what : String
  /-- At what confidence. A denied claim ranks `disputed`, whatever its
  citation, because the citation rates the claim and not its denial. -/
  confidence : Confidence
  /-- The citation that rates it. -/
  source : Source

/-- A party a verdict rests on, and its weakest link: the lowest rating among
its premises and inferences, with every premise held at that rating. -/
structure Reading where
  /-- The party, by its package's name. -/
  party : String
  /-- Its weakest link; empty if it has no rated premise. -/
  weakest : List Held

/-- Why a verdict holds, as a page shows it: the claim, then the reasons as an
indented list, both generated from a checked witness
(`Testimony.Logic.Verdict`); and what the reasons rest on. -/
structure Verdict where
  /-- What the verdict says. -/
  claim : List Seg
  /-- The reasons, each with its depth in the list. -/
  reasons : List (Nat × List Seg)
  /-- Every cell of the defeat table the reasons use: attacker, attacked, and
  whether the one defeats the other. -/
  cells : List (String × String × Bool)
  /-- Every party those cells involve, at its weakest link. -/
  readings : List Reading

/-- A `Because` on the page, found by the pair it explains: the holder's name,
the rival's name, and the declaration. A defeat of the rival by the holder links
to it. -/
abbrev BecauseLink := String × String × String

/-- The declaration explaining why `a` defeats `b`, if the page has one. -/
def becauseFor (links : List BecauseLink) (a b : String) : Option String :=
  (links.find? fun (h, r, _) => h == a && r == b).map (·.2.2)

/-- What an edge of a dispute's graph is. A support, and each attack derived
through support, carries whether the same pair is already a defeat. -/
inductive EdgeKind
  /-- The first defeats the second. -/
  | defeat
  /-- The first's conclusion entails a claim the second rests on. -/
  | support (alsoDefeats : Bool)
  /-- The first supports a party that defeats the second. -/
  | supportedAttack (alsoDefeats : Bool)
  /-- The first defeats a party that supports the second. -/
  | secondaryAttack (alsoDefeats : Bool)
  /-- The first's whole case is part of the second's. -/
  | partOf
  /-- The first defeats a party whose case is part of the second's. -/
  | partAttack (alsoDefeats : Bool)

/-- A dispute's graph, as a page shows it (`Testimony.Logic.Map`): the parties,
numbered, and every edge between them by number. -/
structure Graph where
  /-- The parties, by their packages' names, in the order they are numbered. -/
  nodes : List String
  /-- Every edge: from, to, and what it is. -/
  edges : List (Nat × Nat × EdgeKind)

namespace Graph

/-- Where party `k` of `n` sits on the unit circle, the first at the top and the
rest clockwise: the layout both renderings draw. -/
def position (n k : Nat) : Float × Float :=
  let θ := 3.141592653589793 / 2 - 2 * 3.141592653589793 * k.toFloat / n.toFloat
  (Float.cos θ, Float.sin θ)

/-- A party's name broken at spaces into lines of at most `width` characters, so
that it fits in the box both renderings draw for it; a word longer than `width`
has a line to itself. -/
def wrap (s : String) (width : Nat) : List String :=
  let words := (s.splitOn " ").filter (!·.isEmpty)
  let (lines, last) := words.foldl (init := (([] : List String), "")) fun (acc, cur) w =>
    if cur.isEmpty then (acc, w)
    else if cur.length + 1 + w.length ≤ width then (acc, cur ++ " " ++ w)
    else (acc ++ [cur], w)
  if last.isEmpty then lines else lines ++ [last]

/-- What a party's box in the drawing says: its number, which the tables below
the drawing use, then its name. -/
def label (g : Graph) (k : Nat) : String :=
  toString (k + 1) ++ ". " ++ g.nodes.getD k ""

/-- The most characters a line of a party's box holds. -/
def boxChars : Nat := 20

/-- A party's box as both renderings draw it, measured in line heights: its
lines, its centre (`y` up) and half its width and height. A character is taken
as half a line height wide, which errs wide for the fonts both renderings use. -/
structure Box where
  /-- The label, a line at a time. -/
  lines : List String
  /-- The centre, across. -/
  x : Float
  /-- The centre, up. -/
  y : Float
  /-- Half the width. -/
  hw : Float
  /-- Half the height. -/
  hh : Float

/-- Whether two boxes come closer than `gap` line heights, across and up at once. -/
def Box.crowds (gap : Float) (a b : Box) : Bool :=
  (a.x - b.x).abs < a.hw + b.hw + gap && (a.y - b.y).abs < a.hh + b.hh + gap

/-- Every party's box, set clockwise from the top on an ellipse `s` line heights
tall and a fifth wider than that. -/
def placed (g : Graph) (s : Float) : List Box :=
  let n := g.nodes.length
  (List.range n).map fun k =>
    let ls := wrap (g.label k) boxChars
    let (x, y) := position n k
    let widest := (ls.map String.length).foldl max 0
    { lines := ls, x := 1.2 * s * x, y := s * y
      hw := widest.toFloat * 0.25 + 0.5, hh := ls.length.toFloat * 0.5 + 0.3 }

/-- Whether no two boxes come within a line height of each other, so that an
arrow can pass between any two. -/
def clear (bs : List Box) : Bool :=
  bs.zipIdx.all fun (a, i) => bs.zipIdx.all fun (b, j) => i ≥ j || !a.crowds 1 b

/-- The boxes on the smallest ellipse, from `s` up in steps of four in a hundred,
on which they are `clear`; `fuel` steps at most. -/
def grow (g : Graph) : Nat → Float → List Box
  | 0, s => g.placed s
  | fuel + 1, s => if clear (g.placed s) then g.placed s else grow g fuel (s * 1.04)

/-- Every party's box, set clockwise from the top on an ellipse a fifth wider
than it is tall, the ellipse grown until no two boxes come within a line height
of each other, so that an arrow can pass between any two. -/
def layout (g : Graph) : List Box := g.grow 200 2

/-- The smallest rectangle holding every box: least across, least up, most
across, most up. -/
def bounds (bs : List Box) : Float × Float × Float × Float :=
  bs.foldl (fun (x0, y0, x1, y1) b =>
    (min x0 (b.x - b.hw), min y0 (b.y - b.hh), max x1 (b.x + b.hw), max y1 (b.y + b.hh)))
    (0, 0, 0, 0)

/-- How far from a box's centre, along the unit direction `(ux, uy)`, its edge
lies: where an arrow leaving or reaching it starts or stops. -/
def Box.reach (b : Box) (ux uy : Float) : Float :=
  let across := if ux.abs < 1e-6 then 1e9 else b.hw / ux.abs
  let up := if uy.abs < 1e-6 then 1e9 else b.hh / uy.abs
  min across up

/-- A dispute with no edge to draw, said in words: its positions, named by
`name`, stand apart. Both renderings print this in place of an empty picture
and an empty table. -/
def apartWords (g : Graph) (name : String → String) : String :=
  let names := g.nodes.map name
  let list := match names.reverse with
    | [] => ""
    | [a] => a
    | [b, a] => a ++ " and " ++ b
    | z :: rest => ", ".intercalate rest.reverse ++ ", and " ++ z
  match names.length with
  | 0 => "The dispute hears no positions, so there is nothing to draw."
  | 1 => list ++ " is the only position heard, so there is nothing to draw."
  | 2 => list ++ " stand apart: neither defeats the other, supports it, or is part of it, " ++
      "so there is nothing to draw."
  | _ => list ++ " stand apart: none defeats another, supports it, or is part of it, " ++
      "so there is nothing to draw."

/-- What an edge is, in words, for the table. -/
def EdgeKind.describe : EdgeKind → String
  | .defeat => "defeats"
  | .support d => "supports" ++ (if d then " — and defeats" else "")
  | .supportedAttack d =>
    "supported attack" ++ (if d then " — already a defeat" else " — not a defeat")
  | .secondaryAttack d =>
    "secondary attack" ++ (if d then " — already a defeat" else " — not a defeat")
  | .partOf => "is part of"
  | .partAttack d =>
    "attack on a part" ++ (if d then " — already a defeat" else " — not a defeat")

/-- Whether an edge is drawn: defeats and supports are; the attacks derived
through support are listed in the table only. -/
def EdgeKind.drawn : EdgeKind → Bool
  | .defeat | .support _ | .partOf => true
  | _ => false

/-- The derived attacks that are not already defeats. -/
def undirected (g : Graph) : Nat :=
  (g.edges.filter fun (_, _, k) => match k with
    | .supportedAttack false | .secondaryAttack false | .partAttack false => true
    | _ => false).length

/-- The pairs in which one party both supports and defeats the other. -/
def conflicted (g : Graph) : Nat :=
  (g.edges.filter fun (_, _, k) => match k with
    | .support true => true
    | _ => false).length

/-- What one cell of the grid shows: the marks for every edge from party `i` to
party `j`, in a fixed order. `✗` defeats; `+` supports; `⊂` is part of; `→` an
attack derived through support or parts that is not itself a defeat (a derived
attack that is already a defeat shows only as `✗`). Empty if there is none. -/
def marks (g : Graph) (i j : Nat) : List String :=
  let ks := (g.edges.filter fun (a, b, _) => a == i && b == j).map (·.2.2)
  let has (p : EdgeKind → Bool) := ks.any p
  (if has (fun | .defeat => true | _ => false) then ["✗"] else []) ++
  (if has (fun | .support _ => true | _ => false) then ["+"] else []) ++
  (if has (fun | .partOf => true | _ => false) then ["⊂"] else []) ++
  (if has (fun
      | .supportedAttack false | .secondaryAttack false | .partAttack false => true
      | _ => false) then ["→"] else [])

/-- The grid's key, in words, shared by both renderings. -/
def gridKey : String :=
  "Read along a row: what the position named on the left does to the position " ++
  "numbered at the top. ✗ defeats it; + supports it; ⊂ is part of its case; " ++
  "→ attacks it through a party it supports or is part of, without defeating it."

end Graph

#guard Graph.wrap "The treasury of merits (Clement VI, Unigenitus)" 20 ==
  ["The treasury of", "merits (Clement VI,", "Unigenitus)"]
#guard Graph.wrap "" 24 == []
#guard Graph.wrap "Supercalifragilistic short" 5 == ["Supercalifragilistic", "short"]
#guard Graph.label ⟨["Gregory", "Leo"], []⟩ 1 == "2. Leo"
-- Seventeen long names, the most a dispute has yet: no two boxes even touch.
#guard
  let g : Graph := ⟨(List.range 17).map fun _ =>
    "Trent, against 'not by works', read as what Paul's word means, with roads", []⟩
  let bs := Graph.layout g
  bs.length == 17 && bs.zipIdx.all fun (a, i) => bs.zipIdx.all fun (b, j) =>
    i ≥ j || !a.crowds 0 b

/-- A dilemma's grid: the positions its readings are set against, in the order
the first reading meets them, so each column is one position. -/
def Dilemma.positions (d : Dilemma α) : List String :=
  (d.horns.flatMap fun h => h.fates.map (·.against)).eraseDups

/-- A dilemma grid's key, in words, shared by both renderings. -/
def Dilemma.gridKey : String :=
  "✗ falls: the reading cannot be held against that position, and where it breaks " ++
  "is set out below. ✓ stands: the position does not reach it. A blank cell: the " ++
  "reading is not set against that position."

/-- Whether reading `h` falls against position `p`: `some true` if it cannot be
held against it, `some false` if it is not reached, `none` if it is not set
against `p`. -/
def DilemmaHorn.fallsAgainst (h : DilemmaHorn α) (p : String) : Option Bool :=
  (h.fates.find? (·.against == p)).map (·.falls.isSome)

/-- One turn of an exchange, as a page shows it: the data of a bundle's `Turn`
(`Testimony.Logic.Bundle`), in words. -/
structure ExchangeTurn where
  /-- The party, by its package's name. -/
  party : String
  /-- What the page says of the turn. -/
  doc : String
  /-- How it stands to an earlier turn: `answers`, `meets`, `standsApart`,
  `responds`, `evades`, `restates`, `concedes`, `shifts`, `ignores`, or empty
  when it only enters. -/
  relation : String := ""
  /-- The earlier turn's party, by its package's name; empty if none. -/
  target : String := ""
  /-- The declaration of the line the turn quotes; empty if none. -/
  quoting : String := ""
  /-- The fallacies that line declares it commits, by kind. -/
  findings : List String := []
  /-- The party of the first later turn that answers this one; empty if none. -/
  answeredBy : String := ""
  /-- What the turn's position concludes, in words; empty if not known. -/
  concludes : String := ""
  /-- What the earlier turn's position concludes; empty if none. -/
  targetConcludes : String := ""
  /-- The party of the first earlier turn that answers the earlier turn named;
  empty if none. -/
  answeredEarlierBy : String := ""
  /-- The parties of the earlier turns that defeated the position the turn sets
  out again, and that it does not defeat in return. -/
  leftStanding : List String := []
  /-- The title of the work the turn comes from; empty if it names none. -/
  source : String := ""
  /-- That work's date, as the page writes it ("1547", "c. 390"); empty if none. -/
  year : String := ""
deriving Repr

/-- An exchange, as a page shows it: its turns in order, and every pair of the
parties they set out, with whether each defeats the other. -/
structure Exchange where
  /-- The turns, in the order a reader meets them. -/
  turns : List ExchangeTurn
  /-- Each pair of distinct parties, in the order the turns first set them out:
  the two names, whether the first defeats the second, and the reverse. -/
  pairs : List (String × String × Bool × Bool)
deriving Repr

namespace Exchange

/-- The sentence that joins a turn to the earlier one it names, in words, as the
solver found it. Empty for a turn that only enters. -/
def connective (t : ExchangeTurn) : List Seg :=
  match t.relation with
  | "answers" =>
    [.text "This answers ", .party t.target, .text ": it defeats it, and ", .party t.target,
      .text " does not defeat it in return."]
  | "meets" =>
    [.party t.party, .text " and ", .party t.target,
      .text " defeat each other, so neither gives way."]
  | "standsApart" =>
    [.party t.party, .text " and ", .party t.target,
      .text " stand apart: neither defeats the other."]
  | "responds" =>
    [.text "This replies to ", .party t.target,
      .text " on a claim the two share, but neither defeats the other."]
  | "evades" =>
    let lead := "It is told as a reply, but it shares no claim with "
    let charge := ", and no meaning: it is a red herring, a reply that changes the " ++
      "subject. It is set out here to be answered"
    [.text lead, .party t.target, .text charge] ++
      (if t.answeredBy.isEmpty then [.text "."]
       else [.text " by ", .party t.answeredBy, .text "."])
  | "restates" =>
    [.text "This sets out the position of ", .party t.target,
      .text " again, with the same conclusion."]
  | "ignores" =>
    let names := (t.leftStanding.map Seg.party).intersperse (.text " and ")
    [.text "This sets out the position of ", .party t.target,
      .text " again, with the same conclusion, but it does not defeat "] ++ names ++
      [.text (", which defeated that position. That is ignoring the rebuttal: " ++
        "restating a position without answering what defeated it. It is set out here " ++
        "to be answered")] ++
      (if t.answeredBy.isEmpty then [.text "."]
       else [.text " by ", .party t.answeredBy, .text "."])
  | "concedes" =>
    [.text "This gives up what ", .party t.target, .text (" concluded (" ++
      t.targetConcludes ++ "), and says so. It concludes instead: " ++ t.concludes ++ ".")]
  | "shifts" =>
    let after : List Seg := if t.answeredEarlierBy.isEmpty then [] else
      [.text " once ", .party t.answeredEarlierBy, .text " had answered it"]
    [.text "It is told as the position of ", .party t.target,
      .text (" again, but it concludes something else. That position concluded (" ++
        t.targetConcludes ++ "), and this concludes (" ++ t.concludes ++ ")")] ++ after ++
      [.text (". That is moving the goalposts: changing what is defended once it has " ++
        "been answered. It is set out here to be answered")] ++
      (if t.answeredBy.isEmpty then [.text "."]
       else [.text " by ", .party t.answeredBy, .text "."])
  | _ => []

/-- What a turn quoting a declared fallacy says of it, in words. Empty for a
turn that quotes none. -/
def declared (t : ExchangeTurn) : List Seg :=
  if t.findings.isEmpty then [] else
  let what := String.intercalate " and " (t.findings.map ("a " ++ ·))
  let lead := "The line it quotes commits " ++ what ++
    ", and says so where it is written. It is set out here to be answered"
  if t.answeredBy.isEmpty then [.text (lead ++ ".")]
  else [.text (lead ++ " by "), .party t.answeredBy, .text "."]

/-- The parties the turns set out, in order, each once. -/
def parties (x : Exchange) : List String := (x.turns.map (·.party)).eraseDups

/-- Whether some turn already says how the two parties stand. -/
def joined (x : Exchange) (a b : String) : Bool :=
  x.turns.any fun t => !t.relation.isEmpty &&
    ((t.party == a && t.target == b) || (t.party == b && t.target == a))

/-- Above this many parties, the page sets the defeats out as a table as well
as in words. -/
def manyParties : Nat := 5

/-- How the parties of an exchange stand to one another, as a paragraph: that
they all defeat each other, or that none does, or else the defeats between the
pairs no turn has joined. Empty when the turns have already said how every pair
stands. A page with more than `manyParties` parties says how many pairs have a
defeat, and sets them out in a table. -/
def summary (x : Exchange) : List Seg :=
  let n := x.parties.length
  let defeats := x.pairs.filter fun (_, _, ab, ba) => ab || ba
  let unjoined := x.pairs.filter fun (a, b, _, _) => !x.joined a b
  if n < 2 || unjoined.isEmpty then []
  else if x.pairs.all (fun (_, _, ab, ba) => ab && ba) then
    [.text (if n == 2 then "The two positions defeat each other, so neither gives way."
      else "Each of these positions defeats every other, so none of them gives way.")]
  else if defeats.isEmpty then
    [.text (if n == 2 then "Neither position defeats the other."
      else "None of these positions defeats another.")]
  else if n > manyParties then
    [.text ("Between the " ++ toString n ++ " positions told here, " ++
      toString defeats.length ++ " of the " ++ toString x.pairs.length ++
      " pairs have a defeat, one way or both, as the table sets out.")]
  else
    let one : String × String × Bool × Bool → List Seg
      | (a, b, true, true) => [.defeat a b, .text ", and ", .defeat b a, .text "."]
      | (a, b, true, false) => [.defeat a b, .text ", and is not defeated by it."]
      | (a, b, _, _) => [.defeat b a, .text ", and is not defeated by it."]
    let found := unjoined.filter fun (_, _, ab, ba) => ab || ba
    let sentences := (found.map one).intersperse [.text " "] |>.flatten
    let rest := if found.length == unjoined.length then [] else
      [.text (if found.isEmpty then "No other pair of these positions defeats either way."
        else " No other pair defeats either way.")]
    (if found.isEmpty then [] else [.text "Of the pairs no turn has joined: "]) ++
      sentences ++ rest

end Exchange

/-- **A statement in logic notation**, as a page sets it beside its English: a
string of mathematics with the argument's claims and formulas left in, so each
rendering can number a claim as its legend does and link it there. `tex` is
mathematics as LaTeX writes it, which MathJax reads on the site too. -/
inductive Sym (α : Type) where
  /-- A claim: its variable, numbered and linked as the legend numbers it. -/
  | atom (a : α)
  /-- A formula over the claims, set as the derivations set one. -/
  | formula (φ : Formula α)
  /-- Mathematics as LaTeX writes it. -/
  | tex (s : String)
  /-- Pieces set one after another. -/
  | seq (parts : List (Sym α))
  /-- A statement whose positions are written short, and its key: each set of
  positions as its letter (`W`), and each position as `V` with a few letters
  beneath it (`V` with `Luke7`), with what the set is and the full name of the
  position. A set of twenty pairs of positions is unreadable with every name in
  full, so each is written short, and the key under the statement says which
  is which. -/
  | key (stmt : Sym α) (entries : List (String × String))

namespace Sym

/-- Every claim a statement mentions, in the order it mentions them. -/
def atoms : Sym α → List α
  | .atom a => [a]
  | .formula φ => atomsOf φ
  | .tex _ => []
  | .seq ps => ps.attach.flatMap fun ⟨p, _⟩ => atoms p
  | .key st _ => atoms st

/-- The key of a statement whose positions are written short; empty if they
are written in full. -/
def keyOf : Sym α → List (String × String)
  | .key _ es => es
  | _ => []

end Sym

/-- One column of a truth table's tests or of what follows, as a page sets it:
its label, its words, its formula in symbols (as text and as LaTeX), and, for a
test, its source. -/
structure TableColumnView where
  /-- The mark that heads the column (①, Ⓐ). -/
  label : String
  /-- What it says, in words. -/
  words : String
  /-- The formula in symbols, as text. -/
  formula : String
  /-- The formula as LaTeX mathematics. -/
  formulaTex : String
  /-- The source a test rests on; `none` for what follows. -/
  source : Option Source
  /-- Whether the test is proposed here rather than drawn by a cited reader. -/
  proposed : Bool

/-- **A truth table as a page sets it**: the claims' headings and letters, the
tests, what follows, and every row, numbered from 1 in list order. A row gives
each claim's value, each test's, whether the row is allowed, and each
statement's that follows. -/
structure TableView where
  /-- Each claim's heading and letter. -/
  claims : List (String × String)
  /-- The tests. -/
  tests : List TableColumnView
  /-- What follows. -/
  follows : List TableColumnView
  /-- Every row: claims, tests, allowed, what follows. -/
  rows : List (List Bool × List Bool × Bool × List Bool)

section tableView

variable {β : Type} [DecidableEq β]

/-- A formula in symbols, with each claim written as its letter. A conditional
brackets a conditional on its left and anything compound on its right; a
conjunction or disjunction brackets any compound part but its own kind. So
`B ∧ (W ∨ ¬W) → J` and `B → (J ∧ (W ∨ ¬W))`, as they are written by hand. -/
def formulaIn (letter : β → String) (tex : Bool) : Formula β → String
  | .atom a => letter a
  | .falsum => if tex then "\\bot" else "⊥"
  | .imp p .falsum =>
      (if tex then "\\neg " else "¬") ++ wrap (formulaIn letter tex p) (simple p)
  | .and p q =>
      wrap (formulaIn letter tex p) (simple p || isAnd p) ++ (if tex then " \\wedge " else " ∧ ") ++
        wrap (formulaIn letter tex q) (simple q || isAnd q)
  | .or p q =>
      wrap (formulaIn letter tex p) (simple p || isOr p) ++ (if tex then " \\vee " else " ∨ ") ++
        wrap (formulaIn letter tex q) (simple q || isOr q)
  | .imp p q =>
      wrap (formulaIn letter tex p) (!isImp p) ++ (if tex then " \\to " else " → ") ++
        wrap (formulaIn letter tex q) (simple q)
where
  /-- A part, in brackets unless `bare`. -/
  wrap (s : String) (bare : Bool) : String := if bare then s else "(" ++ s ++ ")"
  /-- Whether a formula is a letter, or the negation of one. -/
  simple : Formula β → Bool
    | .atom _ => true
    | .falsum => true
    | .imp p .falsum => simple p
    | _ => false
  /-- Whether a formula is a conditional, and not a negation. -/
  isImp : Formula β → Bool
    | .imp _ .falsum => false
    | .imp _ _ => true
    | _ => false
  /-- Whether a formula is a conjunction. -/
  isAnd : Formula β → Bool
    | .and _ _ => true
    | _ => false
  /-- Whether a formula is a disjunction. -/
  isOr : Formula β → Bool
    | .or _ _ => true
    | _ => false

/-- A letter as LaTeX mathematics: a prime as TeX writes it. -/
def texLetter (s : String) : String := s.replace "′" "'"

/-- **A truth table as a page sets it** (`TableView`), every row evaluated. -/
def tableView (t : TruthTable β) : TableView :=
  let letter (a : β) : String := ((t.claims.find? (·.claim == a)).map (·.letter)).getD "?"
  let col (c : TableColumn β) : TableColumnView :=
    { label := c.label, words := c.words
    , formula := formulaIn letter false c.formula
    , formulaTex := formulaIn (texLetter ∘ letter) true c.formula
    , source := c.source
    , proposed := match c.source with
        | some s => match s.primary with
          | .proposal _ => true
          | _ => false
        | none => false }
  { claims := t.claims.map fun c => (c.heading, c.letter)
  , tests := t.tests.map col
  , follows := t.follows.map col
  , rows := t.rows.map fun r =>
      ( t.claimList.map r
      , t.tests.map (holdsB r ·.formula)
      , t.allowed r
      , t.follows.map (holdsB r ·.formula) ) }

/-- One position, as a page sets it: its name, who holds it, and its own tests. -/
structure PositionView where
  /-- The position's name. -/
  name : String
  /-- Who holds it, in words. -/
  holder : String
  /-- Its own tests. -/
  tests : List TableColumnView

/-- **Positions set as truth tables, as a page sets them**: the claims' headings
and letters; the shared tests; each position and its tests; the rows at least
one position allows, each with its number, its claims, and whether each
position allows it; how many rows there are in all; and how each pair stands. -/
structure StandingsView where
  /-- Each claim's heading and letter. -/
  claims : List (String × String)
  /-- The tests every position holds. -/
  shared : List TableColumnView
  /-- The positions, in order. -/
  positions : List PositionView
  /-- The rows some position allows: number, claims, allowed by each position. -/
  rows : List (Nat × List Bool × List Bool)
  /-- How many rows the table has in all. -/
  total : Nat
  /-- How each pair of positions stands. -/
  pairs : List PairStanding
  /-- The theorem that settles the table, by name: the kernel checked every
  row each position allows and every pair's standing, as written there. -/
  settledBy : String

/-- **Positions set as truth tables, as a page sets them** (`StandingsView`),
from a proof that the table settles `s`. What each position allows and how each
pair stands are read from `s`, which the kernel checked, and not computed again
beside it; only the claims' values in each numbered row are worked out here. -/
def standingsView {t : PositionTable β} {s : Settlement} (_ : t.Settles s)
    (settledBy : String) : StandingsView :=
  let col (c : TableColumn β) : TableColumnView :=
    (tableView { claims := t.claims, tests := [c], follows := [] }).tests.headD
      { label := c.label, words := c.words, formula := "", formulaTex := "", source := c.source
      , proposed := false }
  let rows := TruthTable.rowsOf (t.claims.map (·.claim))
  let numbered := rows.zipIdx.map fun (r, k) =>
    (k + 1, t.claims.map (r ·.claim), s.allows.map fun (_, ks) => ks.contains (k + 1))
  { claims := t.claims.map fun c => (c.heading, c.letter)
  , shared := t.shared.map col
  , positions := t.positions.map fun p =>
      { name := p.name, holder := p.holder, tests := p.tests.map col }
  , rows := numbered.filter fun (_, _, oks) => oks.any id
  , total := rows.length
  , pairs := s.pairs
  , settledBy := settledBy }

end tableView

/-- One element of a generated page.

`prose` is a module docstring, lifted whole; the rest are declarations, each
carrying its own docstring and whatever rendering its type admits. The cases
are the shapes an argument module actually declares, and `other` is the honest
fallback — a declaration the renderer has no special reading of is still
listed, with its source, rather than silently dropped. -/
inductive Item (α : Type)
  /-- Prose lifted from a module docstring. Markdown, as docstrings are. -/
  | prose (markdown : String)
  /-- A named position: its premises and its conclusion. -/
  | package (decl doc : String) (pkg : ArgumentPackage α)
  /-- A named line of reason: its grounds, its step, what it delivers. -/
  | line (decl doc : String) (l : Line α)
  /-- A named formula, usually an inference step. -/
  | formula (decl doc : String) (φ : Formula α)
  /-- A named list of formulas, usually grounds shared between lines. -/
  | formulas (decl doc : String) (φs : List (Formula α))
  /-- Who holds something, where, and how firmly: a `Source`, usually the
  rating of an inference step. -/
  | source (decl doc : String) (s : Source)
  /-- One claim's citation, written out on its own: an `AtomMeta`. -/
  | claim (decl doc : String) (m : AtomMeta)
  /-- A reading written as a valuation, usually a countermodel: each claim on
  the page, with whether the reading takes it as true. Read off the definition
  when the page is harvested, one claim at a time. -/
  | reading (decl doc : String) (truth : List (α × Bool))
  /-- A position made from a line of reason as it stands (`Line.asPackage`): the
  line it argues, by name, so the page points to the line instead of setting
  its grounds and step out a second time. -/
  | fromLine (decl doc line : String) (pkg : ArgumentPackage α)
  /-- Which position each party argues from (`Party → ArgumentPackage Claim`):
  the name of each party's position, in the order the parties are declared. -/
  | positions (decl doc : String) (names : List String)
  /-- A dispute: the names of the positions it hears, and the declaration that
  gives each party its position, if it has one by name (empty if not). -/
  | dispute (decl doc : String) (parties : List String) (node : String)
  /-- A register of dissents for a dispute: the positions it assesses as
  dissents, and the steps they are rated against. -/
  | register (decl doc : String) (assessed steps : List String)
  /-- A claim refuted by what a text reads: the claim, what the text reads, and
  its citation. -/
  | refutation (decl doc : String) (claim : α) (reads : String) (reading : Source)
  /-- A rebuttal (`Testimony.Semantics.Rebuttal`): the reading it answers, who reads it so,
  the claim given as the reason if the reason is a claim, and the reason in words. -/
  | rebuttal (decl doc readBy : String) (reading : α) (reason : Option α) (why : String)
  /-- Words of the Greek New Testament: where they stand, and the words. -/
  | greek (decl doc : String) (place : String) (words : List String)
  /-- A source that takes its rating where it is used (`Confidence → Source`):
  its references, read at one rating. -/
  | sourceFn (decl doc : String) (s : Source)
  /-- A named list, said as a lead sentence and its entries: the lines a
  position gathers, say. The entries are plain text. -/
  | listing (decl doc lead : String) (entries : List String)
  /-- A list of sources, each said in words. -/
  | sources (decl doc : String) (ss : List Source)
  /-- A declaration said in one plain sentence: a passage, a pinpoint. -/
  | said (decl doc text : String)
  /-- How a later text stands to an earlier one: an `IntertextEdge`. -/
  | edge (decl doc : String) (e : IntertextEdge)
  /-- A tradition's reading of a passage: an `Interpretation`, under the name of
  the criterion it serves, if it serves one (empty if not). -/
  | interpretation (decl doc criterion : String) (i : Interpretation)
  /-- One reading of a rival's ambiguous claim: its name, what it commits the
  reader to, and who reads it so. -/
  | dilemmaReading (decl doc name : String) (commits : Formula α) (s : Source)
  /-- A rule written as a table of true and false: its inputs, by name, and for
  each row of inputs whether the rule allows it. -/
  | truthTable (decl doc : String) (inputs : List String) (rows : List (List Bool × Bool))
  /-- A truth table over claims, with its tests and what follows from them:
  every row evaluated (`TableView`). -/
  | table (decl doc : String) (t : TableView)
  /-- Positions set as truth tables, and how each pair stands
  (`StandingsView`). -/
  | standings (decl doc : String) (s : StandingsView)
  /-- A claim one position holds and another denies, both defensible: the names
  of the two positions, and the claim. -/
  | contested (decl doc holder denier : String) (φ : Formula α)
  /-- A helper for writing the argument down, said by its docstring alone: what
  it gives is set out where it is used. -/
  | helper (decl doc : String)
  /-- A citation function, `Claim → AtomMeta`: what it cites each claim to.
  Read off the definition when the page is harvested, one claim at a time,
  so the page shows the citations and not a function's signature. -/
  | citation (decl doc : String) (cite : α → AtomMeta)
  /-- A declaration shown as Lean: anything the renderer does not read. -/
  | other (decl doc source : String)
  /-- A result: its statement in logic notation, set beside its docstring. -/
  | result (decl doc : String) (stated : Sym α) (proposed : Bool)
  /-- Why one position stands against another: a `Because`. -/
  | because (decl doc : String) (e : Explanation α)
  /-- Every reading of a rival's claim, answered: a `Dilemma`. -/
  | dilemma (decl doc : String) (d : Dilemma α)
  /-- What an opponent must reject: an `OpponentsBurden` result, its statement
  in logic notation beside its docstring. -/
  | burden (decl doc : String) (stated : Sym α) (b : Burden)
  /-- A dispute's verdict, with the reasons generated from its witness, the
  page's `Because` declarations to link its defeats to, and the theorem that
  proves the defeat table (empty if none was found). -/
  | verdict (decl doc : String) (v : Verdict) (links : List BecauseLink) (table : String)
  /-- A dispute's graph, with the theorems proving its defeat, support and
  part-of tables (each empty if none was found). -/
  | graph (decl doc : String) (g : Graph) (defeatTable supportTable partTable : String)
  /-- A dissent, assessed under every standard: an `Assessment`. -/
  | assessed (decl doc : String) (a : Assessed)
  /-- A step's rating, computed from its register: a `RatedStep`. -/
  | rated (decl doc : String) (r : Rated)
  /-- An exchange between positions, told in order: its turns, and how each
  stands to an earlier one, as the solver finds it (`Logic.Bundle`). A defeat it
  states links to the `Because` explaining it, if the page has one. -/
  | exchange (decl doc : String) (x : Exchange) (links : List BecauseLink)

namespace Item

/-- Every atom this item mentions, in the order it mentions them. -/
def atoms [DecidableEq α] : Item α → List α
  | .package _ _ pkg => pkg.atoms
  | .fromLine _ _ _ pkg => pkg.atoms
  | .refutation _ _ a _ _ => [a]
  | .rebuttal _ _ _ a r _ => a :: r.toList
  | .dilemmaReading _ _ _ φ _ => atomsOf φ
  | .contested _ _ _ _ φ => atomsOf φ
  | .result _ _ st _ => st.atoms
  | .burden _ _ st _ => st.atoms
  | .line _ _ l => (l.premises ++ [l.delivers]).flatMap atomsOf
  | .formula _ _ φ => atomsOf φ
  | .formulas _ _ φs => φs.flatMap atomsOf
  | .because _ _ e => (e.crux :: e.granted ++ e.core).flatMap atomsOf
  | .dilemma _ _ d =>
    atomsOf d.claim ++ d.horns.flatMap fun h =>
      atomsOf h.commits ++ h.grounds.flatMap atomsOf ++ h.fates.flatMap fun f => match f.falls with
        | some e => (e.crux :: e.granted ++ e.core).flatMap atomsOf
        | none => []
  | _ => []

end Item

/-- **A tool of the library, as a reader meets it on a page.** Each kind of item
a page is made of shows one of these, and each answers a question a reader
brings to an argument: what a position holds, where two positions part, what an
opponent must give up. An argument set as chapters lists, in its opening
chapter, which tools each chapter uses (`Item.tool`), read off the items the
chapter is made of, so the list cannot name a tool a chapter does not use. -/
inductive Tool
  /-- A position written out premise by premise, each premise cited. -/
  | position
  /-- A line of reason: its grounds, the step from them, and who draws it. -/
  | step
  /-- A reading of the claims on which a position's premises hold and its
  conclusion fails. -/
  | countermodel
  /-- A result proved from the premises: what follows, or what does not. -/
  | result
  /-- A claim set out as a truth table, every row checked. -/
  | truthTable
  /-- Rival positions set as tests over the same facts, compared row by row. -/
  | positions
  /-- The one step where two positions part, with what each grants. -/
  | crux
  /-- Every reading of a rival's ambiguous claim, each answered. -/
  | dilemma
  /-- The readings an opponent must reject, every way of rejecting them listed. -/
  | burden
  /-- The positions heard against each other, who defeats whom, and what survives. -/
  | dispute
  /-- An exchange told in the order its voices wrote, each turn dated. -/
  | exchange
  /-- A reading shown wrong, for a reason the build checks. -/
  | rebuttal
  /-- A rating computed from who grants a step's grounds and denies it. -/
  | rating
  /-- The Greek or Hebrew words themselves, with their English. -/
  | original
  /-- How a later text stands to an earlier one: quotation, allusion, type. -/
  | intertext
  deriving DecidableEq, Repr, Inhabited

namespace Tool

/-- Every tool, in the order a reader meets them: what a position is and what
follows from it, then where positions part, then how they are weighed. -/
def all : List Tool :=
  [ .position, .step, .result, .countermodel, .truthTable, .positions, .crux, .dilemma
  , .burden, .rebuttal, .dispute, .exchange, .rating, .original, .intertext ]

/-- The tool's name, in plain words. -/
def name : Tool → String
  | .position => "A position, premise by premise"
  | .step => "A line of reason"
  | .countermodel => "A countermodel"
  | .result => "A checked result"
  | .truthTable => "A truth table"
  | .positions => "Positions compared row by row"
  | .crux => "Where two positions part"
  | .dilemma => "Every reading answered"
  | .burden => "What an opponent must give up"
  | .dispute => "The positions weighed"
  | .exchange => "An exchange told in order"
  | .rebuttal => "A reading shown wrong"
  | .rating => "How a rating is reached"
  | .original => "The original words"
  | .intertext => "How one text uses another"

/-- The question a reader brings that the tool answers. -/
def question : Tool → String
  | .position => "What does each side hold, and on whose word?"
  | .step => "How does a conclusion follow from its grounds, and who draws it?"
  | .countermodel => "If I deny this premise, what do I lose?"
  | .result => "What follows from these premises, and what does not?"
  | .truthTable => "What does this claim allow, case by case?"
  | .positions => "Where do these positions agree, and in which case do they part?"
  | .crux => "Where exactly do these two part?"
  | .dilemma => "What if the other side means something else by it?"
  | .burden => "What would the other side have to deny?"
  | .rebuttal => "Why is this reading wrong?"
  | .dispute => "When the positions meet, which survive?"
  | .exchange => "Who answered whom, and when?"
  | .rating => "How firm is this step, and who disputes it?"
  | .original => "What do the Greek and Hebrew actually say?"
  | .intertext => "How does a later text use an earlier one?"

-- Every tool is listed once, and each has a name and a question.
#guard all.length == 15 && all.eraseDups.length == 15
#guard all.all fun t => !t.name.isEmpty && t.question.endsWith "?"

end Tool

/-- The tool an item shows a reader, if it shows one. Prose shows none, nor does
a helper, a bare source or citation, or a declaration the renderer has no
reading of: they carry an argument without being one of its tools. -/
def Item.tool : Item α → Option Tool
  | .package .. | .fromLine .. | .positions .. => some .position
  | .line .. => some .step
  | .reading .. => some .countermodel
  | .result .. => some .result
  | .truthTable .. | .table .. => some .truthTable
  | .standings .. => some .positions
  | .because .. | .contested .. => some .crux
  | .dilemma .. | .dilemmaReading .. => some .dilemma
  | .burden .. => some .burden
  | .dispute .. | .verdict .. | .graph .. => some .dispute
  | .exchange .. => some .exchange
  | .rebuttal .. | .refutation .. => some .rebuttal
  | .register .. | .assessed .. | .rated .. => some .rating
  | .greek .. => some .original
  | .edge .. | .interpretation .. => some .intertext
  | _ => none

/-- The tools a list of items shows, each once, in the order of `Tool.all`. -/
def toolsOf (items : List (Item α)) : List Tool :=
  let used := items.filterMap Item.tool
  Tool.all.filter used.contains

#guard toolsOf ([.prose "x", .greek "g" "" "" [], .helper "h" "", .result "r" "" (.tex "") false]
  : List (Item Nat)) == [.result, .original]

/-- The atom ordering a page uses.

`allAtoms` is the atom type's own constructor order, which is the order
`Atoms.lean` declares them in and therefore the order its prose groups them by.
The page keeps that order and drops what it does not mention, so the legend
reads as the source reads. An atom mentioned but not listed — which would mean
the caller passed something other than the constructors — is kept at the end
rather than silently dropped. -/
def atomOrder [DecidableEq α] (allAtoms : List α) (items : List (Item α)) : List α :=
  let mentioned := (items.flatMap Item.atoms).eraseDups
  allAtoms.filter (mentioned.contains ·) ++ mentioned.filter (!allAtoms.contains ·)

/-- How a later text stands to an earlier one, in words. -/
def relationWords : RelationType → String
  | .quotation => "quotes"
  | .allusion => "alludes to"
  | .echo => "echoes"
  | .typology => "reads as a type fulfilled"
  | .promise => "takes up the promise of"
  | .prediction => "reads as fulfilling the prediction of"
  | .messianicTheme => "takes up the royal, messianic motif of"
  | .retrospective => "reinterprets"
  | .thematic => "shares a theme, with no direct dependence, with"

/-- How a reading construes its passage, in words. -/
def asRelationWords : RelationType → String
  | .quotation => "a text quoted later"
  | .allusion => "a text alluded to later"
  | .echo => "a text echoed later"
  | .typology => "a type, fulfilled later"
  | .promise => "a promise, taken up later"
  | .prediction => "a prediction"
  | .messianicTheme => "a royal, messianic motif"
  | .retrospective => "a text reinterpreted later"
  | .thematic => "a theme shared with later texts"

/-- Whether two citations say the same thing: the same claim, of the same kind,
held in the same tradition, as firmly, on the same references. Compared as the
values print, because a citation's types derive no equality. -/
def sameCitation (m₁ m₂ : AtomMeta) : Bool :=
  toString (repr m₁) == toString (repr m₂)

/-- **What a citation function says differently from the legend.** The claims
on the page, in the page's order, that `cite` cites otherwise than `legend`
does, each with its citation under `cite`. A function that agrees with the
legend on every claim on the page gives nothing. -/
def citedOtherwise (order : List α) (legend cite : α → AtomMeta) : List (α × AtomMeta) :=
  (order.filter fun a => !sameCitation (cite a) (legend a)).map fun a => (a, cite a)

/-- The `cite` of the first package on the page.

Every package in an argument shares one `cite` — it is what makes the atom
type's claims a single manifest rather than a per-package one — so the first
package's is the argument's. An argument with no package has nothing to legend,
and cannot occur: rule L5 requires at least two. -/
def citeOf : List (Item α) → Option (α → AtomMeta)
  | [] => none
  | .package _ _ pkg :: _ => some pkg.cite
  | .fromLine _ _ _ pkg :: _ => some pkg.cite
  | _ :: rest => citeOf rest

end Testimony.Logic.Page
