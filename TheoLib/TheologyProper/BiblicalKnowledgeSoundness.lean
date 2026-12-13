import TheoLib.Scripture.KnowledgeSoundness
import TheoLib.TheologyProper.KnowledgeSoundness
import TheoLib.TheologyProper.TrinitarianKnowledge

/-!
# From biblical source soundness to qualified knowledge soundness

Every target knowledge record needs a known, represented source witness.
The source premise and semantic preservation are supplied separately.
-/

namespace TheoLib.TheologyProper

open TheoLib.Scripture.KnowledgeSoundness

universe u v w

/-- Correspondence alone supplies neither reflection nor semantic correctness. -/
structure KnowledgeSoundnessRepresentation (C : KnowledgeSoundnessContext.{u})
    {O : Ontology.{v}} (K : KnowledgeModel.{v, w} O) where
  represents : K.Content → C.Fact → Prop

/-- Justify the truth of a known target content through the same source witness. -/
theorem content_true_of_biblical_knowledge (C : KnowledgeSoundnessContext.{u})
    {O : Ontology.{v}} (K : KnowledgeModel.{v, w} O)
    (R : KnowledgeSoundnessRepresentation C K) (person : O.Person) (nature : O.Nature)
    (hSource : (scripture C).meaning .perfectKnowledgeJob3716)
    (hReflection : ∀ c, K.knows person nature c → ∃ f, C.knownByGod f ∧ R.represents c f)
    (hMeaning : ∀ c f, R.represents c f → C.holds f → K.meaning c)
    (content : K.Content) (hKnown : K.knows person nature content) : K.meaning content := by
  obtain ⟨fact, hFactKnown, hLink⟩ := hReflection content hKnown
  exact hMeaning content fact hLink (hSource fact hFactKnown)

/-- Close all qualified pairs using named soundness and explicit model conditions. -/
theorem divine_knowledge_soundness_of_named_soundness {O : Ontology.{v}}
    (K : KnowledgeModel.{v, w} O) (T : TrinityContext O)
    (hFatherSound : ∀ c, K.knows T.father T.divineNature c → K.meaning c)
    (hSonSound : ∀ c, K.knows T.son T.divineNature c → K.meaning c)
    (hSpiritSound : ∀ c, K.knows T.spirit T.divineNature c → K.meaning c)
    (hExhaustive : T.Exhaustive) (hCanonical : CanonicalPossessedDivineNature T) :
    DivineKnowledgeSoundness K := by
  constructor
  intro person nature hHas hDivine content hKnown
  have hNamed := hExhaustive person ⟨nature, hHas, hDivine⟩
  have hNature := hCanonical person nature hHas hDivine
  cases hNature
  rcases hNamed with hFather | hSon | hSpirit
  · cases hFather
    exact hFatherSound content hKnown
  · cases hSon
    exact hSonSound content hKnown
  · cases hSpirit
    exact hSpiritSound content hKnown

/-- Derive target soundness without assuming it or the three named soundness laws. -/
theorem divine_knowledge_soundness_of_scripture (C : KnowledgeSoundnessContext.{u})
    {O : Ontology.{v}} (K : KnowledgeModel.{v, w} O)
    (R : KnowledgeSoundnessRepresentation C K) (T : TrinityContext O)
    (hPremise : BiblicalKnowledgeSoundness C)
    (hFatherReflection : ∀ c, K.knows T.father T.divineNature c →
      ∃ f, C.knownByGod f ∧ R.represents c f)
    (hSonReflection : ∀ c, K.knows T.son T.divineNature c →
      ∃ f, C.knownByGod f ∧ R.represents c f)
    (hSpiritReflection : ∀ c, K.knows T.spirit T.divineNature c →
      ∃ f, C.knownByGod f ∧ R.represents c f)
    (hMeaning : ∀ c f, R.represents c f → C.holds f → K.meaning c)
    (hExhaustive : T.Exhaustive) (hCanonical : CanonicalPossessedDivineNature T) :
    DivineKnowledgeSoundness K :=
  divine_knowledge_soundness_of_named_soundness K T
    (content_true_of_biblical_knowledge C K R T.father T.divineNature
      (biblical_knowledge_soundness_holds C hPremise) hFatherReflection hMeaning)
    (content_true_of_biblical_knowledge C K R T.son T.divineNature
      (biblical_knowledge_soundness_holds C hPremise) hSonReflection hMeaning)
    (content_true_of_biblical_knowledge C K R T.spirit T.divineNature
      (biblical_knowledge_soundness_holds C hPremise) hSpiritReflection hMeaning)
    hExhaustive hCanonical

end TheoLib.TheologyProper
