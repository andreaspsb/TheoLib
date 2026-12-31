import TheoLib.Pneumatology.RegenerationIndwelling

set_option autoImplicit false

namespace TheoLib.Tests.RegenerationIndwelling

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

theorem via_adoption : (model normal).hasSpirit .retained .sleeper .spirit 2 :=
  spirit_of_belonging_by_adoption bridge.names residence.sending bridge.adoption recipient (member _ trivial)

theorem negative : NegativeTest (model normal) readingsOK T C :=
  ⟨fun _ _ _ _ ok no belongs => no (spirit_of_belonging_by_adoption bridge.names
    residence.sending bridge.adoption ok belongs)⟩

theorem via_negation : (model normal).hasSpirit .retained .sleeper .spirit 2 :=
  spirit_of_belonging_by_contraposition bridge.names residence.belonging negative recipient
    (member _ trivial) (fun _ => ⟨⟨⟨.inl rfl, .inl (Nat.le_refl _), trivial⟩, trivial, trivial⟩, rfl⟩)

theorem logical_cost (all : ∀ q : Prop, ¬ ¬ q → q) (d : Prop) : d ∨ ¬ d :=
  all _ (fun notEither => notEither (.inr (fun a => notEither (.inl a))))

theorem present : RegenerationIndwellingConfession (model normal) R .retained .sleeper .son .spirit 2 :=
  regeneration_and_indwelling_of_belonging origin residence bridge recipient (member _ trivial)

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

theorem integrated_with_risk :
    (model normal).indwells .retained .spirit .sleeper 2 ∧
    (model normal).empowersResistance .retained .spirit .sleeper 2 ∧ S.canResistSin .sleeper ∧
    (∃ k t, Fall base .sleeper 2 5 R k t) ∧
    (model normal).indwells .retained .spirit .sleeper 3 ∧ base.sins .retained .sleeper 3 ∧
    base.forgiven .retained .sleeper .son 3 4 := by
  have s := integration
  have both := living_with_risk (T := T) s.1 s.2.2.1 s.2.1.dwelling
  have danger := (returned .retained (fun e => by cases e) (.inl rfl)).fall
  have during : During base .sleeper 2 5 R 3 :=
    ⟨.inr danger.afterStart, .inr danger.beforeEnd, danger.alive⟩
  have work := aid_during_faith s.2.2.1 bridge.names residence bridge.adoption bridge.personal maps
    (show RecipientAt base .retained .sleeper 3 from ⟨trivial, danger.alive,
      human _ (.inl rfl), ordinary _ (.inl rfl)⟩) during
      ⟨.inl rfl, rfl, .inr (.inr (.inl rfl))⟩
  exact ⟨both.1, both.2.1, both.2.2.1, both.2.2.2, work.resident, danger.sin,
    forgiveness_after_return s.2.2.1 (returned .retained (fun e => by cases e) (.inl rfl))⟩

theorem different_person :
    (model normal).indwells .retained .spirit .living 2 ∧
    ¬ (model normal).indwells .retained .spirit .outsider 2 ∧
    ¬ (model normal).indwells .retained .father .living 2 ∧
    ¬ (model normal).indwells .retained .living .spirit 2 := by
  have n := present.dwelling.presence
  have other : (model normal).indwells .retained .spirit .living 2 :=
    ⟨⟨⟨⟨.inr rfl, n.1.1.1.2.1, trivial⟩, trivial, trivial⟩, trivial, trivial, trivial⟩, rfl⟩
  exact ⟨other, (fun a => a.1.1.1.1.elim (by intro e; cases e) (by intro e; cases e)),
    (fun a => by cases a.2), (fun a => by cases a.2)⟩

theorem no_transfer :
    (model normal).indwells .retained .spirit .sleeper 3 ∧
    ¬ (model normal).indwells .restored .spirit .sleeper 3 ∧
    (model normal).indwells .restored .spirit .sleeper 4 ∧
    ¬ (model normal).newLifeIn .retained .sleeper .son 2 ∧
    (model normal).newLifeIn .retained .sleeper .son 1 ∧
    ¬ RecipientAt base .retained .sleeper 6 := by
  have no : ¬ continues .restored 3 :=
    fun g => g.elim (Nat.not_succ_le_self 2) (fun x => x.elim (fun a => by cases a)
      (fun y => y.elim (fun a => by cases a) (fun z => z.elim
        (fun a => Nat.not_succ_le_self 3 a.2) (fun a => by cases a.1))))
  exact ⟨integrated_with_risk.2.2.2.2.1, (fun h => no h.1.1.1.2.1),
    integration.2.2.2.2.1.resident, (fun h => Nat.ne_of_lt (Nat.lt_succ_self 1) h.2.2.1.symm),
    ⟨.inl rfl, rfl, rfl, trivial, trivial⟩, (fun h => Nat.not_succ_le_self 5 h.alive.2)⟩

theorem no_automatic_end :
    RegenerationIndwellingConfession (model normal) R base.actual .sleeper .son .spirit 2 ∧
    PerseveranceConfession base .sleeper .son 2 5 R ∧ S.livingFaith .sleeper .son ∧
    S.servesNeighborInLove .sleeper .son ∧
    ¬ Guaranteed base (fun k => (base.outcome k).belongs .sleeper .son 6) ∧
    ¬ (base.outcome .abandoned).belongs .sleeper .son 6 := by
  have missing : ¬ (base.outcome .abandoned).belongs .sleeper .son 6 := by
    intro h
    have f := h.2.2.2
    exact f.elim (fun l => Nat.not_succ_le_self 2 (Nat.le_trans
      (Nat.le_succ_of_le (Nat.le_succ 3)) l)) (fun x => x.elim (fun e => by cases e)
        (fun y => y.elim (fun e => by cases e) (fun z => z.elim
          (fun a => by cases a.1) (fun a => by cases a.1))))
  have live : S.livingFaith .sleeper .son := ⟨.inl rfl, rfl⟩
  exact ⟨integration.2.1, integration.2.2.1, live, integration.1.fruit live,
    fun g => missing (g .abandoned trivial), missing⟩

theorem concrete_repeated_fall :
    base.forgiven .relapsed .sleeper .son 3 4 ∧ PersonalAid (model normal) .relapsed .sleeper .son .spirit 4 ∧
    ¬ (base.outcome .relapsed).belongs .sleeper .son 6 := by
  have g := returned .relapsed (fun e => by cases e) (.inr (.inr rfl))
  have prev := integration.2.2.1
  refine ⟨forgiveness_after_return prev g, aid_during_faith prev bridge.names residence bridge.adoption
    bridge.personal maps ⟨trivial, g.withinLife.2.2, human _ (.inl rfl), ordinary _ (.inl rfl)⟩
      g.withinLife (returnTrust _ _ _ trivial g.trust), ?_⟩
  intro f
  exact f.2.2.2.elim (fun k => Nat.not_succ_le_self 2 (Nat.le_trans
    (Nat.le_succ_of_le (Nat.le_succ 3)) k)) (fun x => x.elim (fun e => by cases e)
      (fun y => y.elim (fun e => by cases e) (fun z => z.elim
        (fun a => by cases a.1) (fun a => Nat.ne_of_lt (Nat.lt_succ_self 4) a.2.symm))))

theorem no_automatic_aid :
    let i : Conditions := { support := False }
    base.helped base.actual .sleeper 2 ∧ (model i).indwells base.actual .spirit .sleeper 2 ∧
    ¬ (model i).assistedBy base.actual .spirit .sleeper 2 :=
  ⟨integration.2.2.1.aid, present.dwelling.presence, fun a => a.2.2.2⟩

theorem absence_of_belonging_bridge :
    let i : Conditions := { connection := False }
    SanctificationConfession C J S 0 .sleeper ∧ base.faith base.actual .sleeper .son 2 ∧
    base.helped base.actual .sleeper 2 ∧ ¬ (model i).belongsNow base.actual .sleeper .son 2 ∧
    ¬ Continuity (model i) T C S 2 :=
  ⟨integration.1, integration.2.2.1.faith, integration.2.2.1.aid, fun g => g.2.2.2,
    fun l => (l.receive _ integration.1.renewed integration.2.2.1.faith).2.2.2⟩

def muted : SanctificationModel world := { S with
  livingFaith := fun _ _ => False
  servesNeighborInLove := fun _ _ => False }

theorem capacities_without_service :
    IndwellingConfession (model normal) base.actual .sleeper .son .spirit 2 ∧
    SanctificationConfession C J muted 0 .sleeper ∧ ¬ muted.livingFaith .sleeper .son ∧
    ¬ muted.servesNeighborInLove .sleeper .son := by
  have q := integration.1
  exact ⟨present.dwelling, ⟨q.justified, q.renewed, q.resist, q.dedicate, fun f => f, q.noMerit⟩,
    fun k => k, fun k => k⟩

theorem without_resistance_transport :
    let s : SanctificationModel world := { S with canResistSin := fun _ => False }
    (model normal).empowersResistance .retained .spirit .sleeper 2 ∧
    ¬ s.canResistSin .sleeper ∧ ¬ Continuity (model normal) T C s 2 :=
  ⟨present.dwelling.resistance, fun e => e, fun r => r.renewedForResistance _ present.dwelling.resistance⟩

theorem without_service_transport :
    let s : SanctificationModel world := { S with canLiveForGod := fun _ => False }
    (model normal).empowersService .retained .spirit .sleeper 2 ∧
    ¬ s.canLiveForGod .sleeper ∧ ¬ Continuity (model normal) T C s 2 :=
  ⟨present.dwelling.service, fun e => e, fun r => r.renewedForService _ present.dwelling.service⟩

theorem unqualified_spirit :
    ¬ Agents (O := world) { readingsOK with spirit := Person.father } T C ∧
    ¬ Agents (O := world) { readingsOK with christ := Person.outsider } T C ∧
    ¬ Agents (O := world) { readingsOK with father := Person.spirit } T C :=
  ⟨(fun g => by cases g.spirit), (fun g => by cases g.christ), (fun g => by cases g.father)⟩

theorem inadmissible_history :
    let limited := story .retained (fun h => h = .retained) rfl
    ¬ RecipientAt limited .quiet .sleeper 2 ∧ RecipientAt limited .retained .sleeper 2 ∧
    ¬ RecipientAt limited .retained .son 2 :=
  ⟨(fun a => by cases a.admissible), ⟨rfl, recipient.alive, recipient.human, recipient.creature⟩,
    fun a => a.creature ⟨.divine, trivial, rfl⟩⟩

abbrev Passage := Scripture.RegenerationIndwelling.Claim

def withoutText (q : Passage) : Conditions := { sense := fun c => c ≠ q }

theorem single_omission (q : Passage) :
    ¬ Reads (textOf (withoutText q).sense) q ∧ ∀ c, c ≠ q → Reads (textOf (withoutText q).sense) c := by
  constructor
  · cases q <;> intro a <;> first | exact a.2 rfl | exact a.2.2 rfl | exact a.2.2.2 rfl
  · intro c ne
    cases c <;> first | exact ⟨rfl,ne⟩ | exact ⟨rfl,rfl,ne⟩ | exact ⟨rfl,rfl,rfl,ne⟩

theorem double_only : ¬ ¬ (model normal).hasSpirit .retained .sleeper .spirit 2 :=
  no_absence_for_member bridge.names residence.belonging negative recipient (member _ trivial)

theorem without_life :
    let i : Conditions := { life := False }
    Retained i ∧ RegenerationIndwellingPremises (textOf i.sense) ∧
    ¬ (model i).newLifeIn .retained .sleeper .son 1 :=
  ⟨retain _, full_text, fun a => a.2.2.2.1⟩

theorem missing_titus :
    Retained (withoutText .titus) ∧ ¬ (model (withoutText .titus)).newLifeIn .retained .sleeper .son 1 :=
  ⟨retain _, fun a => a.2.2.2.2 rfl⟩

theorem without_birth :
    let i : Conditions := { birth := False }
    Retained i ∧ RegenerationIndwellingPremises (textOf i.sense) ∧
    ¬ (model i).bornBy .retained .sleeper .spirit 1 :=
  ⟨retain _, full_text, fun a => a.2.2.2.1⟩

theorem missing_johnThree :
    Retained (withoutText .johnThree) ∧ ¬ (model (withoutText .johnThree)).bornBy .retained .sleeper .spirit 1 :=
  ⟨retain _, fun a => a.2.2.2.2.2 rfl⟩

theorem without_adoption :
    let i : Conditions := { adoption := False }
    Retained i ∧ RegenerationIndwellingPremises (textOf i.sense) ∧
    ¬ (model i).adopted .retained .sleeper .father 2 :=
  ⟨retain _, full_text, fun a => a.1.2.2⟩

theorem without_send :
    let i : Conditions := { send := False }
    Retained i ∧ RegenerationIndwellingPremises (textOf i.sense) ∧
    ¬ (model i).hasSpirit .retained .sleeper .spirit 2 :=
  ⟨retain _, full_text, fun a => a.1.2.1⟩

theorem missing_adoption :
    Retained (withoutText .adoption) ∧ ¬ (model (withoutText .adoption)).hasSpirit .retained .sleeper .spirit 2 :=
  ⟨retain _, fun a => a.1.2.2 rfl⟩

theorem without_inhabit :
    let i : Conditions := { inhabit := False }
    Retained i ∧ RegenerationIndwellingPremises (textOf i.sense) ∧
    ¬ (model i).indwells .retained .spirit .sleeper 2 :=
  ⟨retain _, full_text, fun a => a.1.2.1⟩

theorem missing_body :
    Retained (withoutText .body) ∧ ¬ (model (withoutText .body)).indwells .retained .spirit .sleeper 2 :=
  ⟨retain _, fun a => a.1.2.2.2 rfl⟩

theorem missing_romansNine :
    Retained (withoutText .romansNine) ∧ ¬ (model (withoutText .romansNine)).indwells .retained .spirit .sleeper 2 :=
  ⟨retain _, fun a => a.1.2.2.1 rfl⟩

theorem without_resist :
    let i : Conditions := { resist := False }
    Retained i ∧ RegenerationIndwellingPremises (textOf i.sense) ∧
    ¬ (model i).empowersResistance .retained .spirit .sleeper 2 :=
  ⟨retain _, full_text, fun a => a.2.2.1⟩

theorem missing_resist :
    Retained (withoutText .resist) ∧ ¬ (model (withoutText .resist)).empowersResistance .retained .spirit .sleeper 2 :=
  ⟨retain _, fun a => a.2.2.2 rfl⟩

theorem without_service :
    let i : Conditions := { service := False }
    Retained i ∧ RegenerationIndwellingPremises (textOf i.sense) ∧
    ¬ (model i).empowersService .retained .spirit .sleeper 2 :=
  ⟨retain _, full_text, fun a => a.2.2.1⟩

theorem missing_walk :
    Retained (withoutText .walk) ∧ ¬ (model (withoutText .walk)).empowersService .retained .spirit .sleeper 2 :=
  ⟨retain _, fun a => a.2.2.2 rfl⟩

noncomputable def testimony (read applyRule : Passage → Prop) : Witnesses base where
  Group := Bool
  israel := false
  corinth := true
  promisedTo f u g := f = .father ∧ u = .spirit ∧ g = false ∧ read .ezekiel ∧ applyRule .ezekiel
  gatheredTemple u g := u = .spirit ∧ g = true ∧ read .temple ∧ applyRule .temple
  immature g := g = true
  disciple x := x = .sleeper
  comfortedBy u x := u = .spirit ∧ x = .sleeper ∧ read .comforter ∧ applyRule .comforter
  loved x := x = .sleeper
  communionWith x f := f = .father ∧ x = .sleeper ∧ read .communion ∧ applyRule .communion
  entrusted x := x = .sleeper
  guardsWith x u := u = .spirit ∧ x = .sleeper ∧ read .deposit ∧ applyRule .deposit
  heard _ c t := c = .son ∧ t = 2
  trusted x c t := faithful x ∧ c = .son ∧ t = 2
  received x u t := faithful x ∧ u = .spirit ∧ t = 2 ∧ read .promise ∧ applyRule .promise
  sealedBy x u t := faithful x ∧ u = .spirit ∧ t = 2 ∧ read .seal ∧ applyRule .seal
  paschalGift c u t := c = .son ∧ u = .spirit ∧ t = 2 ∧ read .glorified ∧ applyRule .glorified

abbrev allOn : Passage → Prop := fun _ => True
noncomputable abbrev W := testimony allOn allOn

theorem community :
    W.promisedTo .father .spirit W.israel ∧ W.gatheredTemple .spirit W.corinth ∧
    W.immature W.corinth ∧ W.israel ≠ W.corinth :=
  ⟨promised_to_israel (W := W) bridge.names (full_text .ezekiel)
    (fun _ => ⟨rfl,rfl,rfl,trivial,trivial⟩),
    (immature_temple (W := W) bridge.names (full_text .temple)
      (fun _ => ⟨⟨rfl,rfl,trivial,trivial⟩,rfl⟩)).1, rfl, fun e => by cases e⟩

theorem addressed :
    W.comfortedBy .spirit .sleeper ∧ W.communionWith .sleeper .father ∧
    W.guardsWith .sleeper .spirit ∧ ¬ W.entrusted .living ∧ ¬ W.disciple .living :=
  ⟨comfort_for_disciples (W := W) bridge.names (full_text .comforter)
      (fun _ _ d => ⟨rfl,d,trivial,trivial⟩) rfl,
    communion_and_love (W := W) bridge.names (full_text .communion)
      (fun _ _ d _ => ⟨rfl,d,trivial,trivial⟩) rfl via_adoption,
    entrusted_deposit (W := W) bridge.names (full_text .deposit)
      (fun _ _ d _ => ⟨rfl,d,trivial,trivial⟩) rfl present.dwelling.presence,
    (fun e => by cases e), fun e => by cases e⟩

theorem hearing :
    (W.received .living .spirit 2 ∧ W.sealedBy .living .spirit 2) ∧ R.precedes 1 2 :=
  ⟨(reception_and_seal (W := W) bridge.names (full_text .promise) (full_text .seal)
    (fun _ _ _ f => ⟨f.1,rfl,f.2.2,trivial,trivial⟩)
    (fun _ _ _ _ f => ⟨f.1,rfl,f.2.2,trivial,trivial⟩) ⟨rfl,rfl⟩ ⟨.inr rfl,rfl,rfl⟩),
    gift_after_glorification (W := W) (R := R) (d := 1) (t := 2) bridge.names (full_text .glorified)
      (fun _ i g => (show i = 2 from g.2.2.1).symm ▸ (show R.precedes 1 2 from Nat.lt_succ_self 1)) ⟨rfl,rfl,rfl,trivial,trivial⟩⟩

def initialTrust (first t : Nat) := t = first


def exerciseAt (first t : Nat) := first ≤ t

theorem orders (first : Nat) (early : first ≤ 2) :
    Regenerated (model normal) .retained .sleeper .son .spirit 1 ∧
    exerciseAt first 2 ∧ (model normal).belongsNow .retained .sleeper .son 2 :=
  ⟨⟨⟨.inl rfl,rfl,rfl,trivial,trivial⟩,⟨.inl rfl,rfl,rfl,trivial,trivial,trivial⟩⟩,
    early,member _ trivial⟩

theorem alternative_orders :
    (initialTrust 0 0 ∧ R.precedes 0 1 ∧ exerciseAt 0 2) ∧
    (initialTrust 2 2 ∧ R.precedes 1 2 ∧ exerciseAt 2 2) :=
  ⟨⟨rfl,Nat.lt_succ_self 0,(orders 0 (Nat.zero_le _)).2.1⟩,
   ⟨rfl,Nat.lt_succ_self 1,(orders 2 (Nat.le_refl _)).2.1⟩⟩

theorem earlier_work :
    let early : RegenerationIndwellingModel base := { model normal with
      assistedBy := fun _ u x t => u = .spirit ∧ faithful x ∧ t = 0 }
    early.assistedBy .retained .spirit .sleeper 0 ∧
    ¬ early.bornBy .retained .sleeper .spirit 0 :=
  ⟨⟨rfl,.inl rfl,rfl⟩,fun f => Nat.ne_of_lt (Nat.lt_succ_self 0) f.2.2.1⟩

theorem independent_effect :
    let i : Conditions := { connection := False, inhabit := False }
    base.faith .retained .sleeper .son 2 ∧ base.helped .retained .sleeper 2 ∧
    (model i).hasSpirit .retained .sleeper .spirit 2 ∧
    ¬ (model i).belongsNow .retained .sleeper .son 2 ∧
    ¬ (model i).indwells .retained .spirit .sleeper 2 :=
  ⟨integration.2.2.1.faith,integration.2.2.1.aid,via_adoption,fun m => m.2.2.2,fun m => m.1.2.1⟩

-- The four non-event profiles vary their own extra conditions independently.
structure Qualifications where
  broad : Person → Prop
  profession : Person → Prop
  water : Person → Prop
  rightReception : Person → Prop
  perfectLove : Person → Prop

def limits (f : Prop) : Qualifications :=
  ⟨fun x => J.godJustifiesByGrace x, fun x => x = .living, fun x => x = .living,
    fun x => x = .living ∧ f, fun x => faithful x ∧ f⟩

theorem senses_and_incapacity :
    (limits False).broad .sleeper ∧ S.renewedBySpirit .sleeper ∧
    ¬ (model { birth := False }).bornBy .retained .sleeper .spirit 1 ∧
    ¬ (limits False).profession .sleeper ∧ Regenerated (model normal) .retained .sleeper .son .spirit 1 :=
  ⟨integration.1.justified.grace,integration.1.renewed,without_birth.2.2,
    (fun e => by cases e),(orders 2 (Nat.le_refl _)).1⟩

theorem reception_and_perfection :
    (model normal).indwells .retained .spirit .living 2 ∧ (limits False).water .living ∧
    ¬ (limits False).rightReception .living ∧ (limits True).rightReception .living ∧
    ¬ (limits False).perfectLove .living ∧ (limits True).perfectLove .living :=
  ⟨different_person.1,rfl,(fun f => f.2),⟨rfl,trivial⟩,(fun f => f.2),.inr rfl,trivial⟩

theorem control_ezekiel :
    ¬ (testimony (withoutText .ezekiel).sense allOn).promisedTo .father .spirit false ∧
    ¬ (testimony allOn (withoutText .ezekiel).sense).promisedTo .father .spirit false :=
  ⟨fun a => a.2.2.2.1 rfl,fun a => a.2.2.2.2 rfl⟩

theorem control_temple :
    ¬ (testimony (withoutText .temple).sense allOn).gatheredTemple .spirit true ∧
    ¬ (testimony allOn (withoutText .temple).sense).gatheredTemple .spirit true :=
  ⟨fun a => a.2.2.1 rfl,fun a => a.2.2.2 rfl⟩

theorem control_comforter :
    ¬ (testimony (withoutText .comforter).sense allOn).comfortedBy .spirit .sleeper ∧
    ¬ (testimony allOn (withoutText .comforter).sense).comfortedBy .spirit .sleeper :=
  ⟨fun a => a.2.2.1 rfl,fun a => a.2.2.2 rfl⟩

theorem control_communion :
    ¬ (testimony (withoutText .communion).sense allOn).communionWith .sleeper .father ∧
    ¬ (testimony allOn (withoutText .communion).sense).communionWith .sleeper .father :=
  ⟨fun a => a.2.2.1 rfl,fun a => a.2.2.2 rfl⟩

theorem control_deposit :
    ¬ (testimony (withoutText .deposit).sense allOn).guardsWith .sleeper .spirit ∧
    ¬ (testimony allOn (withoutText .deposit).sense).guardsWith .sleeper .spirit :=
  ⟨fun a => a.2.2.1 rfl,fun a => a.2.2.2 rfl⟩

theorem control_promise :
    ¬ (testimony (withoutText .promise).sense allOn).received .living .spirit 2 ∧
    ¬ (testimony allOn (withoutText .promise).sense).received .living .spirit 2 :=
  ⟨fun a => a.2.2.2.1 rfl,fun a => a.2.2.2.2 rfl⟩

theorem control_seal :
    ¬ (testimony (withoutText .seal).sense allOn).sealedBy .living .spirit 2 ∧
    ¬ (testimony allOn (withoutText .seal).sense).sealedBy .living .spirit 2 :=
  ⟨fun a => a.2.2.2.1 rfl,fun a => a.2.2.2.2 rfl⟩

theorem control_glorified :
    ¬ (testimony (withoutText .glorified).sense allOn).paschalGift .son .spirit 2 ∧
    ¬ (testimony allOn (withoutText .glorified).sense).paschalGift .son .spirit 2 :=
  ⟨fun a => a.2.2.2.1 rfl,fun a => a.2.2.2.2 rfl⟩


-- Here the negative route gets its own semantics even when adoption is disabled.
noncomputable def doubleModel (q : Prop) : RegenerationIndwellingModel base :=
  { model { adoption := False } with
    hasSpirit := fun _ _ u _ => u = .spirit ∧ q
    indwells := fun _ u _ _ => u = .spirit ∧ q }

theorem negative_alone (q : Prop) (stableWitness : ¬ ¬ q) :
    NegativeTest (doubleModel q) readingsOK T C ∧
    ¬ (doubleModel q).adopted .retained .sleeper .father 2 ∧
    ¬ ¬ (doubleModel q).hasSpirit .retained .sleeper .spirit 2 := by
  have test : NegativeTest (doubleModel q) readingsOK T C :=
    ⟨fun _ _ _ _ _ absent _ => stableWitness (fun a => absent ⟨rfl,a⟩)⟩
  exact ⟨test,fun a => a.1.2.2,no_absence_for_member bridge.names residence.belonging
    test recipient (member normal trivial)⟩

theorem constructive_price
    (remove : ∀ q, NegativeTest (doubleModel q) readingsOK T C →
      (doubleModel q).hasSpirit .retained .sleeper .spirit 2) (d : Prop) : d ∨ ¬ d :=
  logical_cost (fun q nn => (remove q (negative_alone q nn).1).2) d

theorem missing_exclusion :
    RecipientAt base .retained .sleeper 2 ∧
    (doubleModel False).belongsNow .retained .sleeper .son 2 ∧
    ¬ (doubleModel False).hasSpirit .retained .sleeper .spirit 2 ∧
    ¬ NegativeTest (doubleModel False) readingsOK T C :=
  ⟨recipient, member normal trivial,(fun e => e.2),
    fun n => n.exclusion residence.belonging _ _ _ recipient (fun e => e.2) (member normal trivial)⟩

theorem isolated_residence :
    let i : Conditions := { life := False }
    IndwellingConfession (model i) .retained .sleeper .son .spirit 2 ∧
    ¬ RegeneratedBy (model i) R .retained .sleeper .son .spirit 2 :=
  ⟨⟨recipient,member _ trivial,via_adoption,present.dwelling.presence,present.dwelling.resistance,present.dwelling.service⟩,fun a => a.elim fun _ f => f.2.2.1.2.2.2.1⟩

theorem isolated_domain :
    ¬ RecipientAt base .retained .sleeper 6 ∧
    ¬ (model normal).bornBy .retained .sleeper .father 1 ∧
    ¬ (model normal).bornBy .retained .living .spirit 2 ∧
    ¬ (model normal).newLifeIn .retained .sleeper .outsider 1 :=
  ⟨(fun a => Nat.not_succ_le_self 5 a.alive.2),(fun a => by cases a.2.1),
    (fun a => Nat.ne_of_lt (Nat.lt_succ_self 1) a.2.2.1.symm),fun a => by cases a.2.1⟩

theorem present_without_perfection :
    (model normal).indwells .retained .spirit .sleeper 2 ∧
    ¬ (limits False).perfectLove .sleeper ∧ (limits True).perfectLove .sleeper ∧
    ¬ (limits False).water .sleeper ∧ ¬ W.entrusted .living ∧
    (model normal).indwells .retained .spirit .living 2 :=
  ⟨present.dwelling.presence,(fun f => f.2),⟨.inl rfl,trivial⟩,
    (fun e => by cases e),addressed.2.2.2.1,different_person.1⟩


noncomputable def unhelped : PerseveranceModel time :=
  { base with helped := fun _ _ _ => False }

noncomputable def stripped : RegenerationIndwellingModel unhelped :=
  ⟨(model normal).newLifeIn,(model normal).bornBy,(model normal).belongsNow,
    (model normal).adopted,(model normal).hasSpirit,(model normal).indwells,
    (model normal).empowersResistance,(model normal).empowersService,
    fun h u x t => (model normal).indwells h u x t ∧ unhelped.helped h x t⟩

theorem no_help :
    unhelped.faith .retained .sleeper .son 2 ∧ stripped.indwells .retained .spirit .sleeper 2 ∧
    ¬ unhelped.helped .retained .sleeper 2 ∧ ¬ stripped.assistedBy .retained .spirit .sleeper 2 :=
  ⟨integration.2.2.1.faith,present.dwelling.presence,(fun f => f),fun f => f.2⟩

theorem no_presence :
    let i : Conditions := { inhabit := False }
    base.helped .retained .sleeper 2 ∧ (model i).hasSpirit .retained .sleeper .spirit 2 ∧
    ¬ (model i).assistedBy .retained .spirit .sleeper 2 :=
  ⟨integration.2.2.1.aid,via_adoption,fun f => f.1.2.1⟩

theorem no_faith_at_interruption :
    base.helped .restored .sleeper 3 ∧ ¬ base.faith .restored .sleeper .son 3 ∧
    ¬ (model normal).indwells .restored .spirit .sleeper 3 ∧
    (model normal).indwells .restored .spirit .sleeper 4 := by
  have lapse : ¬ continues .restored 3 := by
    intro f
    exact f.elim (Nat.not_succ_le_self 2) (fun g => g.elim (fun e => by cases e)
      (fun h => h.elim (fun e => by cases e)
        (fun k => k.elim (fun r => Nat.not_succ_le_self 3 r.2) (fun r => by cases r.1))))
  exact ⟨.inl rfl,fun f => lapse f.2.2,fun f => lapse f.1.1.1.2.1,integration.2.2.2.2.1.resident⟩

theorem outsider_gift :
    let token : Person → Prop := fun x => x = .outsider
    token .outsider ∧ ¬ (model normal).indwells .retained .spirit .outsider 2 ∧
    ¬ token .living ∧ (model normal).indwells .retained .spirit .living 2 :=
  ⟨rfl,different_person.2.1,(fun e => by cases e),different_person.1⟩

-- Audit
end TheoLib.Tests.RegenerationIndwelling

#print axioms TheoLib.Pneumatology.reading_of_sending
#print axioms TheoLib.Pneumatology.reading_of_union
#print axioms TheoLib.Pneumatology.regeneration_of_new_life
#print axioms TheoLib.Pneumatology.no_absence_for_member
#print axioms TheoLib.Pneumatology.spirit_of_belonging_by_contraposition
#print axioms TheoLib.Pneumatology.spirit_of_belonging_by_adoption
#print axioms TheoLib.Pneumatology.presence_of_possession
#print axioms TheoLib.Pneumatology.indwelling_of_belonging
#print axioms TheoLib.Pneumatology.regeneration_and_indwelling_of_belonging
#print axioms TheoLib.Pneumatology.capacities_in_sanctification
#print axioms TheoLib.Pneumatology.regeneration_indwelling_of_sanctification
#print axioms TheoLib.Pneumatology.aid_during_faith
#print axioms TheoLib.Pneumatology.perseverance_with_indwelling
#print axioms TheoLib.Pneumatology.living_with_risk
#print axioms TheoLib.Pneumatology.integrated_renewal_and_pardon
#print axioms TheoLib.Pneumatology.promised_to_israel
#print axioms TheoLib.Pneumatology.immature_temple
#print axioms TheoLib.Pneumatology.comfort_for_disciples
#print axioms TheoLib.Pneumatology.communion_and_love
#print axioms TheoLib.Pneumatology.entrusted_deposit
#print axioms TheoLib.Pneumatology.reception_and_seal
#print axioms TheoLib.Pneumatology.gift_after_glorification
#print axioms TheoLib.Scripture.RegenerationIndwelling.regeneration_indwelling_claim_holds
#print axioms TheoLib.Tests.RegenerationIndwelling.renewed
#print axioms TheoLib.Tests.RegenerationIndwelling.accepted
#print axioms TheoLib.Tests.RegenerationIndwelling.sanctified
#print axioms TheoLib.Tests.RegenerationIndwelling.readings
#print axioms TheoLib.Tests.RegenerationIndwelling.commonTexts
#print axioms TheoLib.Tests.RegenerationIndwelling.life_order
#print axioms TheoLib.Tests.RegenerationIndwelling.after_trial
#print axioms TheoLib.Tests.RegenerationIndwelling.horizonFor
#print axioms TheoLib.Tests.RegenerationIndwelling.commonBridgeFor
#print axioms TheoLib.Tests.RegenerationIndwelling.bridgeFor
#print axioms TheoLib.Tests.RegenerationIndwelling.horizon
#print axioms TheoLib.Tests.RegenerationIndwelling.full_text
#print axioms TheoLib.Tests.RegenerationIndwelling.identities
#print axioms TheoLib.Tests.RegenerationIndwelling.origin
#print axioms TheoLib.Tests.RegenerationIndwelling.residence
#print axioms TheoLib.Tests.RegenerationIndwelling.retain
#print axioms TheoLib.Tests.RegenerationIndwelling.bridge
#print axioms TheoLib.Tests.RegenerationIndwelling.maps
#print axioms TheoLib.Tests.RegenerationIndwelling.human
#print axioms TheoLib.Tests.RegenerationIndwelling.ordinary
#print axioms TheoLib.Tests.RegenerationIndwelling.recipient
#print axioms TheoLib.Tests.RegenerationIndwelling.member
#print axioms TheoLib.Tests.RegenerationIndwelling.via_adoption
#print axioms TheoLib.Tests.RegenerationIndwelling.negative
#print axioms TheoLib.Tests.RegenerationIndwelling.via_negation
#print axioms TheoLib.Tests.RegenerationIndwelling.logical_cost
#print axioms TheoLib.Tests.RegenerationIndwelling.present
#print axioms TheoLib.Tests.RegenerationIndwelling.returned
#print axioms TheoLib.Tests.RegenerationIndwelling.returnTrust
#print axioms TheoLib.Tests.RegenerationIndwelling.integration
#print axioms TheoLib.Tests.RegenerationIndwelling.integrated_with_risk
#print axioms TheoLib.Tests.RegenerationIndwelling.different_person
#print axioms TheoLib.Tests.RegenerationIndwelling.no_transfer
#print axioms TheoLib.Tests.RegenerationIndwelling.no_automatic_end
#print axioms TheoLib.Tests.RegenerationIndwelling.concrete_repeated_fall
#print axioms TheoLib.Tests.RegenerationIndwelling.no_automatic_aid
#print axioms TheoLib.Tests.RegenerationIndwelling.absence_of_belonging_bridge
#print axioms TheoLib.Tests.RegenerationIndwelling.capacities_without_service
#print axioms TheoLib.Tests.RegenerationIndwelling.without_resistance_transport
#print axioms TheoLib.Tests.RegenerationIndwelling.without_service_transport
#print axioms TheoLib.Tests.RegenerationIndwelling.unqualified_spirit
#print axioms TheoLib.Tests.RegenerationIndwelling.inadmissible_history
#print axioms TheoLib.Tests.RegenerationIndwelling.single_omission
#print axioms TheoLib.Tests.RegenerationIndwelling.double_only
#print axioms TheoLib.Tests.RegenerationIndwelling.without_life
#print axioms TheoLib.Tests.RegenerationIndwelling.missing_titus
#print axioms TheoLib.Tests.RegenerationIndwelling.without_birth
#print axioms TheoLib.Tests.RegenerationIndwelling.missing_johnThree
#print axioms TheoLib.Tests.RegenerationIndwelling.without_adoption
#print axioms TheoLib.Tests.RegenerationIndwelling.without_send
#print axioms TheoLib.Tests.RegenerationIndwelling.missing_adoption
#print axioms TheoLib.Tests.RegenerationIndwelling.without_inhabit
#print axioms TheoLib.Tests.RegenerationIndwelling.missing_body
#print axioms TheoLib.Tests.RegenerationIndwelling.missing_romansNine
#print axioms TheoLib.Tests.RegenerationIndwelling.without_resist
#print axioms TheoLib.Tests.RegenerationIndwelling.missing_resist
#print axioms TheoLib.Tests.RegenerationIndwelling.without_service
#print axioms TheoLib.Tests.RegenerationIndwelling.missing_walk
#print axioms TheoLib.Tests.RegenerationIndwelling.community
#print axioms TheoLib.Tests.RegenerationIndwelling.addressed
#print axioms TheoLib.Tests.RegenerationIndwelling.hearing
#print axioms TheoLib.Tests.RegenerationIndwelling.orders
#print axioms TheoLib.Tests.RegenerationIndwelling.alternative_orders
#print axioms TheoLib.Tests.RegenerationIndwelling.earlier_work
#print axioms TheoLib.Tests.RegenerationIndwelling.independent_effect
#print axioms TheoLib.Tests.RegenerationIndwelling.senses_and_incapacity
#print axioms TheoLib.Tests.RegenerationIndwelling.reception_and_perfection
#print axioms TheoLib.Tests.RegenerationIndwelling.control_ezekiel
#print axioms TheoLib.Tests.RegenerationIndwelling.control_temple
#print axioms TheoLib.Tests.RegenerationIndwelling.control_comforter
#print axioms TheoLib.Tests.RegenerationIndwelling.control_communion
#print axioms TheoLib.Tests.RegenerationIndwelling.control_deposit
#print axioms TheoLib.Tests.RegenerationIndwelling.control_promise
#print axioms TheoLib.Tests.RegenerationIndwelling.control_seal
#print axioms TheoLib.Tests.RegenerationIndwelling.control_glorified
#print axioms TheoLib.Tests.RegenerationIndwelling.negative_alone
#print axioms TheoLib.Tests.RegenerationIndwelling.constructive_price
#print axioms TheoLib.Tests.RegenerationIndwelling.missing_exclusion
#print axioms TheoLib.Tests.RegenerationIndwelling.isolated_residence
#print axioms TheoLib.Tests.RegenerationIndwelling.isolated_domain
#print axioms TheoLib.Tests.RegenerationIndwelling.present_without_perfection
#print axioms TheoLib.Tests.RegenerationIndwelling.no_help
#print axioms TheoLib.Tests.RegenerationIndwelling.no_presence
#print axioms TheoLib.Tests.RegenerationIndwelling.no_faith_at_interruption
#print axioms TheoLib.Tests.RegenerationIndwelling.outsider_gift
