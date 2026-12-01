import Testimony.Ontology.Either.Definitions

/-!
# One or the other

**A draft article.** "Without the laver of regeneration, or the desire thereof"
is a claim about an alternative: Trent holds that justification needs one of
the two, and that neither is needed if the other is there. The grammar states
it with a term for the pair (`Term.either`), so that the claim is one relation,
"baptism or its desire is necessary for justification", and not two. This
article writes out what such a term commits a reader to (`Either.Definitions`),
and shows it at work on statements of its own (`either_at_work`).

What it does in the library's arguments is computed by
`Testimony.Checks.Ontology`.

## What is left apart

The reasoner reads one literal at a time, so it reads each definition only the
way round that starts from the alternative. That baptism is necessary does make
baptism-or-its-desire necessary, but the reasoner cannot find the alternative
from baptism alone, because nothing names it there; a claim that needs the
step states the alternative itself.
-/

namespace Testimony.Ontology.Either

open Testimony Testimony.Semantics Testimony.Semantics.Notation

/-- Baptism, or the desire of it: Trent's alternative. -/
abbrev baptismOrDesire : Term := alt (cn .baptism) (cn .desireForBaptism)

/-- Trent's claim: baptism or its desire is necessary for justification. -/
abbrev eitherNecessary : Statement := .holds (rl .necessaryFor baptismOrDesire (cn .justification))

/-- That neither baptism nor its desire is necessary for justification. -/
abbrev neitherNecessary : Statement :=
  .holds (.not (rl .necessaryFor baptismOrDesire (cn .justification)))

/-- That baptism is necessary for justification. -/
abbrev baptismNecessary : Statement := .holds (rl .necessaryFor (cn .baptism) (cn .justification))

/-- That baptism is not necessary for justification, and its desire suffices. -/
abbrev desireSuffices : Statement :=
  .holds (.both (.not (rl .necessaryFor (cn .baptism) (cn .justification)))
    (rl .sufficientFor (cn .desireForBaptism) (cn .justification)))

/-- That baptism or its desire suffices for justification. -/
abbrev eitherSuffices : Statement :=
  .holds (rl .sufficientFor baptismOrDesire (cn .justification))

/-- That the desire of baptism suffices for justification. -/
abbrev desireAloneSuffices : Statement :=
  .holds (rl .sufficientFor (cn .desireForBaptism) (cn .justification))

/-- **"One or the other", at work.** Trent's alternative held necessary sits
with the claim that baptism is not necessary and its desire suffices: the
alternative says nothing of either part alone. Denying that the alternative is
necessary rules out holding baptism necessary, and only with the definition. An
alternative that suffices entails that its desire suffices, and only with the
definition. -/
theorem either_at_work :
    Ontology.excludeEachOther definitions eitherNecessary desireSuffices = false ∧
      Ontology.excludeEachOther definitions neitherNecessary baptismNecessary = true ∧
      Ontology.excludeEachOther [] neitherNecessary baptismNecessary = false ∧
      Ontology.entails definitions (Ontology.closed definitions eitherSuffices)
        (Ontology.closed definitions desireAloneSuffices) = true ∧
      Ontology.entails [] (Ontology.closed [] eitherSuffices)
        (Ontology.closed [] desireAloneSuffices) = false := by
  decide

end Testimony.Ontology.Either
