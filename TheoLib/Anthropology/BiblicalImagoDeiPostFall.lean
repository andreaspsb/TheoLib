import TheoLib.Scripture.ImagoDeiPostFall
import TheoLib.Anthropology.ImagoDeiPostFall

/-!
# Biblical bridge for post-Fall broad image-bearing (B2)

Connects the indexed biblical premises `PB-ID3` (Genesis 9:6) or `PB-ID4`
(James 3:9) to `PostFallHumanityBearsBroadImagoDei` through an explicit joint
reflection witness and preservation of broad image-bearing, with independent
universes for source and target domains. Does not derive B1 or Candidate C.
-/

set_option autoImplicit false

namespace TheoLib.Anthropology

universe u v

/-- Representation relating target persons to subjects in a post-Fall biblical context.
Contains no law of image-bearing, righteousness or creaturehood. -/
structure ImagoDeiPostFallRepresentation
    (C : TheoLib.Scripture.ImagoDeiPostFall.ImagoDeiPostFallContext.{u})
    {O : Ontology.{v}}
    (M : ImagoDeiPostFallModel.{v} O) where
  represents : O.Person → C.Subject → Prop

/-- Pointwise derivation of broad image-bearing for a post-Fall human person
from the chosen biblical reading (R5). -/
theorem post_fall_human_bears_broad_imago_dei_of_biblical_premise
    (C : TheoLib.Scripture.ImagoDeiPostFall.ImagoDeiPostFallContext.{u})
    (sourceClaim : TheoLib.Scripture.ImagoDeiPostFall.Claim)
    {O : Ontology.{v}}
    (M : ImagoDeiPostFallModel.{v} O)
    (R : ImagoDeiPostFallRepresentation.{u, v} C M)
    (hSource : (TheoLib.Scripture.ImagoDeiPostFall.scripture C).meaning sourceClaim)
    (hReflection : ∀ p : O.Person, O.HasHumanNature p → M.inPostFallScope p →
      ∃ s : C.Subject, C.isPostFallHuman s ∧ R.represents p s)
    (hImagePreservation : ∀ p : O.Person, ∀ s : C.Subject,
      R.represents p s → C.bearsBroadImageOfGod s → M.bearsBroadImageOfGod p)
    (p : O.Person) (hHuman : O.HasHumanNature p) (hPostFall : M.inPostFallScope p) :
    M.bearsBroadImageOfGod p := by
  obtain ⟨s, hsHuman, hRep⟩ := hReflection p hHuman hPostFall
  exact hImagePreservation p s hRep (hSource s hsHuman)

/-- Integrated bridge producing `PostFallHumanityBearsBroadImagoDei M` (B2)
from the chosen indexed biblical premise, joint reflection and image preservation (R6). -/
theorem post_fall_humanity_bears_broad_imago_dei_of_biblical_premise
    (C : TheoLib.Scripture.ImagoDeiPostFall.ImagoDeiPostFallContext.{u})
    (sourceClaim : TheoLib.Scripture.ImagoDeiPostFall.Claim)
    {O : Ontology.{v}}
    (M : ImagoDeiPostFallModel.{v} O)
    (R : ImagoDeiPostFallRepresentation.{u, v} C M)
    (hPremise : TheoLib.Scripture.ImagoDeiPostFall.BiblicalImagoDeiPostFall C sourceClaim)
    (hReflection : ∀ p : O.Person, O.HasHumanNature p → M.inPostFallScope p →
      ∃ s : C.Subject, C.isPostFallHuman s ∧ R.represents p s)
    (hImagePreservation : ∀ p : O.Person, ∀ s : C.Subject,
      R.represents p s → C.bearsBroadImageOfGod s → M.bearsBroadImageOfGod p) :
    PostFallHumanityBearsBroadImagoDei M :=
  ⟨fun p hHuman hPostFall =>
    post_fall_human_bears_broad_imago_dei_of_biblical_premise C sourceClaim M R
      (TheoLib.Scripture.ImagoDeiPostFall.biblical_imago_dei_post_fall_holds C sourceClaim hPremise)
      hReflection hImagePreservation p hHuman hPostFall⟩

end TheoLib.Anthropology
