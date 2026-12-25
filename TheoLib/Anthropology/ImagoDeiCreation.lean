import TheoLib.Core.Ontology

/-!
# Neutral anthropological vocabulary for creation in the image of God

Reuses `TheoLib.Core.Ontology` without modifying it. Keeps creational scope and
image-bearing as explicit model data, separate from Fall status, moral
righteousness, ethical dignity or eternal Christological image.
-/

set_option autoImplicit false

namespace TheoLib.Anthropology

universe u

/-- Explicit anthropological data over a supplied ontology model.
Makes no assumption about the Fall, moral righteousness, dignity or Christological image. -/
structure ImagoDeiCreationModel (O : Ontology.{u}) where
  inCreationalScope : O.Person → Prop
  bearsCreatedImageOfGod : O.Person → Prop

/-- Target creational law (Candidate A): every human person in the creational scope
bears the created image of God in this model. -/
structure CreatedHumanityBearsImagoDei {O : Ontology.{u}}
    (M : ImagoDeiCreationModel.{u} O) : Prop where
  allCreatedHumansBearImage : ∀ p : O.Person,
    O.HasHumanNature p → M.inCreationalScope p → M.bearsCreatedImageOfGod p

/-- Direct application of the target creational law (R2).
Does not derive human nature, creational scope, post-Fall status or ethical norms. -/
theorem created_human_bears_imago_dei {O : Ontology.{u}}
    (M : ImagoDeiCreationModel.{u} O)
    (hLaw : CreatedHumanityBearsImagoDei M)
    (p : O.Person) (hHuman : O.HasHumanNature p) (hCreated : M.inCreationalScope p) :
    M.bearsCreatedImageOfGod p :=
  hLaw.allCreatedHumansBearImage p hHuman hCreated

end TheoLib.Anthropology
