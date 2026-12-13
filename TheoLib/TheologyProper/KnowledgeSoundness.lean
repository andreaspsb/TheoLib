import TheoLib.Core.Knowledge
import TheoLib.TheologyProper.Knowledge

/-! Soundness is separate from coverage and from the raw knowledge data. -/

namespace TheoLib.TheologyProper

universe u v

/-- Known contents are true at each related, divinely classified nature. -/
structure DivineKnowledgeSoundness {O : Ontology.{u}}
    (K : KnowledgeModel.{u, v} O) : Prop where
  sound : ∀ person nature, O.hasNature person nature → O.isDivineNature nature →
    ∀ content, K.knows person nature content → K.meaning content

/-- Apply soundness to the same qualified pair and known content. -/
theorem known_content_holds_of_divine_nature {O : Ontology.{u}}
    (K : KnowledgeModel.{u, v} O) (hSoundness : DivineKnowledgeSoundness K)
    (person : O.Person) (nature : O.Nature)
    (hHasNature : O.hasNature person nature) (hDivine : O.isDivineNature nature)
    (content : K.Content) (hKnown : K.knows person nature content) :
    K.meaning content :=
  hSoundness.sound person nature hHasNature hDivine content hKnown

/-- A local equivalence under two independent premises, not a new definition. -/
theorem known_iff_true_of_divine_nature {O : Ontology.{u}}
    (K : KnowledgeModel.{u, v} O) (hSoundness : DivineKnowledgeSoundness K)
    (hCoverage : DivineKnowledgeCoverage K) (person : O.Person) (nature : O.Nature)
    (hHasNature : O.hasNature person nature) (hDivine : O.isDivineNature nature)
    (content : K.Content) : K.knows person nature content ↔ K.meaning content :=
  ⟨known_content_holds_of_divine_nature K hSoundness person nature hHasNature hDivine content,
    known_of_true_of_divine_nature K hCoverage person nature hHasNature hDivine content⟩

end TheoLib.TheologyProper
