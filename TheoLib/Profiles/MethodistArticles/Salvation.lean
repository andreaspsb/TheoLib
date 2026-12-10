import TheoLib.Profiles.Salvation

/-! Partial interpretation of Article V, UMC Book of Discipline 2020/2024 page.
The selected logical form does not assert identity with the Anglican tradition.
See docs/contrato-limites-imposicao-salvacao.md for sources and boundaries. -/

namespace TheoLib.Profiles.MethodistArticles

open Salvation

universe u

/-- Explicit Methodist Article V premise, without selecting it globally. -/
structure SalvationImposition (C : SalvationTeachingContext.{u})
    (G : ArticlesGrounding C) (N : SalvationImpositionNorm C) : Prop where
  limit : SalvationImpositionLimit C G.supported N

end TheoLib.Profiles.MethodistArticles
