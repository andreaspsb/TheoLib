import TheoLib.Profiles.Salvation

/-! Partial interpretation of Article VI, Church of England BCP publication.
Material sufficiency and the limit on imposition are supplied independently.
Sources and boundaries: docs/perfis/escritura/contrato-limites-imposicao-salvacao.md
and docs/perfis/escritura/contrato-suficiencia-conteudo-salvacao.md. -/

namespace TheoLib.Profiles.Anglican

open Salvation

universe u

/-- Explicit Article VI premise; not the full doctrine of Scripture or articles of faith. -/
structure SalvationImposition (C : SalvationTeachingContext.{u})
    (G : ArticlesGrounding C) (N : SalvationImpositionNorm C) : Prop where
  limit : SalvationImpositionLimit C G.supported N

/-- Explicit Article VI sufficiency premise, separate from its imposition limit. -/
structure SalvationSufficiency (C : SalvationTeachingContext.{u})
    (G : ArticlesGrounding C) : Prop where
  sufficiency : SalvationContentSufficiency C G.supported

end TheoLib.Profiles.Anglican
