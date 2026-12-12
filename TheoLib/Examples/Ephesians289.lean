import TheoLib.Prolegomena.SalvationTruthfulness

/-!
# Interpreted Ephesians 2:8-9

The selected conditional teaching distinguishes grace and faith from works as
salvation's ground. Necessity, divine attribution and truthfulness are supplied;
semantic fidelity is explicit and does not certify the underlying exegesis.
See docs/exemplos/revisao-efesios-2-8-9.md and
docs/specs/exemplo-efesios-2-8-9/spec.md.
-/

namespace TheoLib.Examples.Ephesians289

open TheoLib.Prolegomena

universe u

/-- Selected cases and reception judgments, without a global salvation premise. -/
structure SalvationContext where
  Person : Type u
  inScope : Person → Prop
  saved : Person → Prop
  receivedByGrace : Person → Prop
  receivedThroughFaith : Person → Prop
  worksAsGroundOfSalvation : Person → Prop
  performsGoodWorks : Person → Prop

/-- A selected didactic abstraction, not the entire passage or its historical audience. -/
def GraceFaithNotWorks (C : SalvationContext.{u}) : Prop :=
  ∀ p, C.inScope p → C.saved p →
    C.receivedByGrace p ∧ C.receivedThroughFaith p ∧ ¬ C.worksAsGroundOfSalvation p

def GraceThroughFaith (C : SalvationContext.{u}) : Prop :=
  ∀ p, C.inScope p → C.saved p → C.receivedByGrace p ∧ C.receivedThroughFaith p

def NotWorksAsGround (C : SalvationContext.{u}) : Prop :=
  ∀ p, C.inScope p → C.saved p → ¬ C.worksAsGroundOfSalvation p

inductive Claim where
  | graceFaithNotWorks

/-- Scriptural attribution is the documented interpretive input, not a truth proof. -/
def scripture (C : SalvationContext.{u}) : ScriptureModel where
  Claim := Claim
  meaning _ := GraceFaithNotWorks C
  affirmed _ := True

inductive Teaching where
  | graceThroughFaith | notWorksAsGround | unlinkedControl

/-- Necessity is supplied independently of the chosen meanings and identifiers. -/
def teachingContext (C : SalvationContext.{u}) (necessary : Teaching → Prop) :
    SalvationTeachingContext where
  Teaching := Teaching
  meaning
    | .graceThroughFaith | .unlinkedControl => GraceThroughFaith C
    | .notWorksAsGround => NotWorksAsGround C
  necessaryForSalvation := necessary

/-- Only the two documented components have registered provenance. -/
def teachingLink (C : SalvationContext.{u}) (necessary : Teaching → Prop) :
    ScripturalTeachingLink (teachingContext C necessary) (scripture C) where
  expresses _ t := match t with
    | .graceThroughFaith | .notWorksAsGround => True
    | .unlinkedControl => False

/-- Projection between selected formulas, not an automatic exegesis certificate. -/
theorem interpretation_preserves_meaning (C : SalvationContext.{u})
    (necessary : Teaching → Prop) :
    ∀ c t, (teachingLink C necessary).expresses c t →
      (scripture C).meaning c → (teachingContext C necessary).meaning t := by
  intro c t hl hm
  cases t with
  | graceThroughFaith => exact fun p hp hs => ⟨(hm p hp hs).1, (hm p hp hs).2.1⟩
  | notWorksAsGround => exact fun p hp hs => (hm p hp hs).2.2
  | unlinkedControl => exact False.elim hl

/-- Apply S1 to the supplied necessity judgment and witnessed grounding. -/
theorem grounding_of_necessary_teaching (C : SalvationContext.{u})
    (necessary : Teaching → Prop)
    (hSufficiency : SalvationContentSufficiency (teachingContext C necessary)
      (ScripturallyExpressed (scripture C) (teachingLink C necessary)))
    (t : Teaching) (hNecessary : necessary t) :
    ScripturallyExpressed (scripture C) (teachingLink C necessary) t :=
  supported_of_necessary_for_salvation (teachingContext C necessary) _ hSufficiency t hNecessary

/-- CD supplies a witness without asserting its meaning. -/
theorem communication_of_necessary_teaching (C : SalvationContext.{u})
    (necessary : Teaching → Prop) (D : DivineAffirmationModel (scripture C))
    (hCommunication : SalvationDivineCommunication (teachingContext C necessary)
      (scripture C) D (teachingLink C necessary)) (t : Teaching) (hNecessary : necessary t) :
    ∃ c, (scripture C).affirmed c ∧ (teachingLink C necessary).expresses c t ∧ D.affirms c :=
  divine_communication_witness_of_necessary (teachingContext C necessary) (scripture C)
    D (teachingLink C necessary) hCommunication t hNecessary

/-- Restricted truthfulness adds a true witness, without assuming universal B. -/
theorem truthful_witness_of_necessary_teaching (C : SalvationContext.{u})
    (necessary : Teaching → Prop) (D : DivineAffirmationModel (scripture C))
    (hCommunication : SalvationDivineCommunication (teachingContext C necessary)
      (scripture C) D (teachingLink C necessary))
    (hTruth : SalvationCommunicationTruthfulness (teachingContext C necessary)
      (scripture C) D (teachingLink C necessary)) (t : Teaching) (hNecessary : necessary t) :
    ∃ c, (scripture C).affirmed c ∧ (teachingLink C necessary).expresses c t ∧
      D.affirms c ∧ (scripture C).meaning c :=
  truthful_communication_witness_of_necessary (teachingContext C necessary) (scripture C)
    D (teachingLink C necessary) hTruth t hNecessary
    (hCommunication.communicatesNecessary t hNecessary)

/-- Keep semantic fidelity visible even though a projection lemma is available. -/
theorem meaning_of_necessary_teaching (C : SalvationContext.{u})
    (necessary : Teaching → Prop) (D : DivineAffirmationModel (scripture C))
    (hCommunication : SalvationDivineCommunication (teachingContext C necessary)
      (scripture C) D (teachingLink C necessary))
    (hTruth : SalvationCommunicationTruthfulness (teachingContext C necessary)
      (scripture C) D (teachingLink C necessary))
    (hFidelity : ∀ c t, (teachingLink C necessary).expresses c t →
      (scripture C).meaning c → (teachingContext C necessary).meaning t)
    (t : Teaching) (hNecessary : necessary t) : (teachingContext C necessary).meaning t :=
  necessary_teaching_holds_of_salvation_communication_truthfulness (teachingContext C necessary)
    (scripture C) D (teachingLink C necessary) hCommunication hTruth hFidelity t hNecessary

end TheoLib.Examples.Ephesians289
