import TheoLib.Profiles.Salvation

/-! Partial interpretation of Article V, UMC Book of Discipline 2020/2024 page.
The selected logical form does not assert identity with the Anglican tradition.
Sources and boundaries: docs/perfis/escritura/contrato-limites-imposicao-salvacao.md
and docs/perfis/escritura/contrato-suficiencia-conteudo-salvacao.md. -/

namespace TheoLib.Profiles.MethodistArticles

open Salvation

universe u

/-- Explicit Methodist Article V premise, without selecting it globally. -/
structure SalvationImposition (C : SalvationTeachingContext.{u})
    (G : ArticlesGrounding C) (N : SalvationImpositionNorm C) : Prop where
  limit : SalvationImpositionLimit C G.supported N

/-- Explicit Article V material-sufficiency premise, without a default instance. -/
structure SalvationSufficiency (C : SalvationTeachingContext.{u})
    (G : ArticlesGrounding C) : Prop where
  sufficiency : SalvationContentSufficiency C G.supported

end TheoLib.Profiles.MethodistArticles
