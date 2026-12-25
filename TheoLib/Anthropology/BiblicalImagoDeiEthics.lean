import TheoLib.Scripture.ImagoDeiEthics
import TheoLib.Anthropology.ImagoDeiEthics

/-!
# Biblical bridges for Imago Dei ethics (C1a and C1b)

Connects `PB-ID3` (Genesis 9:6) to `ImagoDeiGroundsUnjustKillingProhibition` (C1a)
and `PB-ID4` (James 3:9) to `ImagoDeiGroundsCursingProhibition` (C1b) via explicit
joint reflection witnesses and normative preservation, with independent universes.
Does not derive C2 (`ImagoDeiGroundsInherentDignity`) automatically.
-/

set_option autoImplicit false

namespace TheoLib.Anthropology

universe u v

/-- Representation relating target persons to subjects in an ethical biblical context.
Contains no normative law or dignity claim. -/
structure ImagoDeiEthicsRepresentation
    (C : TheoLib.Scripture.ImagoDeiEthics.ImagoDeiEthicsContext.{u})
    {O : Ontology.{v}}
    (M : ImagoDeiEthicsModel.{v} O) where
  represents : O.Person → C.Subject → Prop

/-- Bridge deriving C1a from `PB-ID3` (Genesis 9:6), joint reflection and
preservation of the unjust-killing prohibition (R5). -/
theorem unjust_killing_prohibition_of_genesis96
    (C : TheoLib.Scripture.ImagoDeiEthics.ImagoDeiEthicsContext.{u})
    {O : Ontology.{v}}
    (M : ImagoDeiEthicsModel.{v} O)
    (R : ImagoDeiEthicsRepresentation.{u, v} C M)
    (hPremise : TheoLib.Scripture.ImagoDeiEthics.BiblicalImagoDeiEthics
      C .unjustKillingProhibitedGenesis96)
    (hReflection : ∀ p : O.Person, O.HasHumanNature p → M.bearsImageOfGod p →
      ∃ s : C.Subject, C.bearsImageOfGod s ∧ R.represents p s)
    (hKillingPreservation : ∀ p : O.Person, ∀ s : C.Subject,
      R.represents p s → C.unjustKillingProhibited s → M.unjustKillingProhibited p) :
    ImagoDeiGroundsUnjustKillingProhibition M :=
  ⟨fun p hHuman hImage =>
    let hSource := TheoLib.Scripture.ImagoDeiEthics.biblical_imago_dei_ethics_holds
      C .unjustKillingProhibitedGenesis96 hPremise
    let ⟨s, hsImg, hRep⟩ := hReflection p hHuman hImage
    hKillingPreservation p s hRep (hSource s hsImg)⟩

/-- Bridge deriving C1b from `PB-ID4` (James 3:9), joint reflection and
preservation of the cursing prohibition (R6). -/
theorem cursing_prohibition_of_james39
    (C : TheoLib.Scripture.ImagoDeiEthics.ImagoDeiEthicsContext.{u})
    {O : Ontology.{v}}
    (M : ImagoDeiEthicsModel.{v} O)
    (R : ImagoDeiEthicsRepresentation.{u, v} C M)
    (hPremise : TheoLib.Scripture.ImagoDeiEthics.BiblicalImagoDeiEthics
      C .cursingProhibitedJames39)
    (hReflection : ∀ p : O.Person, O.HasHumanNature p → M.bearsImageOfGod p →
      ∃ s : C.Subject, C.bearsImageOfGod s ∧ R.represents p s)
    (hCursingPreservation : ∀ p : O.Person, ∀ s : C.Subject,
      R.represents p s → C.cursingProhibited s → M.cursingProhibited p) :
    ImagoDeiGroundsCursingProhibition M :=
  ⟨fun p hHuman hImage =>
    let hSource := TheoLib.Scripture.ImagoDeiEthics.biblical_imago_dei_ethics_holds
      C .cursingProhibitedJames39 hPremise
    let ⟨s, hsImg, hRep⟩ := hReflection p hHuman hImage
    hCursingPreservation p s hRep (hSource s hsImg)⟩

end TheoLib.Anthropology
