import Lean.Data.Json
import Testimony.Logic.Markdown

/-!
# Testimony.Logic.Export — an argument as data a program can read

The page and the PDF are for people. A program that wants to know which
positions an argument sets against each other, what each one holds, and how
each pair stands should not have to read either. So every argument is also
written as JSON, beside its page, from the same harvest the page is set from
(`Testimony.Tools.Pages.render`): one list of items feeds the Markdown, the
LaTeX and the export, so the three cannot say different things.

The export is a JSON object with a `schema` name and version, so a reader can
refuse a version it does not know:

* `schema`: `"testimony-argument/1"`;
* `namespace`: the argument's Lean namespace;
* `claims`: each claim the page numbers, in the page's order, as `number`,
  `label`, `kind` and `source`, which gives the claim's `rating`, its
  `tradition` and what it `cites` (in Markdown, as the page cites it);
* `items`: each declaration of the page, in the page's order, as `kind`, `name`
  and `doc`, and, for the kinds a program most needs, their data:
  - `package`: `position`, `premises` and `conclusion`, each a formula over the
    claims' numbers (`c3 → c5`);
  - `line`: `grounds`, `step` and `delivers`, the same way;
  - `table`: a truth table, with its claims, its tests and what follows (each
    with `label`, `words`, `formula`, `cites` and `proposed`) and every row;
  - `standings`: positions set as truth tables (`Testimony.Logic.Positions`),
    with each position's tests, the rows some position allows, and each pair's
    `standing` (`same`, `narrower`, `wider`, `overlapping` or `apart`) with the
    rows `both` allow and the rows each allows `alone`;
  - `dispute`: the names of its `parties`.

Every other kind is exported with its `kind`, `name` and `doc` only, and its
data waits on a later version of the schema. The prose of a module is not
exported; it is the page's to set.
-/

namespace Testimony.Logic.Export

open Lean Testimony Testimony.Logic Testimony.Logic.Page

variable {α : Type} [DecidableEq α]

/-- The schema's name and version. A change that removes or renames a field
moves the version. -/
def schema : String := "testimony-argument/1"

/-- A source as the export gives it: its rating, its tradition, and what it
cites, in Markdown. -/
def source (s : Source) : Json :=
  Json.mkObj
    [ ("rating", Markdown.confidence s.confidence)
    , ("tradition", Markdown.tradition s.tradition)
    , ("cites", Markdown.source s) ]

/-- A formula over the claims' numbers, as the export writes it: `c3 → c5`. -/
def formula (order : List α) (φ : Formula α) : Json :=
  Json.str (formulaIn (fun a => "c" ++ toString (order.idxOf a + 1)) false φ)

/-- One column of a truth table, or one test of a table of positions. -/
def column (c : TableColumnView) : Json :=
  Json.mkObj
    [ ("label", c.label), ("words", c.words), ("formula", c.formula)
    , ("source", match c.source with | some s => source s | none => Json.null)
    , ("proposed", c.proposed) ]

/-- A table's claims: each heading and its letter. -/
def claimColumns (cs : List (String × String)) : Json :=
  Json.arr (cs.map fun (h, l) => Json.mkObj [("heading", h), ("letter", l)]).toArray

/-- A list of numbers. -/
def nums (ks : List Nat) : Json := Json.arr (ks.map fun k => (k : Json)).toArray

/-- A list of truth values. -/
def bools (bs : List Bool) : Json := Json.arr (bs.map fun b => (b : Json)).toArray

/-- A standing, as one word. -/
def standingWord : Standing → String
  | .same => "same"
  | .narrower => "narrower"
  | .wider => "wider"
  | .overlapping => "overlapping"
  | .apart => "apart"

/-- A truth table (`TableView`). -/
def table (t : TableView) : List (String × Json) :=
  [ ("claims", claimColumns t.claims)
  , ("tests", Json.arr (t.tests.map column).toArray)
  , ("follows", Json.arr (t.follows.map column).toArray)
  , ("rows", Json.arr (t.rows.zipIdx.map fun ((cs, ts, ok, fs), k) =>
      Json.mkObj
        [ ("row", toJson (k + 1)), ("claims", bools cs), ("tests", bools ts)
        , ("allowed", ok), ("follows", bools fs) ]).toArray) ]

/-- Positions set as truth tables (`StandingsView`). -/
def standings (s : StandingsView) : List (String × Json) :=
  [ ("claims", claimColumns s.claims)
  , ("shared", Json.arr (s.shared.map column).toArray)
  , ("positions", Json.arr (s.positions.map fun p =>
      Json.mkObj
        [ ("name", p.name), ("holder", p.holder)
        , ("tests", Json.arr (p.tests.map column).toArray) ]).toArray)
  , ("totalRows", s.total)
  , ("rows", Json.arr (s.rows.map fun (k, cs, oks) =>
      Json.mkObj [("row", k), ("claims", bools cs), ("allowedBy", bools oks)]).toArray)
  , ("pairs", Json.arr (s.pairs.map fun pr =>
      Json.mkObj
        [ ("first", pr.first), ("second", pr.second)
        , ("standing", standingWord pr.standing), ("both", nums pr.both)
        , ("firstAlone", nums pr.onlyFirst), ("secondAlone", nums pr.onlySecond) ]).toArray) ]

/-- One item, with its kind, name and doc, and the data its kind carries; the
prose of a module is not an item of the export. -/
def item (order : List α) : Item α → Option Json
  | .prose _ => none
  | i =>
    let (kind, decl, doc, data) : String × String × String × List (String × Json) :=
      match i with
      | .prose _ => ("prose", "", "", [])
      | .package d doc pkg =>
        ("package", d, doc,
          [ ("position", pkg.name)
          , ("premises", Json.arr (pkg.premises.map (formula order)).toArray)
          , ("conclusion", formula order pkg.conclusion) ])
      | .fromLine d doc l pkg =>
        ("package", d, doc,
          [ ("position", pkg.name), ("line", l)
          , ("premises", Json.arr (pkg.premises.map (formula order)).toArray)
          , ("conclusion", formula order pkg.conclusion) ])
      | .line d doc l =>
        ("line", d, doc,
          [ ("line", l.name)
          , ("grounds", Json.arr (l.grounds.map (formula order)).toArray)
          , ("step", formula order l.step), ("delivers", formula order l.delivers) ])
      | .table d doc t => ("table", d, doc, table t)
      | .standings d doc s => ("standings", d, doc, standings s)
      | .dispute d doc ps _ =>
        ("dispute", d, doc, [("parties", Json.arr (ps.map Json.str).toArray)])
      | .formula d doc _ => ("formula", d, doc, [])
      | .formulas d doc _ => ("formulas", d, doc, [])
      | .source d doc _ => ("source", d, doc, [])
      | .claim d doc _ => ("claim", d, doc, [])
      | .reading d doc _ => ("reading", d, doc, [])
      | .positions d doc _ => ("positions", d, doc, [])
      | .register d doc _ _ => ("register", d, doc, [])
      | .refutation d doc _ _ _ => ("refutation", d, doc, [])
      | .greek d doc _ _ => ("greek", d, doc, [])
      | .sourceFn d doc _ => ("source", d, doc, [])
      | .listing d doc _ _ => ("listing", d, doc, [])
      | .sources d doc _ => ("sources", d, doc, [])
      | .said d doc _ => ("said", d, doc, [])
      | .edge d doc _ => ("edge", d, doc, [])
      | .interpretation d doc _ _ => ("interpretation", d, doc, [])
      | .dilemmaReading d doc _ _ _ => ("dilemmaReading", d, doc, [])
      | .truthTable d doc _ _ => ("truthTable", d, doc, [])
      | .contested d doc _ _ _ => ("contested", d, doc, [])
      | .helper d doc => ("helper", d, doc, [])
      | .citation d doc _ => ("citation", d, doc, [])
      | .other d doc _ => ("other", d, doc, [])
      | .result d doc _ _ => ("result", d, doc, [])
      | .because d doc _ => ("because", d, doc, [])
      | .dilemma d doc _ => ("dilemma", d, doc, [])
      | .burden d doc _ _ => ("burden", d, doc, [])
      | .verdict d doc _ _ _ => ("verdict", d, doc, [])
      | .graph d doc _ _ _ _ => ("graph", d, doc, [])
      | .assessed d doc _ => ("assessed", d, doc, [])
      | .rated d doc _ => ("rated", d, doc, [])
      | .exchange d doc _ _ => ("exchange", d, doc, [])
    some (Json.mkObj ([("kind", toJson kind), ("name", toJson decl), ("doc", toJson doc)] ++ data))

/-- **An argument as data**: its namespace, its claims in the page's order, and
its items. `cite` is the argument's citation of each claim, if the page has one. -/
def argument (ns : String) (order : List α) (cite : Option (α → AtomMeta))
    (items : List (Item α)) : Json :=
  Json.mkObj
    [ ("schema", schema), ("namespace", ns)
    , ("claims", match cite with
        | none => Json.arr #[]
        | some c => Json.arr (order.zipIdx.map fun (a, k) =>
            let m := c a
            Json.mkObj
              [ ("number", toJson (k + 1)), ("label", m.label), ("kind", Markdown.kind m.kind)
              , ("source", source m.source) ]).toArray)
    , ("items", Json.arr (items.filterMap (item order)).toArray) ]

end Testimony.Logic.Export
