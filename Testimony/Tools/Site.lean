import Testimony.Tools.Pages

/-!
# Testimony.Tools.Site — each argument as a page of the documentation site

The Markdown counterpart of `latexDocument`. A harvested body (`Body`) is the
argument; this is the shell around it — the page's title, the standing note
under the title, the do-not-edit header — and the run that writes a package's
pages, splices the list of them into the marked block of the site's summary,
and with `--check` fails if a committed page is not what the source now says.

A package built on the library describes where its pages go (`Site`), names
its arguments (a catalogue of `Argument`s), harvests them
(`derive_argument_bodies … under N`), and calls `Site.run`.
-/

namespace Testimony.Doc

/-- Where a package's pages go, and where its sources are. -/
structure Site where
  /-- The generator, as the do-not-edit header and the summary's markers name
  it: `argdoc`. -/
  tool : String
  /-- The repository path the package's sources sit under, before a namespace's
  own path: `arguments/`, for a package in that directory. -/
  sourceRoot : String := ""
  /-- The directory the pages are written to. -/
  pagesDir : System.FilePath
  /-- The site's summary, whose marked block lists the pages. -/
  summaryPath : System.FilePath
  /-- The summary as written by hand, with its marked block empty, which the
  block is spliced into before the result is written to `summaryPath`. Where it
  is `none`, the block is spliced into `summaryPath` in place. A package that
  does not commit its generated pages keeps its template here, so that the
  summary in git never holds the generated block. -/
  summaryTemplate : Option System.FilePath := none
  /-- The print edition of the package's arguments, as a link from a page in the
  pages directory: `../pdf/arguments.pdf`. Empty where there is none, and the
  pages then say nothing of one. The PDF is typeset and put beside the site when
  the site is built (`.github/workflows/pdf.yml`), so no page links to a file that
  the repository holds. -/
  pdf : String := ""
  /-- The directory each argument's own print edition sits in, as a link from a
  page in the pages directory: `../pdf/arguments`, holding `<slug>.pdf` for each
  argument. Empty where arguments are printed only together, and the pages then
  link only to `pdf`. -/
  argumentPdfDir : String := ""

namespace Site

/-- A print edition's US Letter twin: `x.pdf` becomes `x-letter.pdf`, the name
`scripts/typeset.sh --paper letter` gives it. -/
def letterEdition (pdf : String) : String :=
  (if pdf.endsWith ".pdf" then (pdf.dropEnd 4).toString else pdf) ++ "-letter.pdf"

#guard letterEdition "../pdf/arguments.pdf" == "../pdf/arguments-letter.pdf"

/-- A link to a print edition on A4, followed by its twin on US Letter. -/
def editionLinks (text pdf : String) : String :=
  "[" ++ text ++ "](" ++ pdf ++ ") (A4, or [US Letter](" ++ letterEdition pdf ++ "))"

/-- The sentence that points a reader at the print editions, or nothing where
there are none: this argument's own PDF where there is one, and the book of
every argument, each on A4 and on US Letter. -/
def printEdition (s : Site) (a : Argument) : String :=
  if s.pdf.isEmpty then "" else
  let release := "each tagged " ++
    "[release](https://github.com/testimonyproject/testimony/releases) of the project " ++
    "carries a copy.\n\n"
  if s.argumentPdfDir.isEmpty then
    "Every argument is also set for print, the claims linked and the derivations " ++
    "in words as here, in " ++ editionLinks "one PDF" s.pdf ++ ", and " ++ release
  else
    "This argument is also set for print, the claims linked and the derivations " ++
    "in words as here, in " ++
    editionLinks "a PDF of its own" (s.argumentPdfDir ++ "/" ++ a.slug ++ ".pdf") ++ ". " ++
    editionLinks "One PDF" s.pdf ++ " holds every argument together, and " ++ release

/-- The repository path an argument's sources live at. -/
def source (s : Site) (a : Argument) : String := s.sourceRoot ++ sourcePath a.ns

/-- Who wrote the prose of a generated page, for the note it opens with: the
same note every hand-written page carries, said of the docstrings
(`docs/src/authorship.md`). -/
def authorshipNote : String :=
  "The docstrings were drafted by Claude, an AI assistant, under Dean Berris's direction, " ++
  "and reviewed and copy-edited by him ([who wrote what](../authorship.md))."

/-- The note every generated page opens with, under its title.

It says three things a reader meets in the first screen and would otherwise
have to infer: that the prose is the source's own and who wrote it, what the
numbering is, and what the two marks mean. -/
def preamble (s : Site) (a : Argument) : String :=
  "*This page is generated from [`" ++ s.source a ++ "`](https://github.com/" ++
  "testimonyproject/testimony/blob/main/" ++ s.source a ++ "). Every heading and " ++
  "paragraph below is a docstring in those files; every formula is rendered from the " ++
  "encoding they check. If the page and the source disagree, the page is the one that " ++
  "is wrong, and regenerating it is the fix. " ++ authorshipNote ++ "*\n\n" ++
  "Atoms are numbered propositional variables, numbered once for the whole page, so " ++
  "the same variable means the same claim in every position below. " ++
  "[Reading the logic](../reading-the-logic.md) is the short version of what the " ++
  "notation means, and [the symbols in the logic](symbols.md) says what each symbol " ++
  "means; on each page, a symbol's first use links there. A result marked ⚗ is one " ++
  "this library constructs rather than " ++
  "reports.\n\n" ++ s.printEdition a

/-- One argument's page: the do-not-edit header, the title, the note, the
generated body. -/
def page (s : Site) (a : Argument) (b : Body) : String :=
  "<!-- Generated by `lake exe " ++ s.tool ++ "`. Do not edit by hand. -->\n" ++
  "<!-- Source of truth: " ++ s.source a ++ " -->\n\n" ++
  "# " ++ a.title ++ "\n\n" ++ (match a.noticeFor with
    | some n => n ++ "\n\n"
    | none => "") ++ s.preamble a ++ b.markdown

/-! ### An argument set as chapters -/

/-- The file a chapter is written to, under the pages directory: the
argument's own page for the first, and a page in a directory named after the
argument for the rest. -/
def chapterFile (a : Argument) (i : Nat) (c : Chapter) : String :=
  if i == 0 then a.slug ++ ".md" else a.slug ++ "/" ++ c.slug ++ ".md"

/-- The relative link from one page under the pages directory to another. -/
def relativeLink (src dst : String) : String :=
  match src.splitOn "/" with
  | [_] => dst
  | dir :: _ => if dst.startsWith (dir ++ "/") then (dst.drop (dir.length + 1)).toString
                else "../" ++ dst
  | [] => dst

/-- Raise every heading outside a fenced block by `k` levels, never above `##`
(`promoteHeadings`). -/
def promote (k : Nat) (md : String) : String := promoteHeadings k md

/-- The anchors a rendered page defines, by the `<a id="…">` each declaration is
introduced with. -/
def anchorsIn (md : String) : List String :=
  ((md.splitOn "<a id=\"").drop 1).map fun s => (s.splitOn "\"").headD ""

/-- Repoint a chapter's links. An in-page link `](#x)` to an anchor another
chapter defines goes to that chapter; a link up out of the pages directory,
`](../…)`, goes one level further up from a page in the argument's directory.

A variable's link inside a formula, `\href{#claim-3}{…}`, is repointed the same
way, to the chapter that carries the legend. mdBook turns a Markdown link to
`claims.md` into one to `claims.html`, but it never sees inside a formula, so
there the link names the `.html` page itself. -/
def relink (here : String) (owner : String → Option String) (md : String) : String :=
  let deep := (here.splitOn "/").length > 1
  let up := if deep then md.replace "](../" "](../../" else md
  let repoint (opener closer : String) (target : String → String) (text : String) :=
    match text.splitOn opener with
    | [] => text
    | first :: rest =>
      first ++ String.join (rest.map fun piece =>
        let anchor := (piece.splitOn closer).headD ""
        match owner anchor with
        | some page => if page == here then opener ++ piece
                       else (opener.dropEnd 1).toString ++ target (relativeLink here page) ++
                         "#" ++ piece
        | none => opener ++ piece)
  let html (page : String) :=
    if page.endsWith ".md" then (page.dropEnd 3).toString ++ ".html" else page
  repoint "\\href{#" "}" html (repoint "](#" ")" id up)

/-- The names a chapter can be mentioned by in prose: its title, and the part of
the title before a colon, so that "James 2:24" names the chapter titled `James
2:24: "not by faith alone"`. -/
def chapterNames (c : Chapter) : List String :=
  let lead := (c.title.splitOn ": ").headD c.title
  if lead == c.title || lead.length < 4 then [c.title] else [c.title, lead]

/-- Turn every mention of another chapter, by a name in quotation marks, into a
link to it: `the chapter "Weighing the positions"` becomes `the chapter
[Weighing the positions](weighing.md)`. A chapter does not link to itself. -/
def linkChapters (a : Argument) (here : String) (md : String) : String :=
  a.chapters.zipIdx.foldl (fun acc (c, i) =>
    let target := chapterFile a i c
    if target == here then acc
    else (chapterNames c).foldl (fun acc' name =>
      acc'.replace ("\"" ++ name ++ "\"")
        ("[" ++ name ++ "](" ++ relativeLink here target ++ ")")) acc) md

/-- Capitalise the first letter of a subtitle, to set it as a heading. -/
def capitalise (s : String) : String :=
  match s.toList with
  | c :: cs => String.ofList (c.toUpper :: cs)
  | [] => s

/-- A chapter's text before its links are repointed: the module prose, the
legend if it carries it, and the declarations behind it under "How this is
checked", folded away so that the chapter reads as prose. -/
def chapterText (a : Argument) (b : Body) (i : Nat) (c : Chapter) : String :=
  let parts := c.modules.filterMap fun m => b.parts.find? (·.module == m)
  let single := c.modules.length == 1
  let lift := if single then 2 else 1
  let prose := String.join (parts.zipIdx.map fun (p, j) =>
    let head := if j == 0 || p.subtitle.isEmpty then ""
                else "## " ++ capitalise p.subtitle ++ "\n\n"
    head ++ promote lift p.prose ++ "\n")
  let legend := if c.legend && !b.legend.isEmpty
    then "\n## The claims, numbered\n\n" ++ b.legend else ""
  let notes := String.join (parts.map fun p =>
    if p.notes.trimAscii.toString.isEmpty then "" else promote (lift - 1) p.notes ++ "\n")
  let checked := if notes.isEmpty then "" else
    "\n## How this is checked\n\n" ++
    "<details class=\"testimony-checked\">\n<summary>The positions, steps and results " ++
    "behind this chapter, each with the formula or the Lean that checks it</summary>\n\n" ++
    notes ++ "\n</details>\n"
  let title := if i == 0 then a.title else c.title
  let contents := if i == 0 then
      "This argument is set in " ++ toString a.chapters.length ++ " chapters:\n\n" ++
      (a.chapters.zipIdx.foldl (fun (acc, inPart) (ch, k) =>
        -- A chapter that opens a part is listed under the part's title, and so
        -- is every chapter after it until the next part.
        let head := if ch.part.isEmpty then "" else "- " ++ ch.part ++ "\n"
        let inPart := inPart || !ch.part.isEmpty
        let indent := if inPart then "  " else ""
        (acc ++ head ++ indent ++ "- [" ++ ch.title ++ "](" ++
          relativeLink (chapterFile a 0 ch) (chapterFile a k ch) ++ ")\n", inPart))
        ("", false)).1 ++ "\n"
    else ""
  let guide := if i == 0 then
      match Doc.toolGuide a b with
      | [] => ""
      | g =>
        "\n## The library's tools, and where each is used\n\n" ++
        "Each chapter is made of a few kinds of checked work, and each kind answers a " ++
        "question a reader brings. This table is read off the chapters themselves.\n\n" ++
        "| Tool | The question it answers | Chapters |\n| --- | --- | --- |\n" ++
        String.join (g.map fun (t, cs) =>
          "| " ++ t.name ++ " | " ++ t.question ++ " | " ++
          ", ".intercalate (cs.map fun (ch, k) =>
            "[" ++ ch.title ++ "](" ++ relativeLink (chapterFile a 0 c) (chapterFile a k ch) ++
              ")") ++ " |\n")
    else ""
  let notice := match a.noticeFor (some c) with
    | some n => n ++ "\n\n"
    | none => ""
  "# " ++ title ++ "\n\n" ++ notice ++ contents ++ prose ++ guide ++ legend ++ checked

/-- The modules of an argument's harvest that no chapter names, and those two
chapters both name: what an outline that has fallen behind its source misses. -/
def outlineGaps (a : Argument) (b : Body) : List Lean.Name × List Lean.Name :=
  let named : List Lean.Name := a.chapters.flatMap (·.modules)
  let missing := (b.parts.map (·.module)).filter fun m => !named.contains m
  let twice := (named.filter fun m => named.count m > 1).eraseDups
  (missing, twice)

/-- The note under the first chapter of an argument set as chapters: as
`preamble`, with the numbering said to run through every chapter, and the
legend said to be in the chapter that carries it. -/
def chapteredPreamble (s : Site) (a : Argument) : String :=
  let legendAt := match (a.chapters.zipIdx.find? (·.1.legend)) with
    | some (c, i) => "[" ++ c.title ++ "](" ++ chapterFile a i c ++ ")"
    | none => "the legend"
  "*These chapters are generated from [`" ++ s.source a ++ "`](https://github.com/" ++
  "testimonyproject/testimony/blob/main/" ++ s.source a ++ "). Every heading and " ++
  "paragraph is a docstring in those files; every formula is rendered from the " ++
  "encoding they check. If a chapter and the source disagree, the chapter is the one " ++
  "that is wrong, and regenerating it is the fix. " ++ authorshipNote ++ "*\n\n" ++
  "Claims are numbered once for the whole argument, so P₁ means the same claim in " ++
  "every chapter; the numbered list is in " ++ legendAt ++ ". " ++
  "[Reading the logic](../reading-the-logic.md) is the short version of what the " ++
  "notation means, and [the symbols in the logic](symbols.md) says what each symbol " ++
  "means; on each page, a symbol's first use links there. A result marked ⚗ is one " ++
  "this library constructs rather than " ++
  "reports.\n\n" ++ s.printEdition a

/-- The page of symbols, under the pages directory. -/
def symbolsFile : String := "symbols.md"

/-- The page of symbols: every symbol the logic uses, an example and the example
in words (`Logic.Symbols.markdownPage`). -/
def symbolsPage (s : Site) : String :=
  "<!-- Generated by `lake exe " ++ s.tool ++ "`. Do not edit by hand. -->\n" ++
  "<!-- Source of truth: Testimony/Logic/Symbols.lean -->\n\n" ++
  "# The symbols in the logic\n\n" ++ Logic.Symbols.markdownPage

/-- One argument's pages, one or one per chapter, before their symbols are
linked (`argumentPages`). -/
def argumentPagesUnlinked (s : Site) (a : Argument) (b : Body) : List (String × String) :=
  if a.chapters.isEmpty then [(a.slug ++ ".md", s.page a b)]
  else
    let files := a.chapters.zipIdx.map fun (c, i) => (chapterFile a i c, chapterText a b i c)
    let owner := fun (anchor : String) =>
      (files.find? fun (_, text) => (anchorsIn text).contains anchor).map (·.1)
    files.zipIdx.map fun ((name, text), i) =>
      let header := "<!-- Generated by `lake exe " ++ s.tool ++ "`. Do not edit by hand. -->\n" ++
        "<!-- Source of truth: " ++ s.source a ++ " -->\n\n"
      let body := linkChapters a name (relink name owner text)
      -- The standing note goes under the first chapter's title, after the
      -- draft notice if there is one.
      let lead := if (a.chapters[i]?.bind (a.noticeFor <| some ·)).isSome then 2 else 1
      let body := if i == 0 then
          let blocks := body.splitOn "\n\n"
          "\n\n".intercalate (blocks.take lead) ++ "\n\n" ++
            relink name owner (s.chapteredPreamble a) ++ "\n\n".intercalate (blocks.drop lead)
        else body
      (name, header ++ body)

/-- One argument's pages, one or one per chapter, with the first use of each
symbol on a page linked to the page of symbols. -/
def argumentPages (s : Site) (a : Argument) (b : Body) : List (String × String) :=
  (s.argumentPagesUnlinked a b).map fun (name, text) =>
    (name, Logic.Symbols.linkMarkdown
      ((relativeLink name symbolsFile).replace ".md" ".html") text)

/-- Every page, as a file name under the pages directory and its contents: the
page of symbols, then each argument's, in the catalogue's order. -/
def pages (s : Site) (catalogue : List Argument) (harvest : List Body) :
    List (String × String) :=
  (symbolsFile, s.symbolsPage) ::
    (sectionsOf catalogue harvest).flatMap fun (a, b) => s.argumentPages a b

/-- The block the generator owns in the site's summary: a link to the page of
symbols and to each argument's page,
and under an argument set as chapters, a link to each chapter after the first. -/
def summaryMarkdown (catalogue : List Argument) : String :=
  "- [The symbols in the logic](./arguments/" ++ symbolsFile ++ ")\n" ++
  String.join (catalogue.map fun a =>
    "- [" ++ draftTitle a.title a.draft ++ "](./arguments/" ++ a.slug ++ ".md)\n" ++
    String.join ((a.chapters.zipIdx.drop 1).map fun (c, i) =>
      "  - [" ++ draftTitle c.title (c.draft && !a.draft) ++ "](./arguments/" ++
        chapterFile a i c ++ ")\n"))

/-- Two chapters, the second marked as a draft, for the guards below. -/
private def draftChapters : List Chapter :=
  [{ slug := "a", title := "A", modules := [] },
   { slug := "b", title := "B", modules := [], draft := true }]

-- A draft argument is marked in the summary, and so is a draft chapter of a
-- finished one; a chapter of a draft argument is not marked twice.
#guard summaryMarkdown
    [{ ns := `X, slug := "x", title := "X", draft := true, chapters := draftChapters }] ==
  "- [The symbols in the logic](./arguments/symbols.md)\n" ++
  "- [X (draft)](./arguments/x.md)\n  - [B](./arguments/x/b.md)\n"
#guard (summaryMarkdown
    [{ ns := `X, slug := "x", title := "X", chapters := draftChapters }]).endsWith
  "[B (draft)](./arguments/x/b.md)\n"

/-- Opening marker of the block the generator owns in the summary. -/
def beginMarker (s : Site) : String := "<!-- BEGIN GENERATED: lake exe " ++ s.tool ++ " -->"

/-- Closing marker. -/
def endMarker (s : Site) : String := "<!-- END GENERATED: lake exe " ++ s.tool ++ " -->"

/-- Pages present in the pages directory that the generator does not write.

An argument that is renamed or removed leaves its old page behind, and a stale
page asserting a result the library no longer has is the failure this project
exists to rule out. Reported rather than deleted: the tool says what to remove,
and a human removes it. -/
def strayPages (s : Site) (wanted : List String) : IO (Array System.FilePath) := do
  unless ← s.pagesDir.pathExists do return #[]
  let mut stray := #[]
  for entry in ← s.pagesDir.readDir do
    let name := entry.fileName
    if name.endsWith ".md" && !wanted.contains name then
      stray := stray.push entry.path
    -- An argument's chapters sit one directory down.
    if ← entry.path.isDir then
      for sub in ← entry.path.readDir do
        let rel := name ++ "/" ++ sub.fileName
        if sub.fileName.endsWith ".md" && !wanted.contains rel then
          stray := stray.push sub.path
  return stray.qsort (·.toString < ·.toString)

/-- **Write the pages and the summary's block, or check them**: with `--check`,
report each stale page, a stale block and every stray page, and fail;
otherwise write them all. Returns the exit code. -/
def run (s : Site) (catalogue : List Argument) (harvest : List Body) (args : List String) :
    IO UInt32 := do
  let template := s.summaryTemplate.getD s.summaryPath
  unless ← template.pathExists do
    IO.eprintln s!"{s.tool}: {template} does not exist"
    return 1
  let source ← IO.FS.readFile template
  let summary ← if ← s.summaryPath.pathExists then IO.FS.readFile s.summaryPath else pure ""
  let body := summaryMarkdown catalogue ++ "\n"
  let updated ← match Testimony.Logic.Markdown.splice s.beginMarker s.endMarker source body with
    | .error e => do IO.eprintln s!"{s.tool}: {s.summaryPath}: {e}"; return 1
    | .ok t => pure t
  for (a, b) in sectionsOf catalogue harvest do
    unless a.chapters.isEmpty do
      let (missing, twice) := outlineGaps a b
      unless missing.isEmpty && twice.isEmpty do
        IO.eprintln s!"{s.tool}: the chapters of {a.slug} do not cover its modules once each: \
          missing {missing}, named twice {twice}"
        return 1
  let pages := s.pages catalogue harvest
  let stray ← s.strayPages (pages.map (·.1))
  if args.contains "--check" then
    let mut ok := true
    for (name, text) in pages do
      if (← readGenerated (s.pagesDir / name)) != text then
        IO.eprintln s!"{s.tool}: {s.pagesDir / name} is stale"
        ok := false
    if summary != updated then
      IO.eprintln s!"{s.tool}: the generated block in {s.summaryPath} is stale"
      ok := false
    for p in stray do
      IO.eprintln s!"{s.tool}: {p} is not generated by {s.tool} — delete it"
      ok := false
    if ok then
      IO.println s!"{s.tool}: {pages.length} argument pages are up to date"
      return 0
    IO.eprintln s!"{s.tool}: run `lake exe {s.tool}`"
    return 1
  IO.FS.createDirAll s.pagesDir
  for (name, text) in pages do
    if let some dir := (s.pagesDir / name).parent then IO.FS.createDirAll dir
    IO.FS.writeFile (s.pagesDir / name) text
  IO.FS.writeFile s.summaryPath updated
  for p in stray do
    IO.eprintln s!"{s.tool}: warning: {p} is not generated by {s.tool} — delete it"
  IO.println s!"{s.tool}: wrote {pages.length} pages to {s.pagesDir} and updated {s.summaryPath}"
  return 0

end Site

end Testimony.Doc
