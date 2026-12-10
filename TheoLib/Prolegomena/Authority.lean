import TheoLib.Core.Scripture

/-!
# Normative authority of Scripture (C1)

Interpretative links and norms are supplied explicitly. Neither authority nor
conformity establishes semantic truth; truthfulness and alignment are separate
premises. This module formalizes the approved operational scope of C1, without
claiming sufficiency, exclusivity, completeness or a particular interpretation.
-/

namespace TheoLib.Prolegomena

universe u v

/-- Teachings within an explicit scope. `expresses` and `denies` record supplied
interpretative judgments, not equality or equivalence of semantic propositions.
No alignment with `meaning` is inferred from these links. -/
structure TeachingContext (S : ScriptureModel.{u}) where
  Teaching : Type v
  meaning : Teaching → Prop
  inScope : Teaching → Prop
  expresses : Teaching → S.Claim → Prop
  denies : Teaching → S.Claim → Prop

/-- Normative requirements, independent of any actual teaching position.
Forbidding endorsement does not impose active censure or rejection. -/
structure TeachingNorm {S : ScriptureModel.{u}} (T : TeachingContext.{u, v} S) where
  requiresEndorsement : T.Teaching → Prop
  forbidsEndorsement : T.Teaching → Prop

/-- The operational C1 premise: affirmed scriptural claims regulate teachings
linked to them within the specified scope. Coherence is not assumed implicitly. -/
structure ScriptureNormativeAuthority (S : ScriptureModel.{u})
    (T : TeachingContext.{u, v} S) (N : TeachingNorm T) : Prop where
  requiresExpression : ∀ c t,
    S.affirmed c → T.inScope t → T.expresses t c → N.requiresEndorsement t
  forbidsDenial : ∀ c t,
    S.affirmed c → T.inScope t → T.denies t c → N.forbidsEndorsement t

/-- An actual position meets both obligations within the supplied scope.
Endorsement represents a position, not semantic truth. -/
def ConformsToTeachingNorm {S : ScriptureModel.{u}} (T : TeachingContext.{u, v} S)
    (N : TeachingNorm T) (endorses : T.Teaching → Prop) : Prop :=
  ∀ t, T.inScope t →
    (N.requiresEndorsement t → endorses t) ∧
    (N.forbidsEndorsement t → ¬ endorses t)

/-- A linked expression of an affirmed claim requires endorsement in scope. -/
theorem endorsement_required_of_scriptural_expression
    (S : ScriptureModel.{u}) (T : TeachingContext.{u, v} S) (N : TeachingNorm T)
    (hAuthority : ScriptureNormativeAuthority S T N) (c : S.Claim) (t : T.Teaching)
    (hc : S.affirmed c) (hScope : T.inScope t) (hLink : T.expresses t c) :
    N.requiresEndorsement t :=
  hAuthority.requiresExpression c t hc hScope hLink

/-- A linked denial of an affirmed claim forbids endorsement in scope. -/
theorem endorsement_forbidden_of_scriptural_denial
    (S : ScriptureModel.{u}) (T : TeachingContext.{u, v} S) (N : TeachingNorm T)
    (hAuthority : ScriptureNormativeAuthority S T N) (c : S.Claim) (t : T.Teaching)
    (hc : S.affirmed c) (hScope : T.inScope t) (hLink : T.denies t c) :
    N.forbidsEndorsement t :=
  hAuthority.forbidsDenial c t hc hScope hLink

/-- A conforming position endorses such an expression. -/
theorem endorsed_of_scriptural_expression_of_conformity
    (S : ScriptureModel.{u}) (T : TeachingContext.{u, v} S) (N : TeachingNorm T)
    (hAuthority : ScriptureNormativeAuthority S T N) (endorses : T.Teaching → Prop)
    (hConforms : ConformsToTeachingNorm T N endorses) (c : S.Claim) (t : T.Teaching)
    (hc : S.affirmed c) (hScope : T.inScope t) (hLink : T.expresses t c) :
    endorses t :=
  (hConforms t hScope).1 (hAuthority.requiresExpression c t hc hScope hLink)

/-- A conforming position does not endorse such a denial. -/
theorem not_endorsed_of_scriptural_denial_of_conformity
    (S : ScriptureModel.{u}) (T : TeachingContext.{u, v} S) (N : TeachingNorm T)
    (hAuthority : ScriptureNormativeAuthority S T N) (endorses : T.Teaching → Prop)
    (hConforms : ConformsToTeachingNorm T N endorses) (c : S.Claim) (t : T.Teaching)
    (hc : S.affirmed c) (hScope : T.inScope t) (hLink : T.denies t c) :
    ¬ endorses t :=
  (hConforms t hScope).2 (hAuthority.forbidsDenial c t hc hScope hLink)

end TheoLib.Prolegomena
