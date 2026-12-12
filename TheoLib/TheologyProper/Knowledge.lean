import TheoLib.Core.Knowledge

/-!
# Minimal divine knowledge coverage

Coverage is an explicit premise for related, divinely classified natures.
It does not authenticate the model, supply existence or impose factivity.
-/

namespace TheoLib.TheologyProper

universe u v

/-- Every true content is known at each qualified person/nature attribution. -/
structure DivineKnowledgeCoverage {O : Ontology.{u}}
    (K : KnowledgeModel.{u, v} O) : Prop where
  covers : ∀ (person : O.Person) (nature : O.Nature),
    O.hasNature person nature → O.isDivineNature nature →
    ∀ content : K.Content, K.meaning content →
      K.knows person nature content

/-- Apply coverage to the same person, related divine nature and true content. -/
theorem known_of_true_of_divine_nature {O : Ontology.{u}}
    (K : KnowledgeModel.{u, v} O) (hCoverage : DivineKnowledgeCoverage K)
    (person : O.Person) (nature : O.Nature)
    (hHasNature : O.hasNature person nature) (hDivine : O.isDivineNature nature)
    (content : K.Content) (hTrue : K.meaning content) :
    K.knows person nature content :=
  hCoverage.covers person nature hHasNature hDivine content hTrue

/-- Actual absence of knowledge excludes truth under the supplied coverage law. -/
theorem not_true_of_not_known_of_divine_nature {O : Ontology.{u}}
    (K : KnowledgeModel.{u, v} O) (hCoverage : DivineKnowledgeCoverage K)
    (person : O.Person) (nature : O.Nature)
    (hHasNature : O.hasNature person nature) (hDivine : O.isDivineNature nature)
    (content : K.Content) (hNotKnown : ¬ K.knows person nature content) :
    ¬ K.meaning content := by
  intro hTrue
  exact hNotKnown (known_of_true_of_divine_nature K hCoverage
    person nature hHasNature hDivine content hTrue)

end TheoLib.TheologyProper
