import Testimony.Semantics.Ontology

/-!
# Testimony.Ontology.Either.Definitions — what "one or the other" commits a reader to

Trent says that justification "cannot be effected, without the laver of
regeneration, or the desire thereof" (Session VI, ch. 4). The claim is about two
alternatives taken together: baptism, or the desire of it, is necessary. It does
not say that baptism is necessary, and it does not say that the desire is; Trent
holds that either one will do. The grammar writes the pair as one term
(`Term.either`), and these two definitions say what a reader of such a term is
bound to: an alternative that is not necessary has no necessary part, and an
alternative that suffices has parts that suffice. Both are what "or" means, and
no reader disputes them.
-/

namespace Testimony.Ontology.Either

open Testimony Testimony.Semantics

/-- The source of a stipulated definition of `Term.either`. -/
def stipulated (sentence : String) : Source :=
  { primary := .proposal
      ("The grammar's own definition of `Term.either` (Testimony.Semantics.Grammar): " ++
       "\"One or the other ... It is inclusive: whoever has both has one or the other.\" " ++
       sentence)
  , tradition := .formalOntology
  , confidence := .consensus }

/-- **An alternative that is not necessary has no necessary part.** If baptism
were necessary for justification, so would baptism or its desire be, since
whoever has baptism has one or the other. So to deny that baptism-or-its-desire
is necessary is to deny that baptism is, and that its desire is. Holding the
alternative necessary says nothing of either part: that is Trent's point. -/
def necessaryEither : Definition :=
  { name := "a necessary alternative"
  , says := "Whatever is necessary for a thing makes necessary every alternative it is one of."
  , form := .necessaryEither
  , source := stipulated "Whoever has one part has the alternative." }

/-- **An alternative that suffices has parts that suffice.** If baptism or its
desire suffices for justification, then baptism suffices, and so does the
desire: whichever of the two one has, one has the alternative. -/
def sufficientEither : Definition :=
  { name := "a sufficient alternative"
  , says := "If one or the other suffices for a thing, each of them suffices."
  , form := .sufficientEither
  , source := stipulated "Whoever has one part has the alternative." }

/-- The definitions this article writes out. -/
def definitions : Ontology := [necessaryEither, sufficientEither]

end Testimony.Ontology.Either
