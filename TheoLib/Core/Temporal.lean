import TheoLib.Core.Ontology

/-!
# Temporal vocabulary and optional state relations

Models supply moments and temporal existence independently of the logical
person domain. No order, persistence, totality or exclusivity is imposed.
-/

namespace TheoLib

universe u v w

/-- Moments and temporal existence for a supplied ontology. -/
structure TemporalModel (O : Ontology.{u}) where
  Moment : Type v
  existsAt : O.Person → Moment → Prop

/-- An optional state vocabulary over a supplied temporal model. -/
structure StateModel {O : Ontology.{u}} (T : TemporalModel.{u, v} O) where
  State : Type w
  stateAt : O.Person → T.Moment → State → Prop

namespace StateModel

variable {O : Ontology.{u}} {T : TemporalModel.{u, v} O}

/-- An optional law linking attributed states to temporal existence. -/
def RespectsExistence (S : StateModel T) : Prop :=
  ∀ p t s, S.stateAt p t s → T.existsAt p t

/-- An optional law allowing at most one state per person and moment.
It does not require that any state is attributed. -/
def Exclusive (S : StateModel T) : Prop :=
  ∀ p t s r, S.stateAt p t s → S.stateAt p t r → s = r

/-- Distinct states of the same person require distinct moments under exclusivity.
This conclusion does not impose a temporal ordering or a persistence law. -/
theorem moments_ne_of_distinct_states (S : StateModel T) (hExclusive : S.Exclusive)
    (p : O.Person) (t₁ t₂ : T.Moment) (s₁ s₂ : S.State)
    (h₁ : S.stateAt p t₁ s₁) (h₂ : S.stateAt p t₂ s₂) (hne : s₁ ≠ s₂) :
    t₁ ≠ t₂ := by
  intro ht
  cases ht
  exact hne (hExclusive p t₁ s₁ s₂ h₁ h₂)

end StateModel

end TheoLib
