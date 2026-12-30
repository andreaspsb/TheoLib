import TheoLib.Scripture.Sanctification
import TheoLib.Soteriology.Justification

set_option autoImplicit false

namespace TheoLib.Soteriology

open TheoLib.Christology TheoLib.Scripture.Sanctification TheoLib.Scripture.Justification

universe v w z

structure SanctificationModel (O : Ontology.{v}) where
  renewedBySpirit : O.Person → Prop
  canResistSin : O.Person → Prop
  canLiveForGod : O.Person → Prop
  livingFaith : O.Person → O.Person → Prop
  servesNeighborInLove : O.Person → O.Person → Prop
  worksEarnJustification : O.Person → Prop

variable {O : Ontology.{v}} {TM : TemporalModel.{v, w} O}
    (B : SanctificationBiblicalContext O.Person) (C : ChristologyContext O)
    (J : JustificationModel TM) (S : SanctificationModel O) (t : TM.Moment) (p : O.Person)

structure SanctificationConfession : Prop where
  justified : JustificationConfession C J t p
  renewed : S.renewedBySpirit p
  resist : S.canResistSin p
  dedicate : S.canLiveForGod p
  fruit : S.livingFaith p C.christ → S.servesNeighborInLove p C.christ
  noMerit : ¬ S.worksEarnJustification p

structure SanctificationBridge : Prop where
  sameChrist : B.christ = C.christ
  renew : ∀ x, B.titus C.christ → J.godJustifiesByGrace x → J.receivesByFaith x C.christ →
    J.trusts x C.christ → S.renewedBySpirit x
  resist : ∀ x, B.romansEight C.christ → S.renewedBySpirit x → S.canResistSin x
  dedicate : ∀ x, B.romansSix C.christ → S.renewedBySpirit x → S.canLiveForGod x
  fruit : ∀ x, B.galatians C.christ → B.james C.christ → S.renewedBySpirit x →
    S.canLiveForGod x → S.livingFaith x C.christ → S.servesNeighborInLove x C.christ
  excludeMerit : ∀ x, B.ephesians C.christ → J.groundedInWork x C.christ t →
    J.godJustifiesByGrace x → ¬ S.worksEarnJustification x

variable {B C J S t p}

theorem sanctification_of_justification (j : JustificationConfession C J t p)
    (h : SanctificationPremises B) (b : SanctificationBridge B C J S t) :
    SanctificationConfession C J S t p := by
  have renewed := b.renew p (b.sameChrist ▸ h.titus) j.grace j.reception j.faith
  have dedicated := b.dedicate p (b.sameChrist ▸ h.romansSix) renewed
  exact ⟨j, renewed, b.resist p (b.sameChrist ▸ h.romansEight) renewed, dedicated,
    b.fruit p (b.sameChrist ▸ h.galatians) (b.sameChrist ▸ h.james) renewed dedicated,
    b.excludeMerit p (b.sameChrist ▸ h.ephesians) j.ground j.grace⟩

theorem justification_and_renewal_of_atonement
    {SM : StateModel.{v, w, z} TM} {R : ResurrectionModel TM SM} {A : AtonementModel TM}
    {D : JustificationBiblicalContext O.Person} {K : ApplicationConditions O}
    (death : AtonementConfession C SM R A t) (readings : JustificationPremises D)
    (bridge : JustificationBridge D C SM R A J K t) (sin : J.sinner p)
    (faith : J.trusts p C.christ) (conditions : K.additional p)
    (h : SanctificationPremises B) (b : SanctificationBridge B C J S t) :
    JustificationConfession C J t p ∧ S.renewedBySpirit p ∧ S.canResistSin p ∧ S.canLiveForGod p := by
  have j := justification_of_atonement_and_faith death readings bridge sin faith conditions
  have s := sanctification_of_justification j h b
  exact ⟨j, s.renewed, s.resist, s.dedicate⟩

theorem service_of_living_faith (s : SanctificationConfession C J S t p)
    (faith : S.livingFaith p C.christ) :
    S.servesNeighborInLove p C.christ ∧ ¬ S.worksEarnJustification p :=
  ⟨s.fruit faith, s.noMerit⟩

end TheoLib.Soteriology
