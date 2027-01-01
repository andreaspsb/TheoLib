import TheoLib.Ecclesiology.ChurchAndLocalAssembly

set_option autoImplicit false

namespace TheoLib.Tests.LocalCare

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

def J : JustificationModel time :=
  ⟨faithful, fun p x => faithful p ∧ x = .son, fun p x t => faithful p ∧ x = .son ∧ t = 0,
    fun p x => faithful p ∧ x = .son, fun _ => False, faithful⟩

def S : SanctificationModel world :=
  ⟨faithful, faithful, faithful, fun p x => faithful p ∧ x = .son,
    fun p x => faithful p ∧ x = .son, fun _ => False⟩

def F : Scripture.Sanctification.SanctificationBiblicalContext world.Person :=
  ⟨.son, fun _ => True, fun _ => True, fun _ => True, fun _ => True, fun _ => True, fun _ => True⟩

theorem renewed : SanctificationBridge F C J S 0 :=
  ⟨rfl, fun _ _ g _ _ => g, fun _ _ a => a, fun _ _ a => a,
    fun _ _ _ _ _ f => f, fun _ _ _ _ h => h⟩

theorem accepted (p : Person) (a : faithful p) : JustificationConfession C J 0 p :=
  ⟨a, ⟨a, rfl⟩, ⟨a, rfl, rfl⟩, ⟨a, rfl⟩, fun h => h, a⟩

theorem sanctified (p : Person) (a : faithful p) : SanctificationConfession C J S 0 p :=
  sanctification_of_justification (accepted p a)
    (show Scripture.Sanctification.SanctificationPremises F from ⟨trivial, trivial, trivial, trivial, trivial, trivial⟩) renewed

def T : TrinityContext world := ⟨.father, .son, .spirit, .divine⟩
def states : StateModel.{0,0,0} time :=
  ⟨Bool, fun p t s => p = .son ∧ t = (if s then 1 else 0)⟩

def R : ResurrectionModel time states :=
  ⟨false, true, fun a b => Nat.lt a b, fun a b => a = 0 ∧ b = 1,
    fun s => s = true, fun p a b => p = .son ∧ a = 0 ∧ b = 1⟩

noncomputable def start (x : Person) : AtComing :=
  Person.rec (motive := fun _ => AtComing) .dead .dead .dead .dead .alive .dead x

inductive Path where
  | quiet | retained | restored | abandoned | relapsed

noncomputable def finish (x : Person) : Nat := ifAlive (start x)
where
  ifAlive (s : AtComing) : Nat := match s with
    | .dead => 5
    | .alive => 6

def continues (h : Path) (t : Nat) : Prop :=
  t ≤ 2 ∨ h = .quiet ∨ h = .retained ∨ (h = .restored ∧ 4 ≤ t) ∨ (h = .relapsed ∧ t = 4)

noncomputable def future (h : Path) : GlorificationModel time where
  coming c t := c = .son ∧ t = 6
  firstfruits c t := c = .son ∧ t = 1
  called x c := faithful x ∧ c = .son
  belongs x c t := faithful x ∧ c = .son ∧ t = 6 ∧ continues h (finish x)
  promised x c t := faithful x ∧ c = .son ∧ t = 6 ∧ continues h (finish x)
  before x _ := start x
  raised x t := x = .sleeper ∧ t = 6 ∧ continues h 5
  toLife x t := x = .sleeper ∧ t = 6 ∧ continues h 5
  toJudgment _ _ := False
  changedAlive x t := x = .living ∧ t = 6 ∧ continues h 6
  incorruptible x t := faithful x ∧ t = 6 ∧ continues h (finish x)
  conformed x c t := faithful x ∧ c = .son ∧ t = 6 ∧ continues h (finish x)
  sharesGlory x c t := faithful x ∧ c = .son ∧ t = 6 ∧ continues h (finish x)
  foreverWith x c t := faithful x ∧ c = .son ∧ t = 6 ∧ continues h (finish x)
  hopesForLikeness x c := faithful x ∧ c = .son
  seeksPurity := faithful

def trial (h : Path) (x : Person) (t : Nat) := faithful x ∧ t = 3 ∧ h ≠ .quiet
def back (h : Path) := h = .retained ∨ h = .restored ∨ h = .relapsed

noncomputable def story (actual : Path) (keep : Path → Prop) (ok : keep actual) :
    PerseveranceModel.{0,0,0} time where
  History := Path
  actual := actual
  allowed := keep
  realized := ok
  outcome := future
  alive x t := 1 ≤ t ∧ t ≤ finish x
  dies x t := start x = .dead ∧ t = finish x
  faith h x c t := faithful x ∧ c = .son ∧ continues h t
  helped _ x _ := faithful x
  calledToRemain x c a e := faithful x ∧ c = .son ∧ a = 2 ∧ e = finish x
  tempted _ x t := faithful x ∧ t = 3
  sins h x t := trial h x t
  repents h x t b := trial h x t ∧ back h ∧ b = 4
  returnsTo h x c b := faithful x ∧ c = .son ∧ back h ∧ b = 4
  confesses h x t b := trial h x t ∧ back h ∧ b = 4
  forgiven h x c t b := trial h x t ∧ back h ∧ b = 4 ∧ c = .son
  diesInChrist h x c t := faithful x ∧ c = .son ∧ continues h t ∧ start x = .dead ∧
    t = finish x

noncomputable abbrev base := story .retained (fun _ => True) trivial

def B : PerseveranceBiblicalContext world.Person := ⟨.son, fun _ x => x = .son⟩

theorem readings : PerseverancePremises (B) := fun _ => rfl

theorem commonTexts : CommonReadings (B) :=
  ⟨readings _, readings _, readings _, readings _, readings _⟩

theorem life_order (x : Person) : 4 < finish x := by
  cases x <;> first | exact Nat.lt_succ_self 4 | exact Nat.lt_succ_of_lt (Nat.lt_succ_self 4)

theorem after_trial (x : Person) : 3 < finish x := Nat.lt_of_succ_lt (life_order x)

theorem horizonFor (actual : Path) (x : Person) (f : faithful x) :
    Horizon (story actual (fun _ => True) trivial) x .son 2 (finish x) 6 R := by
  refine ⟨Nat.lt_of_succ_lt (after_trial x), ⟨Nat.le_succ 1, Nat.le_of_lt (Nat.lt_of_succ_lt (after_trial x))⟩,
    ⟨Nat.le_of_lt (Nat.lt_trans (Nat.lt_succ_self 1) (Nat.lt_of_succ_lt (after_trial x))), Nat.le_refl _⟩, ?_, ?_, fun _ _ => rfl, ?_⟩
  · intro h _ t prior
    have le : t ≤ 2 := prior.elim (fun eq => Nat.le_of_eq eq) Nat.le_of_lt
    have impossible : ¬ t = 3 := fun e => Nat.not_succ_le_self 2 (Nat.le_trans (Nat.le_of_eq e.symm) le)
    exact ⟨⟨fun a => ⟨a.1, a.2.1, .inl le⟩, fun a => ⟨a.1, a.2.1, .inl le⟩⟩,
      ⟨fun h => False.elim (impossible h.2.1), fun h => False.elim (impossible h.2.1)⟩, Iff.rfl⟩
  · intro h _ t prior
    have le : t ≤ 2 := prior.elim Nat.le_of_eq Nat.le_of_lt
    have no : ¬ t = 4 := fun e => Nat.not_succ_le_self 2
      (Nat.le_trans (Nat.le_succ 3) (Nat.le_trans (Nat.le_of_eq e.symm) le))
    exact ⟨Iff.rfl,
      ⟨fun y => False.elim (no y.2.2.2), fun y => False.elim (no y.2.2.2)⟩,
      fun _ => ⟨⟨fun y => False.elim (no y.2.2), fun y => False.elim (no y.2.2)⟩,
        ⟨fun y => False.elim (no y.2.2), fun y => False.elim (no y.2.2)⟩,
        ⟨fun y => False.elim (no y.2.2.1), fun y => False.elim (no y.2.2.1)⟩⟩⟩
  · cases f with
    | inl h =>
      subst x
      exact ⟨⟨rfl, rfl⟩, Nat.lt_succ_self 5⟩
    | inr h =>
      subst x
      exact ⟨rfl, fun _ _ a => by cases a.1⟩

theorem commonBridgeFor (actual : Path) (x : Person) : PerseveranceBridge (story actual (fun _ => True) trivial) x 2 (finish x) R (B) C J S where
  sameChrist := rfl
  identify := fun f => ⟨f.1, rfl, .inl (Nat.le_refl _)⟩
  exhort := fun _ f => ⟨f.1, rfl, rfl, rfl⟩
  sustain := fun _ _ _ _ _ _ f => f.1
  exposure := fun f => ⟨.quiet, 3, trivial, Nat.lt_succ_self 2, after_trial x,
    ⟨Nat.le_succ_of_le (Nat.le_succ 1), Nat.le_of_lt (after_trial x)⟩, f.1, rfl⟩
  vulnerable := fun _ _ _ _ _ _ _ _ t =>
    ⟨.retained, trivial, t, t.1, t.2, (fun e => by cases e)⟩
  acknowledge := fun _ _ _ b => ⟨b.fall.sin, b.repentance.2.1, b.repentance.2.2⟩
  pardon := fun _ _ _ _ _ _ sin _ a f => ⟨sin, a.2.1, a.2.2, f.2.1⟩


theorem bridgeFor (x : Person) : PerseveranceBridge base x 2 (finish x) R B C J S :=
  commonBridgeFor .retained x

theorem horizon (x : Person) (f : faithful x) : Horizon base x .son 2 (finish x) 6 R :=
  horizonFor .retained x f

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

theorem origin : BirthReadings readingsOK := ⟨full_text _, full_text _⟩

theorem residence : PresenceReadings readingsOK :=
  ⟨full_text _, full_text _, full_text _, full_text _, full_text _⟩

structure Conditions where
  sense : Scripture.RegenerationIndwelling.Claim → Prop := fun _ => True
  life : Prop := True
  birth : Prop := True
  adoption : Prop := True
  send : Prop := True
  inhabit : Prop := True
  resist : Prop := True
  service : Prop := True
  support : Prop := True
  connection : Prop := True

abbrev normal : Conditions := {}

def child (i : Conditions) (k : Path) (x : Person) (t : Nat) :=
  faithful x ∧ continues k t ∧ i.adoption

def possession (i : Conditions) (k : Path) (x : Person) (t : Nat) :=
  child i k x t ∧ i.send ∧ i.sense .adoption

def residing (i : Conditions) (k : Path) (x : Person) (t : Nat) :=
  possession i k x t ∧ i.inhabit ∧ i.sense .romansNine ∧ i.sense .body

noncomputable def model (i : Conditions) : RegenerationIndwellingModel base where
  newLifeIn _ x c j := faithful x ∧ c = .son ∧ j = 1 ∧ i.life ∧ i.sense .titus
  bornBy _ x u j := faithful x ∧ u = .spirit ∧ j = 1 ∧ i.birth ∧ i.sense .titus ∧ i.sense .johnThree
  belongsNow k x c t := faithful x ∧ c = .son ∧ continues k t ∧ i.connection
  adopted k x f t := child i k x t ∧ f = .father
  hasSpirit k x u t := possession i k x t ∧ u = .spirit
  indwells k u x t := residing i k x t ∧ u = .spirit
  empowersResistance k u x t := residing i k x t ∧ u = .spirit ∧ i.resist ∧ i.sense .resist
  empowersService k u x t := residing i k x t ∧ u = .spirit ∧ i.service ∧ i.sense .walk
  assistedBy k u x t := residing i k x t ∧ u = .spirit ∧ base.helped k x t ∧ i.support

-- Rule switches let all the other premises stay true, even with a missing text.
structure Retained (i : Conditions) : Prop where
  life : i.life → (textOf i.sense).sent .titus T.father C.christ T.spirit →
    ∀ k x t, RecipientAt base k x t → (model i).belongsNow k x C.christ t →
      ∃ j, (j = t ∨ R.precedes j t) ∧ base.alive x j ∧ (model i).newLifeIn k x C.christ j
  birth : i.birth → (textOf i.sense).fromSpirit .johnThree T.spirit →
    (textOf i.sense).sent .titus T.father C.christ T.spirit → ∀ k x j, RecipientAt base k x j →
    (model i).newLifeIn k x C.christ j → (model i).bornBy k x T.spirit j
  adoption : i.adoption → ∀ k x t, RecipientAt base k x t → (model i).belongsNow k x C.christ t →
    (model i).adopted k x T.father t
  send : i.send → (textOf i.sense).sent .adoption T.father C.christ T.spirit →
    ∀ k x t, RecipientAt base k x t → (model i).adopted k x T.father t → (model i).hasSpirit k x T.spirit t
  inhabit : i.inhabit → (textOf i.sense).inChrist .romansNine C.christ T.spirit →
    (textOf i.sense).inChrist .body C.christ T.spirit →
    ∀ k x t, RecipientAt base k x t → (model i).hasSpirit k x T.spirit t → (model i).indwells k T.spirit x t
  resist : i.resist → (textOf i.sense).fromSpirit .resist T.spirit →
    ∀ k x t, RecipientAt base k x t → (model i).indwells k T.spirit x t →
      (model i).empowersResistance k T.spirit x t
  service : i.service → (textOf i.sense).fromSpirit .walk T.spirit →
    ∀ k x t, RecipientAt base k x t → (model i).indwells k T.spirit x t →
      (model i).empowersService k T.spirit x t

theorem retain (i : Conditions) : Retained i where
  life := by
    intro gate read k x t ok member
    have earlier : 1 = t ∨ 1 < t := Nat.eq_or_lt_of_le ok.alive.1
    exact ⟨1, earlier, ⟨Nat.le_refl _, Nat.le_trans ok.alive.1 ok.alive.2⟩,
      member.1, rfl, rfl, gate, read.2.2.2⟩
  birth := fun gate j t _ _ _ _ life => ⟨life.1, rfl, life.2.2.1, gate, t.2.2.2, j.2⟩
  adoption := fun gate _ _ _ _ mem => ⟨⟨mem.1, mem.2.2.1, gate⟩, rfl⟩
  send := fun gate read _ _ _ _ childOf => ⟨⟨childOf.1, gate, read.2.2.2⟩, rfl⟩
  inhabit := fun gate r b _ _ _ _ has => ⟨⟨has.1, gate, r.2.2, b.2.2⟩, rfl⟩
  resist := fun gate r _ _ _ _ dwell => ⟨dwell.1, dwell.2, gate, r.2⟩
  service := fun gate g _ _ _ _ dwell => ⟨dwell.1, dwell.2, gate, g.2⟩

theorem bridge : RegenerationIndwellingBridge (model normal) R readingsOK T C := by
  have r := retain normal
  exact ⟨identities _, ⟨r.life trivial, r.birth trivial⟩,
    ⟨r.adoption trivial, r.send trivial⟩, ⟨r.inhabit trivial, r.resist trivial, r.service trivial⟩⟩

theorem maps : Continuity (model normal) T C S 2 where
  receive := fun _ r f => ⟨r, f.2.1, f.2.2, trivial⟩
  renewedForResistance := fun _ a => a.1.1.1.1
  renewedForService := fun _ a => a.1.1.1.1
  exercise := fun _ _ _ _ f => ⟨f.1, f.2.1, f.2.2, trivial⟩
  identifyAid := fun _ _ _ _ help w => ⟨w.1, w.2, help, trivial⟩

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

theorem recipient : RecipientAt base .retained .sleeper 2 :=
  ⟨trivial, ⟨Nat.le_succ 1, Nat.le_of_lt (Nat.lt_of_succ_lt (after_trial .sleeper))⟩,
    human _ (.inl rfl), ordinary _ (.inl rfl)⟩

theorem member (i : Conditions) (on : i.connection) : (model i).belongsNow .retained .sleeper .son 2 :=
  ⟨.inl rfl, rfl, .inl (Nat.le_refl _), on⟩

theorem returned (k : Path) (ne : k ≠ .quiet) (g : back k) :
    Return base .sleeper .son 2 5 R k 3 4 :=
  ⟨⟨trivial, Nat.lt_succ_self 2, after_trial .sleeper, ⟨Nat.le_succ_of_le (Nat.le_succ 1), Nat.le_of_lt (after_trial .sleeper)⟩,
    ⟨.inl rfl, rfl⟩, ⟨.inl rfl, rfl, ne⟩⟩, Nat.lt_succ_self 3,
    ⟨.inr (Nat.lt_succ_of_lt (Nat.lt_succ_self 2)), .inr (Nat.lt_succ_self 4),
      Nat.le_succ_of_le (Nat.le_succ_of_le (Nat.le_succ 1)), Nat.le_of_lt (Nat.lt_succ_self 4)⟩,
    ⟨⟨.inl rfl, rfl, ne⟩, g, rfl⟩, ⟨.inl rfl, rfl, g, rfl⟩⟩

theorem returnTrust : ∀ k x i, base.allowed k → base.returnsTo k x .son i → base.faith k x .son i := by
  intro k x i _ a
  refine ⟨a.1, a.2.1, .inr ?_⟩
  rw [a.2.2.2]
  exact a.2.2.1.elim (fun eq => .inr (.inl eq))
    (fun al => al.elim (fun eq => .inr (.inr (.inl ⟨eq,Nat.le_refl _⟩))) (fun eq => .inr (.inr (.inr ⟨eq,rfl⟩))))

theorem integration :
    SanctificationConfession C J S 0 .sleeper ∧
    RegenerationIndwellingConfession (model normal) R .retained .sleeper .son .spirit 2 ∧
    PerseveranceConfession base .sleeper .son 2 5 R ∧
    PersonalAid (model normal) .retained .sleeper .son .spirit 2 ∧
    PersonalAid (model normal) .restored .sleeper .son .spirit 4 ∧
    base.forgiven .restored .sleeper .son 3 4 :=
  integrated_renewal_and_pardon (accepted _ (.inl rfl))
    (show Scripture.Sanctification.SanctificationPremises F from ⟨trivial,trivial,trivial,trivial,trivial,trivial⟩)
    renewed (horizon _ (.inl rfl)) commonTexts (bridgeFor _) (human _ (.inl rfl)) (ordinary _ (.inl rfl))
    origin residence bridge maps returnTrust (returned .restored (fun eq => by cases eq) (.inr (.inl rfl)))



open TheoLib.Scripture.SpiritBaptismTongues

def book (on : Passage → Prop) : Testimony world.Person :=
  ⟨.father,.son,.spirit,fun q f c e => f = .father ∧ c = .son ∧ e = .spirit ∧ on q⟩

abbrev yes := book (fun _ => True)

theorem biblical (q : Passage) : Reading yes q :=
  meaning_of_passage yes (fun _ => ⟨rfl,rfl,rfl,trivial⟩) q

structure Gates where
  inclusion : Prop := True
  preparation : Prop := True
  grant : Prop := True
  reading : Passage → Prop := fun _ => True

noncomputable def church (g : Gates) : BodyLife.{0,0,0,0} (model normal) where
  Body := Bool
  Gift := Bool
  church := true
  ofChrist k c := k = true ∧ c = .son ∧ g.reading .service
  joins h x u k t := (model normal).belongsNow h x .son t ∧ u = .spirit ∧
    k = true ∧ g.inclusion ∧ g.reading .body
  member h x k t := (model normal).belongsNow h x .son t ∧ k = true ∧ g.inclusion ∧ g.reading .body
  able h x k t := (model normal).empowersService h .spirit x t ∧ k = true ∧
    g.preparation ∧ g.reading .service
  serves _ _ _ _ := False
  gives h u x _ t := (model normal).belongsNow h x .son t ∧ u = .spirit ∧ g.grant ∧ g.reading .variety
  usefulFor _ k := k = true ∧ g.reading .stewardship
  exercises _ _ _ _ := False
  tongues := true

noncomputable abbrev U := church {}

theorem connect : Alignment yes readingsOK := ⟨rfl,rfl,rfl⟩

theorem rules : Participation U yes where
  body := fun _ => ⟨rfl,rfl,trivial⟩
  unite := fun _ _ _ _ _ f => ⟨f,rfl,rfl,trivial,trivial⟩
  place := fun _ _ _ _ e => ⟨e.1,e.2.2⟩
  use := fun _ _ _ _ _ _ e => ⟨e,rfl,trivial,trivial⟩

theorem service :
    BodyService U .retained .sleeper .son .spirit 2 :=
  one_body_and_service_of_belonging bridge.names residence bridge.adoption bridge.personal
    recipient (member _ trivial) connect (biblical .body) (biblical .service) rules


open TheoLib.Ecclesiology TheoLib.Scripture.ChurchAndLocalAssembly

def readingSet (s : ReadingKey → Prop) : ChurchText world.Person :=
  ⟨.son,.spirit,fun _ => True,fun q c e => c = .son ∧ e = .spirit ∧ s q⟩

abbrev K := readingSet (fun _ => True)
theorem readingOf (q : ReadingKey) : Interpreted K q := ⟨trivial,rfl,rfl,trivial⟩
theorem same : Names K yes := ⟨rfl,rfl⟩
theorem basic : LocalTexts K := ⟨readingOf _,readingOf _,readingOf _⟩

noncomputable abbrev speaking : Speech U where
  Act := Nat
  Meeting := Nat
  speaker _ := .sleeper
  source _ := .spirit
  date i := i
  occurs h i := h = .retained ∧ i = 2
  assembly _ := true
  addressed i r := i = r
  interpreter _ _ := False
  translates _ _ _ := False
  turn i := i
  privatePrayer i := i = 3
  understood _ _ := False
  loving _ := False
  edifies _ _ := False
  signToVisitor _ := True
  ministry _ := False

def bound (p : Person) (v : Bool) :=
  (v = true ∧ faithful p) ∨ (v = false ∧ p = .living)

structure Access where
  head : Prop := True
  represents : Prop := True
  prepare : Prop := True
  practice : Prop := True
  authorize : Prop := False

noncomputable abbrev parish (z : Access) : LocalChurch speaking where
  Community := Bool
  host r := r == 2
  time r := r
  held _ r := r = 2 ∨ r = 3
  attends h p r := p = .sleeper ∨ p = .outsider ∨ (p = .living ∧ (r = 3 ∨ (h = .quiet ∧ r = 2)))
  recognized _ _ _ := True
  manifests _ _ u _ := u = true ∧ z.represents
  attached _ p g _ := bound p g
  received _ p g t := p = .sleeper ∧ g = true ∧ t = 1
  onRoll _ p g t := p = .sleeper ∧ g = true ∧ t ≤ 4
  hears _ x r := faithful x ∧ r = 2
  worships _ x r := faithful x ∧ r = 2
  wordAim _ i := i = 2 ∨ i = 3
  worshipAim _ i := i = 2 ∨ i = 3
  head k c := k = true ∧ c = .son ∧ z.head
  publicOffice _ p _ _ := p = .sleeper ∧ z.authorize
  localAbility h p g t := U.able h p U.church t ∧ bound p g ∧ z.prepare
  regularWorship _ p g := bound p g ∧ z.practice
  buildingAim _ i r := i = r
  inside _ p g _ := bound p g
  leader _ p g _ := p = .sleeper ∧ g = true

noncomputable abbrev G := parish {}

theorem links : LocalRule G K where
  headship := fun _ v => ⟨v.1,v.2.1,trivial⟩
  manifest := fun _ _ _ _ _ y => ⟨y.1,trivial⟩
  equip := fun _ _ _ _ _ _ l _ u => ⟨u,l,trivial⟩

theorem home : LocalService G .retained .sleeper .son .spirit true 2 :=
  local_service_of_belonging bridge.names residence bridge.adoption bridge.personal
    recipient (member _ trivial) connect (biblical .body) (biblical .service) rules
    same basic links trivial (.inl ⟨rfl,.inl rfl⟩)

theorem event : Gathering G .retained true 2 2 := ⟨trivial,.inl rfl,rfl,rfl,trivial,rfl⟩
theorem livingAt (k : Path) (t : Nat) (pos : 1 ≤ t) (lt : t ≤ 4) :
    RecipientAt base k .living t :=
  ⟨trivial,⟨pos,Nat.le_trans lt (Nat.le_of_lt (life_order .living))⟩,
    human _ (.inr rfl),ordinary _ (.inr rfl)⟩

theorem other_community :
    true ≠ false ∧ ∃ g, U.member .retained .sleeper g 2 ∧ U.member .retained .living g 2 := by
  have f : faithful .living := .inr rfl
  have z := local_service_of_belonging bridge.names residence bridge.adoption bridge.personal
    (livingAt .retained 2 (Nat.le_succ 1) (Nat.le_succ_of_le (Nat.le_succ 2)))
    ⟨f,rfl,.inl (Nat.le_refl _),trivial⟩ connect (biblical .body) (biblical .service) rules
    same basic links (g := false) trivial (.inr ⟨rfl,rfl⟩)
  exact two_communities_one_body home z (fun e => by cases e)

structure Facets where
  concern : Prop := True
  trained : Prop := True
  knows : Prop := True
  openDoor : Prop := True
  done : Prop := False
  effect : Prop := False
  mutualRule : Prop := True
  loveRule : Prop := True
  comfortRule : Prop := True
  sense : ReadingKey → Prop := fun _ => True

def bond (i : Facets) (s q : Person) (g : Bool) :=
  s = .sleeper ∧ q = .living ∧ g = true ∧ i.concern

def need (i : Facets) (s q : Person) (t : Nat) :=
  s = .sleeper ∧ q = .living ∧ 2 ≤ t ∧ i.knows

def readyFor (i : Facets) (s : Person) (f : Bool) (q : Person) :=
  s = .sleeper ∧ (f = false ∨ f = true) ∧ q = .living ∧ i.trained

def occasion (i : Facets) (s q : Person) (g : Bool) (t : Nat) :=
  s = .sleeper ∧ q = .living ∧ g = true ∧ (t = 2 ∨ t = 4) ∧ i.openDoor

def serveDue (i : Facets) (s q : Person) (g : Bool) :=
  bound s g ∧ bond i s q g ∧ s ≠ q ∧ i.mutualRule ∧ i.sense .mutual

def intention (i : Facets) (k : Path) (s q : Person) (t : Nat) :=
  ∃ d f, serveDue i s q d ∧ G.localAbility k s d t ∧ U.gives k .spirit s f t ∧
    U.usefulFor f true ∧ i.loveRule ∧ i.sense .entrusted

def charge (i : Facets) (k : Path) (g : Bool) (t : Nat) (s q : Person) :=
  intention i k s q t ∧ (∃ f, readyFor i s f q) ∧ need i s q t ∧ occasion i s q g t ∧
    i.comfortRule ∧ i.sense .comfort

noncomputable abbrev ministry (i : Facets) : Care G where
  due k g t s q task := match task with
    | .assemble => bound s g
    | .care => serveDue i s q g
    | .comfort => charge i k g t s q
    | .support => q = .living
    | .warn => q = .outsider
    | .contribute => s = .living
    | .waitForOthers => s ≠ q
  responsible _ s q g _ := bond i s q g
  knownLow _ s q t := need i s q t
  weak _ x _ := x = .living
  disorderly _ x _ := x = .outsider
  suitable _ s f q _ := readyFor i s f q
  opportunity _ s q g t := occasion i s q g t
  encourages _ s q t := s = .sleeper ∧ q = .living ∧ t = 4 ∧ i.done
  benefits _ s q t := s = .sleeper ∧ q = .living ∧ t = 4 ∧ i.done ∧ i.effect
  forLove k s q t := intention i k s q t
  impeded _ y t := y = .living ∧ t = 2
  abandoned _ y _ := y = .outsider
  atHome _ y t := y = .living ∧ t = 4
  humiliated _ y r := y = .living ∧ r = 2
  divisions _ r := r = 2

noncomputable abbrev D := ministry {}

theorem assign (i : Facets) (a : i.mutualRule) (b : i.loveRule) (c : i.comfortRule) :
    Exhortation (ministry i) (readingSet i.sense) where
  reciprocal := fun v _ _ _ _ _ l u ne => ⟨l,u,ne,a,v.2.2⟩
  entrust := fun v _ d _ _ _ f o ab give valid => ⟨d,f,o,ab,give,valid,b,v.2.2⟩
  console := fun v _ _ _ _ _ f love fit n time => ⟨love,⟨f,fit⟩,n,time,c,v.2.2⟩

theorem gifts (h : Path) (t : Nat) : GiftUse U yes h t :=
  ⟨biblical _,biblical _,fun _ _ m => ⟨false,m.1,rfl,trivial,trivial⟩,
    fun _ _ _ _ => ⟨rfl,trivial⟩⟩

theorem chance (k : Path) (m : Nat) (whenReady : m = 2 ∨ m = 4) :
    Opportunity D k true .sleeper .living m := by
  have early : 2 ≤ m := whenReady.elim (fun e => e.symm ▸ Nat.le_refl 2)
    (fun e => e.symm ▸ Nat.le_succ_of_le (Nat.le_succ 2))
  have before : m ≤ 4 := whenReady.elim (fun e => e.symm ▸ Nat.le_succ_of_le (Nat.le_succ 2))
    (fun e => e.symm ▸ Nat.le_refl 4)
  exact ⟨(fun e => by cases e),livingAt k m (Nat.le_trans (Nat.le_succ 1) early) before,
    ⟨rfl,rfl,rfl,trivial⟩,⟨rfl,rfl,early,trivial⟩,rfl,rfl,rfl,whenReady,trivial⟩

theorem fits {k : Path} {m : Nat} (f : Bool) (_ : U.gives k .spirit .sleeper f m)
    (_ : U.usefulFor f U.church) : D.suitable k .sleeper f .living m := by
  cases f
  · exact ⟨rfl,.inl rfl,rfl,trivial⟩
  · exact ⟨rfl,.inr rfl,rfl,trivial⟩

theorem in_meeting : Encouragement D .retained true .sleeper .living 2 :=
  encouragement_due home same (gifts _ _) (readingOf _) (readingOf _) (readingOf _) (assign {} trivial trivial trivial)
    (chance _ _ (.inl rfl)) fits

theorem restoration :
    RegeneratedBy (model normal) R .retained .sleeper .son .spirit 2 ∧
    PersonalAid (model normal) .restored .sleeper .son .spirit 4 ∧
    LocalService G .restored .sleeper .son .spirit true 4 ∧
    Encouragement D .restored true .sleeper .living 4 ∧
    S.servesNeighborInLove .sleeper .son := by
  have ret := returned .restored (fun e => by cases e) (.inr (.inl rfl))
  have f := returnTrust _ _ _ trivial ret.trust
  exact integrated_local_encouragement integration.1
    (fun _ => integration.2.2.1.faith) recipient origin residence bridge maps integration.2.2.1
    ⟨trivial,ret.withinLife.2.2,human _ (.inl rfl),ordinary _ (.inl rfl)⟩ ret.withinLife f
    connect (biblical .body) (biblical .service) rules same basic links trivial
    (.inl ⟨rfl,.inl rfl⟩) (gifts _ _) (readingOf _) (readingOf _) (readingOf _) (assign {} trivial trivial trivial)
    (chance _ _ (.inr rfl)) fits ⟨.inl rfl,rfl⟩

theorem later_home :
    G.held .retained 2 ∧ G.attends .retained .sleeper 2 ∧ D.impeded .retained .living 2 ∧
    ¬ Present G .retained .living 2 ∧ Encouragement D .retained true .sleeper .living 4 := by
  have trust : base.faith .retained .sleeper .son 4 :=
    returnTrust _ _ _ trivial (returned .retained (fun e => by cases e) (.inl rfl)).trust
  have ok : RecipientAt base .retained .sleeper 4 :=
    ⟨trivial,(returned .retained (fun e => by cases e) (.inl rfl)).withinLife.2.2,
      human _ (.inl rfl),ordinary _ (.inl rfl)⟩
  exact visit_after_meeting (R := R) (D := D) (p := Person.living) (t := 4) home event
    ⟨.inl rfl,.inl rfl⟩ ⟨rfl,rfl⟩
    (fun a => a.elim (fun m => by cases m) (fun m => m.elim (fun q => by cases q) (fun q => q.2.elim (Nat.ne_of_lt (Nat.lt_succ_self 2)) (fun u => by cases u.1))))
    (Nat.le_succ 3) ⟨rfl,rfl⟩
    (fun _ _ link => local_service_of_belonging bridge.names residence bridge.adoption bridge.personal
      ok (maps.exercise _ _ _ ok trust) connect (biblical .body) (biblical .service)
      rules same basic links trivial link)
    (fun localAt _ => encouragement_due localAt same (gifts _ _) (readingOf _) (readingOf _) (readingOf _)
      (assign {} trivial trivial trivial) (chance _ _ (.inr rfl)) fits)

theorem obligation_can_be_broken :
    D.due .retained true 2 .sleeper .living .comfort ∧ ¬ D.encourages .retained .sleeper .living 2 :=
  service_and_omission in_meeting (fun f => f.2.2.2)

theorem effect_is_open (outcome : Prop) :
    let w := ministry { done := True, effect := outcome }
    w.due .restored true 4 .sleeper .living .comfort ∧ w.encourages .restored .sleeper .living 4 ∧
    (w.benefits .restored .sleeper .living 4 ↔ outcome) :=
  ⟨restoration.2.2.2.1.obligation,⟨rfl,rfl,rfl,trivial⟩,fun f => f.2.2.2.2,
    fun f => ⟨rfl,rfl,rfl,trivial,f⟩⟩

theorem interruption :
    ¬ LocalService G .restored .sleeper .son .spirit true 3 ∧
    ¬ LocalService G .abandoned .sleeper .son .spirit true 4 ∧
    G.attached .abandoned .sleeper true 4 := by
  refine ⟨?_,?_,.inl ⟨rfl,.inl rfl⟩⟩
  · intro z
    rcases z.previous.home.member.2.2.1 with e | e | e | e | e
    · exact Nat.not_succ_le_self 2 e
    · cases e
    · cases e
    · exact Nat.not_succ_le_self 3 e.2
    · cases e.1
  · intro z
    rcases z.previous.home.member.2.2.1 with e | e | e | e | e
    · exact Nat.not_succ_le_self 2 (Nat.le_trans (Nat.le_succ 3) e)
    · cases e
    · cases e
    · cases e.1
    · cases e.1

theorem different_relations :
    (Present G .retained .outsider 2 ∧ ¬ G.attached .retained .outsider true 2 ∧
      ¬ U.member .retained .outsider U.church 2 ∧ G.attached .retained .living true 2 ∧
      ¬ G.onRoll .retained .living true 2 ∧ ¬ Present G .retained .sleeper 5) := by
  refine ⟨⟨.inl rfl,.inr (.inl rfl)⟩,?_,?_,.inl ⟨rfl,.inr rfl⟩,
    (fun z => by cases z.1),fun z => z.1.elim (fun e => Nat.ne_of_lt (Nat.le_succ_of_le (Nat.le_succ 3) : 2 < 5) e.symm) (fun e => Nat.ne_of_lt (Nat.le_succ 4 : 3 < 5) e.symm)⟩
  · rintro (⟨_,f⟩ | l)
    · cases f with
      | inl e => cases e
      | inr e => cases e
    · cases l.1
  · rintro ⟨⟨f,_⟩,_⟩
    cases f with
    | inl e => cases e
    | inr e => cases e

theorem visitor :
    Present G .retained .living 3 ∧ G.attached .retained .living false 3 ∧
    ¬ G.onRoll .retained .living false 3 ∧
    G.received .retained .sleeper true 1 ∧ ¬ G.onRoll .retained .sleeper true 5 ∧
    ¬ G.publicOffice .retained .sleeper true 2 :=
  ⟨⟨.inr rfl,.inr (.inr ⟨rfl,.inl rfl⟩)⟩,.inr ⟨rfl,rfl⟩,(fun e => by cases e.1),
    ⟨rfl,rfl,rfl⟩,(fun f => Nat.not_succ_le_self 4 f.2.2),fun e => e.2⟩

-- The code of obligations contains only the duties generated by the relevant
-- rules. It is independent of whether any issued message was understood.
inductive Required : Prop → Prop where
  | render (k : Path) (i r : Nat) : Message speaking k i r →
      Required (∃ p, speaking.interpreter r p ∧ speaking.translates p i r)
  | stop (k : Path) (p : Person) (r : Nat) : p = .sleeper → r = 2 →
      Required (Silent speaking k p r ∧ faithful p)
  | love (k : Path) (i r : Nat) : Message speaking k i r → Required (speaking.loving i)
  | aim (k : Path) (i r : Nat) : Message speaking k i r → Required (speaking.edifies i r)
  | freedom : Required (¬ False)

noncomputable def policy : Discipline speaking yes where
  ought := Required
  called x r := x = .sleeper ∧ r = 2
  inward x _ := faithful x
  blanketBan _ := False
  meaning := fun _ => Required.render
  quiet := fun _ k p q f _ => Required.stop k p q f.1 f.2
  charity := fun _ => Required.love
  build := fun _ => Required.aim
  liberty := fun _ _ => Required.freedom

theorem public_failure :
    G.buildingAim .retained 2 2 ∧ policy.ought (Silent speaking .retained .sleeper 2 ∧
      policy.inward .sleeper 2) ∧ ∃ q : Prop, policy.ought q ∧ ¬ q :=
  public_service_with_order (i := (2 : Nat)) (K := K) event ⟨.inl rfl,.inl rfl⟩ home
    ⟨⟨rfl,rfl⟩,rfl⟩ rfl rfl rfl policy (biblical _) (biblical _) (biblical _)
    (readingOf .gathering) ⟨rfl,rfl⟩ (fun m => m.elim fun _ f => f)
    (fun _ _ _ t _ _ => t)

theorem speech_controls :
    speaking.privatePrayer (3 : Nat) ∧ ¬ Message speaking .retained 3 2 ∧
    ¬ Message speaking .abandoned 2 2 ∧ ¬ Message speaking .retained 2 3 ∧
    G.buildingAim .retained 2 2 ∧ ¬ speaking.edifies (2 : Nat) (2 : Nat) ∧
    ¬ G.publicOffice .retained .sleeper true 2 :=
  ⟨rfl, (fun f => Nat.ne_of_lt (Nat.lt_succ_self 2) f.2.symm),(fun f => by cases f.1.1),
    (fun f => Nat.ne_of_lt (Nat.lt_succ_self 2) f.2),public_failure.1,fun n => n,fun o => o.2⟩

theorem visitor_and_guide :
    G.inside .retained .sleeper true 2 ∧ ¬ G.inside .retained .outsider true 2 := by
  refine distinct_scopes (readingOf .inside) (readingOf .guides) (fun y => y = Person.outsider) rfl
    ?_ (fun _ u => .inl ⟨u.2,.inl u.1⟩) ⟨rfl,rfl⟩
  rintro _ y rfl (⟨_,e⟩ | f)
  · cases e with
    | inl h => cases h
    | inr h => cases h
  · cases f.1

theorem shares_despite_division :
    G.recognized .retained true 2 ∧ G.held .retained 2 ∧ D.divisions .retained 2 ∧
    D.humiliated .retained .living 2 :=
  faulty_meeting event (readingOf .poor) (fun _ => ⟨rfl,rfl,rfl⟩)

noncomputable def jerusalem : Purpose G where
  recorded _ r := r = 1
  apostolic _ r := r = 1
  prayers _ r := r = 1
  sharing _ r := r = 1
  bread _ r := r = 1
  added _ r x := x = .sleeper ∧ r = 1
  welcomed _ r x := x = .sleeper ∧ r = 1
  baptized _ r x := x = .sleeper ∧ r = 1
  care _ r := r = 1

theorem meeting_aims :
    Jerusalem jerusalem .retained 1 .sleeper ∧ G.wordAim .retained 2 ∧ G.worshipAim .retained 2 :=
  aims_of_meeting (J := jerusalem) (k := Path.retained) (i := (1 : Nat)) (y := Person.sleeper)
    (readingOf .jerusalem) (fun _ => ⟨⟨rfl,rfl⟩,⟨rfl,rfl⟩,⟨rfl,rfl⟩,rfl,rfl,rfl,rfl,rfl⟩)
    rfl rfl (fun _ _ meeting => ⟨meeting.occurred,meeting.occurred⟩) event

theorem worship_continues :
    D.due .retained true 2 .living .living .assemble ∧ ¬ D.abandoned .retained .living true :=
  ordinary_gathering (readingOf .assemble) (fun _ x => x) (.inl ⟨rfl,.inr rfl⟩)
    ⟨rfl,rfl⟩ (fun _ e => by cases e)

theorem fewer_premises (i : Facets)
    (lost : ¬ (i.concern ∧ i.trained ∧ i.knows ∧ i.openDoor ∧ i.mutualRule ∧
      i.loveRule ∧ i.comfortRule ∧ i.sense .mutual ∧ i.sense .entrusted ∧ i.sense .comfort)) :
    BodyService U .retained .sleeper .son .spirit 2 ∧
    ¬ (ministry i).due .retained true 2 .sleeper .living .comfort := by
  refine ⟨service,?_⟩
  rintro ⟨⟨_,_,care,_,_,_,love,st⟩,⟨_,fit⟩,f,o,c,r⟩
  exact lost ⟨care.2.1.2.2.2,fit.2.2.2,f.2.2.2,o.2.2.2.2,care.2.2.2.1,love,c,care.2.2.2.2,st,r⟩

theorem affected_only (i : Facets) (adj : i.concern) (general : i.mutualRule)
    (readable : i.sense .mutual)
    (missing : ¬ i.trained ∨ ¬ i.knows ∨ ¬ i.openDoor ∨ ¬ i.comfortRule) :
    (ministry i).due .retained true 2 .sleeper .living .care ∧
    ¬ (ministry i).due .retained true 2 .sleeper .living .comfort := by
  refine ⟨⟨home.link,⟨rfl,rfl,rfl,adj⟩,(fun e => by cases e),general,readable⟩,
    (fewer_premises i ?_).2⟩
  intro t
  exact missing.elim (fun a => a t.2.1) (fun b => b.elim (fun a => a t.2.2.1)
    (fun d => d.elim (fun a => a t.2.2.2.1) (fun a => a t.2.2.2.2.2.2.1)))

theorem isolated_transfer :
    U.able .retained .sleeper U.church 2 ∧
    ¬ (parish { prepare := False }).localAbility .retained .sleeper true 2 ∧
    ¬ (parish { head := False }).head U.church .son ∧
    ¬ (parish { represents := False }).manifests .retained true U.church 2 ∧
    ¬ LocalService G .retained .sleeper .son .spirit false 2 ∧
    ¬ Gathering G .retained true 3 2 ∧ ¬ Gathering G .retained false 2 2 :=
  ⟨service.ready,(fun a => a.2.2),(fun f => f.2.2),(fun e => e.2),
   (fun e => e.link.elim (fun y => Bool.false_ne_true y.1) (fun y => by cases y.2)),(fun e => Nat.ne_of_lt (Nat.lt_succ_self 2) e.date.symm),fun e => Bool.false_ne_true e.location.symm⟩

theorem independent_inputs (q : ReadingKey) :
    let wrong := readingSet (fun r => r ≠ q)
    (scripture wrong).affirmed q ∧ ¬ Interpreted wrong q ∧
    (∀ a, a ≠ q → Interpreted wrong a) ∧
    LocalService G .retained .sleeper .son .spirit true 2 :=
  ⟨trivial,(fun z => z.2.2.2 rfl),(fun _ ne => ⟨trivial,rfl,rfl,ne⟩),home⟩

theorem links_in_time :
    G.onRoll .retained .sleeper true 2 ∧ G.attached .retained .sleeper true 2 ∧
    G.attached .retained .living true 2 ∧ ¬ Present G .retained .living 2 ∧
    ¬ D.abandoned .retained .living true ∧ ¬ G.held .retained 5 :=
  ⟨⟨rfl,rfl,Nat.le_succ_of_le (Nat.le_succ 2)⟩,home.link,.inl ⟨rfl,.inr rfl⟩,
    later_home.2.2.2.1,worship_continues.2,fun f => f.elim
    (fun e => Nat.ne_of_lt (Nat.le_succ_of_le (Nat.le_succ 3) : 2 < 5) e.symm)
    (fun e => Nat.ne_of_lt (Nat.le_succ 4 : 3 < 5) e.symm)⟩

theorem all_missing :
    let test := fun i : Facets => ¬ (ministry i).due .retained true 2 .sleeper .living .comfort
    test { concern := False } ∧ test { trained := False } ∧ test { knows := False } ∧
    test { openDoor := False } ∧ test { mutualRule := False } ∧ test { loveRule := False } ∧
    test { comfortRule := False } ∧ test { sense := fun q => q ≠ .mutual } ∧
    test { sense := fun q => q ≠ .entrusted } ∧ test { sense := fun q => q ≠ .comfort } := by
  intro test
  refine ⟨(fewer_premises { concern := False } (fun e => e.1)).2,(fewer_premises { trained := False } (fun e => e.2.1)).2,
    (fewer_premises { knows := False } (fun e => e.2.2.1)).2,(fewer_premises { openDoor := False } (fun e => e.2.2.2.1)).2,
    (fewer_premises { mutualRule := False } (fun e => e.2.2.2.2.1)).2,(fewer_premises { loveRule := False } (fun e => e.2.2.2.2.2.1)).2,
    (fewer_premises { comfortRule := False } (fun e => e.2.2.2.2.2.2.1)).2,
    (fewer_premises { sense := fun q => q ≠ .mutual } (fun e => e.2.2.2.2.2.2.2.1 rfl)).2,
    (fewer_premises { sense := fun q => q ≠ .entrusted } (fun e => e.2.2.2.2.2.2.2.2.1 rfl)).2,
    (fewer_premises { sense := fun q => q ≠ .comfort } (fun e => e.2.2.2.2.2.2.2.2.2 rfl)).2⟩

theorem mismatched :
    ¬ Names (show ChurchText world.Person from { K with christ := Person.outsider }) yes ∧
    ¬ Names (show ChurchText world.Person from { K with spirit := Person.father }) yes ∧
    ¬ G.manifests .retained true false 2 ∧
    ¬ LocalService G .retained .sleeper .son .spirit true 6 ∧
    ¬ G.publicOffice .retained .living false 3 :=
  ⟨(fun i => by cases i.christ),(fun i => by cases i.spirit),(fun i => by cases i.1),
   (fun i => Nat.not_succ_le_self 5 i.previous.home.recipient.alive.2),fun i => by cases i.1⟩

theorem household_is_personal :
    Encouragement D .retained true .sleeper .living 4 ∧ ¬ D.knownLow .retained .living .sleeper 4 ∧
    D.weak .retained .living 4 ∧ ¬ D.disorderly .retained .living 4 ∧
    ¬ D.due .retained true 4 .sleeper .living .warn ∧
    D.due .retained true 4 .sleeper .living .support :=
  ⟨later_home.2.2.2.2,(fun a => by cases a.1),rfl,(fun z => by cases z),(fun e => by cases e),rfl⟩

theorem explicit_local_address : Gathering G .retained true 2 2 :=
  local_address (readingOf .corinth) same (c := Person.son) (E := Person.spirit)
    rfl rfl (fun _ => trivial) trivial (.inl rfl) rfl rfl rfl

theorem concrete_meeting_duty :
    speaking.assembly (2 : Nat) = U.church ∧ G.attends .quiet .living 2 ∧
    G.attends .quiet .sleeper 2 ∧ Encouragement D .quiet true .sleeper .living 2 := by
  have aid : Opportunity D .quiet true .sleeper .living 2 := chance _ _ (.inl rfl)
  have actual : G.attends .quiet .living 2 := .inr (.inr ⟨rfl,.inr ⟨rfl,rfl⟩⟩)
  have ok : RecipientAt base .quiet .sleeper 2 :=
    ⟨trivial,recipient.alive,human _ (.inl rfl),ordinary _ (.inl rfl)⟩
  have inTown : LocalService G .quiet .sleeper .son .spirit true 2 :=
    local_service_of_belonging bridge.names residence bridge.adoption bridge.personal
      ok ⟨.inl rfl,rfl,.inl (Nat.le_refl _),trivial⟩ connect (biblical .body) (biblical .service) rules same basic links
      trivial (.inl ⟨rfl,.inl rfl⟩)
  exact meeting_encouragement
    ⟨⟨trivial,.inl rfl,rfl,rfl,trivial,rfl⟩,⟨.inl rfl,.inl rfl⟩,⟨.inl rfl,actual⟩,aid⟩ inTown same
    (gifts _ _) (readingOf _) (readingOf _) (readingOf _) (assign {} trivial trivial trivial) fits

theorem order_and_private :
    (¬ ∃ w, speaking.interpreter (2 : Nat) w) ∧
    ¬ Message speaking .retained (3 : Nat) (2 : Nat) ∧
    speaking.privatePrayer (3 : Nat) ∧
    ¬ (∃ w, speaking.interpreter (2 : Nat) w ∧ speaking.translates w (2 : Nat) (2 : Nat)) :=
  ⟨(fun f => f.elim fun _ r => r),speech_controls.2.1,rfl,fun f => f.elim fun _ r => r.1⟩

theorem no_rendering :
    ∃ q : Prop, policy.ought q ∧ ¬ q :=
  disclosure_without_translation policy (biblical .meaning)
    (show Message speaking .retained (2 : Nat) (2 : Nat) from ⟨⟨rfl,rfl⟩,rfl⟩)
    (fun _ _ h => h)

theorem different_needs :
    D.due .retained true 4 .sleeper .living .support ∧
    D.due .retained true 4 .sleeper .outsider .warn ∧
    ¬ D.due .retained true 4 .sleeper .outsider .comfort := by
  have f : ∀ y, (D.weak .retained y 4 → D.due .retained true 4 .sleeper y .support) ∧
      (D.disorderly .retained y 4 → D.due .retained true 4 .sleeper y .warn) :=
    fun _ => ⟨id,id⟩
  exact ⟨(appropriate_response (readingOf .comfort) (fun _ => f _) (.inl rfl)).resolve_right
      (fun e => by cases e),
    (appropriate_response (readingOf .comfort) (fun _ => f _) (.inr rfl)).resolve_left
      (fun e => by cases e),fun e => by cases e.2.2.1.2.1⟩

theorem known_member_no_role :
    U.member .retained .sleeper true 2 ∧ G.localAbility .retained .sleeper true 2 ∧
    ¬ G.publicOffice .retained .sleeper true 2 ∧
    ¬ G.attached .retained .sleeper false 2 ∧
    G.regularWorship .retained .living false :=
  ⟨service.part,home.canHelp,(fun e => e.2),fun e => e.elim (fun f => Bool.false_ne_true f.1) (fun f => by cases f.2),.inr ⟨rfl,rfl⟩,trivial⟩

theorem blocked_service :
    (ministry { trained := False }).due .retained true 2 .sleeper .living .care ∧
    ¬ (ministry { trained := False }).due .retained true 2 .sleeper .living .comfort ∧
    D.due .retained true 2 .living .living .assemble :=
  let z := affected_only { trained := False } trivial trivial trivial (.inl id)
  ⟨z.1,z.2,worship_continues.1⟩

-- Audit
end TheoLib.Tests.LocalCare

#print axioms TheoLib.Ecclesiology.apply_local
#print axioms TheoLib.Ecclesiology.local_service_of_belonging
#print axioms TheoLib.Ecclesiology.two_communities_one_body
#print axioms TheoLib.Ecclesiology.aims_of_meeting
#print axioms TheoLib.Ecclesiology.distinct_scopes
#print axioms TheoLib.Ecclesiology.encouragement_due
#print axioms TheoLib.Ecclesiology.integrated_local_encouragement
#print axioms TheoLib.Ecclesiology.visit_after_meeting
#print axioms TheoLib.Ecclesiology.service_and_omission
#print axioms TheoLib.Ecclesiology.ordinary_gathering
#print axioms TheoLib.Ecclesiology.faulty_meeting
#print axioms TheoLib.Ecclesiology.public_service_with_order
#print axioms TheoLib.Ecclesiology.local_address
#print axioms TheoLib.Ecclesiology.meeting_encouragement
#print axioms TheoLib.Ecclesiology.appropriate_response
#print axioms TheoLib.Ecclesiology.disclosure_without_translation
#print axioms TheoLib.Scripture.ChurchAndLocalAssembly.interpret_at
#print axioms TheoLib.Tests.LocalCare.renewed
#print axioms TheoLib.Tests.LocalCare.accepted
#print axioms TheoLib.Tests.LocalCare.sanctified
#print axioms TheoLib.Tests.LocalCare.readings
#print axioms TheoLib.Tests.LocalCare.commonTexts
#print axioms TheoLib.Tests.LocalCare.life_order
#print axioms TheoLib.Tests.LocalCare.after_trial
#print axioms TheoLib.Tests.LocalCare.horizonFor
#print axioms TheoLib.Tests.LocalCare.commonBridgeFor
#print axioms TheoLib.Tests.LocalCare.bridgeFor
#print axioms TheoLib.Tests.LocalCare.horizon
#print axioms TheoLib.Tests.LocalCare.full_text
#print axioms TheoLib.Tests.LocalCare.identities
#print axioms TheoLib.Tests.LocalCare.origin
#print axioms TheoLib.Tests.LocalCare.residence
#print axioms TheoLib.Tests.LocalCare.retain
#print axioms TheoLib.Tests.LocalCare.bridge
#print axioms TheoLib.Tests.LocalCare.maps
#print axioms TheoLib.Tests.LocalCare.human
#print axioms TheoLib.Tests.LocalCare.ordinary
#print axioms TheoLib.Tests.LocalCare.recipient
#print axioms TheoLib.Tests.LocalCare.member
#print axioms TheoLib.Tests.LocalCare.returned
#print axioms TheoLib.Tests.LocalCare.returnTrust
#print axioms TheoLib.Tests.LocalCare.integration
#print axioms TheoLib.Tests.LocalCare.biblical
#print axioms TheoLib.Tests.LocalCare.connect
#print axioms TheoLib.Tests.LocalCare.rules
#print axioms TheoLib.Tests.LocalCare.service
#print axioms TheoLib.Tests.LocalCare.readingOf
#print axioms TheoLib.Tests.LocalCare.same
#print axioms TheoLib.Tests.LocalCare.basic
#print axioms TheoLib.Tests.LocalCare.links
#print axioms TheoLib.Tests.LocalCare.home
#print axioms TheoLib.Tests.LocalCare.event
#print axioms TheoLib.Tests.LocalCare.livingAt
#print axioms TheoLib.Tests.LocalCare.other_community
#print axioms TheoLib.Tests.LocalCare.assign
#print axioms TheoLib.Tests.LocalCare.gifts
#print axioms TheoLib.Tests.LocalCare.chance
#print axioms TheoLib.Tests.LocalCare.fits
#print axioms TheoLib.Tests.LocalCare.in_meeting
#print axioms TheoLib.Tests.LocalCare.restoration
#print axioms TheoLib.Tests.LocalCare.later_home
#print axioms TheoLib.Tests.LocalCare.obligation_can_be_broken
#print axioms TheoLib.Tests.LocalCare.effect_is_open
#print axioms TheoLib.Tests.LocalCare.interruption
#print axioms TheoLib.Tests.LocalCare.different_relations
#print axioms TheoLib.Tests.LocalCare.visitor
#print axioms TheoLib.Tests.LocalCare.public_failure
#print axioms TheoLib.Tests.LocalCare.speech_controls
#print axioms TheoLib.Tests.LocalCare.visitor_and_guide
#print axioms TheoLib.Tests.LocalCare.shares_despite_division
#print axioms TheoLib.Tests.LocalCare.meeting_aims
#print axioms TheoLib.Tests.LocalCare.worship_continues
#print axioms TheoLib.Tests.LocalCare.fewer_premises
#print axioms TheoLib.Tests.LocalCare.affected_only
#print axioms TheoLib.Tests.LocalCare.isolated_transfer
#print axioms TheoLib.Tests.LocalCare.independent_inputs
#print axioms TheoLib.Tests.LocalCare.links_in_time
#print axioms TheoLib.Tests.LocalCare.all_missing
#print axioms TheoLib.Tests.LocalCare.mismatched
#print axioms TheoLib.Tests.LocalCare.household_is_personal
#print axioms TheoLib.Tests.LocalCare.explicit_local_address
#print axioms TheoLib.Tests.LocalCare.concrete_meeting_duty
#print axioms TheoLib.Tests.LocalCare.order_and_private
#print axioms TheoLib.Tests.LocalCare.no_rendering
#print axioms TheoLib.Tests.LocalCare.different_needs
#print axioms TheoLib.Tests.LocalCare.known_member_no_role
#print axioms TheoLib.Tests.LocalCare.blocked_service
