import TheoLib.Profiles.Comparison.SpiritBaptismTongues

set_option autoImplicit false

namespace TheoLib.Tests.Signs

open TheoLib TheoLib.Christology TheoLib.Soteriology TheoLib.Pneumatology
open TheoLib.Scripture.Perseverance
open TheoLib.Scripture.RegenerationIndwelling

-- Same finite subjects and chronology as the positive Perseverance control.
inductive Person where
  | father | son | spirit | sleeper | living | outsider | guest

inductive Nature where
  | divine | human

abbrev world : Ontology.{0} where
  Person := Person
  Nature := Nature
  hasNature p n := Nature.rec (motive := fun _ => Prop)
    (Person.rec (motive := fun _ => Prop) True True True False False False False p)
    (Person.rec (motive := fun _ => Prop) False True False True True True True p) n
  isDivineNature n := n = .divine
  isHumanNature n := n = .human

def C : ChristologyContext world := ⟨.son, .divine, .human⟩
abbrev time : TemporalModel.{0,0} world := ⟨Nat, fun _ _ => True⟩

-- 0 and 1 denote the death and Resurrection of Christ. The beneficiary is observed at 2.
def faithful (p : Person) : Prop := p = .sleeper ∨ p = .living ∨ p = .outsider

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
  | inr a => rcases a with rfl | rfl <;> exact ⟨.human,trivial,rfl⟩

theorem ordinary (x : Person) (f : faithful x) : ¬ world.IsDivinePerson x := by
  rintro ⟨n, owned, d⟩
  change n = .divine at d
  subst n
  cases f with
  | inl a => subst x; exact owned
  | inr a => rcases a with rfl | rfl <;> exact owned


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



open TheoLib.Scripture.SpiritBaptismTongues
open TheoLib.Profiles
def L : Testimony world.Person := ⟨.father,.son,.spirit,fun _ _ _ _ => True⟩

def community : BodyLife N where
  Body := Bool
  Gift := Bool
  church := true
  ofChrist k c := k = true ∧ c = .son
  joins _ x u k _ := faithful x ∧ u = .spirit ∧ k = true
  member _ x k _ := faithful x ∧ k = true
  able _ x k _ := faithful x ∧ k = true
  serves _ x k _ := x = .living ∧ k = true
  gives _ u x g _ := faithful x ∧ u = .spirit ∧ (g = false ∨ x = .sleeper)
  usefulFor _ k := k = true
  exercises _ x g t := x = .sleeper ∧ g = true ∧ t = 4
  tongues := true

def speaking (enabled : Prop) : Speech community where
  Act := Person × Nat
  Meeting := Nat
  speaker i := i.1
  source _ := .spirit
  date i := i.2
  occurs k i := (enabled ∧ faithful i.1 ∧ i.2 = 3) ∨ (i.1 = .sleeper ∧ i.2 = 4 ∧ k = true)
  assembly _ := true
  addressed i g := i.1 = .sleeper ∧ g = i.2
  interpreter g w := g = 4 ∧ w = .living
  translates w i g := w = .living ∧ i.2 = g ∧ g = 4
  turn _ := 1
  privatePrayer i := i.1 = .living
  understood i w := i.2 = 4 ∧ w = .living
  loving i := i.2 = 4
  edifies i g := i.2 = 4 ∧ g = 4
  signToVisitor i := i.2 = 3
  ministry i := i.2 = 4

noncomputable def record (on : Prop) : Evidence V (speaking on) where
  associated k j i := k = true ∧ j = laterAct ∧ i.2 = 3
  first _ i := i.2 = 3
  notices _ _ _ _ := False
  inPeriod t := t = 3 ∨ t = 4
  eligible _ x t := faithful x ∧ t = 1
  corroborates _ _ _ := False

noncomputable abbrev F := record True
abbrev token := (Person.sleeper,3)
abbrev publicAct := (Person.sleeper,4)
abbrev quietAct := (Person.living,3)

theorem sign_now : Initial F true laterAct token :=
  ⟨⟨rfl,rfl,rfl⟩,rfl,.inl ⟨trivial,.inl rfl,rfl⟩,rfl,rfl,.inl rfl⟩

theorem valid_sign : InitialEvidence F true .sleeper .son .spirit := by
  constructor
  intro i d g
  have who := g.2.1.1
  have key := g.2.1.2.elim id (fun z => False.elim z.1)
  have eq : i = laterAct := Prod.ext who (Prod.ext key.2 key.1)
  exact ⟨token,eq.symm ▸ sign_now⟩

theorem profile : FullWitness F R true .sleeper .son .spirit 1 :=
  ⟨pentecostal _ (.inl rfl),valid_sign⟩

theorem into_common : BodyAtBirth V community true .sleeper .son .spirit 1 :=
  ⟨baptist _ (.inl rfl),fun _ _ => ⟨.inl rfl,rfl,rfl⟩⟩

theorem applications : Participation community L :=
  ⟨fun _ => ⟨rfl,rfl⟩,fun _ _ _ _ _ m => ⟨m.1,rfl,rfl⟩,
    fun _ _ _ _ f => ⟨f.1,rfl⟩,fun _ _ _ _ f _ _ => f⟩

theorem service_while_waiting :
    BodyService community true .sleeper .son .spirit 1 ∧
    (∃ i, Incorporation V true .sleeper .son .spirit 1 i) ∧
    V.promised true .sleeper ∧ V.seek true .sleeper ∧ ¬ EarlierGift V true .sleeper .son .spirit 1 R :=
  waiting_with_service into_common profile strict (identities (fun _ => True))
    (show Alignment L readingsOK from ⟨rfl,rfl,rfl⟩) trivial trivial applications
    ⟨full_text _,full_text _,full_text _,full_text _,full_text _⟩
    ⟨fun _ _ _ _ f => ⟨f.1,rfl⟩,fun _ _ _ _ _ f => ⟨f.1,rfl⟩⟩
    ⟨fun _ _ _ _ _ _ f => f,fun _ _ _ _ _ f => f,fun _ _ _ _ _ f => f⟩

theorem compatible :
    (community.joins true .sleeper .spirit true 1 ∧ N.indwells true .spirit .sleeper 1) ∧
    Utterance (speaking True) true .sleeper .spirit 3 ∧
    Evidenced F true .sleeper .son .spirit ∧ Ministered F true .sleeper .spirit ∧
    ¬ SeenInitial F true laterAct :=
  ⟨joins_at_birth into_common,speech_at_event valid_sign unique empowered,
    evidence_in_period valid_sign ⟨laterAct,3,empowered,.inl rfl⟩,
    ⟨publicAct,(4 : Nat),⟨.inr ⟨rfl,rfl,rfl⟩,rfl,rfl⟩,rfl,rfl,rfl,rfl,.inr rfl,rfl,rfl,rfl⟩,
    fun z => z.elim fun _ n => n.elim fun _ a => a.elim fun _ b => b.2⟩

theorem waiting_person :
    AlreadyIndwelt V R true .living .son .spirit 1 ∧
    ¬ Experienced F true .living .son .spirit ∧ ¬ Initial F true laterAct quietAct := by
  refine ⟨pentecostal _ (.inr (.inl rfl)),?_,fun s => by cases s.2.2.2.1⟩
  rintro ⟨i,d,g,_⟩
  exact (show Person.living ≠ .sleeper from fun e => by cases e) (g.1.2.1.symm.trans g.2.1.1)

theorem two_possible_histories :
    (∀ w i d, F.notices true w i d ↔ (record False).notices true w i d) ∧
    ¬ SeenInitial F true laterAct ∧
    Initial F true laterAct token ∧ ¬ InitialEvidence (record False) true .sleeper .son .spirit :=
  ⟨fun _ _ _ => Iff.rfl,compatible.2.2.2.2,sign_now,no_speech empowered unique (by
    rintro ⟨a,real,_,_,atThree⟩
    exact real.elim (fun f => f.1)
      (fun f => Nat.ne_of_lt (Nat.lt_succ_self 3) (atThree.symm.trans f.2.1)))⟩

theorem identity_controls :
    ¬ Initial F true laterAct publicAct ∧ ¬ Initial F false laterAct token ∧
    ¬ Initial F true firstAct token ∧ ¬ Initial F true laterAct quietAct :=
  ⟨(fun h => Nat.ne_of_lt (Nat.lt_succ_self 3) h.2.1.symm),(fun h => by cases h.1.1),
    (fun h => (distinct_operations (pentecostal _ (.inl rfl)) strict unique incorporated empowered) h.1.2.1),fun h => by cases h.2.2.2.1⟩

-- Within the same class of events, vary only who has already received power.
noncomputable def roster (ready : Person → Prop) : SpiritEvents N :=
  { V with forWitness := fun j => ready j.1 ∧ j.2.2 = 2 ∧ j.2.1 = 3 }

noncomputable def logbook (ready : Person → Prop) : Evidence (roster ready) (speaking True) where
  associated k j i := k = true ∧ j.2.2 = 2 ∧ i.2 = 3
  first _ i := i.2 = 3
  notices _ _ _ _ := False
  inPeriod t := t = 3 ∨ t = 4
  eligible _ x t := faithful x ∧ t = 1
  corroborates _ _ _ := False

theorem populated (ready : Person → Prop) (p : Person) (a : faithful p) :
    BodyAtBirth (roster ready) community true p .son .spirit 1 ∧
    FullWitness (logbook ready) R true p .son .spirit 1 := by
  refine ⟨⟨(show IncorporationAtBirth (roster ready) true p .son .spirit 1 from ⟨personAtBirth p a,⟨(p,1,1),⟨trivial,rfl,rfl,rfl⟩,.inl rfl,.inl rfl⟩,a,rfl⟩),fun _ _ => ⟨a,rfl,rfl⟩⟩,
    ⟨personAtBirth p a,⟨a,rfl⟩,a,a,?_,⟨(p,1,0),⟨trivial,rfl,rfl,rfl⟩,.inl rfl,?_⟩⟩,⟨?_⟩⟩
  · intro i d e
    have date := (e.2.2.elim id False.elim).trans e.2.1.2.2
    exact date.symm ▸ (show R.precedes 1 3 from Nat.le_succ 2)
  · intro i d e same
    subst i
    cases e.2.1.2.1
  · intro i d e
    exact ⟨(p,3),⟨rfl,e.2.1.2.1,rfl⟩,rfl,.inl ⟨trivial,a,rfl⟩,e.1.2.1.symm,rfl,.inl e.2.1.2.2.symm⟩

theorem eligibility (ready : Person → Prop) (p : Person) :
    Experienced (logbook ready) true p .son .spirit ↔ ready p := by
  constructor
  · rintro ⟨i,_,e,_⟩
    exact e.1.2.1 ▸ e.2.1.1
  · intro f
    exact ⟨(p,3,2),3,⟨⟨trivial,rfl,rfl,rfl⟩,⟨f,rfl,rfl⟩,.inl rfl⟩,.inl rfl⟩

theorem everyone_sign_some_minister :
    (∀ p, faithful p → Evidenced (logbook faithful) true p .son .spirit) ∧
    Ministered (logbook faithful) true .sleeper .spirit ∧
    ¬ Ministered (logbook faithful) true .living .spirit ∧
    ¬ community.gives true .spirit .living true 3 := by
  refine ⟨fun p f => evidence_in_period (populated faithful p f).2.evidence
    ((eligibility faithful p).2 f),compatible.2.2.2.1,?_,fun a => a.2.2.elim
      (fun e => by cases e) (fun e => by cases e)⟩
  rintro ⟨i,g,_,who,_,_,_,_,work⟩
  cases (show Person.living = .sleeper from work.1)

theorem all_received_conflict :
    ¬ (∀ y, Evidenced (logbook faithful) true y .son .spirit →
          Ministered (logbook faithful) true y .spirit) := by
  intro transfer
  exact conflict_in_body (M := faithful) (x := Person.sleeper) (p := Person.living)
    (B := readingsOK) (L := L) (full_text .oneBody) trivial
    (fun _ _ => ⟨.inl rfl,.inr (.inl rfl),everyone_sign_some_minister.2.1,everyone_sign_some_minister.2.2.1⟩)
    (fun y f => (eligibility faithful y).2 f)
    (fun y f => (populated faithful y f).2.evidence) transfer

theorem local_case :
    ¬ (Evidenced (logbook faithful) true .living .son .spirit →
       Ministered (logbook faithful) true .living .spirit) :=
  local_obstruction (populated faithful .living (.inr (.inl rfl))).2.evidence
    ((eligibility faithful _).2 (.inr (.inl rfl))) everyone_sign_some_minister.2.2.1

-- All four premises vary on the same two-person domain.
def IncludedIn (a b : Person → Prop) := ∀ p, a p → b p
def SomeMissing (a b : Person → Prop) := ∃ p, a p ∧ ¬ b p
def firstOnly (p : Person) := p = .sleeper

theorem isolate_assumptions :
    let m := faithful
    let d := firstOnly
    (¬ IncludedIn m d ∧ IncludedIn d d ∧ IncludedIn d d ∧ SomeMissing m d) ∧
    (IncludedIn m m ∧ ¬ IncludedIn m d ∧ IncludedIn d d ∧ SomeMissing m d) ∧
    (IncludedIn m m ∧ IncludedIn m m ∧ ¬ IncludedIn m d ∧ SomeMissing m d) ∧
    (IncludedIn m m ∧ IncludedIn m m ∧ IncludedIn m m ∧ ¬ SomeMissing m m) := by
  have other : SomeMissing faithful firstOnly := ⟨.living,.inr (.inl rfl),fun e => by cases e⟩
  have miss : ¬ IncludedIn faithful firstOnly := fun f => other.elim fun p a => a.2 (f p a.1)
  have self : ∀ a, IncludedIn a a := fun _ _ f => f
  exact ⟨⟨miss,self _,self _,other⟩,⟨self _,miss,self _,other⟩,⟨self _,self _,miss,other⟩,
    self _,self _,self _,fun z => z.elim fun _ a => a.2 a.1⟩

theorem possession_obstruction {W : Evidence (roster faithful) (speaking True)} {p : Person} (received : Evidenced W true p .son .spirit)
    (noGift : ¬ community.gives true .spirit p true 3)
    (identify : ∀ x, Evidenced W true x .son .spirit → community.gives true .spirit x true 3) :
    False := noGift (identify p received)

theorem distinct_uses :
    (Initial F true laterAct token ∧ Message (speaking True) true token (3 : Nat) ∧
     Message (speaking True) true publicAct (4 : Nat) ∧ ¬ Initial F true laterAct publicAct) :=
  ⟨sign_now,⟨sign_now.2.2.1,rfl,rfl⟩,⟨.inr ⟨rfl,rfl,rfl⟩,rfl,rfl⟩,identity_controls.1⟩

theorem not_public :
    Initial (logbook faithful) true (Person.living,3,2) quietAct ∧
    ¬ ∃ g, Message (speaking True) true quietAct g :=
  ⟨⟨⟨rfl,rfl,rfl⟩,rfl,.inl ⟨trivial,.inr (.inl rfl),rfl⟩,rfl,rfl,.inl rfl⟩,
    fun z => z.elim fun _ m => by cases m.2.1⟩

inductive Required : Prop → Prop where
  | translated (k : Bool) (i : Person × Nat) (g : Nat) : Message (speaking True) k i g →
      Required (∃ w, (speaking True).interpreter g w ∧ (speaking True).translates w i g)
  | stop (k : Bool) (x : Person) (g : Nat) : faithful x → ¬ (∃ p, (speaking True).interpreter g p) →
      Required (Silent (speaking True) k x g ∧ faithful x)
  | care (k : Bool) (i : Person × Nat) (g : Nat) : Message (speaking True) k i g →
      Required ((speaking True).loving i)
  | build (k : Bool) (i : Person × Nat) (g : Nat) : Message (speaking True) k i g →
      Required ((speaking True).edifies i g)
  | sequence (k : Bool) (g : Nat) : (∃ i, Message (speaking True) k i g) →
      Required (Limited (speaking True) k g ∧ InTurn (speaking True) k g)
  | permit : Required (¬ False)

def obligation : Discipline (speaking True) L where
  ought := Required
  called p _ := faithful p
  inward p _ := faithful p
  blanketBan _ := False
  meaning := fun _ => Required.translated
  quiet := fun _ => Required.stop
  charity := fun _ => Required.care
  build := fun _ => Required.build
  liberty := fun _ _ => Required.permit

theorem common_order :
    obligation.ought (∃ p, (speaking True).interpreter (3 : Nat) p ∧
      (speaking True).translates p token (3 : Nat)) ∧
    (∃ q, obligation.ought q ∧ ¬ q) ∧
    obligation.ought (Silent (speaking True) true .living (3 : Nat) ∧ obligation.inward .living (3 : Nat)) ∧
    Silent (speaking True) true .living (3 : Nat) ∧
    obligation.ought (¬ obligation.blanketBan (3 : Nat)) ∧
    Proper (speaking True) publicAct (4 : Nat) := by
  have msg : Message (speaking True) true token (3 : Nat) := ⟨sign_now.2.2.1,rfl,rfl⟩
  have none : ¬ ∃ p, (speaking True).interpreter (3 : Nat) p :=
    fun w => w.elim fun _ f => Nat.ne_of_lt (Nat.lt_succ_self 3) f.1
  refine ⟨sign_under_order sign_now msg.2 obligation trivial,
    violation obligation trivial msg (fun e => none (e.elim fun y f => ⟨y,f.1⟩)),
    silence_without_interpreter obligation trivial (x := Person.living) (h := true) (.inr (.inl rfl)) none,
    ?_,obligation.liberty trivial _,⟨⟨Person.living,⟨rfl,rfl⟩,rfl,rfl,rfl⟩,rfl,rfl,rfl⟩⟩
  rintro ⟨u,m,e⟩
  cases (show Person.living = .sleeper from e.symm.trans m.2.1)

noncomputable def gathering (allow : Person → Prop) (sequence : Nat → Nat) : Speech community :=
  { speaking True with
    occurs := fun _ i => allow i.1 ∧ i.2 = 4
    addressed := fun _ g => g = (4 : Nat)
    turn := fun i => sequence (Person.rec (motive := fun _ => Nat) 6 5 7 2 3 4 8 i.1) }

abbrev pair (p : Person) := p = .sleeper ∨ p = .living
abbrev trio (p : Person) := p = .sleeper ∨ p = .living ∨ p = .outsider
abbrev quartet (p : Person) := p = .sleeper ∨ p = .living ∨ p = .outsider ∨ p = .guest

theorem said {a : Person → Prop} {p : Person} (f : a p) :
    Speakers (gathering a id) true (4 : Nat) p := ⟨(p,4),⟨⟨f,rfl⟩,rfl⟩,rfl⟩

theorem count_cases :
    Limited (gathering pair id) true (4 : Nat) ∧ Limited (gathering trio id) true (4 : Nat) ∧
    ¬ Limited (gathering quartet id) true (4 : Nat) := by
  have pass : ∀ a : Person → Prop, a .sleeper → a .living → (∀ p, a p → trio p) →
      Limited (gathering a id) true (4 : Nat) := by
    intro a s l inside
    refine ⟨.sleeper,.living,.outsider,(fun e => by cases e),said s,said l,?_⟩
    rintro y ⟨i,m,eq⟩
    exact eq ▸ inside _ m.1.1
  refine ⟨pass pair (.inl rfl) (.inr rfl) (fun _ f => f.elim Or.inl (fun a => .inr (.inl a))),
    pass trio (.inl rfl) (.inr (.inl rfl)) (fun _ f => f),?_⟩
  intro lim
  exact no_four lim (said (a := quartet) (p := Person.sleeper) (.inl rfl))
    (said (p := Person.living) (.inr (.inl rfl))) (said (p := Person.outsider) (.inr (.inr (.inl rfl))))
    (said (p := Person.guest) (.inr (.inr (.inr rfl))))
    (fun e => by cases e) (fun e => by cases e) (fun e => by cases e)
    (fun e => by cases e) (fun e => by cases e) (fun e => by cases e)

theorem orderly :
    InTurn (gathering pair id) true (4 : Nat) ∧
    ¬ InTurn (gathering pair (fun _ => 1)) true (4 : Nat) ∧
    ¬ Speakers (gathering pair id) true (5 : Nat) .sleeper := by
  constructor
  · rintro ⟨p,i⟩ ⟨q,j⟩ ⟨⟨f,rfl⟩,_⟩ ⟨⟨g,rfl⟩,_⟩ ne eq
    rcases f with rfl | rfl <;> rcases g with rfl | rfl
    · exact ne rfl
    · exact Nat.ne_of_lt (Nat.lt_succ_self 2) eq
    · exact Nat.ne_of_lt (Nat.lt_succ_self 2) eq.symm
    · exact ne rfl
  · refine ⟨fun a => a (Person.sleeper,4) (Person.living,4) ⟨⟨.inl rfl,rfl⟩,rfl⟩
      ⟨⟨.inr rfl,rfl⟩,rfl⟩ (fun e => by cases e) rfl,?_⟩
    rintro ⟨_,a,_⟩
    exact Nat.ne_of_lt (Nat.lt_succ_self 4) a.2.symm

-- Three distinct speakers, a fourth hearer and an unreported Samaritan sign.
def historyText : ActsRecord time where
  heard x t := (x = .sleeper ∧ t = 1) ∨ (x = .living ∧ t = 2)
  water x t := (x = .sleeper ∧ t = 2) ∨ (x = .living ∧ t = 3) ∨ (x = .outsider ∧ t = 3)
  hands x t := (x = .sleeper ∧ t = 3) ∨ (x = .outsider ∧ t = 4)
  reception x u t := u = .spirit ∧ ((x = .sleeper ∧ t = 3) ∨
    (x = .living ∧ t = 2) ∨ (x = .outsider ∧ t = 4))
  johnOnly x t := x = .outsider ∧ t = 1
  instructed x c t := x = .outsider ∧ c = .son ∧ t = 2
  publiclyShown x t := x = .sleeper ∧ t = 3
  empowered x t := x = .sleeper ∧ t = 5

def historySpeech (samaria crowd bold : Prop) : Speech community :=
  { speaking True with
    occurs := fun _ i => (i.1 = .sleeper ∧ i.2 = 1) ∨ (i.1 = .living ∧ i.2 = 2) ∨
      (i.1 = .outsider ∧ i.2 = 4) ∨ (i.1 = .sleeper ∧ i.2 = 3 ∧ samaria) ∨
      (i.1 = .living ∧ i.2 = 1 ∧ crowd) ∨ (i.1 = .sleeper ∧ i.2 = 5 ∧ bold) }

def storyOf (i j k : Prop) : Narration (historySpeech i j k) historyText where
  flames t := t = 1
  recognizes w a := w = .living ∧ a.2 = 1
  praises x t := x = .living ∧ t = 2
  prophesies x t := x = .outsider ∧ t = 4
  recalls c s t := c = .son ∧ s = .spirit ∧ t = 2
  sees x p t := x = .living ∧ p = .sleeper ∧ t = 3
  bold x t := x = .sleeper ∧ t = 5
  hearer x t := x = .living ∧ t = 1
  herald c u := c = .son ∧ u = .spirit
  power x t := x = .sleeper ∧ t = 1
  pours c u t := c = .son ∧ u = .spirit ∧ t = 1

theorem counted (p : Person) (t : Nat) (f : faithful p ∨ p = .outsider) : RecipientAt P true p t := by
  rcases f with a | rfl
  · exact ⟨trivial,trivial,human _ a,ordinary _ a⟩
  · refine ⟨trivial,trivial,⟨.human,trivial,rfl⟩,?_⟩
    rintro ⟨n,a,e⟩
    change n = .divine at e
    subst n
    exact a

theorem episodes (i j k : Prop) :
    ActsWitness (storyOf i j k) R true L .sleeper .living .outsider 1 2 3 1 2 4 where
  pentecost := fun _ => ⟨rfl,(Person.sleeper,1),Person.living,.inl ⟨rfl,rfl⟩,rfl,rfl,rfl,
    ⟨rfl,rfl⟩,fun e => by cases e⟩
  house := fun _ => ⟨⟨(Person.living,2),.inr (.inl ⟨rfl,rfl⟩),rfl,rfl,rfl⟩,rfl,rfl⟩
  memory := fun _ _ => ⟨rfl,rfl,rfl⟩
  city := fun _ _ => ⟨⟨(Person.outsider,4),.inr (.inr (.inl ⟨rfl,rfl⟩)),rfl,rfl,rfl⟩,rfl,rfl⟩
  distinct := ⟨(fun e => by cases e),(fun e => by cases e),fun e => by cases e⟩
  valid := ⟨counted _ _ (.inl (.inl rfl)),counted _ _ (.inl (.inr (.inl rfl))),counted _ _ (.inr rfl)⟩
  chronology := ⟨Nat.lt_succ_self 1,Nat.lt_succ_self 2⟩
  reference := ⟨Nat.lt_succ_self 1,Nat.le_succ 3,Nat.le_succ_of_le (Nat.le_succ 2)⟩

theorem acts (i j k : Prop) :
    Utterance (historySpeech i j k) true .sleeper .spirit 1 ∧
    Utterance (historySpeech i j k) true .living .spirit 2 ∧
    Utterance (historySpeech i j k) true .outsider .spirit 4 ∧
    (storyOf i j k).recalls .son .spirit 2 ∧ (storyOf i j k).prophesies .outsider 4 ∧
    R.precedes 2 3 ∧ R.precedes 3 4 :=
  tongues_in_acts (episodes i j k) (show Alignment L readingsOK from ⟨rfl,rfl,rfl⟩)
    trivial trivial trivial (full_text .cornelius) (full_text .ephesus)
    (fun _ => ⟨.inr ⟨rfl,rfl⟩,⟨rfl,.inr (.inl ⟨rfl,rfl⟩)⟩,.inr (.inl ⟨rfl,rfl⟩),Nat.lt_succ_self 2⟩)
    (fun _ => ⟨⟨rfl,rfl⟩,⟨rfl,rfl,rfl⟩,.inr (.inr ⟨rfl,rfl⟩),.inr ⟨rfl,rfl⟩,
      ⟨rfl,.inr (.inr ⟨rfl,rfl⟩)⟩,Nat.lt_succ_self 1,Nat.lt_succ_self 2,Nat.lt_succ_self 3⟩)

theorem observed_without_specification (i j k : Prop) :
    historyText.water .sleeper 2 ∧ R.precedes 2 3 ∧ (storyOf i j k).sees .living .sleeper 3 :=
  samaria_observed (H := storyOf i j k) (a := 1) (R := R) (B := readingsOK)
    (L := L) (full_text .samaria)
    (fun _ => ⟨.inl ⟨rfl,rfl⟩,.inl ⟨rfl,rfl⟩,.inl ⟨rfl,rfl⟩,⟨rfl,.inl ⟨rfl,rfl⟩⟩,
      Nat.lt_succ_self 1,Nat.lt_succ_self 2⟩) trivial (fun _ _ => ⟨rfl,rfl,rfl⟩)

theorem acts_one_two_four :
    ((storyOf False False False).power .sleeper 1 ∧
    (storyOf False False False).pours .son .spirit 1) ∧
    (storyOf False False False).bold .sleeper 5 :=
  ⟨(promised_witness (H := storyOf False False False) (L := L) (x := Person.sleeper) (t := (1 : Nat))
    trivial trivial trivial (fun _ => ⟨rfl,rfl⟩) (fun _ _ => ⟨rfl,rfl⟩) (fun _ _ => ⟨rfl,rfl,rfl⟩)),rfl,rfl⟩

theorem unknowns (i j k : Prop) :
    (Utterance (historySpeech i j k) true .sleeper .spirit 3 ↔ i) ∧
    (Utterance (historySpeech i j k) true .living .spirit 1 ↔ j) ∧
    (Utterance (historySpeech i j k) true .sleeper .spirit 5 ↔ k) := by
  refine ⟨⟨?_,fun h => ⟨(Person.sleeper,3),.inr (.inr (.inr (.inl ⟨rfl,rfl,h⟩))),rfl,rfl,rfl⟩⟩,
    ⟨?_,fun h => ⟨(Person.living,1),.inr (.inr (.inr (.inr (.inl ⟨rfl,rfl,h⟩)))),rfl,rfl,rfl⟩⟩,
    ⟨?_,fun h => ⟨(Person.sleeper,5),.inr (.inr (.inr (.inr (.inr ⟨rfl,rfl,h⟩)))),rfl,rfl,rfl⟩⟩⟩ <;>

    rintro ⟨i,f,a,_,d⟩

  · rcases f with u | u | u | u | u | u
    · exact False.elim (Nat.ne_of_lt (Nat.le_succ_of_le (Nat.le_refl 2) : 1 < 3) (d.symm.trans u.2).symm)
    · cases (show Person.sleeper = .living from a.symm.trans u.1)
    · cases (show Person.sleeper = .outsider from a.symm.trans u.1)
    · exact u.2.2
    · cases (show Person.sleeper = .living from a.symm.trans u.1)
    · exact False.elim (Nat.ne_of_lt (Nat.le_succ_of_le (Nat.le_refl 4) : 3 < 5) (d.symm.trans u.2.1))
  · rcases f with u | u | u | u | u | u
    · cases (show Person.living = .sleeper from a.symm.trans u.1)
    · exact False.elim (Nat.ne_of_lt (Nat.le_refl 2 : 1 < 2) (d.symm.trans u.2))
    · cases (show Person.living = .outsider from a.symm.trans u.1)
    · cases (show Person.living = .sleeper from a.symm.trans u.1)
    · exact u.2.2
    · cases (show Person.living = .sleeper from a.symm.trans u.1)
  · rcases f with u | u | u | u | u | u
    · exact False.elim (Nat.ne_of_lt (Nat.le_succ_of_le (Nat.le_succ_of_le (Nat.le_succ_of_le (Nat.le_refl 2))) : 1 < 5) (d.symm.trans u.2).symm)
    · cases (show Person.sleeper = .living from a.symm.trans u.1)
    · cases (show Person.sleeper = .outsider from a.symm.trans u.1)
    · exact False.elim (Nat.ne_of_lt (Nat.le_succ_of_le (Nat.le_refl 4) : 3 < 5) (d.symm.trans u.2.1).symm)
    · cases (show Person.sleeper = .living from a.symm.trans u.1)
    · exact u.2.2

-- The same translatable sentence can occur with or without a rendering.
structure Practice where
  intelligible : Person → Prop
  inCommonPrayer : Person → Prop
  atSacrament : Person → Prop
  confession : Person → Prop
  formerRevelation : Person → Prop
  remains : Person → Prop
  perfect : Person → Prop

def formOfWorship (past love : Prop) : Practice :=
  ⟨fun p => p = .living,fun p => p = .living,fun p => p = .living,
    faithful,fun p => p = .sleeper ∧ past,fun p => p = .sleeper ∧ ¬ past,
    fun p => faithful p ∧ love⟩

theorem lutheran :
    community.member true .sleeper true 4 ∧ community.member true .living true 4 ∧
    community.gives true .spirit .sleeper true 4 ∧ community.gives true .spirit .living false 4 ∧
    ¬ (speaking True).understood token .living ∧ (speaking True).understood publicAct .living ∧
    (speaking True).loving publicAct :=
  ⟨⟨.inl rfl,rfl⟩,⟨.inr (.inl rfl),rfl⟩,⟨.inl rfl,rfl,.inr rfl⟩,⟨.inr (.inl rfl),rfl,.inl rfl⟩,
   fun f => Nat.ne_of_lt (Nat.lt_succ_self 3) f.1,⟨rfl,rfl⟩,rfl⟩

theorem westminster (past : Prop) :
    let w := formOfWorship past False
    community.usefulFor true true ∧ w.inCommonPrayer .living ∧
    (∀ p, w.inCommonPrayer p → w.intelligible p) ∧
    (∀ p, w.formerRevelation p → ¬ w.remains p) ∧
    (w.remains .sleeper ↔ ¬ past) :=
  ⟨rfl,rfl,fun _ f => f,fun _ a r => r.2 a.2,fun f => f.2,fun f => ⟨rfl,f⟩⟩

theorem anglican :
    (formOfWorship False False).confession .living ∧
    (formOfWorship False False).intelligible .living ∧
    ¬ Utterance (speaking False) true .living .spirit 3 ∧
    Message (speaking True) true publicAct (4 : Nat) ∧
    ¬ (formOfWorship False False).atSacrament .sleeper ∧
    ¬ (formOfWorship False False).inCommonPrayer .sleeper := by
  refine ⟨.inr (.inl rfl),rfl,?_,⟨.inr ⟨rfl,rfl,rfl⟩,rfl,rfl⟩,(fun e => by cases e),fun e => by cases e⟩
  rintro ⟨i,f,e,_,_⟩
  exact f.elim (fun z => z.1) (fun z => by cases (show Person.living = .sleeper from e.symm.trans z.1))

theorem wesleyan (perfect sign : Prop) :
    let w := formOfWorship False perfect
    community.able true .living true 3 ∧ w.inCommonPrayer .living ∧ w.atSacrament .living ∧
    (∀ p, w.inCommonPrayer p ∨ w.atSacrament p → w.intelligible p) ∧
    (w.perfect .living ↔ perfect) ∧ (Utterance (speaking sign) true .living .spirit 3 ↔ sign) := by
  refine ⟨⟨.inr (.inl rfl),rfl⟩,rfl,rfl,fun _ f => f.elim id id,⟨fun a => a.2,fun a => ⟨.inr (.inl rfl),a⟩⟩,
    ⟨?_,fun a => ⟨quietAct,.inl ⟨a,.inr (.inl rfl),rfl⟩,rfl,rfl,rfl⟩⟩⟩
  rintro ⟨i,f,e,_,_⟩
  exact f.elim And.left (fun z => by cases (show Person.living = .sleeper from e.symm.trans z.1))

theorem isolated_channels :
    let lost : Evidence V (speaking True) := { F with associated := fun _ _ _ => False }
    let wrong : Speech community := { speaking True with source := fun _ => Person.father }
    Initial F true laterAct token ∧ ¬ Initial lost true laterAct token ∧
    ¬ Utterance wrong true .sleeper .spirit 3 ∧
    ¬ Initial F true laterAct (Person.living,3) ∧
    ¬ V.observed true laterAct ∧ ¬ V.observed true firstAct :=
  ⟨sign_now,(fun e => e.1),(fun u => u.elim fun _ a => by cases a.2.2.1),
    (fun e => by cases e.2.2.2.1),fun h => h,fun h => h⟩

theorem delayed_record :
    let file : Evidence V (speaking True) := { F with
      notices := fun k w i d => k = true ∧ w = .living ∧ i = token ∧ d = 5
      corroborates := fun k w j => k = true ∧ w = .living ∧ j = laterAct }
    SeenInitial file true laterAct ∧ R.precedes 3 5 ∧ file.corroborates true .living laterAct := by
  intro file
  have found : Initial file true laterAct token := sign_now
  have w : file.notices true .living token 5 := ⟨rfl,rfl,rfl,rfl⟩
  have obs := later_notice (R := R) found w (show R.precedes 3 5 from Nat.le_succ 4)
  exact ⟨obs.1,obs.2,sign_recognized found w (fun _ _ f _ => ⟨rfl,rfl,f.1.2.1⟩)⟩

theorem command_and_fact :
    (Required ((speaking True).loving token) ∧ Required ((speaking True).edifies token (3 : Nat))) ∧
    ¬ (speaking True).loving token ∧ ¬ (speaking True).edifies token (3 : Nat) :=
  ⟨charity_and_building obligation trivial trivial
      (show Message (speaking True) true token (3 : Nat) from ⟨sign_now.2.2.1,rfl,rfl⟩),
    (fun e => Nat.ne_of_lt (Nat.lt_succ_self 3) e),fun e => Nat.ne_of_lt (Nat.lt_succ_self 3) e.1⟩

theorem same_community :
    (∀ p, faithful p → BodyAtBirth (roster pair) community true p .son .spirit 1 ∧
       FullWitness (logbook pair) R true p .son .spirit 1) ∧
    Evidenced (logbook pair) true .sleeper .son .spirit ∧
    Ministered (logbook pair) true .sleeper .spirit ∧
    Evidenced (logbook pair) true .living .son .spirit ∧
    ¬ Ministered (logbook pair) true .living .spirit ∧
    N.indwells true .spirit .outsider 1 ∧ community.able true .outsider true 1 ∧
    ¬ Experienced (logbook pair) true .outsider .son .spirit := by
  have received : ∀ p, faithful p → pair p → Evidenced (logbook pair) true p .son .spirit :=
    fun p f m => evidence_in_period (populated pair p f).2.evidence ((eligibility pair p).2 m)
  refine ⟨populated pair,received _ (.inl rfl) (.inl rfl),compatible.2.2.2.1,
    received _ (.inr (.inl rfl)) (.inr rfl),everyone_sign_some_minister.2.2.1,
    ⟨.inr (.inr rfl),rfl⟩,⟨.inr (.inr rfl),rfl⟩,?_⟩
  intro e
  exact ((eligibility pair _).1 e).elim (fun f => by cases f) (fun f => by cases f)

theorem eligibility_and_possession :
    F.eligible true .sleeper 1 ∧
    ¬ (∀ x, Evidenced (logbook faithful) true x .son .spirit → community.gives true .spirit x true 3) :=
  ⟨eligible_at_birth (personAtBirth _ (.inl rfl)) (fun _ a => ⟨a.1,rfl⟩),
    possession_obstruction (W := logbook faithful) (p := Person.living) (everyone_sign_some_minister.1 .living (.inr (.inl rfl)))
      everyone_sign_some_minister.2.2.2⟩

theorem prior_contrast :
    (∃ i, Incorporation V true .sleeper .son .spirit 1 i) ∧
    ¬ EarlierGift V true .sleeper .son .spirit 1 R ∧ firstAct ≠ laterAct ∧
    V.water (Person.sleeper,2,5) ∧ ¬ V.water laterAct :=
  ⟨service_while_waiting.2.1,service_while_waiting.2.2.2.2,
    distinct_operations profile.previous strict unique incorporated empowered,rfl,
    fun e => Nat.ne_of_lt (Nat.le_succ_of_le (Nat.le_succ_of_le (Nat.le_refl 3)) : 2 < 5) e⟩

theorem visitor_case :
    obligation.ought ((speaking True).edifies token (3 : Nat)) ∧
    obligation.ought (¬ obligation.blanketBan (3 : Nat)) :=
  visitor_and_order (x := Person.living) obligation trivial trivial
    (fun _ msg _ _ => Required.build _ _ _ msg)
    (show Message (speaking True) true token (3 : Nat) from ⟨sign_now.2.2.1,rfl,rfl⟩)
    rfl (fun f => Nat.ne_of_lt (Nat.lt_succ_self 3) f.1)

theorem duty_of_order :
    obligation.ought (Limited (speaking True) true (3 : Nat) ∧ InTurn (speaking True) true (3 : Nat)) :=
  ordered_meeting obligation trivial (fun _ => Required.sequence _ _) ⟨token,sign_now.2.2.1,rfl,rfl⟩

theorem fourth_chapter :
    (storyOf False False False).bold .sleeper 5 ∧
    ¬ Utterance (historySpeech False False False) true .sleeper .spirit 5 :=
  ⟨bold_after_prayer (H := storyOf False False False) (L := L) trivial
    (show historyText.empowered .sleeper 5 from ⟨rfl,rfl⟩) (fun _ g => g),
    (unknowns False False False).2.2.mp⟩

theorem exercise_distinction :
    Person.sleeper ≠ .living ∧
    ¬ (∀ p, faithful p → Ministered (logbook faithful) true p .spirit) :=
  ⟨(fun e => by cases e),(diverse_exercise (M := faithful) (Dm := fun y => Ministered (logbook faithful) true y .spirit)
    (x := Person.sleeper) (p := Person.living) (L := L) (B := readingsOK) (full_text .oneBody) trivial
    (fun _ _ => ⟨.inl rfl,.inr (.inl rfl),everyone_sign_some_minister.2.1,everyone_sign_some_minister.2.2.1⟩)).2.2.2.1⟩

-- An exercise in the public ministry and a distribution to the same body
-- require separate transport rules.
theorem distinct_capacity :
    Person.sleeper ≠ .living ∧
    ¬ (∀ p, community.member true p true 3 → community.gives true .spirit p true 3) ∧
    community.able true .sleeper true 3 ∧ community.able true .living true 3 := by
  have resident : ∀ p, faithful p → BodyService community true p .son .spirit 3 := by
    intro p a
    exact one_body_and_service_of_belonging (identities (fun _ => True))
      ⟨full_text _,full_text _,full_text _,full_text _,full_text _⟩
      (show AdoptionBridge N readingsOK T C from
        ⟨fun _ _ _ _ f => ⟨f.1,rfl⟩,fun _ _ _ _ _ f => ⟨f.1,rfl⟩⟩)
      ⟨fun _ _ _ _ _ _ f => f,fun _ _ _ _ _ f => f,fun _ _ _ _ _ f => f⟩
      ⟨trivial,trivial,human _ a,ordinary _ a⟩ ⟨a,rfl⟩
      (show Alignment L readingsOK from ⟨rfl,rfl,rfl⟩) trivial trivial applications
  exact not_all_possess (resident .sleeper (.inl rfl)) (resident .living (.inr (.inl rfl)))
    ⟨.inl rfl,rfl,.inr rfl⟩ everyone_sign_some_minister.2.2.2

theorem missed_but_real :
    Initial F true laterAct token ∧ ¬ SeenInitial F true laterAct ∧
    (∀ k w i d, F.notices k w i d ↔ (record False).notices k w i d) ∧
    ¬ ∃ i, Initial (record False) true laterAct i := by
  refine ⟨sign_now,compatible.2.2.2.2,fun _ _ _ _ => Iff.rfl,?_⟩
  rintro ⟨i,h⟩
  exact h.2.2.1.elim (fun a => a.1)
    (fun a => Nat.ne_of_lt (Nat.lt_succ_self 3) (h.2.1.symm.trans a.2.1))

theorem isolated_initial :
    let loose : Evidence V (speaking True) := { F with first := fun _ _ => False }
    let foreign : Speech community := { speaking True with source := fun _ => Person.father }
    let alternate : Evidence V foreign :=
      ⟨F.associated,F.first,F.notices,F.inPeriod,F.eligible,F.corroborates⟩
    ¬ Initial loose true laterAct token ∧ ¬ Initial alternate true laterAct token ∧
    ¬ Initial F true laterAct publicAct ∧
    (speaking True).occurs true publicAct ∧
    ¬ (speaking True).occurs false publicAct ∧
    ¬ F.inPeriod 1 :=
  ⟨(fun a => a.2.1),(fun a => by cases (show Person.father = .spirit from a.2.2.2.2.1)),identity_controls.1,.inr ⟨rfl,rfl,rfl⟩,
   (fun a => a.elim (fun b => Nat.ne_of_lt (Nat.lt_succ_self 3) b.2.2.symm)
    (fun b => by cases (show false = true from b.2.2))),
    fun a => a.elim (Nat.ne_of_lt (Nat.le_succ 2)) (Nat.ne_of_lt (Nat.le_succ_of_le (Nat.le_succ 2)))⟩

def withTranslation (care : Prop) : Speech community :=
  { speaking True with loving := fun _ => care }

theorem interpreted_but_cold :
    (∃ p, (withTranslation False).interpreter (4 : Nat) p ∧
      (withTranslation False).translates p publicAct (4 : Nat)) ∧
    ¬ Proper (withTranslation False) publicAct (4 : Nat) ∧
    Proper (withTranslation True) publicAct (4 : Nat) :=
  ⟨⟨Person.living,⟨rfl,rfl⟩,rfl,rfl,rfl⟩,(fun a => a.love),
    ⟨⟨Person.living,⟨rfl,rfl⟩,rfl,rfl,rfl⟩,trivial,rfl,rfl⟩⟩

theorem interpreter_only :
    let noRendering : Speech community := { speaking True with translates := fun _ _ _ => False }
    noRendering.interpreter (4 : Nat) .living ∧
    Message noRendering true publicAct (4 : Nat) ∧
    ¬ (∃ w, noRendering.interpreter (4 : Nat) w ∧ noRendering.translates w publicAct (4 : Nat)) :=
  ⟨⟨rfl,rfl⟩,⟨.inr ⟨rfl,rfl,rfl⟩,rfl,rfl⟩,fun u => u.elim fun _ f => f.2⟩

theorem alternative_dates :
    let late : Speech community := { speaking True with date := fun _ => (4 : Nat) }
    let dated : Evidence V late :=
      ⟨F.associated,F.first,F.notices,F.inPeriod,F.eligible,F.corroborates⟩
    ¬ Initial dated true laterAct token ∧
    ¬ Initial F true laterAct (Person.living,3) ∧
    ¬ Initial F true laterAct (Person.sleeper,5) ∧
    ¬ Empowerment V true .sleeper .father .spirit 3 laterAct ∧
    ¬ Empowerment V true .sleeper .son .father 3 laterAct :=
  ⟨(fun h => h.2.2.2.2.2.elim (fun f => Nat.ne_of_lt (Nat.lt_succ_self 3) f.symm) id),
    identity_controls.2.2.2,(fun h => Nat.ne_of_lt (Nat.le_succ 4 : 3 < 5) h.2.1.symm),
    (fun h => by cases h.1.2.2.1),fun h => by cases h.1.2.2.2⟩

theorem wait_without_testimony :
    BodyService community true .sleeper .son .spirit 1 ∧
    ¬ Utterance (speaking True) true .sleeper .spirit 1 ∧
    ¬ Utterance (speaking False) true .sleeper .spirit 1 ∧
    N.indwells true .spirit .sleeper 3 ∧
    ¬ InitialEvidence (record False) true .sleeper .son .spirit := by
  have missing : ∀ q : Prop, ¬ Utterance (speaking q) true .sleeper .spirit 1 := by
    rintro q ⟨i,h,_,_,e⟩
    exact h.elim
      (fun z => Nat.ne_of_lt (Nat.le_succ 2 : 1 < 3) (e.symm.trans z.2.2))
      (fun z => Nat.ne_of_lt (Nat.le_succ_of_le (Nat.le_succ 2) : 1 < 4) (e.symm.trans z.2.1))
  exact ⟨service_while_waiting.1,missing True,missing False,⟨.inl rfl,rfl⟩,
    two_possible_histories.2.2.2⟩

theorem no_global_identification :
    Empowerment V true .sleeper .son .spirit 3 laterAct ∧
    Utterance (speaking True) true .sleeper .spirit 4 ∧
    ¬ Empowerment V true .sleeper .son .spirit 4 laterAct ∧
    ¬ Initial F true laterAct publicAct :=
  ⟨empowered,⟨publicAct,.inr ⟨rfl,rfl,rfl⟩,rfl,rfl,rfl⟩,
   (fun a => Nat.ne_of_lt (Nat.lt_succ_self 3) (unique _ _ _ empowered.2.2 a.2.2)),identity_controls.1⟩

theorem sign_in_life :
    RecipientAt P true .sleeper 3 ∧ (speaking True).source token = .spirit ∧
    (speaking True).date token = (3 : Nat) ∧ (speaking True).speaker token = .sleeper ∧
    F.inPeriod 3 :=
  occasion_of_sign unique
    (show QualifiedEvent F true .sleeper .son .spirit 3 laterAct from
      ⟨counted _ _ (.inl (.inl rfl)),⟨.divine,trivial,rfl⟩,(fun e => by cases e),
        empowered,.inl rfl⟩) sign_now

theorem cornelius_needs_identification :
    historyText.reception .living .spirit 2 ∧ Utterance (historySpeech True True True) true .living .spirit 2 ∧
    ¬ (∃ i, Empowerment V true .living .son .spirit 2 i) := by
  refine ⟨⟨rfl,.inr (.inl ⟨rfl,rfl⟩)⟩,(acts True True True).2.1,?_⟩
  rintro ⟨i,f⟩
  cases (show Person.living = .sleeper from f.1.2.1.symm.trans f.2.1.1)

theorem report_not_everyone :
    (∃ p, faithful p ∧ Utterance (historySpeech False False False) true p .spirit 1) ∧
    ¬ (∀ p, faithful p → Utterance (historySpeech False False False) true p .spirit 1) :=
  ⟨⟨.sleeper,.inl rfl,(acts False False False).1⟩,
    fun all => (unknowns False False False).2.1.mp (all .living (.inr (.inl rfl)))⟩

theorem documented_later :
    let file : Evidence V (speaking True) := { F with
      notices := fun k w i d => k = true ∧ w = .living ∧ i = token ∧ d = 5
      corroborates := fun k w j => k = true ∧ w = .living ∧ j = laterAct }
    SeenInitial file true laterAct ∧ (speaking True).date token ≠ (5 : Nat) :=
  by
  intro file
  have initial : Initial file true laterAct token := sign_now
  have watched : file.notices true .living token 5 := ⟨rfl,rfl,rfl,rfl⟩
  have late : ¬ file.inPeriod 5 := fun f => f.elim
    (fun e => Nat.ne_of_lt (Nat.le_succ (4 : Nat) : 3 < 5) e.symm)
    (fun e => Nat.ne_of_lt (Nat.lt_succ_self 4) e.symm)
  exact ordered_observation late (.inl rfl) initial watched

theorem alternative_identifications :
    Initial (logbook faithful) true (Person.living,3,2) quietAct ∧
    ¬ community.gives true .spirit .living true 3 ∧
    ¬ (∀ i, (speaking True).occurs true i → ∃ g, Message (speaking True) true i g) ∧
    ¬ (∀ i, (speaking True).occurs true i → (speaking True).ministry i) :=
  ⟨not_public.1,everyone_sign_some_minister.2.2.2,
    (fun all => not_public.2 (all quietAct not_public.1.2.2.1)),
    fun all => Nat.ne_of_lt (Nat.lt_succ_self 3) (all token sign_now.2.2.1)⟩

-- Audit
end TheoLib.Tests.Signs

#print axioms TheoLib.Profiles.AssembliesOfGod.speech_at_event
#print axioms TheoLib.Profiles.Bfm2000.joins_at_birth
#print axioms TheoLib.Profiles.Comparison.waiting_with_service
#print axioms TheoLib.Profiles.Comparison.evidence_in_period
#print axioms TheoLib.Profiles.Comparison.distribution_conflict
#print axioms TheoLib.Profiles.Comparison.conflict_in_body
#print axioms TheoLib.Profiles.Comparison.local_obstruction
#print axioms TheoLib.Profiles.Comparison.no_speech
#print axioms TheoLib.Profiles.Comparison.sign_under_order
#print axioms TheoLib.Profiles.tongues_in_acts
#print axioms TheoLib.Profiles.samaria_observed
#print axioms TheoLib.Profiles.promised_witness
#print axioms TheoLib.Profiles.diverse_exercise
#print axioms TheoLib.Profiles.bold_after_prayer
#print axioms TheoLib.Profiles.later_notice
#print axioms TheoLib.Profiles.sign_recognized
#print axioms TheoLib.Profiles.eligible_at_birth
#print axioms TheoLib.Profiles.occasion_of_sign
#print axioms TheoLib.Profiles.story_and_application
#print axioms TheoLib.Profiles.beyond_collective
#print axioms TheoLib.Profiles.ordered_observation
#print axioms TheoLib.Tests.Signs.full_text
#print axioms TheoLib.Tests.Signs.identities
#print axioms TheoLib.Tests.Signs.human
#print axioms TheoLib.Tests.Signs.ordinary
#print axioms TheoLib.Tests.Signs.strict
#print axioms TheoLib.Tests.Signs.unique
#print axioms TheoLib.Tests.Signs.incorporated
#print axioms TheoLib.Tests.Signs.empowered
#print axioms TheoLib.Tests.Signs.personAtBirth
#print axioms TheoLib.Tests.Signs.baptist
#print axioms TheoLib.Tests.Signs.pentecostal
#print axioms TheoLib.Tests.Signs.sign_now
#print axioms TheoLib.Tests.Signs.valid_sign
#print axioms TheoLib.Tests.Signs.profile
#print axioms TheoLib.Tests.Signs.into_common
#print axioms TheoLib.Tests.Signs.applications
#print axioms TheoLib.Tests.Signs.service_while_waiting
#print axioms TheoLib.Tests.Signs.compatible
#print axioms TheoLib.Tests.Signs.waiting_person
#print axioms TheoLib.Tests.Signs.two_possible_histories
#print axioms TheoLib.Tests.Signs.identity_controls
#print axioms TheoLib.Tests.Signs.populated
#print axioms TheoLib.Tests.Signs.eligibility
#print axioms TheoLib.Tests.Signs.everyone_sign_some_minister
#print axioms TheoLib.Tests.Signs.all_received_conflict
#print axioms TheoLib.Tests.Signs.local_case
#print axioms TheoLib.Tests.Signs.isolate_assumptions
#print axioms TheoLib.Tests.Signs.possession_obstruction
#print axioms TheoLib.Tests.Signs.distinct_uses
#print axioms TheoLib.Tests.Signs.not_public
#print axioms TheoLib.Tests.Signs.common_order
#print axioms TheoLib.Tests.Signs.said
#print axioms TheoLib.Tests.Signs.count_cases
#print axioms TheoLib.Tests.Signs.orderly
#print axioms TheoLib.Tests.Signs.counted
#print axioms TheoLib.Tests.Signs.episodes
#print axioms TheoLib.Tests.Signs.acts
#print axioms TheoLib.Tests.Signs.observed_without_specification
#print axioms TheoLib.Tests.Signs.acts_one_two_four
#print axioms TheoLib.Tests.Signs.unknowns
#print axioms TheoLib.Tests.Signs.lutheran
#print axioms TheoLib.Tests.Signs.westminster
#print axioms TheoLib.Tests.Signs.anglican
#print axioms TheoLib.Tests.Signs.wesleyan
#print axioms TheoLib.Tests.Signs.isolated_channels
#print axioms TheoLib.Tests.Signs.delayed_record
#print axioms TheoLib.Tests.Signs.command_and_fact
#print axioms TheoLib.Tests.Signs.same_community
#print axioms TheoLib.Tests.Signs.eligibility_and_possession
#print axioms TheoLib.Tests.Signs.prior_contrast
#print axioms TheoLib.Tests.Signs.visitor_case
#print axioms TheoLib.Tests.Signs.duty_of_order
#print axioms TheoLib.Tests.Signs.fourth_chapter
#print axioms TheoLib.Tests.Signs.exercise_distinction
#print axioms TheoLib.Tests.Signs.distinct_capacity
#print axioms TheoLib.Tests.Signs.missed_but_real
#print axioms TheoLib.Tests.Signs.isolated_initial
#print axioms TheoLib.Tests.Signs.interpreted_but_cold
#print axioms TheoLib.Tests.Signs.interpreter_only
#print axioms TheoLib.Tests.Signs.alternative_dates
#print axioms TheoLib.Tests.Signs.wait_without_testimony
#print axioms TheoLib.Tests.Signs.no_global_identification
#print axioms TheoLib.Tests.Signs.sign_in_life
#print axioms TheoLib.Tests.Signs.cornelius_needs_identification
#print axioms TheoLib.Tests.Signs.report_not_everyone
#print axioms TheoLib.Tests.Signs.documented_later
#print axioms TheoLib.Tests.Signs.alternative_identifications
