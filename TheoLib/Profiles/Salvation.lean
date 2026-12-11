import TheoLib.Prolegomena.Sufficiency

/-!
# Salvation content sufficiency and limits on imposition

Vocabulary for the approved contract in docs/perfis/escritura/contrato-limites-imposicao-salvacao.md.
Content sufficiency: docs/perfis/escritura/contrato-suficiencia-conteudo-salvacao.md.
Grounding, semantic truth, necessity, normative prohibition and actual practice
are supplied separately. Shared S1 is documented in docs/specs/suficiencia-compartilhada/spec.md.
Importing this vocabulary supplies no sufficiency premise for a particular model.
-/

namespace TheoLib.Profiles.Salvation

universe u

/-- Backward-compatible name for the canonical shared teaching context. -/
abbrev SalvationTeachingContext := Prolegomena.SalvationTeachingContext.{u}

namespace SalvationTeachingContext

abbrev mk := @Prolegomena.SalvationTeachingContext.mk.{u}
abbrev Teaching (C : SalvationTeachingContext.{u}) : Type u :=
  Prolegomena.SalvationTeachingContext.Teaching C
abbrev meaning (C : SalvationTeachingContext.{u}) : C.Teaching → Prop :=
  Prolegomena.SalvationTeachingContext.meaning C
abbrev necessaryForSalvation (C : SalvationTeachingContext.{u}) : C.Teaching → Prop :=
  Prolegomena.SalvationTeachingContext.necessaryForSalvation C

end SalvationTeachingContext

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

/-- Backward-compatible name for the canonical sufficiency premise. -/
abbrev SalvationContentSufficiency (C : SalvationTeachingContext.{u})
    (supported : C.Teaching → Prop) :=
  Prolegomena.SalvationContentSufficiency C supported

namespace SalvationContentSufficiency

abbrev mk := @Prolegomena.SalvationContentSufficiency.mk.{u}
abbrev supportsNecessary {C : SalvationTeachingContext.{u}}
    {supported : C.Teaching → Prop} (h : SalvationContentSufficiency C supported) :
    ∀ t, C.necessaryForSalvation t → supported t :=
  Prolegomena.SalvationContentSufficiency.supportsNecessary h

end SalvationContentSufficiency

/-- Compatibility wrapper for the shared application theorem. -/
theorem supported_of_necessary_for_salvation (C : SalvationTeachingContext.{u})
    (supported : C.Teaching → Prop)
    (hSufficiency : SalvationContentSufficiency C supported) (t : C.Teaching)
    (hNecessary : C.necessaryForSalvation t) : supported t :=
  Prolegomena.supported_of_necessary_for_salvation C supported hSufficiency t hNecessary

/-- Compatibility wrapper for the shared non-necessity theorem. -/
theorem not_necessary_for_salvation_of_unsupported (C : SalvationTeachingContext.{u})
    (supported : C.Teaching → Prop)
    (hSufficiency : SalvationContentSufficiency C supported) (t : C.Teaching)
    (hUnsupported : ¬ supported t) : ¬ C.necessaryForSalvation t :=
  Prolegomena.not_necessary_for_salvation_of_unsupported C supported hSufficiency t hUnsupported

end TheoLib.Profiles.Salvation
