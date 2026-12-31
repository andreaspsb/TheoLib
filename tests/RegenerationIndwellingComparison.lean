import TheoLib.Profiles.Comparison.RegenerationIndwelling

set_option autoImplicit false

namespace TheoLib.Tests.Gifts

open TheoLib TheoLib.Christology TheoLib.Soteriology TheoLib.Pneumatology
open TheoLib.Scripture.Perseverance
open TheoLib.Scripture.RegenerationIndwelling

-- Same finite subjects and chronology as the positive Perseverance control.
inductive Person where
  | father | son | spirit | sleeper | living | outsider

inductive Nature where
  | divine | human

abbrev world : Ontology.{0} where
  Person := Person
  Nature := Nature
  hasNature p n := Nature.rec (motive := fun _ => Prop)
    (Person.rec (motive := fun _ => Prop) True True True False False False p)
    (Person.rec (motive := fun _ => Prop) False True False True True True p) n
  isDivineNature n := n = .divine
  isHumanNature n := n = .human

def C : ChristologyContext world := ⟨.son, .divine, .human⟩
abbrev time : TemporalModel.{0,0} world := ⟨Nat, fun _ _ => True⟩

-- 0 and 1 denote the death and Resurrection of Christ. The beneficiary is observed at 2.
def faithful (p : Person) : Prop := p = .sleeper ∨ p = .living

def T : TrinityContext world := ⟨.father, .son, .spirit, .divine⟩
def states : StateModel.{0,0,0} time :=
  ⟨Bool, fun p t s => p = .son ∧ t = (if s then 1 else 0)⟩

def R : ResurrectionModel time states :=
  ⟨false, true, fun a b => Nat.lt a b, fun a b => a = 0 ∧ b = 1,
    fun s => s = true, fun p a b => p = .son ∧ a = 0 ∧ b = 1⟩


def endState : GlorificationModel time :=
  ⟨fun _ _ => False, fun _ _ => False, fun _ _ => False, fun _ _ _ => False,
    fun _ _ _ => False, fun _ _ => .dead, fun _ _ => False, fun _ _ => False,
    fun _ _ => False, fun _ _ => False, fun _ _ => False, fun _ _ _ => False,
    fun _ _ _ => False, fun _ _ _ => False, fun _ _ => False, fun _ => False⟩

def P : PerseveranceModel.{0,0,0} time :=
  ⟨Bool,true,fun _ => True,trivial,fun _ => endState,fun _ _ => True,fun _ _ => False,
    fun _ x c _ => faithful x ∧ c = .son,fun _ x _ => faithful x,fun _ _ _ _ => False,
    fun _ _ _ => False,fun _ _ _ => False,fun _ _ _ _ => False,fun _ _ _ _ => False,
    fun _ _ _ _ => False,fun _ _ _ _ _ => False,fun _ _ _ _ => False⟩

def N : RegenerationIndwellingModel P where
  newLifeIn _ x c t := faithful x ∧ c = .son ∧ t = 1
  bornBy _ x u t := faithful x ∧ u = .spirit ∧ t = 1
  belongsNow _ x c _ := faithful x ∧ c = .son
  adopted _ x f _ := faithful x ∧ f = .father
  hasSpirit _ x u _ := faithful x ∧ u = .spirit
  indwells _ u x _ := faithful x ∧ u = .spirit
  empowersResistance _ u x _ := faithful x ∧ u = .spirit
  empowersService _ u x _ := faithful x ∧ u = .spirit
  assistedBy _ u x _ := faithful x ∧ u = .spirit

abbrev Doc := RegenerationIndwellingBiblicalContext world.Person

def textOf (ok : Scripture.RegenerationIndwelling.Claim → Prop) : Doc where
  father := .father
  christ := .son
  spirit := .spirit
  fromSpirit a k := k = .spirit ∧ ok a
  inChrist a m k := m = .son ∧ k = .spirit ∧ ok a
  sent a u m k := u = .father ∧ m = .son ∧ k = .spirit ∧ ok a

abbrev readingsOK := textOf (fun _ => True)

theorem full_text : RegenerationIndwellingPremises readingsOK := by
  intro c
  cases c <;> first | exact ⟨rfl,trivial⟩ | exact ⟨rfl,rfl,trivial⟩ | exact ⟨rfl,rfl,rfl,trivial⟩

theorem identities (ok : Scripture.RegenerationIndwelling.Claim → Prop) : Agents (textOf ok) T C :=
  ⟨⟨(fun e => by cases e), (fun e => by cases e), (fun e => by cases e)⟩,
    ⟨rfl,trivial,trivial,trivial⟩, rfl, rfl, rfl, rfl, rfl⟩

theorem human (x : Person) (f : faithful x) : world.HasHumanNature x := by
  cases f with
  | inl a => subst x; exact ⟨.human,trivial,rfl⟩
  | inr a => subst x; exact ⟨.human,trivial,rfl⟩

theorem ordinary (x : Person) (f : faithful x) : ¬ world.IsDivinePerson x := by
  rintro ⟨n, owned, d⟩
  change n = .divine at d
  subst n
  cases f with
  | inl a => subst x; exact owned
  | inr a => subst x; exact owned


open TheoLib.Profiles TheoLib.Profiles.Bfm2000 TheoLib.Profiles.AssembliesOfGod
open TheoLib.Profiles.Comparison

-- Beneficiary, date and operation number. Only the first subject receives power.
noncomputable def events (multi simultaneous : Prop) : SpiritEvents N where
  Event := Person × Nat × Nat
  occurs i t := t = i.2.1 ∨ multi
  agent _ := .spirit
  beneficiary i := i.1
  lord _ := .son
  incorporates i := i.2.2 = 1 ∨ i.2.2 = 4
  forWitness i := i.1 = .sleeper ∧ ((i.2.2 = 2 ∧ i.2.1 = 3) ∨
    (simultaneous ∧ i.2.2 = 1 ∧ i.2.1 = 1))
  water i := i.2.2 = 5
  promised _ x := faithful x
  seek _ x := faithful x
  observed _ _ := False
  occursIn _ _ := True

noncomputable abbrev V := events False False
abbrev firstAct := (Person.sleeper,1,1)
abbrev laterAct := (Person.sleeper,3,2)

theorem strict : StrictChronology R := ⟨Nat.lt_irrefl, fun _ _ _ => Nat.lt_trans⟩
theorem unique : UniqueDate V := fun _ _ _ a b =>
  (a.elim id False.elim).trans (b.elim id False.elim).symm

theorem incorporated : Incorporation V true .sleeper .son .spirit 1 firstAct :=
  ⟨⟨trivial,rfl,rfl,rfl⟩,.inl rfl,.inl rfl⟩

theorem empowered : Empowerment V true .sleeper .son .spirit 3 laterAct :=
  ⟨⟨trivial,rfl,rfl,rfl⟩,⟨rfl,.inl ⟨rfl,rfl⟩⟩,.inl rfl⟩

theorem personAtBirth (x : Person) (a : faithful x) : Beneficiary (N := N) true x .son .spirit 1 :=
  ⟨⟨trivial,trivial,human _ a,ordinary _ a⟩,⟨⟨a,rfl,rfl⟩,⟨a,rfl,rfl⟩⟩,⟨a,rfl⟩⟩

theorem baptist (x : Person) (a : faithful x) : IncorporationAtBirth V true x .son .spirit 1 :=
  ⟨personAtBirth x a,⟨(x,1,1),⟨trivial,rfl,rfl,rfl⟩,.inl rfl,.inl rfl⟩,a,rfl⟩

theorem pentecostal (x : Person) (a : faithful x) : AlreadyIndwelt V R true x .son .spirit 1 := by
  refine ⟨personAtBirth x a,⟨a,rfl⟩,a,a,?_,⟨(x,1,0),⟨trivial,rfl,rfl,rfl⟩,.inl rfl,?_⟩⟩
  · intro i m e
    have date := (e.2.2.elim id False.elim).trans
      (e.2.1.2.elim And.right (fun h => False.elim h.1))
    exact date.symm ▸ (show R.precedes 1 3 from Nat.le_succ 2)
  · intro i m e same
    subst i
    exact e.2.1.2.elim (fun h => by cases h.1) (fun h => h.1)

theorem joint :
    N.indwells true .spirit .sleeper 1 ∧ (∃ i, Incorporation V true .sleeper .son .spirit 1 i) ∧
    V.promised true .sleeper ∧ V.seek true .sleeper ∧ ¬ EarlierGift V true .sleeper .son .spirit 1 R :=
  two_uses_one_resident (baptist _ (.inl rfl)) (pentecostal _ (.inl rfl)) strict

theorem comparison :
    firstAct ≠ laterAct ∧ ¬ V.observed true laterAct ∧
    (∃ j, Corresponds V true .sleeper .son .spirit j ∧ V.occurs j 1 ∧ laterAct ≠ j) :=
  ⟨distinct_operations (pentecostal _ (.inl rfl)) strict unique incorporated empowered,
    no_report (fun a => a.elim fun _ b => b.elim fun _ z => z.2) empowered,
    direct_distinction (pentecostal _ (.inl rfl)) empowered⟩

theorem second_waits :
    N.indwells true .spirit .living 1 ∧ V.promised true .living ∧ V.seek true .living ∧
    (¬ ∃ i t, Empowerment V true .living .son .spirit t i) ∧
    ¬ (N.indwells true .spirit .living 1 → EarlierGift V true .living .son .spirit 1 R) := by
  have ag := pentecostal .living (.inr rfl)
  refine ⟨ag.resident,ag.promise,ag.seek,?_,waiting_conflict ag strict⟩
  rintro ⟨i,_,g⟩
  exact (show Person.living ≠ .sleeper from fun e => by cases e) (g.1.2.1.symm.trans g.2.1.1)

theorem two_at_once :
    Incorporation V true .sleeper .son .spirit 1 (Person.sleeper,1,4) ∧
    firstAct ≠ (Person.sleeper,1,4) ∧ ¬ V.water firstAct ∧ ¬ V.water laterAct :=
  ⟨⟨⟨trivial,rfl,rfl,rfl⟩,.inr rfl,.inl rfl⟩,(fun e => Nat.ne_of_lt (Nat.le_succ_of_le (Nat.le_succ_of_le (Nat.le_refl 2)) : 1 < 4) (congrArg (fun i : Person × Nat × Nat => i.2.2) e)),
    (fun e => Nat.ne_of_lt (Nat.le_succ_of_le (Nat.le_succ_of_le (Nat.le_succ_of_le (Nat.le_refl 2))) : 1 < 5) e),fun e => Nat.ne_of_lt (Nat.le_succ_of_le (Nat.le_succ_of_le (Nat.le_refl 3)) : 2 < 5) e⟩

theorem relaxed_date :
    (events True False).occurs laterAct 1 ∧ (events True False).occurs laterAct 3 ∧
    R.precedes 1 3 ∧ ¬ UniqueDate (events True False) :=
  ⟨.inr trivial,.inl rfl,Nat.le_succ 2,
    fun u => Nat.ne_of_lt (Nat.le_succ_of_le (Nat.le_refl 2) : 1 < 3) (u laterAct 1 3 (.inr trivial) (.inl rfl))⟩

theorem relaxed_later :
    UniqueDate (events False True) ∧ (events False True).occurs firstAct 1 ∧
    Empowerment (events False True) true .sleeper .son .spirit 1 firstAct ∧ ¬ R.precedes 1 1 :=
  ⟨unique,.inl rfl,⟨⟨trivial,rfl,rfl,rfl⟩,⟨rfl,.inr ⟨trivial,rfl,rfl⟩⟩,.inl rfl⟩,strict.irrefl _⟩

def narrative (showing : Prop) : ActsRecord time where
  heard x t := (x = .sleeper ∧ t = 1) ∨ (x = .living ∧ t = 2)
  water x t := (x = .sleeper ∧ t = 2) ∨ (x = .living ∧ t = 3) ∨ (x = .outsider ∧ t = 3)
  hands x t := (x = .sleeper ∧ t = 3) ∨ (x = .outsider ∧ t = 4)
  reception x u t := u = .spirit ∧ ((x = .sleeper ∧ t = 3) ∨
    (x = .living ∧ t = 2) ∨ (x = .outsider ∧ t = 4))
  johnOnly x t := x = .outsider ∧ t = 1
  instructed x c t := x = .outsider ∧ c = .son ∧ t = 2
  publiclyShown x t := showing ∧ x = .sleeper ∧ t = 3
  empowered x t := ¬ showing ∧ x = .sleeper ∧ t = 3

theorem account (q : Prop) : Samaria (narrative q) R .sleeper .spirit 1 2 3 :=
  ⟨.inl ⟨rfl,rfl⟩,.inl ⟨rfl,rfl⟩,.inl ⟨rfl,rfl⟩,⟨rfl,.inl ⟨rfl,rfl⟩⟩,
    Nat.lt_succ_self 1,Nat.lt_succ_self 2⟩

theorem samaria_reading :
    (narrative True).water .sleeper 2 ∧ R.precedes 2 3 ∧ (narrative True).reception .sleeper .spirit 3 :=
  samaritan_sequence (full_text .samaria) rfl (a := 1) (R := R) (fun _ => account True)

theorem public_or_power :
    (N.indwells true .spirit .sleeper 2 ∧ R.precedes 2 3 ∧
      ((narrative True).publiclyShown .sleeper 3 ∨ (narrative True).empowered .sleeper 3)) ∧
    (N.indwells true .spirit .sleeper 2 ∧ R.precedes 2 3 ∧
      ((narrative False).publiclyShown .sleeper 3 ∨ (narrative False).empowered .sleeper 3)) :=
  ⟨compatible_manifestation (account True) (N := N) (h := true) ⟨.inl rfl,rfl⟩
    (fun _ => .inl ⟨trivial,rfl,rfl⟩),
   compatible_manifestation (account False) (N := N) (h := true) ⟨.inl rfl,rfl⟩
    (fun _ => .inr ⟨fun f => f,rfl,rfl⟩)⟩

theorem early_member :
    ¬ ((narrative True).reception .sleeper .spirit 3 → R.precedes 2 3 →
        ¬ N.indwells true .spirit .sleeper 2) :=
  before_hands_conflict (account True) (identities (fun _ => True)) (full_text .romansNine)
    (full_text .body) (full_text .adoption)
    (show AdoptionBridge N readingsOK T C from
      ⟨fun _ _ _ _ f => ⟨f.1,rfl⟩,fun _ _ _ _ _ f => ⟨f.1,rfl⟩⟩)
    ⟨fun _ _ _ _ _ _ f => f,fun _ _ _ _ _ f => f,fun _ _ _ _ _ f => f⟩
    ⟨trivial,trivial,human _ (.inl rfl),ordinary _ (.inl rfl)⟩ ⟨.inl rfl,rfl⟩

def delayed : RegenerationIndwellingModel P := { N with
  belongsNow := fun _ x c t => faithful x ∧ c = .son ∧ 3 ≤ t
  indwells := fun _ u x t => faithful x ∧ u = .spirit ∧ 3 ≤ t }

theorem changed_membership :
    Samaria (narrative True) R .sleeper .spirit 1 2 3 ∧
    ¬ delayed.belongsNow true .sleeper .son 2 ∧ ¬ delayed.indwells true .spirit .sleeper 2 ∧
    delayed.belongsNow true .sleeper .son 3 ∧ delayed.indwells true .spirit .sleeper 3 ∧
    (∀ x t, delayed.belongsNow true x .son t → delayed.indwells true .spirit x t) :=
  ⟨account _,(fun f => Nat.not_succ_le_self 2 f.2.2),(fun f => Nat.not_succ_le_self 2 f.2.2),
    ⟨.inl rfl,rfl,Nat.le_refl _⟩,⟨.inl rfl,rfl,Nat.le_refl _⟩,fun _ _ f => ⟨f.1,rfl,f.2.2⟩⟩

theorem gentiles :
    (narrative True).reception .living .spirit 2 ∧ R.precedes 2 3 ∧ (narrative True).water .living 3 :=
  gentile_sequence (full_text .cornelius) rfl (R := R) (a := 2) (t := 3)
    (fun _ => ⟨.inr ⟨rfl,rfl⟩,⟨rfl,.inr (.inl ⟨rfl,rfl⟩)⟩,.inr (.inl ⟨rfl,rfl⟩),Nat.lt_succ_self 2⟩)

theorem john_then_teaching :
    (narrative True).johnOnly .outsider 1 ∧ (narrative True).instructed .outsider .son 2 ∧
    R.precedes 3 4 ∧ (narrative True).reception .outsider .spirit 4 :=
  ephesus_sequence (full_text .ephesus) rfl (R := R) (j := 1) (a := 2) (t := 3) (r := 4)
    (fun _ => ⟨⟨rfl,rfl⟩,⟨rfl,rfl,rfl⟩,.inr (.inr ⟨rfl,rfl⟩),.inr ⟨rfl,rfl⟩,
      ⟨rfl,.inr (.inr ⟨rfl,rfl⟩)⟩,Nat.lt_succ_self 1,Nat.lt_succ_self 2,Nat.lt_succ_self 3⟩)

theorem diverse :
    Person.sleeper ≠ .living ∧ faithful .sleeper ∧ faithful .living ∧
    ¬ (∀ x, faithful x → x = .sleeper) :=
  one_body_many_gifts (member := faithful) (gift := fun x => x = Person.sleeper)
    (full_text .oneBody) (fun _ => ⟨.inl rfl,.inr rfl,rfl,fun e => by cases e⟩)


theorem distinct_subjects :
    Incorporation V true .living .son .spirit 1 (Person.living,1,1) ∧
    Empowerment V true .sleeper .son .spirit 3 laterAct ∧
    ¬ Empowerment V true .living .son .spirit 3 laterAct :=
  ⟨⟨⟨trivial,rfl,rfl,rfl⟩,.inl rfl,.inl rfl⟩,empowered,fun e => by cases e.1.2.1⟩

def report (read rule : Scripture.RegenerationIndwelling.Claim → Prop) : ActsRecord time :=
  { narrative True with
    heard := fun x i => ((x = .sleeper ∧ i = 1) ∧ read .samaria ∧ rule .samaria) ∨
      ((x = .living ∧ i = 2) ∧ read .cornelius ∧ rule .cornelius)
    johnOnly := fun x i => x = .outsider ∧ i = 1 ∧ read .ephesus ∧ rule .ephesus }

abbrev yes : Scripture.RegenerationIndwelling.Claim → Prop := fun _ => True
def exceptFor (q c : Scripture.RegenerationIndwelling.Claim) := c ≠ q

theorem narrative_controls :
    ¬ (report (exceptFor .samaria) yes).heard .sleeper 1 ∧
    ¬ (report yes (exceptFor .samaria)).heard .sleeper 1 ∧
    ¬ (report (exceptFor .cornelius) yes).heard .living 2 ∧
    ¬ (report yes (exceptFor .cornelius)).heard .living 2 ∧
    ¬ (report (exceptFor .ephesus) yes).johnOnly .outsider 1 ∧
    ¬ (report yes (exceptFor .ephesus)).johnOnly .outsider 1 :=
  ⟨(fun a => a.elim (fun e => e.2.1 rfl) (fun e => by cases e.1.1)),
   (fun a => a.elim (fun e => e.2.2 rfl) (fun e => by cases e.1.1)),
   (fun a => a.elim (fun e => by cases e.1.1) (fun e => e.2.1 rfl)),
   (fun a => a.elim (fun e => by cases e.1.1) (fun e => e.2.2 rfl)),
   (fun a => a.2.2.1 rfl),fun a => a.2.2.2 rfl⟩

def particular (read rule : Scripture.RegenerationIndwelling.Claim → Prop) (x : Person) :=
  x = .sleeper ∧ read .oneBody ∧ rule .oneBody

theorem body_controls :
    faithful .sleeper ∧ faithful .living ∧
    ¬ particular (exceptFor .oneBody) yes .sleeper ∧
    ¬ particular yes (exceptFor .oneBody) .sleeper :=
  ⟨.inl rfl,.inr rfl,(fun f => f.2.1 rfl),fun f => f.2.2 rfl⟩


-- Same event, beneficiary and purposes. These variants concern dates alone.
noncomputable def elastic (multi together : Prop) : SpiritEvents N :=
  { events multi together with incorporates := fun _ => True }

theorem single_event_two_dates :
    Incorporation (elastic True False) true .sleeper .son .spirit 1 laterAct ∧
    Empowerment (elastic True False) true .sleeper .son .spirit 3 laterAct ∧
    R.precedes 1 3 ∧ ¬ UniqueDate (elastic True False) :=
  ⟨⟨⟨trivial,rfl,rfl,rfl⟩,trivial,.inr trivial⟩,⟨empowered.1,empowered.2.1,.inl rfl⟩,Nat.le_succ 2,relaxed_date.2.2.2⟩

theorem missing_identity :
    Incorporation V true .sleeper .son .spirit 1 firstAct ∧
    Empowerment V true .sleeper .son .spirit 3 laterAct ∧
    UniqueDate V ∧ R.precedes 1 3 ∧ firstAct ≠ laterAct :=
  ⟨incorporated,empowered,unique,Nat.le_succ 2,comparison.1⟩

theorem same_operation_at_birth :
    Incorporation (events False True) true .sleeper .son .spirit 1 firstAct ∧
    Empowerment (events False True) true .sleeper .son .spirit 1 firstAct ∧
    UniqueDate (events False True) ∧ ¬ R.precedes 1 1 :=
  ⟨incorporated,relaxed_later.2.2.1,relaxed_later.1,strict.irrefl _⟩

-- Audit
end TheoLib.Tests.Gifts

#print axioms TheoLib.Profiles.AssembliesOfGod.waiting_at_birth
#print axioms TheoLib.Profiles.Bfm2000.member_and_temple
#print axioms TheoLib.Profiles.Comparison.two_uses_one_resident
#print axioms TheoLib.Profiles.Comparison.temporal_obstruction
#print axioms TheoLib.Profiles.Comparison.distinct_operations
#print axioms TheoLib.Profiles.Comparison.direct_distinction
#print axioms TheoLib.Profiles.Comparison.waiting_conflict
#print axioms TheoLib.Profiles.Comparison.no_report
#print axioms TheoLib.Profiles.Comparison.before_hands_conflict
#print axioms TheoLib.Profiles.Comparison.compatible_manifestation
#print axioms TheoLib.Profiles.samaritan_sequence
#print axioms TheoLib.Profiles.gentile_sequence
#print axioms TheoLib.Profiles.ephesus_sequence
#print axioms TheoLib.Profiles.one_body_many_gifts
#print axioms TheoLib.Tests.Gifts.full_text
#print axioms TheoLib.Tests.Gifts.identities
#print axioms TheoLib.Tests.Gifts.human
#print axioms TheoLib.Tests.Gifts.ordinary
#print axioms TheoLib.Tests.Gifts.strict
#print axioms TheoLib.Tests.Gifts.unique
#print axioms TheoLib.Tests.Gifts.incorporated
#print axioms TheoLib.Tests.Gifts.empowered
#print axioms TheoLib.Tests.Gifts.personAtBirth
#print axioms TheoLib.Tests.Gifts.baptist
#print axioms TheoLib.Tests.Gifts.pentecostal
#print axioms TheoLib.Tests.Gifts.joint
#print axioms TheoLib.Tests.Gifts.comparison
#print axioms TheoLib.Tests.Gifts.second_waits
#print axioms TheoLib.Tests.Gifts.two_at_once
#print axioms TheoLib.Tests.Gifts.relaxed_date
#print axioms TheoLib.Tests.Gifts.relaxed_later
#print axioms TheoLib.Tests.Gifts.account
#print axioms TheoLib.Tests.Gifts.samaria_reading
#print axioms TheoLib.Tests.Gifts.public_or_power
#print axioms TheoLib.Tests.Gifts.early_member
#print axioms TheoLib.Tests.Gifts.changed_membership
#print axioms TheoLib.Tests.Gifts.gentiles
#print axioms TheoLib.Tests.Gifts.john_then_teaching
#print axioms TheoLib.Tests.Gifts.diverse
#print axioms TheoLib.Tests.Gifts.distinct_subjects
#print axioms TheoLib.Tests.Gifts.narrative_controls
#print axioms TheoLib.Tests.Gifts.body_controls
#print axioms TheoLib.Tests.Gifts.single_event_two_dates
#print axioms TheoLib.Tests.Gifts.missing_identity
#print axioms TheoLib.Tests.Gifts.same_operation_at_birth
