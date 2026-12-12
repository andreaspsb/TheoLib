import TheoLib.Scripture.TrinitarianKnowledge
import TheoLib.Core.Contexts
import TheoLib.TheologyProper.Knowledge

/-!
# From personal biblical knowledge to divine coverage

Representation and the three personal transports are explicit premises.
Canonical indices are a model convention, not a biblical proposition.
-/

namespace TheoLib.TheologyProper

open TheoLib.Scripture.TrinitarianKnowledge

universe u v w

/-- Supplied correspondence, without coverage or transport built into its data. -/
structure PersonalKnowledgeRepresentation (C : PersonalKnowledgeContext.{u})
    {O : Ontology.{v}} (K : KnowledgeModel.{v, w} O) where
  represents : K.Content → C.Fact → Prop

/-- Only possessed, divinely classified natures must use the designated index. -/
def CanonicalPossessedDivineNature {O : Ontology.{v}} (T : TrinityContext O) : Prop :=
  ∀ person nature, O.hasNature person nature → O.isDivineNature nature →
    nature = T.divineNature

/-- Apply the Father's selected biblical premise and its explicit transport. -/
theorem father_knows_of_biblical_premise (C : PersonalKnowledgeContext.{u})
    {O : Ontology.{v}} (K : KnowledgeModel.{v, w} O)
    (R : PersonalKnowledgeRepresentation C K) (T : TrinityContext O)
    (hFather : (scripture C).meaning .fatherFirstJohn320)
    (hRepresentation : ∀ c, K.meaning c → ∃ f, C.holds f ∧ R.represents c f)
    (hFatherTransport : ∀ c f, R.represents c f → C.knownByFather f →
      K.knows T.father T.divineNature c)
    (content : K.Content) (hTrue : K.meaning content) :
    K.knows T.father T.divineNature content := by
  obtain ⟨fact, hFact, hLink⟩ := hRepresentation content hTrue
  exact hFatherTransport content fact hLink (hFather fact hFact)

/-- Apply the Son's selected biblical premise and its explicit transport. -/
theorem son_knows_of_biblical_premise (C : PersonalKnowledgeContext.{u})
    {O : Ontology.{v}} (K : KnowledgeModel.{v, w} O)
    (R : PersonalKnowledgeRepresentation C K) (T : TrinityContext O)
    (hSon : (scripture C).meaning .sonJohn2117)
    (hRepresentation : ∀ c, K.meaning c → ∃ f, C.holds f ∧ R.represents c f)
    (hSonTransport : ∀ c f, R.represents c f → C.knownBySon f →
      K.knows T.son T.divineNature c)
    (content : K.Content) (hTrue : K.meaning content) :
    K.knows T.son T.divineNature content := by
  obtain ⟨fact, hFact, hLink⟩ := hRepresentation content hTrue
  exact hSonTransport content fact hLink (hSon fact hFact)

/-- Apply the Spirit's selected biblical premise and its explicit transport. -/
theorem spirit_knows_of_biblical_premise (C : PersonalKnowledgeContext.{u})
    {O : Ontology.{v}} (K : KnowledgeModel.{v, w} O)
    (R : PersonalKnowledgeRepresentation C K) (T : TrinityContext O)
    (hSpirit : (scripture C).meaning .spiritFirstCor21011)
    (hRepresentation : ∀ c, K.meaning c → ∃ f, C.holds f ∧ R.represents c f)
    (hSpiritTransport : ∀ c f, R.represents c f → C.knownBySpirit f →
      K.knows T.spirit T.divineNature c)
    (content : K.Content) (hTrue : K.meaning content) :
    K.knows T.spirit T.divineNature content := by
  obtain ⟨fact, hFact, hLink⟩ := hRepresentation content hTrue
  exact hSpiritTransport content fact hLink (hSpirit fact hFact)

/-- Close the qualified pairs using separate named coverage and model conditions. -/
theorem divine_knowledge_coverage_of_named_coverage {O : Ontology.{v}}
    (K : KnowledgeModel.{v, w} O) (T : TrinityContext O)
    (hFatherCoverage : ∀ c, K.meaning c → K.knows T.father T.divineNature c)
    (hSonCoverage : ∀ c, K.meaning c → K.knows T.son T.divineNature c)
    (hSpiritCoverage : ∀ c, K.meaning c → K.knows T.spirit T.divineNature c)
    (hExhaustive : T.Exhaustive) (hCanonical : CanonicalPossessedDivineNature T) :
    DivineKnowledgeCoverage K := by
  constructor
  intro person nature hHas hDivine content hTrue
  have hNamed := hExhaustive person ⟨nature, hHas, hDivine⟩
  have hNature := hCanonical person nature hHas hDivine
  cases hNature
  rcases hNamed with hFather | hSon | hSpirit
  · cases hFather
    exact hFatherCoverage content hTrue
  · cases hSon
    exact hSonCoverage content hTrue
  · cases hSpirit
    exact hSpiritCoverage content hTrue

/-- Derive the coverage law without assuming it or the three named coverages. -/
theorem divine_knowledge_coverage_of_trinitarian_scripture
    (C : PersonalKnowledgeContext.{u}) {O : Ontology.{v}}
    (K : KnowledgeModel.{v, w} O) (R : PersonalKnowledgeRepresentation C K)
    (T : TrinityContext O) (hPremises : PersonalKnowledgePremises C)
    (hRepresentation : ∀ c, K.meaning c → ∃ f, C.holds f ∧ R.represents c f)
    (hFatherTransport : ∀ c f, R.represents c f → C.knownByFather f →
      K.knows T.father T.divineNature c)
    (hSonTransport : ∀ c f, R.represents c f → C.knownBySon f →
      K.knows T.son T.divineNature c)
    (hSpiritTransport : ∀ c f, R.represents c f → C.knownBySpirit f →
      K.knows T.spirit T.divineNature c)
    (hExhaustive : T.Exhaustive) (hCanonical : CanonicalPossessedDivineNature T) :
    DivineKnowledgeCoverage K :=
  divine_knowledge_coverage_of_named_coverage K T
    (father_knows_of_biblical_premise C K R T hPremises.fatherFirstJohn320
      hRepresentation hFatherTransport)
    (son_knows_of_biblical_premise C K R T hPremises.sonJohn2117
      hRepresentation hSonTransport)
    (spirit_knows_of_biblical_premise C K R T hPremises.spiritFirstCor21011
      hRepresentation hSpiritTransport)
    hExhaustive hCanonical

end TheoLib.TheologyProper
