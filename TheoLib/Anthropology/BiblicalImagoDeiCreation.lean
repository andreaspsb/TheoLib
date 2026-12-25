import TheoLib.Scripture.ImagoDeiCreation
import TheoLib.Anthropology.ImagoDeiCreation

/-!
# Biblical bridge for creation in the image of God (Candidate A)

Connects the indexed biblical premise `PB-ID1` to `CreatedHumanityBearsImagoDei`
through an explicit joint reflection witness and preservation of image-bearing,
with independent universes for source and target domains.
-/

set_option autoImplicit false

namespace TheoLib.Anthropology

universe u v

/-- Representation relating target persons to subjects in a biblical context.
Contains no law of image-bearing or divine attribution. -/
structure ImagoDeiCreationRepresentation
    (C : TheoLib.Scripture.ImagoDeiCreation.ImagoDeiCreationContext.{u})
    {O : Ontology.{v}}
    (M : ImagoDeiCreationModel.{v} O) where
  represents : O.Person → C.Subject → Prop

/-- Pointwise derivation of created image-bearing for a human person in the
creational scope from the chosen biblical reading (R3). -/
theorem created_human_bears_imago_dei_of_biblical_premise
    (C : TheoLib.Scripture.ImagoDeiCreation.ImagoDeiCreationContext.{u})
    (sourceClaim : TheoLib.Scripture.ImagoDeiCreation.Claim)
    {O : Ontology.{v}}
    (M : ImagoDeiCreationModel.{v} O)
    (R : ImagoDeiCreationRepresentation.{u, v} C M)
    (hSource : (TheoLib.Scripture.ImagoDeiCreation.scripture C).meaning sourceClaim)
    (hReflection : ∀ p : O.Person, O.HasHumanNature p → M.inCreationalScope p →
      ∃ s : C.Subject, C.isCreatedHuman s ∧ R.represents p s)
    (hImagePreservation : ∀ p : O.Person, ∀ s : C.Subject,
      R.represents p s → C.bearsCreatedImageOfGod s → M.bearsCreatedImageOfGod p)
    (p : O.Person) (hHuman : O.HasHumanNature p) (hCreated : M.inCreationalScope p) :
    M.bearsCreatedImageOfGod p := by
  cases sourceClaim
  obtain ⟨s, hsHuman, hRep⟩ := hReflection p hHuman hCreated
  exact hImagePreservation p s hRep (hSource s hsHuman)

/-- Integrated bridge producing `CreatedHumanityBearsImagoDei M` from the indexed
biblical premise, joint reflection and image preservation (R4). -/
theorem created_humanity_bears_imago_dei_of_biblical_premise
    (C : TheoLib.Scripture.ImagoDeiCreation.ImagoDeiCreationContext.{u})
    (sourceClaim : TheoLib.Scripture.ImagoDeiCreation.Claim)
    {O : Ontology.{v}}
    (M : ImagoDeiCreationModel.{v} O)
    (R : ImagoDeiCreationRepresentation.{u, v} C M)
    (hPremise : TheoLib.Scripture.ImagoDeiCreation.BiblicalImagoDeiCreation C sourceClaim)
    (hReflection : ∀ p : O.Person, O.HasHumanNature p → M.inCreationalScope p →
      ∃ s : C.Subject, C.isCreatedHuman s ∧ R.represents p s)
    (hImagePreservation : ∀ p : O.Person, ∀ s : C.Subject,
      R.represents p s → C.bearsCreatedImageOfGod s → M.bearsCreatedImageOfGod p) :
    CreatedHumanityBearsImagoDei M :=
  ⟨fun p hHuman hCreated =>
    created_human_bears_imago_dei_of_biblical_premise C sourceClaim M R
      (TheoLib.Scripture.ImagoDeiCreation.biblical_imago_dei_creation_holds C sourceClaim hPremise)
      hReflection hImagePreservation p hHuman hCreated⟩

end TheoLib.Anthropology
