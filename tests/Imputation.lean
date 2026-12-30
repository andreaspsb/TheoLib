import TheoLib.Profiles.Comparison.Imputation

set_option autoImplicit false
open TheoLib TheoLib.Christology TheoLib.Scripture.Justification TheoLib.Soteriology
open TheoLib.Profiles TheoLib.Profiles.Augsburg TheoLib.Profiles.Westminster
open TheoLib.Profiles.Comparison

namespace TheoLib.Tests.Imputation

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

def texts (who : Person) (grace blood faith : Prop) : JustificationBiblicalContext world.Person :=
  ⟨who, fun x => x = who ∧ grace, fun x => x = who ∧ blood, fun x => x = who ∧ faith⟩

abbrev common := texts jesus True True True

theorem readings : JustificationPremises common :=
  ⟨⟨rfl, trivial⟩, ⟨rfl, trivial⟩, ⟨rfl, trivial⟩⟩

def unrestricted : ApplicationConditions world := ⟨fun _ => True⟩

def j : JustificationModel time where
  sinner p := p ≠ jesus
  trusts p x := p ≠ jesus ∧ x = jesus
  groundedInWork p x t := p ≠ jesus ∧ x = jesus ∧ t = false
  receivesByFaith p x := p ≠ jesus ∧ x = jesus
  believingEarnsJustification _ := False
  godJustifiesByGrace p := p ≠ jesus

theorem bridge : JustificationBridge common christ states resurrection (event True)
    j unrestricted false where
  sameChrist := rfl
  ground := fun _ _ _ d sin _ => ⟨sin, d.cross.1, d.cross.2.1⟩
  reception := fun _ _ _ _ _ faith => ⟨faith, fun h => h⟩
  applyGrace := fun _ _ received _ _ => received.1

abbrev Base (p : Person) := JustificationConfession christ j false p
abbrev AC := AugsburgIVProfile christ j false believer
abbrev W := WestminsterXIProfile christ j false believer
abbrev Rec := ReceptiveReading christ j false believer
abbrev Subst := SubstitutiveReading christ j false believer

theorem base (p : Person) (sin : p ≠ jesus) :
    AtonementConfession christ states resurrection (event True) false ∧ Base p :=
  atonement_and_justification_of_scripture passion_readings passion_bridge
    ⟨rfl, rfl⟩ readings bridge (show j.sinner p from sin) ⟨sin, rfl⟩ trivial

theorem distinct : believer ≠ jesus := by intro h; cases h

theorem justified : Base believer := (base believer distinct).2

def judgment (act : Person → Prop) : ImputationModel world where
  faithCountedAsRighteousness p x := p ≠ jesus ∧ x = jesus
  actCreditedAsRighteousness := act
  obedienceCredited p x := p ≠ jesus ∧ x = jesus
  satisfactionCredited p x := p ≠ jesus ∧ x = jesus
  acceptedAsRighteous p := p ≠ jesus
  receivesChristAndRighteousness p x := p ≠ jesus ∧ x = jesus
  faithSoleInstrument p x := p ≠ jesus ∧ x = jesus

abbrev shared := judgment (fun _ => False)
abbrev withAct := judgment (fun p => p = believer)

theorem receptive (act : Person → Prop) : Rec (judgment act) :=
  fun _ trust receive ground => ⟨trust.1, receive, ground.1, ground.2.1⟩

theorem continuity : AC shared ∧ shared.acceptedAsRighteous believer ∧
    shared.receivesChristAndRighteousness believer jesus ∧ shared.obedienceCredited believer jesus :=
  receptive_acceptance_of_justification (I := shared) (base believer distinct).1 readings
    bridge justified.sinner justified.faith trivial justified.faith (receptive _)

theorem coexistence : ∃ D : ImputationModel world, AC D ∧ Rec D ∧ W D ∧
    ¬ D.actCreditedAsRighteousness believer :=
  receptive_profiles_coexist justified

theorem westminster : W shared :=
  ⟨justified, distinct, justified.faith, justified.faith, fun h => h, justified.faith, justified.faith⟩

theorem exclusion : AC shared ∧ W shared ∧ ¬ Subst shared :=
  ⟨continuity.1, westminster, westminster_excludes_substitutive_reading continuity.1 westminster⟩

structure PositiveXI (I : ImputationModel world) : Prop where
  commonBase : Base believer
  accepted : I.acceptedAsRighteous believer
  obedience : I.obedienceCredited believer jesus
  satisfaction : I.satisfactionCredited believer jesus
  received : I.receivesChristAndRighteousness believer jesus
  sole : I.faithSoleInstrument believer jesus

theorem only_negative_changes : AC withAct ∧ Rec withAct ∧ PositiveXI withAct ∧
    withAct.actCreditedAsRighteousness believer ∧ ¬ W withAct :=
  ⟨⟨justified, justified.faith⟩, receptive _,
    ⟨justified, distinct, justified.faith, justified.faith, justified.faith, justified.faith⟩,
    rfl, fun w => w.excludesAct rfl⟩

theorem no_merit_both_ways : ¬ j.believingEarnsJustification believer ∧
    AC shared ∧ AC withAct ∧ ¬ shared.actCreditedAsRighteousness believer ∧
    withAct.actCreditedAsRighteousness believer :=
  ⟨justified.noMerit, continuity.1, only_negative_changes.1, westminster.excludesAct, rfl⟩

def substitute : ImputationModel world :=
  { withAct with obedienceCredited := fun _ _ => False }

theorem integral_substitution :
    AC substitute ∧ Subst substitute ∧ ¬ j.believingEarnsJustification believer ∧
    substitute.actCreditedAsRighteousness believer ∧ ¬ substitute.obedienceCredited believer jesus ∧
    ¬ Rec substitute ∧ ¬ W substitute := by
  have ac : AC substitute := ⟨justified, justified.faith⟩
  have s : Subst substitute := fun _ _ _ _ => rfl
  have result := substitutive_reading_conflicts_with_westminster ac s
  exact ⟨ac, s, justified.noMerit, result.1, fun h => h,
    fun r => (r ac.attribution justified.faith justified.reception justified.ground).2.2, result.2⟩

def noSatisfaction : ImputationModel world :=
  { shared with satisfactionCredited := fun _ _ => False }

def noSole : ImputationModel world :=
  { shared with faithSoleInstrument := fun _ _ => False }

theorem missing_satisfaction : AC noSatisfaction ∧ Rec noSatisfaction ∧
    noSatisfaction.acceptedAsRighteous believer ∧ noSatisfaction.obedienceCredited believer jesus ∧
    ¬ noSatisfaction.actCreditedAsRighteousness believer ∧
    noSatisfaction.receivesChristAndRighteousness believer jesus ∧
    noSatisfaction.faithSoleInstrument believer jesus ∧
    ¬ noSatisfaction.satisfactionCredited believer jesus ∧ ¬ W noSatisfaction :=
  ⟨⟨justified, continuity.1.attribution⟩, receptive (fun _ => False),
    westminster.accepted, westminster.obedience, westminster.excludesAct, westminster.receives,
    westminster.sole, fun h => h, fun w => w.satisfaction⟩

theorem missing_exclusivity : AC noSole ∧ Rec noSole ∧
    noSole.acceptedAsRighteous believer ∧ noSole.obedienceCredited believer jesus ∧
    noSole.satisfactionCredited believer jesus ∧ ¬ noSole.actCreditedAsRighteousness believer ∧
    noSole.receivesChristAndRighteousness believer jesus ∧
    ¬ noSole.faithSoleInstrument believer jesus ∧ ¬ W noSole :=
  ⟨⟨justified, continuity.1.attribution⟩, receptive (fun _ => False),
    westminster.accepted, westminster.obedience, westminster.satisfaction, westminster.excludesAct,
    westminster.receives, fun h => h, fun w => w.sole⟩

def silent : ImputationModel world :=
  { shared with faithCountedAsRighteousness := fun _ _ => False }

theorem vacuous_substitution : W silent ∧ ¬ silent.faithCountedAsRighteousness believer jesus ∧
    ¬ AC silent ∧ Subst silent :=
  ⟨⟨justified, westminster.accepted, westminster.obedience, westminster.satisfaction,
    westminster.excludesAct, westminster.receives, westminster.sole⟩,
    fun h => h, fun a => a.attribution, fun h => False.elim h⟩

theorem two_people : believer ≠ neighbor ∧ AC withAct ∧ Subst withAct ∧
    WestminsterXIProfile christ j false neighbor withAct ∧
    withAct.actCreditedAsRighteousness believer ∧ ¬ withAct.actCreditedAsRighteousness neighbor ∧
    ¬ W withAct := by
  have n : neighbor ≠ jesus := by intro h; cases h
  have different : neighbor ≠ believer := by intro h; cases h
  have pair : neighbor ≠ jesus ∧ jesus = jesus := ⟨n, rfl⟩
  exact ⟨fun h => different h.symm, only_negative_changes.1, fun _ _ _ _ => rfl,
    ⟨(base neighbor n).2, n, pair, pair, different, pair, pair⟩,
    rfl, different, only_negative_changes.2.2.2.2⟩

#print axioms receptive_acceptance_of_justification
#print axioms receptive_profiles_coexist
#print axioms substitutive_reading_conflicts_with_westminster
#print axioms westminster_excludes_substitutive_reading
#print axioms passion_readings
#print axioms passion_bridge
#print axioms readings
#print axioms bridge
#print axioms base
#print axioms distinct
#print axioms justified
#print axioms receptive
#print axioms continuity
#print axioms coexistence
#print axioms westminster
#print axioms exclusion
#print axioms only_negative_changes
#print axioms no_merit_both_ways
#print axioms integral_substitution
#print axioms missing_satisfaction
#print axioms missing_exclusivity
#print axioms vacuous_substitution
#print axioms two_people

end TheoLib.Tests.Imputation
