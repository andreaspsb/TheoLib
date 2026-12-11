import TheoLib.Profiles.Clarity

/-!
# Partial WCF I.7 clarity profile, read in the context of I.6–9 (OPC edition)

The two supplied laws preserve exposition and conditional possibility separately.
They do not guarantee actual acquisition or establish a common confessional premise.
See docs/perfis/escritura/contrato-clareza-westminster.md.
-/

namespace TheoLib.Profiles.Westminster

open Salvation Clarity

universe u v w x

/-- Explicit premises of the approved partial interpretation, not global instances. -/
structure ScriptureClarity (C : SalvationTeachingContext.{u})
    (K : ClarityContext.{u, v, w, x} C) : Prop where
  clearExposition : ∀ t, C.necessaryForSalvation t → ∃ p, K.clearlyPresents p t
  understandingPossible : ∀ r t, (K.learned r ∨ K.unlearned r) →
    K.dueUseOrdinaryMeans r → C.necessaryForSalvation t →
    CanAttainSufficientUnderstanding K r t

/-- Apply the supplied exposition law; the witness may depend on the content. -/
theorem clear_exposition_of_necessary (C : SalvationTeachingContext.{u})
    (K : ClarityContext.{u, v, w, x} C) (hClarity : ScriptureClarity C K)
    (t : C.Teaching) (hNecessary : C.necessaryForSalvation t) :
    ∃ p, K.clearlyPresents p t :=
  hClarity.clearExposition t hNecessary

/-- Obtain a possible situation under all supplied conditions, not actual acquisition. -/
theorem can_attain_understanding_of_due_means (C : SalvationTeachingContext.{u})
    (K : ClarityContext.{u, v, w, x} C) (hClarity : ScriptureClarity C K)
    (r : K.Reader) (t : C.Teaching) (hReader : K.learned r ∨ K.unlearned r)
    (hMeans : K.dueUseOrdinaryMeans r) (hNecessary : C.necessaryForSalvation t) :
    CanAttainSufficientUnderstanding K r t :=
  hClarity.understandingPossible r t hReader hMeans hNecessary

end TheoLib.Profiles.Westminster
