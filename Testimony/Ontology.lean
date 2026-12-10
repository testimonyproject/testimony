import Testimony.Ontology.Shared
import Testimony.Ontology.Search
import Testimony.Ontology.Relations
import Testimony.Ontology.Time
import Testimony.Ontology.Usage
import Testimony.Ontology.Sense
import Testimony.Ontology.Voice
import Testimony.Ontology.Either
import Testimony.Ontology.Kinds

/-!
# Testimony.Ontology — articles that derive what the vocabulary's words mean

The vocabulary (`Testimony.Semantics.Vocabulary`) names the words meanings are
built from. What those words commit a reader to — that the only means of a thing
is a means of it and nothing else is — is not added beside them. It is derived,
in articles, each of which names no argument:

1. it **defines** what the words mean, each definition with a source, as a
   premise has one; and
2. it **shows each definition at work** on statements of its own, excluding each
   other with the definition and not without it.

What the definitions do in the arguments is computed for every argument, by
`Testimony.Checks.Ontology`, from the generic queries of
`Testimony.Ontology.Search`: where each defined word is used, and the joins each
definition contributes — those found with it, and not with it taken out.

A definition is what a word means, which no reader disputes. What one tradition
holds of a word and another denies is a premise of a position, and an article
that finds one says so and leaves it apart. The shared ontology is every
article's definitions (`Testimony.Ontology.shared`), and every argument's joins
are read under it.

## The articles

- `Testimony.Ontology.Relations` — what five relation words commit a reader
  to: "not a ground", "the only means", "the whole ground", "works through" and
  "moves".
- `Testimony.Ontology.Time` — an occurrence lasts one length of time.
- `Testimony.Ontology.Usage` — a sense a word has in one passage of a text is a
  sense it has in that text's usage as a whole.
- `Testimony.Ontology.Sense` — a word with the same sense at one place as at
  another has the same sense at the other as at the first.
- `Testimony.Ontology.Voice` — a word of the Greek text in one voice is in no
  other.
- `Testimony.Ontology.Either` — an alternative that is not necessary has no
  necessary part, and one that suffices has parts that suffice: what "baptism,
  or the desire thereof" commits a reader to.
- `Testimony.Ontology.Kinds` — what kind of thing each concept is, by DOLCE's
  categories, and the concepts whose kind is the dispute.
-/
