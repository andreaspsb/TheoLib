/-!
# Salvation content sufficiency and limits on imposition

Vocabulary for the approved contract in docs/perfis/escritura/contrato-limites-imposicao-salvacao.md.
Content sufficiency: docs/perfis/escritura/contrato-suficiencia-conteudo-salvacao.md.
Grounding, semantic truth, necessity, normative prohibition and actual practice
are supplied separately. This vocabulary asserts no common confessional premise.
-/

namespace TheoLib.Profiles.Salvation

universe u

/-- Candidate meanings and necessity judgments, without implicit relations. -/
structure SalvationTeachingContext where
  Teaching : Type u
  meaning : Teaching → Prop
  necessaryForSalvation : Teaching → Prop

/-- Interpretative judgments of grounding for Anglican VI and Methodist V.
These fields do not represent search results or an automatic proof engine. -/
structure ArticlesGrounding (C : SalvationTeachingContext.{u}) where
  readInScripture : C.Teaching → Prop
  provableFromScripture : C.Teaching → Prop

/-- Either route provides grounding; absence of just one does not refute it. -/
def ArticlesGrounding.supported {C : SalvationTeachingContext.{u}}
    (G : ArticlesGrounding C) (t : C.Teaching) : Prop :=
  G.readInScripture t ∨ G.provableFromScripture t

/-- Interpretative judgments of grounding for EUB IV, kept distinct from the Articles. -/
structure EubGrounding (C : SalvationTeachingContext.{u}) where
  revealedInScripture : C.Teaching → Prop
  establishedByScripture : C.Teaching → Prop

/-- The two EUB routes; no equivalence with Articles grounding is assumed. -/
def EubGrounding.supported {C : SalvationTeachingContext.{u}}
    (G : EubGrounding C) (t : C.Teaching) : Prop :=
  G.revealedInScripture t ∨ G.establishedByScripture t

/-- Prohibition of presenting content as salvifically necessary, not a truth judgment. -/
structure SalvationImpositionNorm (C : SalvationTeachingContext.{u}) where
  forbidsAsNecessary : C.Teaching → Prop

/-- A supplied normative law, not material sufficiency or a global instance. -/
structure SalvationImpositionLimit (C : SalvationTeachingContext.{u})
    (supported : C.Teaching → Prop) (N : SalvationImpositionNorm C) : Prop where
  forbidsUnsupported : ∀ t, ¬ supported t → N.forbidsAsNecessary t

/-- Actual practice respects the supplied prohibitions. -/
def ConformsToSalvationImpositionNorm (C : SalvationTeachingContext.{u})
    (N : SalvationImpositionNorm C) (imposesAsNecessary : C.Teaching → Prop) : Prop :=
  ∀ t, N.forbidsAsNecessary t → ¬ imposesAsNecessary t

/-- Apply the supplied law to a proof of no grounding, not to missing records. -/
theorem forbidden_as_necessary_of_no_grounding (C : SalvationTeachingContext.{u})
    (supported : C.Teaching → Prop) (N : SalvationImpositionNorm C)
    (hLimit : SalvationImpositionLimit C supported N) (t : C.Teaching)
    (hUnsupported : ¬ supported t) : N.forbidsAsNecessary t :=
  hLimit.forbidsUnsupported t hUnsupported

/-- Non-imposition additionally requires conformity of actual practice. -/
theorem not_imposed_as_necessary_of_conformity (C : SalvationTeachingContext.{u})
    (supported : C.Teaching → Prop) (N : SalvationImpositionNorm C)
    (hLimit : SalvationImpositionLimit C supported N)
    (imposesAsNecessary : C.Teaching → Prop)
    (hConforms : ConformsToSalvationImpositionNorm C N imposesAsNecessary)
    (t : C.Teaching) (hUnsupported : ¬ supported t) : ¬ imposesAsNecessary t :=
  hConforms t (hLimit.forbidsUnsupported t hUnsupported)

/-- A supplied material-sufficiency premise, independent of imposition norms.
The quantified domain is the supplied candidates, not a certified complete catalogue
of all actual teachings necessary for salvation. -/
structure SalvationContentSufficiency (C : SalvationTeachingContext.{u})
    (supported : C.Teaching → Prop) : Prop where
  supportsNecessary : ∀ t, C.necessaryForSalvation t → supported t

/-- Apply sufficiency to a supplied necessity judgment. -/
theorem supported_of_necessary_for_salvation (C : SalvationTeachingContext.{u})
    (supported : C.Teaching → Prop)
    (hSufficiency : SalvationContentSufficiency C supported) (t : C.Teaching)
    (hNecessary : C.necessaryForSalvation t) : supported t :=
  hSufficiency.supportsNecessary t hNecessary

/-- Refute necessity using an explicit proof of no grounding, not missing records. -/
theorem not_necessary_for_salvation_of_unsupported (C : SalvationTeachingContext.{u})
    (supported : C.Teaching → Prop)
    (hSufficiency : SalvationContentSufficiency C supported) (t : C.Teaching)
    (hUnsupported : ¬ supported t) : ¬ C.necessaryForSalvation t :=
  fun hNecessary => hUnsupported (hSufficiency.supportsNecessary t hNecessary)

end TheoLib.Profiles.Salvation
