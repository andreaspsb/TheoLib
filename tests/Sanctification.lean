import TheoLib.Soteriology.Sanctification

set_option autoImplicit false

namespace TheoLib.Tests.Sanctification

open TheoLib.Scripture.Sanctification

open TheoLib.Christology TheoLib.Soteriology

def world : Ontology.{0} where
  Person := Bool
  Nature := Bool
  hasNature p n := n = false ∨ p = true
  isDivineNature n := n = true
  isHumanNature n := n = false

def christ : ChristologyContext world := ⟨true, true, false⟩
def time : TemporalModel.{0, 0} world := ⟨Bool, fun _ _ => True⟩

def accepted : JustificationModel time :=
  ⟨fun p => p = false, fun p x => p = false ∧ x = true,
    fun p x t => p = false ∧ x = true ∧ t = false, fun p x => p = false ∧ x = true,
    fun _ => False, fun p => p = false⟩

def states : StateModel.{0, 0, 0} time := ⟨Bool, fun p t s => p = true ∧ t = s⟩
def resurrection : ResurrectionModel time states where
  deadBuriedState := false
  bodilyRisenState := true
  precedes a b := a = false ∧ b = true
  onThirdDay a b := a = false ∧ b = true
  isBodilyState s := s = true
  sameBodyAcross p a b := p = true ∧ a = false ∧ b = true

def cross : AtonementModel time := ⟨fun p t => p = true ∧ t = false, fun p t => p = true ∧ t = false⟩
theorem death : AtonementConfession christ states resurrection cross false :=
  ⟨⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩

def earlier : Scripture.Justification.JustificationBiblicalContext world.Person :=
  ⟨true, fun x => x = true, fun x => x = true, fun x => x = true⟩

def condition (r : Prop) : ApplicationConditions world := ⟨fun _ => r⟩
def judge (r : Prop) : JustificationModel time :=
  { accepted with godJustifiesByGrace := fun p => p = false ∧ r }

theorem prior (r : Prop) :
    JustificationBridge earlier christ states resurrection cross (judge r) (condition r) false :=
  ⟨rfl, fun _ _ _ d sin _ => ⟨sin, d.cross.1, d.cross.2⟩,
    fun _ _ _ _ _ faith => ⟨faith, fun h => h⟩, fun _ _ rec _ h => ⟨rec.1, h⟩⟩

structure Inputs where
  titus : Prop := True
  romansSix : Prop := True
  romansEight : Prop := True
  galatians : Prop := True
  james : Prop := True
  ephesians : Prop := True
  live : Prop := True
  subject : Bool := true

def texts (i : Inputs) : SanctificationBiblicalContext world.Person :=
  ⟨i.subject,
    fun x => x = i.subject ∧ i.titus,
    fun x => x = i.subject ∧ i.romansSix,
    fun x => x = i.subject ∧ i.romansEight,
    fun x => x = i.subject ∧ i.galatians,
    fun x => x = i.subject ∧ i.james,
    fun x => x = i.subject ∧ i.ephesians⟩

def model (i : Inputs) : SanctificationModel world where
  renewedBySpirit p := p = false ∧ i.titus
  canResistSin p := p = false ∧ i.romansEight
  canLiveForGod p := p = false ∧ i.romansSix
  livingFaith p x := p = false ∧ x = true ∧ i.live
  servesNeighborInLove p x := x = true ∧ (p = true ∨ (i.live ∧ i.galatians ∧ i.james))
  worksEarnJustification _ := ¬ i.ephesians

theorem rules (i : Inputs) (same : i.subject = true) (r : Prop) :
    SanctificationBridge (texts i) christ (judge r) (model i) false where
  sameChrist := same
  renew := fun _ t g _ _ => ⟨g.1, t.2⟩
  resist := fun _ a n => ⟨n.1, a.2⟩
  dedicate := fun _ a n => ⟨n.1, a.2⟩
  fruit := fun _ g j _ _ f => ⟨rfl, .inr ⟨f.2.2, g.2, j.2⟩⟩
  excludeMerit := fun _ e _ _ h => h e.2

abbrev good : Inputs := {}
theorem readings : SanctificationPremises (texts good) :=
  ⟨⟨rfl, trivial⟩, ⟨rfl, trivial⟩, ⟨rfl, trivial⟩, ⟨rfl, trivial⟩, ⟨rfl, trivial⟩, ⟨rfl, trivial⟩⟩

theorem justified : JustificationConfession christ (judge True) false false :=
  justification_of_atonement_and_faith death (B := earlier) ⟨rfl, rfl, rfl⟩
    (prior True) (p := false) rfl ⟨rfl, rfl⟩ trivial

abbrev Confesses (i : Inputs) := SanctificationConfession christ (judge True) (model i) false false

theorem continuity :
    JustificationConfession christ (judge True) false false ∧
    (model good).renewedBySpirit false ∧ (model good).canResistSin false ∧
    (model good).canLiveForGod false :=
  justification_and_renewal_of_atonement death (B := texts good) (D := earlier)
    ⟨rfl, rfl, rfl⟩ (prior True) (p := false) rfl ⟨rfl, rfl⟩ trivial readings (rules good rfl True)

theorem positive : Confesses good :=
  sanctification_of_justification justified readings (rules good rfl True)

theorem actual_service :
    (model good).servesNeighborInLove false true ∧ ¬ (model good).worksEarnJustification false :=
  service_of_living_faith positive ⟨rfl, rfl, trivial⟩

theorem missing_condition :
    JustificationBridge earlier christ states resurrection cross (judge False) (condition False) false ∧
    (judge False).trusts false true ∧ ¬ (condition False).additional false ∧
    ¬ JustificationConfession christ (judge False) false false :=
  ⟨prior False, ⟨rfl, rfl⟩, fun h => h, fun h => h.grace.2⟩

theorem other_person : Confesses good ∧ (model good).servesNeighborInLove true true ∧
    ¬ (judge True).godJustifiesByGrace true ∧ ¬ (model good).renewedBySpirit true :=
  ⟨positive, ⟨rfl, .inl rfl⟩, (fun h => by cases h.1), (fun h => by cases h.1)⟩

abbrev quiet : Inputs := { live := False }
theorem capacity_without_service : Confesses quiet ∧ ¬ (model quiet).livingFaith false true ∧
    ¬ (model quiet).servesNeighborInLove false true := by
  refine ⟨sanctification_of_justification justified (B := texts quiet) readings
    (rules quiet rfl True), fun h => h.2.2, ?_⟩
  rintro ⟨_, h | h⟩
  · cases h
  · exact h.1

theorem dead_profession (i : Inputs) (h : Confesses i) (f : (model i).livingFaith false true)
    (no : ¬ (model i).servesNeighborInLove false true) : False := no (h.fruit f)

structure Missing (i : Inputs) (c : Claim) : Prop where
  priorResult : JustificationConfession christ (judge True) false false
  bridge : SanctificationBridge (texts i) christ (judge True) (model i) false
  retained : ∀ d, d ≠ c → (scripture (texts i)).meaning d
  attributed : (scripture (texts i)).affirmed c
  absent : ¬ (scripture (texts i)).meaning c
  failure : ¬ Confesses i

theorem missing_titus : Missing { titus := False } .titus := by
  refine ⟨justified, rules _ rfl True, ?_, trivial, fun h => h.2, ?_⟩
  · intro d ne
    cases d <;> first | exact ⟨rfl, trivial⟩ | exact False.elim (ne rfl)
  · intro h
    exact h.renewed.2

theorem missing_romansSix : Missing { romansSix := False } .romansSix := by
  refine ⟨justified, rules _ rfl True, ?_, trivial, fun h => h.2, ?_⟩
  · intro d ne
    cases d <;> first | exact ⟨rfl, trivial⟩ | exact False.elim (ne rfl)
  · intro h
    exact h.dedicate.2

theorem missing_romansEight : Missing { romansEight := False } .romansEight := by
  refine ⟨justified, rules _ rfl True, ?_, trivial, fun h => h.2, ?_⟩
  · intro d ne
    cases d <;> first | exact ⟨rfl, trivial⟩ | exact False.elim (ne rfl)
  · intro h
    exact h.resist.2

theorem missing_galatians : Missing { galatians := False } .galatians := by
  refine ⟨justified, rules _ rfl True, ?_, trivial, fun h => h.2, ?_⟩
  · intro d ne
    cases d <;> first | exact ⟨rfl, trivial⟩ | exact False.elim (ne rfl)
  · intro h
    have a := h.fruit ⟨rfl, rfl, trivial⟩
    cases a.2 with
    | inl e => cases e
    | inr e => exact e.2.1

theorem missing_james : Missing { james := False } .james := by
  refine ⟨justified, rules _ rfl True, ?_, trivial, fun h => h.2, ?_⟩
  · intro d ne
    cases d <;> first | exact ⟨rfl, trivial⟩ | exact False.elim (ne rfl)
  · intro h
    have a := h.fruit ⟨rfl, rfl, trivial⟩
    cases a.2 with
    | inl e => cases e
    | inr e => exact e.2.2

theorem missing_ephesians : Missing { ephesians := False } .ephesians := by
  refine ⟨justified, rules _ rfl True, ?_, trivial, fun h => h.2, ?_⟩
  · intro d ne
    cases d <;> first | exact ⟨rfl, trivial⟩ | exact False.elim (ne rfl)
  · intro h
    exact h.noMerit (fun a => a)

abbrev alien : Inputs := { subject := false, titus := True }
theorem wrong_christ : SanctificationPremises (texts alien) ∧
    ¬ (texts alien).titus christ.christ ∧ ¬ SanctificationBridge (texts alien) christ
      (judge True) (model alien) false :=
  ⟨⟨⟨rfl, trivial⟩, ⟨rfl, trivial⟩, ⟨rfl, trivial⟩, ⟨rfl, trivial⟩, ⟨rfl, trivial⟩, ⟨rfl, trivial⟩⟩,
    (fun h => by cases h.1), (fun b => by cases b.sameChrist)⟩

-- With all readings true, disable just one application at a time.
structure Remaining (i : Inputs) : Prop where
  original : SanctificationPremises (texts good)
  justified : JustificationConfession christ (judge True) false false
  sameChrist : (texts good).christ = christ.christ
  renew : i.titus → ∀ x, (texts good).titus christ.christ → (judge True).godJustifiesByGrace x → (judge True).receivesByFaith x christ.christ →
    (judge True).trusts x christ.christ → (model i).renewedBySpirit x
  resist : i.romansEight → ∀ x, (texts good).romansEight christ.christ → (model i).renewedBySpirit x → (model i).canResistSin x
  dedicate : i.romansSix → ∀ x, (texts good).romansSix christ.christ → (model i).renewedBySpirit x → (model i).canLiveForGod x
  fruit : i.galatians → ∀ x, (texts good).galatians christ.christ → (texts good).james christ.christ → (model i).renewedBySpirit x →
    (model i).canLiveForGod x → (model i).livingFaith x christ.christ → (model i).servesNeighborInLove x christ.christ
  excludeMerit : i.ephesians → ∀ x, (texts good).ephesians christ.christ → (judge True).groundedInWork x christ.christ false →
    (judge True).godJustifiesByGrace x → ¬ (model i).worksEarnJustification x

theorem retained_rules (i : Inputs) (j : i.james) : Remaining i where
  original := readings
  justified := justified
  sameChrist := rfl
  renew := fun h _ _ g _ _ => ⟨g.1, h⟩
  resist := fun h _ _ n => ⟨n.1, h⟩
  dedicate := fun h _ _ n => ⟨n.1, h⟩
  fruit := fun g _ _ _ _ _ f => ⟨rfl, .inr ⟨f.2.2, g, j⟩⟩
  excludeMerit := fun e _ _ _ _ h => h e

theorem without_renew :
    let i : Inputs := { titus := False }
    Remaining i ∧ ¬ (model i).renewedBySpirit false ∧
    ¬ Confesses i :=
  ⟨retained_rules _ trivial, fun h => h.2, missing_titus.failure⟩

theorem without_resist :
    let i : Inputs := { romansEight := False }
    Remaining i ∧ (model i).canLiveForGod false ∧ ¬ (model i).canResistSin false ∧
    ¬ Confesses i :=
  ⟨retained_rules _ trivial, ⟨rfl, trivial⟩, fun h => h.2, missing_romansEight.failure⟩

theorem without_dedicate :
    let i : Inputs := { romansSix := False }
    Remaining i ∧ (model i).canResistSin false ∧ ¬ (model i).canLiveForGod false ∧
    ¬ Confesses i :=
  ⟨retained_rules _ trivial, ⟨rfl, trivial⟩, fun h => h.2, missing_romansSix.failure⟩

theorem without_fruit :
    let i : Inputs := { galatians := False }
    Remaining i ∧ (model i).livingFaith false true ∧ ¬ (model i).servesNeighborInLove false true ∧
    ¬ Confesses i :=
  ⟨retained_rules _ trivial, ⟨rfl, rfl, trivial⟩, fun h => h.2.elim (by intro e; cases e) (fun a => a.2.1), missing_galatians.failure⟩

theorem without_merit :
    let i : Inputs := { ephesians := False }
    Remaining i ∧ ¬ (judge True).believingEarnsJustification false ∧ (model i).worksEarnJustification false ∧
    ¬ Confesses i :=
  ⟨retained_rules _ trivial, justified.noMerit, fun h => h, missing_ephesians.failure⟩

#print axioms death
#print axioms prior
#print axioms rules
#print axioms readings
#print axioms justified
#print axioms continuity
#print axioms positive
#print axioms actual_service
#print axioms missing_condition
#print axioms other_person
#print axioms capacity_without_service
#print axioms dead_profession
#print axioms missing_titus
#print axioms missing_romansSix
#print axioms missing_romansEight
#print axioms missing_galatians
#print axioms missing_james
#print axioms missing_ephesians
#print axioms wrong_christ
#print axioms retained_rules
#print axioms without_renew
#print axioms without_resist
#print axioms without_dedicate
#print axioms without_fruit
#print axioms without_merit
