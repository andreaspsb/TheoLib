import TheoLib.Soteriology.Atonement

set_option autoImplicit false

open TheoLib TheoLib.Christology TheoLib.Scripture.Atonement TheoLib.Soteriology

namespace TheoLib.Tests.Atonement

inductive Person where
  | father | son | spirit | other

open Person

def world : Ontology.{0} where
  Person := Person
  Nature := Bool
  hasNature p n := (n = true ∧ p ≠ other) ∨ (n = false ∧ p = son)
  isDivineNature n := n = true
  isHumanNature n := n = false

def trinity : TrinityContext world := ⟨father, son, spirit, true⟩
def christ : ChristologyContext world := ⟨son, true, false⟩
def incarnation : IncarnationModel world := ⟨fun n => n = false, fun p => p = son⟩

-- false indexes death and true indexes resurrection.
def time : TemporalModel.{0, 0} world := ⟨Bool, fun p _ => p = son⟩
def states : StateModel.{0, 0, 0} time := ⟨Bool, fun p t s => p = son ∧ t = s⟩
def resurrection : ResurrectionModel time states where
  deadBuriedState := false
  bodilyRisenState := true
  precedes a b := a = false ∧ b = true
  onThirdDay a b := a = false ∧ b = true
  isBodilyState s := s = true
  sameBodyAcross p a b := p = son ∧ a = false ∧ b = true

theorem c4 : ResurrectionConfession incarnation trinity christ time states
    resurrection false true where
  incarnation := {
    hasBothNatures := ⟨rfl, rfl, Or.inl ⟨rfl, by intro h; cases h⟩, Or.inr ⟨rfl, rfl⟩⟩
    samePersonAsSon := rfl
    distinctUnconfused := ⟨(by intro h; cases h), (by intro h; cases h), (by intro h; cases h)⟩
    completeSinlessHumanity := ⟨rfl, rfl⟩ }
  distinctStates := by intro h; cases h
  deadAt := ⟨rfl, rfl⟩
  risenAt := ⟨rfl, rfl⟩
  chronology := {
    irrefl := by rintro t ⟨rfl, h⟩; cases h
    trans := by rintro a b c ⟨ha, _⟩ ⟨_, hc⟩; exact ⟨ha, hc⟩ }
  thirdDay := ⟨rfl, rfl⟩
  precedes := ⟨rfl, rfl⟩
  bodilyRisen := rfl
  bodilyContinuity := ⟨rfl, rfl, rfl⟩

def readings (who : Person) (john paul hebrews : Prop) : AtonementBiblicalContext world.Person :=
  ⟨who, fun x => x = who ∧ john, fun x => x = who ∧ paul, fun x => x = who ∧ hebrews⟩

def model (cross purpose : Prop) : AtonementModel time where
  deathOnCrossAt x t := x = son ∧ t = false ∧ cross
  deathToSaveUsFromSinAt x t := x = son ∧ t = false ∧ purpose

abbrev common := readings son True True True
abbrev full := model True True
abbrev Bridge (B : AtonementBiblicalContext world.Person) (A : AtonementModel time) :=
  AtonementBridge B christ states resurrection A false
abbrev Confesses (A : AtonementModel time) :=
  AtonementConfession christ states resurrection A false

theorem premises : AtonementPremises common :=
  ⟨⟨rfl, trivial⟩, ⟨rfl, trivial⟩, ⟨rfl, trivial⟩⟩

theorem bridge : Bridge common full :=
  ⟨rfl, fun _ _ dead => ⟨dead.1, rfl, trivial⟩, fun _ cross _ _ => cross⟩

theorem positive : Confesses full :=
  atonement_confession_of_scripture premises bridge c4.deadAt

theorem continuity :
    states.stateAt son false false ∧ full.deathOnCrossAt son false ∧
    full.deathToSaveUsFromSinAt son false ∧ states.stateAt son true true ∧
    resurrection.sameBodyAcross son false true :=
  son_died_on_cross_for_our_sins_and_rose_bodily c4 premises bridge

theorem all_readings (c : Claim) : (scripture common).meaning c :=
  atonement_claim_holds common premises c

-- Keep the historical evidence and vary only the two interpretive readings.
theorem partial_readings (p h : Prop) (missing : ¬ (p ∧ h)) :
    Bridge (readings son True p h) (model True False) ∧
    (readings son True p h).deathOnCross son ∧
    (model True False).deathOnCrossAt son false ∧ ¬ Confesses (model True False) :=
  ⟨⟨rfl, fun _ _ dead => ⟨dead.1, rfl, trivial⟩,
    fun _ _ paul heb => False.elim (missing ⟨paul.2, heb.2⟩)⟩,
    ⟨rfl, trivial⟩, ⟨rfl, rfl, trivial⟩, fun hConf => hConf.purpose.2.2⟩

theorem without_paul :
    Bridge (readings son True False True) (model True False) ∧
    (readings son True False True).offeredToTakeAwaySins son ∧
    ¬ (readings son True False True).diedForOurSins son ∧ ¬ Confesses (model True False) :=
  ⟨(partial_readings False True (fun h => h.1)).1, ⟨rfl, trivial⟩, fun h => h.2,
    (partial_readings False True (fun h => h.1)).2.2.2⟩

theorem without_hebrews :
    Bridge (readings son True True False) (model True False) ∧
    (readings son True True False).diedForOurSins son ∧
    ¬ (readings son True True False).offeredToTakeAwaySins son ∧ ¬ Confesses (model True False) :=
  ⟨(partial_readings True False (fun h => h.2)).1, ⟨rfl, trivial⟩, fun h => h.2,
    (partial_readings True False (fun h => h.2)).2.2.2⟩

abbrev absent := model False False

theorem without_john :
    Bridge (readings son False True True) absent ∧
    ¬ (readings son False True True).deathOnCross son ∧
    (readings son False True True).diedForOurSins son ∧
    (readings son False True True).offeredToTakeAwaySins son ∧ ¬ Confesses absent :=
  ⟨⟨rfl, fun _ j _ => False.elim j.2, fun _ cross _ _ => False.elim cross.2.2⟩,
    fun j => j.2, ⟨rfl, trivial⟩, ⟨rfl, trivial⟩, fun h => h.cross.2.2⟩

theorem without_death :
    AtonementBridge common christ states resurrection absent true ∧
    ¬ AtonementConfession christ states resurrection absent true :=
  ⟨⟨rfl, (by intro x j dead; cases dead.2), fun _ cross _ _ => False.elim cross.2.2⟩,
    by intro h; cases h.deadAt.2⟩

theorem without_location :
    common.christ = christ.christ ∧
    (∀ x, absent.deathOnCrossAt x false → common.diedForOurSins x →
      common.offeredToTakeAwaySins x → absent.deathToSaveUsFromSinAt x false) ∧
    ¬ Confesses absent :=
  ⟨rfl, fun _ cross _ _ => False.elim cross.2.2, fun h => h.cross.2.2⟩

def late : AtonementModel time :=
  { full with deathToSaveUsFromSinAt := fun x t => x = son ∧ t = true }

theorem without_interpretation :
    common.christ = christ.christ ∧
    (∀ x, common.deathOnCross x → states.stateAt x false false → late.deathOnCrossAt x false) ∧
    late.deathOnCrossAt son false ∧ late.deathToSaveUsFromSinAt son true ∧ ¬ Confesses late :=
  ⟨rfl, bridge.locateCross, positive.cross, ⟨rfl, rfl⟩, by intro h; cases h.purpose.2⟩

abbrev different := readings other True True True

theorem different_subject :
    AtonementPremises different ∧ different.christ ≠ christ.christ ∧
    (∀ x, different.deathOnCross x → states.stateAt x false false → absent.deathOnCrossAt x false) ∧
    (∀ x, absent.deathOnCrossAt x false → different.diedForOurSins x →
      different.offeredToTakeAwaySins x → absent.deathToSaveUsFromSinAt x false) ∧
    ¬ Confesses absent := by
  refine ⟨⟨⟨rfl, trivial⟩, ⟨rfl, trivial⟩, ⟨rfl, trivial⟩⟩, ?_, ?_,
    fun _ cross _ _ => False.elim cross.2.2, without_location.2.2⟩
  · intro h; cases h
  · intro x j dead
    have eq : other = son := j.1.symm.trans dead.1
    cases eq

structure Extras where
  penal : Prop
  universal : Prop
  applied : Prop

def compatible (e : Extras) (p u a : Prop) : Prop :=
  Confesses full ∧ (e.penal ↔ p) ∧ (e.universal ↔ u) ∧ (e.applied ↔ a)

theorem external_parameters (p u a : Prop) : ∃ e, compatible e p u a :=
  ⟨⟨p, u, a⟩, positive, Iff.rfl, Iff.rfl, Iff.rfl⟩

theorem variations :
    (∃ e, compatible e False False False) ∧ (∃ e, compatible e True False False) ∧
    (∃ e, compatible e False True False) ∧ (∃ e, compatible e False False True) :=
  ⟨external_parameters _ _ _, external_parameters _ _ _,
    external_parameters _ _ _, external_parameters _ _ _⟩

#print axioms atonement_claim_holds
#print axioms atonement_confession_of_scripture
#print axioms son_died_on_cross_for_our_sins_and_rose_bodily
#print axioms c4
#print axioms premises
#print axioms bridge
#print axioms positive
#print axioms continuity
#print axioms all_readings
#print axioms partial_readings
#print axioms without_paul
#print axioms without_hebrews
#print axioms without_john
#print axioms without_death
#print axioms without_location
#print axioms without_interpretation
#print axioms different_subject
#print axioms external_parameters
#print axioms variations

end TheoLib.Tests.Atonement
