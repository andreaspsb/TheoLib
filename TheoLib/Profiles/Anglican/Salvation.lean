import TheoLib.Profiles.Salvation

/-! Partial interpretation of Article VI, Church of England BCP publication.
Only the limit on presenting teachings as necessary for salvation is selected.
See docs/contrato-limites-imposicao-salvacao.md for sources and boundaries. -/

namespace TheoLib.Profiles.Anglican

open Salvation

universe u

/-- Explicit Article VI premise; not the full doctrine of Scripture or articles of faith. -/
structure SalvationImposition (C : SalvationTeachingContext.{u})
    (G : ArticlesGrounding C) (N : SalvationImpositionNorm C) : Prop where
  limit : SalvationImpositionLimit C G.supported N

end TheoLib.Profiles.Anglican
