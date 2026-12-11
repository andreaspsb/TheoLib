import TheoLib.Profiles.Salvation

/-! Partial interpretation of EUB Confession IV, UMC Book of Discipline 2016 page.
Revealed/established grounding remains separate from read/provable grounding.
See docs/perfis/escritura/contrato-limites-imposicao-salvacao.md for sources and boundaries. -/

namespace TheoLib.Profiles.Eub

open Salvation

universe u

/-- Explicit EUB IV premise, restricted to teaching as essential to salvation. -/
structure SalvationImposition (C : SalvationTeachingContext.{u})
    (G : EubGrounding C) (N : SalvationImpositionNorm C) : Prop where
  limit : SalvationImpositionLimit C G.supported N

end TheoLib.Profiles.Eub
