import TheoLib.Soteriology.Justification

set_option autoImplicit false

open TheoLib TheoLib.Christology TheoLib.Scripture.Justification TheoLib.Soteriology

namespace TheoLib.Tests.Justification

inductive Person where
  | jesus | believer | neighbor

open Person

def world : Ontology.{0} where
  Person := Person
  Nature := Bool
  hasNature p n := n = false ∨ p = jesus
  isDivineNature n := n = true
  isHumanNature n := n = false

def christ : ChristologyContext world := ⟨jesus, true, false⟩
def time : TemporalModel.{0, 0} world := ⟨Bool, fun _ _ => True⟩
def states : StateModel.{0, 0, 0} time := ⟨Bool, fun p t s => p = jesus ∧ t = s⟩
def resurrection : ResurrectionModel time states where
  deadBuriedState := false
  bodilyRisenState := true
  precedes a b := a = false ∧ b = true
  onThirdDay a b := a = false ∧ b = true
  isBodilyState s := s = true
  sameBodyAcross p a b := p = jesus ∧ a = false ∧ b = true

def event (cross : Prop) : AtonementModel time :=
  ⟨fun x t => x = jesus ∧ t = false ∧ cross, fun x t => x = jesus ∧ t = false⟩

def passion : Scripture.Atonement.AtonementBiblicalContext world.Person :=
  ⟨jesus, fun x => x = jesus, fun x => x = jesus, fun x => x = jesus⟩

theorem passion_readings : Scripture.Atonement.AtonementPremises passion := ⟨rfl, rfl, rfl⟩

theorem passion_bridge : AtonementBridge passion christ states resurrection (event True) false :=
  ⟨rfl, fun _ john _ => ⟨john, rfl, trivial⟩, fun _ cross _ _ => ⟨cross.1, cross.2.1⟩⟩

abbrev Death (a : AtonementModel time) (t : Bool) :=
  AtonementConfession christ states resurrection a t

theorem death : Death (event True) false :=
  atonement_confession_of_scripture passion_readings passion_bridge ⟨rfl, rfl⟩

def texts (who : Person) (grace blood faith : Prop) : JustificationBiblicalContext world.Person :=
  ⟨who, fun x => x = who ∧ grace, fun x => x = who ∧ blood, fun x => x = who ∧ faith⟩

abbrev common := texts jesus True True True

theorem readings : JustificationPremises common :=
  ⟨⟨rfl, trivial⟩, ⟨rfl, trivial⟩, ⟨rfl, trivial⟩⟩

theorem claims (c : Claim) : (scripture common).meaning c :=
  justification_claim_holds common readings c

def unrestricted : ApplicationConditions world := ⟨fun _ => True⟩

-- The signs independently enable grounding, reception and application.
def model (g r a : Prop) : JustificationModel time where
  sinner p := p ≠ jesus
  trusts p x := p = believer ∧ x = jesus
  groundedInWork p x t := p ≠ jesus ∧ x = jesus ∧ t = false ∧ g
  receivesByFaith p x := p = believer ∧ x = jesus ∧ r
  believingEarnsJustification _ := False
  godJustifiesByGrace p := p = believer ∧ a

abbrev full := model True True True
abbrev Confesses (J : JustificationModel time) := JustificationConfession christ J false believer
abbrev Bridge (B : JustificationBiblicalContext world.Person) (J : JustificationModel time)
    (K : ApplicationConditions world) :=
  JustificationBridge B christ states resurrection (event True) J K false

theorem sinful : full.sinner believer := by intro h; cases h

theorem bridge : Bridge common full unrestricted where
  sameChrist := rfl
  ground := fun _ _ _ d sin _ => ⟨sin, d.cross.1, d.cross.2.1, trivial⟩
  reception := fun _ _ _ _ _ faith => ⟨⟨faith.1, faith.2, trivial⟩, fun h => h⟩
  applyGrace := fun _ _ received _ _ => ⟨received.1, trivial⟩

theorem continuity : Death (event True) false ∧ Confesses full :=
  atonement_and_justification_of_scripture passion_readings passion_bridge
    ⟨rfl, rfl⟩ readings bridge (p := believer) sinful ⟨rfl, rfl⟩ trivial

theorem individual : Confesses full :=
  justification_of_atonement_and_faith death readings bridge (p := believer) sinful ⟨rfl, rfl⟩ trivial

theorem not_everyone : Confesses full ∧ full.sinner neighbor ∧ ¬ full.trusts neighbor jesus ∧
    ¬ full.godJustifiesByGrace neighbor ∧ ¬ (∀ p, full.godJustifiesByGrace p) := by
  have no : ¬ full.godJustifiesByGrace neighbor := by intro h; cases h.1
  exact ⟨individual, (by intro h; cases h), (by intro h; cases h.1), no, fun h => no (h neighbor)⟩

-- Group the retained inputs so each omission can be checked independently.
structure Inputs (J : JustificationModel time) : Prop where
  atonement : Death (event True) false
  passages : JustificationPremises common
  sin : J.sinner believer
  trust : J.trusts believer jesus
  additional : unrestricted.additional believer

theorem inputs (g r a : Prop) : Inputs (model g r a) :=
  ⟨death, readings, sinful, ⟨rfl, rfl⟩, trivial⟩

-- State the exact types of the three rules even when the full bridge is absent.
abbrev Ground (B : JustificationBiblicalContext world.Person) (J : JustificationModel time) :=
  ∀ p, B.graciousJustificationThroughRedemption jesus → B.justificationByBloodThroughFaith jesus →
    Death (event True) false → J.sinner p → unrestricted.additional p → J.groundedInWork p jesus false

abbrev Reception (B : JustificationBiblicalContext world.Person) (J : JustificationModel time) :=
  ∀ p, B.graciousJustificationThroughRedemption jesus → B.justificationByBloodThroughFaith jesus →
    B.faithDirectedToChristForJustification jesus → J.sinner p → J.trusts p jesus →
    J.receivesByFaith p jesus ∧ ¬ J.believingEarnsJustification p

abbrev Apply (J : JustificationModel time) :=
  ∀ p, J.groundedInWork p jesus false → J.receivesByFaith p jesus →
    ¬ J.believingEarnsJustification p → unrestricted.additional p → J.godJustifiesByGrace p

abbrev noGrace := model True True False
abbrev noGround := model False True False
abbrev noReception := model True False False

theorem without_application :
    Inputs noGrace ∧ common.christ = christ.christ ∧ Ground common noGrace ∧
    Reception common noGrace ∧ noGrace.groundedInWork believer jesus false ∧
    noGrace.receivesByFaith believer jesus ∧ ¬ noGrace.believingEarnsJustification believer ∧
    ¬ noGrace.godJustifiesByGrace believer ∧ ¬ Confesses noGrace :=
  ⟨inputs _ _ _, rfl, bridge.ground, bridge.reception, individual.ground,
    individual.reception, individual.noMerit, fun h => h.2, fun h => h.grace.2⟩

theorem without_ground :
    Inputs noGround ∧ common.christ = christ.christ ∧ Reception common noGround ∧
    Apply noGround ∧ ¬ noGround.groundedInWork believer jesus false ∧ ¬ Confesses noGround :=
  ⟨inputs _ _ _, rfl, bridge.reception, fun _ g _ _ _ => False.elim g.2.2.2,
    fun g => g.2.2.2, fun h => h.ground.2.2.2⟩

theorem without_reception :
    Inputs noReception ∧ common.christ = christ.christ ∧ Ground common noReception ∧
    Apply noReception ∧ ¬ noReception.receivesByFaith believer jesus ∧ ¬ Confesses noReception :=
  ⟨inputs _ _ _, rfl, bridge.ground, fun _ _ r _ _ => False.elim r.2.2,
    fun r => r.2.2, fun h => h.reception.2.2⟩

theorem missing_romans (a b : Prop) (missing : ¬ (a ∧ b)) :
    Bridge (texts jesus a b True) noGround unrestricted ∧ ¬ Confesses noGround :=
  ⟨⟨rfl, fun _ ra rb _ _ _ => False.elim (missing ⟨ra.2, rb.2⟩),
    fun p _ _ => bridge.reception p readings.romansThree readings.romansFive,
    without_ground.2.2.2.1⟩, without_ground.2.2.2.2.2⟩

structure Omission (B : JustificationBiblicalContext world.Person)
    (J : JustificationModel time) (c : Claim) : Prop where
  atonement : Death (event True) false
  sin : J.sinner believer
  trust : J.trusts believer jesus
  additional : unrestricted.additional believer
  rules : Bridge B J unrestricted
  attributed : (scripture B).affirmed c
  missing : ¬ (scripture B).meaning c
  others : ∀ d, d ≠ c → (scripture B).meaning d
  fails : ¬ Confesses J

theorem without_romans_three : Omission (texts jesus False True True) noGround .rom32128Grace := by
  have m := missing_romans False True (fun h => h.1)
  refine ⟨death, sinful, ⟨rfl, rfl⟩, trivial, m.1, trivial, fun h => h.2, ?_, m.2⟩
  intro d ne
  cases d with
  | rom32128Grace => exact False.elim (ne rfl)
  | rom51To10Blood | gal21521Faith => exact ⟨rfl, trivial⟩

theorem without_romans_five : Omission (texts jesus True False True) noGround .rom51To10Blood := by
  have m := missing_romans True False (fun h => h.2)
  refine ⟨death, sinful, ⟨rfl, rfl⟩, trivial, m.1, trivial, fun h => h.2, ?_, m.2⟩
  intro d ne
  cases d with
  | rom51To10Blood => exact False.elim (ne rfl)
  | rom32128Grace | gal21521Faith => exact ⟨rfl, trivial⟩

theorem without_galatians : Omission (texts jesus True True False) noReception .gal21521Faith := by
  refine ⟨death, sinful, ⟨rfl, rfl⟩, trivial, ⟨rfl, bridge.ground, fun _ _ _ gal _ _ => False.elim gal.2,
    without_reception.2.2.2.1⟩, trivial, fun h => h.2, ?_, without_reception.2.2.2.2.2⟩
  intro d ne
  cases d with
  | gal21521Faith => exact False.elim (ne rfl)
  | rom32128Grace | rom51To10Blood => exact ⟨rfl, trivial⟩

def misplaced : JustificationModel time :=
  { full with trusts := fun p x => p = believer ∧ x = neighbor
              receivesByFaith := fun _ _ => False
              godJustifiesByGrace := fun _ => False }

theorem wrong_object :
    Bridge common misplaced unrestricted ∧ misplaced.trusts believer neighbor ∧
    ¬ misplaced.trusts believer jesus ∧ ¬ Confesses misplaced :=
  ⟨⟨rfl, bridge.ground, (by intro p _ _ _ _ h; cases h.2), fun _ _ h _ _ => h⟩,
    ⟨rfl, rfl⟩, (by intro h; cases h.2), by intro h; cases h.faith.2⟩

abbrev foreignText := texts neighbor True True True

theorem wrong_subject : JustificationPremises foreignText ∧ foreignText.christ ≠ christ.christ ∧
    Ground foreignText noGround ∧ Reception foreignText noGround ∧ Apply noGround ∧
    ¬ Confesses noGround := by
  refine ⟨⟨⟨rfl, trivial⟩, ⟨rfl, trivial⟩, ⟨rfl, trivial⟩⟩, ?_, ?_, ?_,
    without_ground.2.2.2.1, without_ground.2.2.2.2.2⟩
  · intro h; cases h
  · intro p h; cases h.1
  · intro p h; cases h.1

theorem wrong_moment : Death (event True) false ∧ ¬ Death (event True) true ∧
    full.groundedInWork believer jesus false ∧
    JustificationBridge common christ states resurrection (event True) full unrestricted true ∧
    ¬ JustificationConfession christ full true believer :=
  ⟨death, (by intro d; cases d.cross.2.1), individual.ground,
    ⟨rfl, (by intro p _ _ d; cases d.cross.2.1), bridge.reception,
      fun _ _ received _ _ => ⟨received.1, trivial⟩⟩,
    by intro h; cases h.ground.2.2.1⟩

theorem purpose_without_cross :
    states.stateAt jesus false false ∧ (event False).deathToSaveUsFromSinAt jesus false ∧
    ¬ (event False).deathOnCrossAt jesus false ∧ ¬ Death (event False) false ∧
    JustificationBridge common christ states resurrection (event False) noGround unrestricted false ∧
    noGround.trusts believer jesus ∧ unrestricted.additional believer ∧ ¬ Confesses noGround :=
  ⟨⟨rfl, rfl⟩, ⟨rfl, rfl⟩, fun h => h.2.2, fun h => h.cross.2.2,
    ⟨rfl, fun _ _ _ d _ _ => False.elim d.cross.2.2, bridge.reception, without_ground.2.2.2.1⟩,
    ⟨rfl, rfl⟩, trivial, without_ground.2.2.2.2.2⟩

-- Only the condition of repentance is represented in these two examples.
def repentance (repents : Person → Prop) : ApplicationConditions world := ⟨repents⟩

def conditionalModel (repents : Person → Prop) : JustificationModel time :=
  { full with godJustifiesByGrace := fun p => p = believer ∧ repents p }

theorem conditional_bridge (repents : Person → Prop) :
    Bridge common (conditionalModel repents) (repentance repents) :=
  ⟨rfl, fun p a b d sin _ => bridge.ground p a b d sin trivial,
    bridge.reception, fun _ _ r _ h => ⟨r.1, h⟩⟩

theorem baptist_and_pentecostal (repents : Person → Prop) (h : repents believer) :
    Confesses (conditionalModel repents) :=
  justification_of_atonement_and_faith death readings (conditional_bridge repents)
    (show (conditionalModel repents).sinner believer from sinful)
    (show (conditionalModel repents).trusts believer jesus from individual.faith) h

abbrev unrepentant := fun p : Person => p = neighbor

theorem repentance_comparison :
    Confesses (conditionalModel (fun p => p = believer)) ∧
    Bridge common (conditionalModel unrepentant) (repentance unrepentant) ∧
    (conditionalModel unrepentant).trusts believer jesus ∧
    ¬ (repentance unrepentant).additional believer ∧
    ¬ (conditionalModel unrepentant).godJustifiesByGrace believer ∧
    ¬ Confesses (conditionalModel unrepentant) ∧
    ¬ Bridge common (conditionalModel unrepentant) unrestricted ∧
    Bridge common full unrestricted ∧ Confesses full := by
  have no : ¬ (conditionalModel unrepentant).godJustifiesByGrace believer := by
    intro h; cases h.2
  refine ⟨baptist_and_pentecostal _ rfl, conditional_bridge _, individual.faith,
    (by intro h; cases h), no, fun h => no h.grace, ?_, bridge, individual⟩
  intro b
  exact no (b.applyGrace believer individual.ground individual.reception individual.noMerit trivial)

theorem merit_excluded {J : JustificationModel time} (h : Confesses J) :
    ¬ J.believingEarnsJustification believer := h.noMerit

#print axioms justification_claim_holds
#print axioms justification_of_atonement_and_faith
#print axioms atonement_and_justification_of_scripture
#print axioms passion_readings
#print axioms passion_bridge
#print axioms death
#print axioms readings
#print axioms claims
#print axioms sinful
#print axioms bridge
#print axioms continuity
#print axioms individual
#print axioms not_everyone
#print axioms inputs
#print axioms without_application
#print axioms without_ground
#print axioms without_reception
#print axioms missing_romans
#print axioms without_romans_three
#print axioms without_romans_five
#print axioms without_galatians
#print axioms wrong_object
#print axioms wrong_subject
#print axioms wrong_moment
#print axioms purpose_without_cross
#print axioms conditional_bridge
#print axioms baptist_and_pentecostal
#print axioms repentance_comparison
#print axioms merit_excluded

end TheoLib.Tests.Justification
