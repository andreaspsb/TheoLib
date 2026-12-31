import TheoLib.Pneumatology.SpiritBaptismTongues

set_option autoImplicit false

namespace TheoLib.Tests.BodyAndService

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

theorem one_removed (q : Passage) :
    ¬ Reading (book (fun a => a ≠ q)) q ∧ ∀ a, a ≠ q → Reading (book (fun a => a ≠ q)) a :=
  ⟨fun r => r.2.2.2 rfl,fun _ ne => ⟨rfl,rfl,rfl,ne⟩⟩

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

theorem continuing :
    RegeneratedBy (model normal) R .retained .sleeper .son .spirit 2 ∧
    BodyService U .retained .sleeper .son .spirit 2 ∧
    PersonalAid (model normal) .restored .sleeper .son .spirit 4 ∧
    BodyService U .restored .sleeper .son .spirit 4 ∧
    (S.livingFaith .sleeper .son → S.servesNeighborInLove .sleeper .son) := by
  have ret := returned .restored (fun e => by cases e) (.inr (.inl rfl))
  have f := returnTrust _ _ _ trivial ret.trust
  exact integrated_birth_body_and_service integration.1
    (fun _ => integration.2.2.1.faith) recipient origin residence bridge maps integration.2.2.1
    ⟨trivial,ret.withinLife.2.2,human _ (.inl rfl),ordinary _ (.inl rfl)⟩ ret.withinLife f
    connect (biblical .body) (biblical .service) rules

theorem two_people :
    ∃ g, U.member .retained .sleeper g 2 ∧ U.member .retained .living g 2 := by
  have f : faithful .living := .inr rfl
  have ok : RecipientAt base .retained .living 2 :=
    ⟨trivial,⟨Nat.le_succ 1,Nat.le_of_lt (Nat.lt_of_succ_lt (after_trial .living))⟩,
      human _ f,ordinary _ f⟩
  exact same_body service (one_body_and_service_of_belonging bridge.names residence bridge.adoption
    bridge.personal ok ⟨f,rfl,.inl (Nat.le_refl _),trivial⟩ connect (biblical .body) (biblical .service) rules)

theorem gift_for_use :
    (∃ g, U.gives .retained .spirit .sleeper g 2 ∧ U.usefulFor g U.church) ∧
    ¬ U.serves .retained .sleeper U.church 2 :=
  ⟨distributed_for_all (biblical .variety) (biblical .stewardship)
    (fun _ _ m => ⟨false,m.1,rfl,trivial,trivial⟩)
    (fun _ _ _ _ => ⟨rfl,trivial⟩) service.part,fun e => e⟩

theorem no_application :
    (model normal).indwells .retained .spirit .sleeper 2 ∧
    ¬ (church { inclusion := False }).member .retained .sleeper true 2 ∧
    (model normal).empowersService .retained .spirit .sleeper 2 ∧
    ¬ (church { preparation := False }).able .retained .sleeper true 2 ∧
    U.able .retained .sleeper true 2 ∧
    ¬ ∃ g, (church { grant := False }).gives .retained .spirit .sleeper g 2 :=
  ⟨service.home.presence,(fun a => a.2.2.1),service.home.service,(fun a => a.2.2.1),
    service.ready,fun f => f.elim fun _ q => q.2.2.1⟩

theorem absent_readings :
    ¬ (church { reading := fun q => q ≠ .body }).member .retained .sleeper true 2 ∧
    ¬ (church { reading := fun q => q ≠ .service }).able .retained .sleeper true 2 ∧
    ¬ (church { reading := fun q => q ≠ .variety }).gives .retained .spirit .sleeper true 2 ∧
    ¬ (church { reading := fun q => q ≠ .stewardship }).usefulFor true true :=
  ⟨(fun e => e.2.2.2 rfl),(fun e => e.2.2.2 rfl),(fun e => e.2.2.2 rfl),fun e => e.2 rfl⟩

theorem open_duration (b : Nat) :
    ∃ whenDone : Nat → Prop, (∃ t, whenDone t) ∧ whenDone b :=
  ⟨fun t => t = b,future_limit (TM := time) (ceases := fun t => t = b)
    (biblical .endOfGifts) (fun _ => ⟨b,rfl⟩),rfl⟩

theorem independent_alignment :
    ¬ Alignment (O := world) { yes with christ := .outsider } readingsOK ∧
    ¬ Alignment (O := world) { yes with spirit := .father } readingsOK ∧
    ¬ Alignment (O := world) { yes with father := .spirit } readingsOK :=
  ⟨(fun e => by cases e.son),(fun e => by cases e.spirit),fun e => by cases e.father⟩

theorem service_limits :
    U.member .retained .sleeper true 2 ∧ ¬ U.member .retained .sleeper false 2 ∧
    ¬ U.member .retained .outsider true 2 ∧ ¬ U.joins .retained .sleeper .father true 2 ∧
    ¬ U.ofChrist true .outsider ∧ ¬ U.member .abandoned .sleeper true 4 ∧
    ¬ RecipientAt base .retained .sleeper 6 := by
  refine ⟨service.part,(fun e => by cases e.2.1),?_,(fun e => by cases e.2.1),
    (fun e => by cases e.2.1),?_,fun a => Nat.not_succ_le_self 5 a.alive.2⟩
  · rintro ⟨⟨f,_⟩,_⟩
    cases f with
    | inl e => cases e
    | inr e => cases e
  · intro m
    rcases m.1.2.2.1 with f | f | f | f | f
    · exact Nat.not_succ_le_self 2 (Nat.le_trans (Nat.le_succ 3) f)
    · cases f
    · cases f
    · cases f.1
    · cases f.1

theorem break_and_return :
    BodyService U .restored .sleeper .son .spirit 4 ∧
    ¬ BodyService U .restored .sleeper .son .spirit 3 ∧
    ¬ BodyService U .abandoned .sleeper .son .spirit 4 := by
  refine ⟨continuing.2.2.2.1,?_,fun z => service_limits.2.2.2.2.2.1 z.part⟩
  intro z
  rcases z.home.member.2.2.1 with a | a | a | a | a
  · exact Nat.not_succ_le_self 2 a
  · cases a
  · cases a
  · exact Nat.not_succ_le_self 3 a.2
  · cases a.1

theorem actual_domain :
    BodyService U .retained .sleeper .son .spirit 2 ∧
    ¬ BodyService U .retained .sleeper .outsider .spirit 2 ∧
    ¬ BodyService U .retained .sleeper .son .father 2 ∧
    ¬ BodyService U .retained .outsider .son .spirit 2 ∧
    ¬ BodyService U .retained .sleeper .son .spirit 6 :=
  ⟨service,(fun z => service_limits.2.2.2.2.1 z.lord),
    (fun z => service_limits.2.2.2.1 z.united),(fun z => service_limits.2.2.1 z.part),
    fun z => service_limits.2.2.2.2.2.2 z.home.recipient⟩

theorem after_capacity :
    U.able .retained .sleeper true 2 ∧ ¬ U.serves .retained .sleeper true 2 ∧
    ¬ (∀ p, U.member .retained p true 2 → U.exercises .retained p true 2) :=
  ⟨service.ready,gift_for_use.2,fun g => g _ service.part⟩

-- An individual interpretation can fail even when the biblical attribution remains.
def applied (q : Passage) (r a : Passage → Prop) := Reading (book r) q ∧ a q

theorem separate_application (q : Passage) :
    let on : Passage → Prop := fun _ => True
    let exceptQ := fun a => a ≠ q
    applied q on on ∧ ¬ applied q exceptQ on ∧ ¬ applied q on exceptQ ∧
    ∀ a, a ≠ q → applied a exceptQ on ∧ applied a on exceptQ :=
  ⟨⟨biblical q,trivial⟩,fun f => (one_removed q).1 f.1,fun f => f.2 rfl,
    fun a ne => ⟨⟨(one_removed q).2 a ne,trivial⟩,biblical a,ne⟩⟩

-- Audit
end TheoLib.Tests.BodyAndService

#print axioms TheoLib.Pneumatology.service_of_resident
#print axioms TheoLib.Pneumatology.one_body_and_service_of_belonging
#print axioms TheoLib.Pneumatology.integrated_birth_body_and_service
#print axioms TheoLib.Pneumatology.same_body
#print axioms TheoLib.Pneumatology.distributed_for_all
#print axioms TheoLib.Pneumatology.violation
#print axioms TheoLib.Pneumatology.silence_without_interpreter
#print axioms TheoLib.Pneumatology.no_four
#print axioms TheoLib.Pneumatology.ordered_meeting
#print axioms TheoLib.Pneumatology.charity_and_building
#print axioms TheoLib.Pneumatology.visitor_and_order
#print axioms TheoLib.Pneumatology.future_limit
#print axioms TheoLib.Pneumatology.not_all_possess
#print axioms TheoLib.Scripture.SpiritBaptismTongues.meaning_of_passage
#print axioms TheoLib.Tests.BodyAndService.renewed
#print axioms TheoLib.Tests.BodyAndService.accepted
#print axioms TheoLib.Tests.BodyAndService.sanctified
#print axioms TheoLib.Tests.BodyAndService.readings
#print axioms TheoLib.Tests.BodyAndService.commonTexts
#print axioms TheoLib.Tests.BodyAndService.life_order
#print axioms TheoLib.Tests.BodyAndService.after_trial
#print axioms TheoLib.Tests.BodyAndService.horizonFor
#print axioms TheoLib.Tests.BodyAndService.commonBridgeFor
#print axioms TheoLib.Tests.BodyAndService.bridgeFor
#print axioms TheoLib.Tests.BodyAndService.horizon
#print axioms TheoLib.Tests.BodyAndService.full_text
#print axioms TheoLib.Tests.BodyAndService.identities
#print axioms TheoLib.Tests.BodyAndService.origin
#print axioms TheoLib.Tests.BodyAndService.residence
#print axioms TheoLib.Tests.BodyAndService.retain
#print axioms TheoLib.Tests.BodyAndService.bridge
#print axioms TheoLib.Tests.BodyAndService.maps
#print axioms TheoLib.Tests.BodyAndService.human
#print axioms TheoLib.Tests.BodyAndService.ordinary
#print axioms TheoLib.Tests.BodyAndService.recipient
#print axioms TheoLib.Tests.BodyAndService.member
#print axioms TheoLib.Tests.BodyAndService.returned
#print axioms TheoLib.Tests.BodyAndService.returnTrust
#print axioms TheoLib.Tests.BodyAndService.integration
#print axioms TheoLib.Tests.BodyAndService.biblical
#print axioms TheoLib.Tests.BodyAndService.one_removed
#print axioms TheoLib.Tests.BodyAndService.connect
#print axioms TheoLib.Tests.BodyAndService.rules
#print axioms TheoLib.Tests.BodyAndService.service
#print axioms TheoLib.Tests.BodyAndService.continuing
#print axioms TheoLib.Tests.BodyAndService.two_people
#print axioms TheoLib.Tests.BodyAndService.gift_for_use
#print axioms TheoLib.Tests.BodyAndService.no_application
#print axioms TheoLib.Tests.BodyAndService.absent_readings
#print axioms TheoLib.Tests.BodyAndService.open_duration
#print axioms TheoLib.Tests.BodyAndService.independent_alignment
#print axioms TheoLib.Tests.BodyAndService.service_limits
#print axioms TheoLib.Tests.BodyAndService.break_and_return
#print axioms TheoLib.Tests.BodyAndService.actual_domain
#print axioms TheoLib.Tests.BodyAndService.after_capacity
#print axioms TheoLib.Tests.BodyAndService.separate_application
