import TheoLib.Profiles.Bfm2000.Perseverance

set_option autoImplicit false

namespace TheoLib.Tests.Perseverance

open TheoLib.Scripture.Glorification

open TheoLib TheoLib.Christology TheoLib.Soteriology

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
def M : IncarnationModel world :=
  ⟨fun n => n = .human, fun p => p = .son⟩

theorem incarnate : IncarnationConfession world M T C :=
  ⟨⟨rfl, rfl, trivial, trivial⟩, rfl,
    ⟨(by intro h; cases h), (by intro h; cases h), (by intro h; cases h)⟩, ⟨rfl, rfl⟩⟩

def states : StateModel.{0,0,0} time :=
  ⟨Bool, fun p t s => p = .son ∧ t = (if s then 1 else 0)⟩

def R : ResurrectionModel time states :=
  ⟨false, true, fun a b => Nat.lt a b, fun a b => a = 0 ∧ b = 1,
    fun s => s = true, fun p a b => p = .son ∧ a = 0 ∧ b = 1⟩

def D : Scripture.Resurrection.ResurrectionBiblicalContext.{0} :=
  ⟨Bool, fun x => x = true, fun x => x = true, fun x => x = true, fun x => x = true, true⟩

theorem cross : ResurrectionBridge D C time states R 0 1 where
  diedBuriedToDeadState := fun _ => ⟨rfl, rfl⟩
  chronology := ⟨Nat.lt_irrefl, fun _ _ _ => Nat.lt_trans⟩
  roseThirdDayToRisenAndPrecedes := fun _ => ⟨⟨rfl, rfl⟩, Nat.lt_succ_self 0, rfl, rfl⟩
  fleshAndBonesToBodily := fun _ => rfl
  marksToBodilyContinuity := fun _ => ⟨rfl, rfl, rfl⟩

theorem risen : ResurrectionConfession M T C time states R 0 1 :=
  resurrection_confession_of_scripture D M T C time states R 0 1
    ⟨⟨rfl, rfl⟩, rfl, rfl⟩ cross incarnate ((fun e => by cases e))

noncomputable def start (x : Person) : AtComing :=
  Person.rec (motive := fun _ => AtComing) .dead .dead .dead .dead .alive .dead x

open TheoLib.Profiles TheoLib.Scripture.Perseverance

inductive Path where
  | quiet | retained | restored | abandoned | relapsed

noncomputable def finish (x : Person) : Nat := ifAlive (start x)
where
  ifAlive (s : AtComing) : Nat := match s with
    | .dead => 5
    | .alive => 6

def continues (h : Path) (t : Nat) : Prop :=
  t ≤ 2 ∨ h = .quiet ∨ h = .retained ∨ (h = .restored ∧ 4 ≤ t) ∨ (h = .relapsed ∧ t = 4)

structure Gates where
  duty : Prop := True
  care : Prop := True
  trialOpen : Prop := True
  risk : Prop := True
  extra : Prop := True
  confess : Prop := True
  regret : Prop := True
  trust : Prop := True
  pardon : Prop := True
  death : Prop := True
  dead : Prop := True
  living : Prop := True
  firstText : Prop := True
  gatherText : Prop := True
  recognized : Prop := True
  sense : Scripture.Perseverance.Claim → Prop := fun _ => True

abbrev allOn : Gates := {}

def Eligible (i : Gates) (h : Path) (x : Person) : Prop :=
  faithful x ∧ continues h (finish x) ∧
    (start x = .dead → i.death ∧ i.dead ∧ i.firstText ∧ i.gatherText) ∧ (start x = .alive → i.living ∧ i.firstText ∧ i.gatherText)

def BenefitAt (i : Gates) (h : Path) (x : Person) : Prop :=
  Eligible i h x ∧ i.extra

noncomputable def destiny (i : Gates) (h : Path) : GlorificationModel time where
  coming c v := c = .son ∧ v = 6
  firstfruits c r := c = .son ∧ r = 1
  called p c := faithful p ∧ c = .son
  belongs p c v := Eligible i h p ∧ c = .son ∧ v = 6
  promised p c v := BenefitAt i h p ∧ c = .son ∧ v = 6
  before p _ := start p
  raised p v := BenefitAt i h p ∧ start p = .dead ∧ v = 6
  toLife p v := BenefitAt i h p ∧ start p = .dead ∧ v = 6
  toJudgment _ _ := False
  changedAlive p v := BenefitAt i h p ∧ start p = .alive ∧ v = 6
  incorruptible p v := BenefitAt i h p ∧ v = 6
  conformed p c v := BenefitAt i h p ∧ c = .son ∧ v = 6
  sharesGlory p c v := BenefitAt i h p ∧ c = .son ∧ v = 6
  foreverWith p c v := BenefitAt i h p ∧ c = .son ∧ v = 6
  hopesForLikeness p c := faithful p ∧ c = .son
  seeksPurity := faithful

def additional (i : Gates) : GlorificationConditions time := ⟨fun _ _ => i.extra⟩

def A : GlorificationBiblicalContext world.Person := ⟨.son, fun _ x => x = .son⟩

theorem gloryRules (i : Gates) (h : Path) :
    GlorificationBridge (destiny i h) 6 A C J S states R (additional i) 1 where
  sameChrist := rfl
  call := fun _ _ f _ => ⟨f, rfl⟩
  first := fun _ _ _ _ => ⟨rfl, rfl⟩
  applyPromise := fun _ _ _ _ _ m _ a => ⟨⟨m.1, a⟩, rfl, rfl⟩
  raiseDead := fun _ _ m d => ⟨⟨⟨m.1, d, rfl⟩, ⟨m.1, d, rfl⟩⟩, ⟨m.1, rfl⟩⟩
  changeLiving := fun _ _ m d => ⟨⟨m.1, d, rfl⟩, ⟨m.1, rfl⟩⟩
  conform := fun _ _ m _ _ => m
  gather := fun _ _ m _ => m
  fulfill := fun _ _ _ body => body.2

def trial (h : Path) (x : Person) (t : Nat) := faithful x ∧ t = 3 ∧ h ≠ .quiet
def back (h : Path) := h = .retained ∨ h = .restored ∨ h = .relapsed

noncomputable def story (i : Gates) (actual : Path) (keep : Path → Prop) (ok : keep actual) :
    PerseveranceModel.{0,0,0} time where
  History := Path
  actual := actual
  allowed := keep
  realized := ok
  outcome := destiny i
  alive x t := t ≤ finish x
  dies x t := start x = .dead ∧ t = finish x
  faith h x c t := faithful x ∧ c = .son ∧ continues h t ∧ i.recognized
  helped _ x _ := faithful x ∧ i.care ∧ i.sense .peter
  calledToRemain x c a e := faithful x ∧ c = .son ∧ a = 2 ∧ e = finish x ∧ i.duty ∧ i.sense .hebrewsThree
  tempted _ x t := faithful x ∧ t = 3 ∧ i.trialOpen
  sins h x t := trial h x t ∧ i.risk ∧ i.sense .corinthians ∧ i.sense .advocate
  repents h x t b := trial h x t ∧ back h ∧ b = 4 ∧ i.regret
  returnsTo h x c b := faithful x ∧ c = .son ∧ back h ∧ b = 4 ∧ i.trust
  confesses h x t b := trial h x t ∧ back h ∧ b = 4 ∧ i.confess
  forgiven h x c t b := trial h x t ∧ back h ∧ b = 4 ∧ c = .son ∧ i.regret ∧ i.trust ∧ i.confess ∧
    i.pardon ∧ i.sense .confession ∧ i.sense .advocate
  diesInChrist h x c t := faithful x ∧ c = .son ∧ continues h t ∧ start x = .dead ∧
    t = finish x ∧ (i.death ∧ i.gatherText)

noncomputable abbrev paths (i : Gates) := story i .retained (fun _ => True) trivial
noncomputable abbrev base := paths allOn

def B (i : Gates) : PerseveranceBiblicalContext world.Person := ⟨.son, fun a x => x = .son ∧ i.sense a⟩

theorem readings : PerseverancePremises (B allOn) := fun _ => ⟨rfl, trivial⟩

theorem commonTexts : CommonReadings (B allOn) :=
  ⟨readings _, readings _, readings _, readings _, readings _⟩

theorem life_order (x : Person) : 4 < finish x := by
  cases x <;> first | exact Nat.lt_succ_self 4 | exact Nat.lt_succ_of_lt (Nat.lt_succ_self 4)

theorem after_trial (x : Person) : 3 < finish x := Nat.lt_of_succ_lt (life_order x)

theorem horizonFor (actual : Path) (i : Gates) (x : Person) (f : faithful x) :
    Horizon (story i actual (fun _ => True) trivial) x .son 2 (finish x) 6 R := by
  refine ⟨Nat.lt_of_succ_lt (after_trial x), Nat.le_of_lt (Nat.lt_of_succ_lt (after_trial x)),
    Nat.le_refl _, ?_, ?_, fun _ _ => rfl, ?_⟩
  · intro h _ t prior
    have le : t ≤ 2 := prior.elim (fun eq => Nat.le_of_eq eq) Nat.le_of_lt
    have impossible : ¬ t = 3 := fun e => Nat.not_succ_le_self 2 (Nat.le_trans (Nat.le_of_eq e.symm) le)
    exact ⟨⟨fun a => ⟨a.1, a.2.1, .inl le, a.2.2.2⟩, fun a => ⟨a.1, a.2.1, .inl le, a.2.2.2⟩⟩,
      ⟨fun h => False.elim (impossible h.1.2.1), fun h => False.elim (impossible h.1.2.1)⟩, Iff.rfl⟩
  · intro h _ t prior
    have le : t ≤ 2 := prior.elim Nat.le_of_eq Nat.le_of_lt
    have no : ¬ t = 4 := fun e => Nat.not_succ_le_self 2
      (Nat.le_trans (Nat.le_succ 3) (Nat.le_trans (Nat.le_of_eq e.symm) le))
    exact ⟨Iff.rfl,
      ⟨fun y => False.elim (no y.2.2.2.1), fun y => False.elim (no y.2.2.2.1)⟩,
      fun _ => ⟨⟨fun y => False.elim (no y.2.2.1), fun y => False.elim (no y.2.2.1)⟩,
        ⟨fun y => False.elim (no y.2.2.1), fun y => False.elim (no y.2.2.1)⟩,
        ⟨fun y => False.elim (no y.2.2.1), fun y => False.elim (no y.2.2.1)⟩⟩⟩
  · cases f with
    | inl h =>
      subst x
      exact ⟨⟨rfl, rfl⟩, Nat.lt_succ_self 5⟩
    | inr h =>
      subst x
      exact ⟨rfl, fun _ _ a => by cases a.1⟩

theorem commonBridgeFor (actual : Path) (x : Person) : PerseveranceBridge (story allOn actual (fun _ => True) trivial) x 2 (finish x) R (B allOn) C J S where
  sameChrist := rfl
  identify := fun f => ⟨f.1, rfl, .inl (Nat.le_refl _), trivial⟩
  exhort := fun _ f => ⟨f.1, rfl, rfl, rfl, trivial, trivial⟩
  sustain := fun _ _ _ _ _ _ f => ⟨f.1, trivial, trivial⟩
  exposure := fun f => ⟨.quiet, 3, trivial, Nat.lt_succ_self 2, after_trial x,
    Nat.le_of_lt (after_trial x), f.1, rfl, trivial⟩
  vulnerable := fun _ _ _ _ _ _ _ _ t =>
    ⟨.retained, trivial, t, ⟨t.1, t.2.1, (fun e => by cases e)⟩, trivial, trivial, trivial⟩
  acknowledge := fun _ _ _ b => ⟨b.fall.sin.1, b.repentance.2.1, b.repentance.2.2.1, trivial⟩
  pardon := fun _ _ _ _ _ _ sin rep a f =>
    ⟨sin.1, a.2.1, a.2.2.1, f.2.1, rep.2.2.2, f.2.2.2.2, a.2.2.2, trivial, trivial, trivial⟩

theorem horizon (i : Gates) (x : Person) (f : faithful x) : Horizon (paths i) x .son 2 (finish x) 6 R :=
  horizonFor .retained i x f

theorem commonBridge (x : Person) : PerseveranceBridge base x 2 (finish x) R (B allOn) C J S :=
  commonBridgeFor .retained x

theorem membership (e : Nat) : MembershipBridge base C A e 6 where
  sameChrist := rfl
  death := fun _ _ _ _ f d => ⟨f.1, f.2.1, f.2.2.1, d.1, d.2, trivial, trivial⟩
  includeDead := by
    intro h x _ _ _ d _ _
    have f : continues h (finish x) := d.2.2.2.2.1 ▸ d.2.2.1
    exact ⟨⟨d.1, f, fun _ => ⟨trivial, trivial, trivial, trivial⟩, fun _ => ⟨trivial, trivial, trivial⟩⟩, rfl, rfl⟩
  includeLiving := by
    intro h x _ _ _ f l _
    have atEnd : finish x = 6 := by
      change start x = .alive at l
      unfold finish
      rw [l]
      rfl
    exact ⟨⟨f.1, atEnd.symm ▸ f.2.2.1, fun _ => ⟨trivial, trivial, trivial, trivial⟩, fun _ => ⟨trivial, trivial, trivial⟩⟩, rfl, rfl⟩

abbrev Complete (x : Person) :=
  PerseveranceConfession base x .son 2 (finish x) R ∧ (destiny allOn .retained).belongs x .son 6 ∧
    GlorificationConfession (destiny allOn .retained) x .son 6

theorem common (x : Person) (f : faithful x) :
    PerseveranceConfession base x .son 2 (finish x) R :=
  perseverance_of_sanctification (sanctified x f) (horizon _ x f) commonTexts (commonBridge x)

theorem composed (x : Person) (f : faithful x) (terminal : base.faith base.actual x .son (finish x)) :
    Complete x :=
  glorification_of_perseverance (sanctified x f) risen (Nat.lt_succ_self 1) (horizon _ x f)
    commonTexts (commonBridge x) terminal (show Scripture.Glorification.CoreReadings A from fun _ _ _ => rfl) (membership (finish x))
    (gloryRules allOn .retained) ⟨rfl, rfl⟩ trivial

theorem actual_end (x : Person) (f : faithful x) : base.faith base.actual x .son (finish x) :=
  ⟨f, rfl, .inr (.inr (.inl rfl)), trivial⟩

theorem simultaneous : Complete .sleeper ∧ Complete .living ∧
    (destiny allOn .retained).toLife .sleeper 6 ∧ (destiny allOn .retained).changedAlive .living 6 := by
  have a := composed .sleeper (.inl rfl) (actual_end _ (.inl rfl))
  have b := composed .living (.inr rfl) (actual_end _ (.inr rfl))
  exact ⟨a, b, (dead_to_life a.2.2 rfl).2, living_transformed b.2.2 rfl⟩

theorem can_resist_and_fall : S.canResistSin .living ∧ ∃ k t, Fall base .living 2 6 R k t :=
  resistance_and_risk (sanctified _ (.inr rfl)) simultaneous.2.1.1

theorem fall_at_three {h : Path} (ne : h ≠ .quiet) :
    Fall base .sleeper 2 5 R h 3 :=
  ⟨trivial, Nat.lt_succ_self 2, after_trial .sleeper, Nat.le_of_lt (after_trial .sleeper),
    ⟨.inl rfl, rfl, trivial⟩, ⟨.inl rfl, rfl, ne⟩, trivial, trivial, trivial⟩

theorem restored_at_four {h : Path} (ne : h ≠ .quiet) (b : back h) :
    Return base .sleeper .son 2 5 R h 3 4 :=
  ⟨fall_at_three ne, Nat.lt_succ_self 3,
    ⟨.inr (Nat.lt_succ_of_lt (Nat.lt_succ_self 2)), .inr (Nat.lt_succ_self 4),
      Nat.le_of_lt (Nat.lt_succ_self 4)⟩, ⟨(fall_at_three ne).sin.1, b, rfl, trivial⟩,
      ⟨.inl rfl, rfl, b, rfl, trivial⟩⟩

theorem continuous_return : Unbroken base .sleeper .son 2 5 R .retained ∧
    base.forgiven .retained .sleeper .son 3 4 :=
  ⟨fun _ _ => ⟨.inl rfl, rfl, .inr (.inr (.inl rfl)), trivial⟩,
    forgiveness_after_return simultaneous.1.1
      (restored_at_four (h := .retained) (fun e => by cases e) (.inl rfl))⟩

theorem absent_at_three {h : Path} (a : h ≠ .quiet) (b : h ≠ .retained) :
    ¬ continues h 3 :=
  fun z => z.elim (Nat.not_succ_le_self 2) (fun u => u.elim a (fun k =>
    k.elim b (fun v => v.elim (fun j => Nat.not_succ_le_self 3 j.2)
      (fun j => Nat.ne_of_lt (Nat.lt_succ_self 3) j.2))))

theorem interrupted :
    EndFaith base .sleeper .son 2 5 .restored ∧ ¬ Unbroken base .sleeper .son 2 5 R .restored ∧
    base.forgiven .restored .sleeper .son 3 4 := by
  have b := restored_at_four (h := .restored) (fun e => by cases e) (.inr (.inl rfl))
  exact ⟨⟨⟨.inl rfl, rfl, .inl (Nat.le_refl _), trivial⟩,
      ⟨.inl rfl, rfl, .inr (.inr (.inr (.inl ⟨rfl, Nat.le_succ 4⟩))), trivial⟩⟩,
    (fun f => absent_at_three (h := .restored) (fun e => by cases e) (fun e => by cases e)
      (f 3 ⟨.inr b.fall.afterStart, .inr b.fall.beforeEnd, b.fall.alive⟩).2.2.1),
    forgiveness_after_return simultaneous.1.1 b⟩

theorem later_departure : base.forgiven .relapsed .sleeper .son 3 4 ∧
    base.faith .relapsed .sleeper .son 4 ∧ ¬ base.faith .relapsed .sleeper .son 5 := by
  refine ⟨forgiveness_after_return simultaneous.1.1
    (restored_at_four (h := .relapsed) (fun e => by cases e) (.inr (.inr rfl))),
    ⟨.inl rfl, rfl, .inr (.inr (.inr (.inr ⟨rfl, rfl⟩))), trivial⟩, ?_⟩
  intro h
  exact h.2.2.1.elim (fun k => Nat.not_succ_le_self 2 (Nat.le_trans (Nat.le_succ_of_le (Nat.le_succ 3)) k))
    (fun k => k.elim (fun e => by cases e) (fun j => j.elim (fun e => by cases e)
      (fun v => v.elim (fun f => by cases f.1) (fun f => Nat.ne_of_lt (Nat.lt_succ_self 4) f.2.symm))))

theorem quiet_life : base.allowed .quiet ∧ ∀ t, ¬ base.sins .quiet .living t :=
  ⟨trivial, fun _ a => a.1.2.2 rfl⟩

theorem outside : ¬ (base.outcome base.actual).belongs .outsider .son 6 :=
  fun h => h.1.1.elim (by intro z; cases z) (by intro z; cases z)

-- Use present reception and renewal for the Baptist interpretation. No future fact enters the classifier.
noncomputable abbrev selected (keep : Path → Prop) (ok : keep .retained) :=
  story allOn .retained keep ok

noncomputable def track (keep : Path → Prop) (ok : keep .retained) : Course (selected keep ok) where
  christ := .son
  now := 2
  last := finish
  relevant x t := 2 ≤ t ∧ t ≤ finish x
  endInRange x := ⟨Nat.le_of_lt (Nat.lt_of_succ_lt (after_trial x)), Nat.le_refl _⟩
  initial _ x := J.trusts x .son ∧ S.renewedBySpirit x
  holds b h x t := Benefit.rec (motive := fun _ => Prop)
    (faithful x) (faithful x) (faithful x) (faithful x)
    (faithful x ∧ t ≠ 3) (base.faith h x .son t) b
  common := by
    intro h _ b x
    cases b <;> first | exact Iff.rfl | exact ⟨fun a => ⟨a.1, rfl, .inl (Nat.le_refl _), trivial⟩,
      fun a => ⟨a.1, rfl, .inl (Nat.le_refl _), trivial⟩⟩
  faith _ _ _ := Iff.rfl
  grave := trial
  fatherlyDispleasure := trial
  resistsSpirit := trial
  vigilant := faithful

noncomputable abbrev restricted := track (fun h => h = .quiet ∨ h = .retained ∨ h = .restored) (.inr (.inl rfl))
noncomputable abbrev wide := track (fun _ => True) trivial

theorem baptist_profile (x : Person) : Bfm2000.ArticleV restricted x where
  trueFaith := by
    intro i h valid
    refine ⟨i.2, rfl, .inr ?_, trivial⟩
    exact valid.elim Or.inl (fun a => a.elim (fun e => .inr (.inl e))
      (fun e => .inr (.inr (.inl ⟨e, Nat.le_of_lt (life_order x)⟩))))
  guarded := fun a _ _ _ _ _ => a.2
  harm := fun _ _ _ h k => k.2 h.2.1

theorem by_profile (x : Person) (f : faithful x) : Complete x := by
  have s := sanctified x f
  have id : restricted.initial .trueBeliever x := ⟨s.justified.faith, s.renewed⟩
  exact composed x f (Bfm2000.true_believer_end restricted x (baptist_profile x) id)

theorem common_without_guarantee :
    PerseveranceConfession base .sleeper .son 2 5 R ∧ S.livingFaith .sleeper .son ∧
    ¬ Guaranteed base (fun h => (base.outcome h).belongs .sleeper .son 6) ∧
    ¬ (base.outcome .abandoned).belongs .sleeper .son 6 ∧
    ¬ GlorificationConfession (base.outcome .abandoned) .sleeper .son 6 := by
  have no : ¬ (base.outcome .abandoned).belongs .sleeper .son 6 := by
    intro m
    have f := m.1.2.1
    exact f.elim (fun l => Nat.not_succ_le_self 2 (Nat.le_trans
      (Nat.le_succ_of_le (Nat.le_succ 3)) l)) (fun a => a.elim (by intro e; cases e)
        (fun b => b.elim (by intro e; cases e)
          (fun j => j.elim (fun z => by cases z.1) (fun z => by cases z.1))))
  exact ⟨simultaneous.1.1, ⟨.inl rfl, rfl⟩, fun g => no (g .abandoned trivial), no,
    fun f => no ⟨f.body.1.1.1, rfl, rfl⟩⟩

-- These are the fields of the application rules with individually removable guards.
-- All texts not disabled by the model keep their original meaning.
structure Active (i : Gates) : Prop where
  identify : i.recognized → J.trusts .sleeper .son → (paths i).faith .retained .sleeper .son 2
  exhort : i.duty → (B i).reading .hebrewsThree .son → (paths i).faith .retained .sleeper .son 2 →
    (paths i).calledToRemain .sleeper .son 2 5
  sustain : i.care → (B i).reading .peter .son → S.renewedBySpirit .sleeper →
    ∀ h, (paths i).allowed h → ∀ t, During (paths i) .sleeper 2 5 R t →
      (paths i).faith h .sleeper .son t → (paths i).helped h .sleeper t
  exposure : i.trialOpen → (paths i).faith .retained .sleeper .son 2 →
    ∃ h t, (paths i).allowed h ∧ R.precedes 2 t ∧ R.precedes t 5 ∧
      (paths i).alive .sleeper t ∧ (paths i).tempted h .sleeper t
  vulnerable : i.risk → (B i).reading .corinthians .son → (B i).reading .advocate .son →
    ∀ h t, (paths i).allowed h → R.precedes 2 t → R.precedes t 5 → (paths i).alive .sleeper t →
      (paths i).tempted h .sleeper t →
    ∃ k, (paths i).allowed k ∧ (paths i).tempted k .sleeper t ∧ (paths i).sins k .sleeper t
  acknowledge : i.confess → ∀ h t b, Return (paths i) .sleeper .son 2 5 R h t b →
    (paths i).confesses h .sleeper t b
  pardon : i.pardon → (B i).reading .confession .son → (B i).reading .advocate .son →
    ∀ h t b, (paths i).allowed h → (paths i).sins h .sleeper t → (paths i).repents h .sleeper t b →
      (paths i).confesses h .sleeper t b → (paths i).returnsTo h .sleeper .son b →
      (paths i).forgiven h .sleeper .son t b

theorem others (i : Gates) : Active i where
  identify := fun k f => ⟨f.1, rfl, .inl (Nat.le_refl _), k⟩
  exhort := fun k t f => ⟨f.1, rfl, rfl, rfl, k, t.2⟩
  sustain := fun k t _ _ _ _ _ f => ⟨f.1, k, t.2⟩
  exposure := fun k f => ⟨.quiet, 3, trivial, Nat.lt_succ_self 2, after_trial .sleeper,
    Nat.le_of_lt (after_trial .sleeper), f.1, rfl, k⟩
  vulnerable := fun k a b _ _ _ _ _ _ t =>
    ⟨.retained, trivial, t, ⟨t.1, t.2.1, fun e => by cases e⟩, k, a.2, b.2⟩
  acknowledge := fun k _ _ _ b => ⟨b.fall.sin.1, b.repentance.2.1, b.repentance.2.2.1, k⟩
  pardon := fun k u v _ _ _ _ sin g a f =>
    ⟨sin.1, a.2.1, a.2.2.1, f.2.1, g.2.2.2, f.2.2.2.2, a.2.2.2, k, u.2, v.2⟩

abbrev Conf (i : Gates) := PerseveranceConfession (paths i) .sleeper .son 2 5 R

def dropText (c : Scripture.Perseverance.Claim) : Gates := { sense := fun d => d ≠ c }

theorem attribution (c : Scripture.Perseverance.Claim) :
    Active (dropText c) ∧ (Scripture.Perseverance.scripture (B (dropText c))).affirmed c ∧
    ¬ (Scripture.Perseverance.scripture (B (dropText c))).meaning c ∧
    ∀ d, d ≠ c → (Scripture.Perseverance.scripture (B (dropText c))).meaning d :=
  ⟨others _, trivial, fun a => a.2 rfl, fun _ ne => ⟨rfl, ne⟩⟩

theorem valid_back {i : Gates} (k : i.trialOpen) (g : i.risk)
    (c : i.sense .corinthians) (adv : i.sense .advocate) (n : i.regret) (f : i.trust) :
    Return (paths i) .sleeper .son 2 5 R .retained 3 4 := by
  have b := restored_at_four (h := .retained) (fun e => by cases e) (.inl rfl)
  exact ⟨⟨trivial, b.fall.afterStart, b.fall.beforeEnd, b.fall.alive, ⟨.inl rfl, rfl, k⟩,
    ⟨b.fall.sin.1, g, c, adv⟩⟩, b.later, b.withinLife,
    ⟨b.fall.sin.1, .inl rfl, rfl, n⟩, ⟨.inl rfl, rfl, .inl rfl, rfl, f⟩⟩

theorem no_risk_when {i : Gates}
    (k : ∀ h t, Fall (paths i) .sleeper 2 5 R h t → False) : ¬ Conf i := by
  intro a
  obtain ⟨h,t,b⟩ := a.risk
  exact k h t b

theorem no_pardon_when {i : Gates} (a : Return (paths i) .sleeper .son 2 5 R .retained 3 4)
    (h : ¬ (paths i).forgiven .retained .sleeper .son 3 4) : ¬ Conf i :=
  fun c => h (forgiveness_after_return c a)

theorem omit_recognized :
    let i : Gates := { recognized := False }
    Active i ∧ PerseverancePremises (B i) ∧ ¬ Conf i :=
  ⟨others _, readings, fun a => a.faith.2.2.2⟩

theorem omit_duty :
    let i : Gates := { duty := False }
    Active i ∧ PerseverancePremises (B i) ∧ ¬ Conf i :=
  ⟨others _, readings, fun a => a.duty.2.2.2.2.1⟩

theorem omit_care :
    let i : Gates := { care := False }
    Active i ∧ PerseverancePremises (B i) ∧ ¬ Conf i :=
  ⟨others _, readings, fun a => a.aid.2.1⟩

theorem omit_trialOpen :
    let i : Gates := { trialOpen := False }
    Active i ∧ PerseverancePremises (B i) ∧ ¬ Conf i :=
  ⟨others _, readings, no_risk_when (fun _ _ f => f.tempted.2.2)⟩

theorem omit_risk :
    let i : Gates := { risk := False }
    Active i ∧ PerseverancePremises (B i) ∧ ¬ Conf i :=
  ⟨others _, readings, no_risk_when (fun _ _ f => f.sin.2.1)⟩

theorem omit_confess :
    let i : Gates := { confess := False }
    Active i ∧ PerseverancePremises (B i) ∧ ¬ Conf i :=
  ⟨others _, readings, no_pardon_when (valid_back trivial trivial trivial trivial trivial trivial) (fun h => h.2.2.2.2.2.2.1)⟩

theorem omit_pardon :
    let i : Gates := { pardon := False }
    Active i ∧ PerseverancePremises (B i) ∧ ¬ Conf i :=
  ⟨others _, readings, no_pardon_when (valid_back trivial trivial trivial trivial trivial trivial) (fun h => h.2.2.2.2.2.2.2.1)⟩

theorem missing_hebrewsThree : Active (dropText .hebrewsThree) ∧ ¬ Conf (dropText .hebrewsThree) :=
  ⟨others _, fun h => h.duty.2.2.2.2.2 rfl⟩

theorem missing_peter : Active (dropText .peter) ∧ ¬ Conf (dropText .peter) :=
  ⟨others _, fun h => h.aid.2.2 rfl⟩

theorem missing_corinthians : Active (dropText .corinthians) ∧ ¬ Conf (dropText .corinthians) :=
  ⟨others _, no_risk_when (fun _ _ f => f.sin.2.2.1 rfl)⟩

theorem missing_advocate : Active (dropText .advocate) ∧ ¬ Conf (dropText .advocate) :=
  ⟨others _, no_risk_when (fun _ _ f => f.sin.2.2.2 rfl)⟩

theorem missing_confession : Active (dropText .confession) ∧ ¬ Conf (dropText .confession) :=
  ⟨others _, no_pardon_when (valid_back trivial trivial (fun e => by cases e) (fun e => by cases e) trivial trivial) (fun h => h.2.2.2.2.2.2.2.2.1 rfl)⟩

theorem no_advocate_pardon :
    ¬ (paths (dropText .advocate)).forgiven .retained .sleeper .son 3 4 :=
  fun h => h.2.2.2.2.2.2.2.2.2 rfl

theorem regret_alone :
    let i : Gates := { trust := False }
    (paths i).repents .retained .sleeper 3 4 ∧ ¬ (paths i).returnsTo .retained .sleeper .son 4 ∧
    ¬ (paths i).forgiven .retained .sleeper .son 3 4 :=
  ⟨(restored_at_four (h := .retained) (fun e => by cases e) (.inl rfl)).repentance,
    fun a => a.2.2.2.2, fun f => f.2.2.2.2.2.1⟩

theorem renewed_trust_alone :
    let i : Gates := { regret := False }
    (paths i).returnsTo .retained .sleeper .son 4 ∧ ¬ (paths i).repents .retained .sleeper 3 4 ∧
    ¬ (paths i).forgiven .retained .sleeper .son 3 4 :=
  ⟨(restored_at_four (h := .retained) (fun e => by cases e) (.inl rfl)).trust,
    fun a => a.2.2.2, fun f => f.2.2.2.2.1⟩

theorem different_christ :
    let b : PerseveranceBiblicalContext world.Person := ⟨.outsider, fun _ c => c = .outsider⟩
    PerseverancePremises b ∧ ¬ PerseveranceBridge base .sleeper 2 5 R b C J S :=
  ⟨fun _ => rfl, fun b => by cases b.sameChrist⟩

theorem out_of_order :
    ¬ Horizon base .sleeper .son 5 2 6 R ∧ ¬ Return base .sleeper .son 2 5 R .retained 3 2 ∧
    ¬ base.diesInChrist .retained .sleeper .son 6 ∧
    ¬ (base.outcome .retained).belongs .sleeper .son 5 :=
  ⟨fun x => Nat.not_succ_le_self 2 (Nat.le_trans (Nat.le_succ_of_le (Nat.le_succ_of_le (Nat.le_succ 3))) x.starts),
    fun r => Nat.not_succ_le_self 2 (Nat.le_trans (Nat.le_succ 3) r.later),
    fun d => Nat.ne_of_lt (Nat.lt_succ_self 5) d.2.2.2.2.1.symm,
    fun m => Nat.ne_of_lt (Nat.lt_succ_self 5) m.2.2⟩

theorem before_death : base.faith base.actual .sleeper .son 5 ∧
    ¬ base.alive .sleeper 6 ∧ base.diesInChrist base.actual .sleeper .son 5 ∧
    (base.outcome base.actual).belongs .sleeper .son 6 :=
  ⟨actual_end _ (.inl rfl), Nat.not_succ_le_self 5,
    (membership 5).death _ _ trivial rfl (actual_end .sleeper (.inl rfl)) ⟨rfl, rfl⟩, ⟨⟨.inl rfl, .inr (.inr (.inl rfl)), fun _ => ⟨trivial, trivial, trivial, trivial⟩, fun z => by cases z⟩, rfl, rfl⟩⟩

def selectedTexts (i : Gates) : GlorificationBiblicalContext world.Person :=
  ⟨.son, fun c x => x = .son ∧ (c = .firstfruits → i.firstText) ∧ (c = .gathering → i.gatherText)⟩

structure RemainingPassages (i : Gates) : Prop where
  death : i.death → ∀ h x, (paths i).allowed h → (selectedTexts i).reading .gathering .son →
    (paths i).faith h x .son 5 → (paths i).dies x 5 → (paths i).diesInChrist h x .son 5
  includeDead : i.dead → ∀ h x, (paths i).allowed h → (selectedTexts i).reading .firstfruits .son →
    (selectedTexts i).reading .gathering .son → (paths i).diesInChrist h x .son 5 →
    ((paths i).outcome h).before x 6 = .dead → ((paths i).outcome h).coming .son 6 →
    ((paths i).outcome h).belongs x .son 6
  includeLiving : i.living → ∀ h x, (paths i).allowed h → (selectedTexts i).reading .firstfruits .son →
    (selectedTexts i).reading .gathering .son → (paths i).faith h x .son 6 →
    ((paths i).outcome h).before x 6 = .alive → ((paths i).outcome h).coming .son 6 →
    ((paths i).outcome h).belongs x .son 6

theorem remaining_passages (i : Gates) : RemainingPassages i where
  death := fun k _ _ _ g f d => ⟨f.1, f.2.1, f.2.2.1, d.1, d.2, k, g.2.2 rfl⟩
  includeDead := by
    intro k h x _ f g d _ _
    have ending : continues h (finish x) := d.2.2.2.2.1 ▸ d.2.2.1
    exact ⟨⟨d.1, ending, fun _ => ⟨d.2.2.2.2.2.1, k, f.2.1 rfl, g.2.2 rfl⟩,
      fun l => False.elim (by have e := d.2.2.2.1.symm.trans l; cases e)⟩, rfl, rfl⟩
  includeLiving := by
    intro k h x _ f g m l _
    change start x = .alive at l
    have atEnd : finish x = 6 := by unfold finish; rw [l]; rfl
    exact ⟨⟨m.1, atEnd.symm ▸ m.2.2.1, fun d => False.elim (by cases d.symm.trans l),
      fun _ => ⟨k, f.2.1 rfl, g.2.2 rfl⟩⟩, rfl, rfl⟩

abbrev Joined (i : Gates) (x : Person) := (destiny i .retained).belongs x .son 6

theorem no_death_bridge :
    let i : Gates := { death := False }
    RemainingPassages i ∧ (paths i).faith .retained .sleeper .son 5 ∧
    ¬ (paths i).diesInChrist .retained .sleeper .son 5 ∧ ¬ Joined i .sleeper ∧ Joined i .living :=
  ⟨remaining_passages _, actual_end _ (.inl rfl), fun h => h.2.2.2.2.2.1,
    fun a => (a.1.2.2.1 rfl).1, ⟨⟨.inr rfl, .inr (.inr (.inl rfl)), (fun z => by cases z), fun _ => ⟨trivial, trivial, trivial⟩⟩, rfl, rfl⟩⟩

theorem no_dead_inclusion :
    let i : Gates := { dead := False }
    RemainingPassages i ∧ (paths i).diesInChrist .retained .sleeper .son 5 ∧
    ¬ Joined i .sleeper ∧ Joined i .living :=
  ⟨remaining_passages _, before_death.2.2.1, fun h => (h.1.2.2.1 rfl).2.1, ⟨⟨.inr rfl, .inr (.inr (.inl rfl)), (fun z => by cases z), fun _ => ⟨trivial, trivial, trivial⟩⟩, rfl, rfl⟩⟩

theorem no_living_inclusion :
    let i : Gates := { living := False }
    RemainingPassages i ∧ (paths i).faith .retained .living .son 6 ∧
    ¬ Joined i .living ∧ Joined i .sleeper :=
  ⟨remaining_passages _, actual_end _ (.inr rfl), fun h => (h.1.2.2.2 rfl).1, ⟨⟨.inl rfl, .inr (.inr (.inl rfl)), fun _ => ⟨trivial, trivial, trivial, trivial⟩, fun z => by cases z⟩, rfl, rfl⟩⟩

theorem firstfruits_removed :
    let i : Gates := { firstText := False }
    RemainingPassages i ∧ (selectedTexts i).reading .gathering .son ∧
    (paths i).diesInChrist .retained .sleeper .son 5 ∧ ¬ Joined i .sleeper ∧ ¬ Joined i .living :=
  ⟨remaining_passages _, ⟨rfl, (fun h => by cases h), fun _ => trivial⟩, before_death.2.2.1,
    fun a => (a.1.2.2.1 rfl).2.2.1, fun a => (a.1.2.2.2 rfl).2.1⟩

theorem gathering_removed :
    let i : Gates := { gatherText := False }
    RemainingPassages i ∧ (selectedTexts i).reading .firstfruits .son ∧
    ¬ (paths i).diesInChrist .retained .sleeper .son 5 ∧ ¬ Joined i .sleeper ∧ ¬ Joined i .living :=
  ⟨remaining_passages _, ⟨rfl, fun _ => trivial, (fun h => by cases h)⟩,
    fun d => d.2.2.2.2.2.2, fun a => (a.1.2.2.1 rfl).2.2.2, fun a => (a.1.2.2.2 rfl).2.2⟩

theorem additional_only :
    let i : Gates := { extra := False }
    MembershipBridge base C A 5 6 ∧ Joined i .sleeper ∧
    GlorificationBridge (destiny i .retained) 6 A C J S states R (additional i) 1 ∧
    ¬ (additional i).additional .sleeper 6 ∧ ¬ GlorificationConfession (destiny i .retained) .sleeper .son 6 :=
  ⟨membership 5, simultaneous.1.2.1, gloryRules _ _, fun h => h, fun h => h.body.1.1.2⟩

noncomputable abbrev departed := story allOn .abandoned (fun _ => True) trivial

theorem common_case_still_open :
    SanctificationConfession C J S 0 .sleeper ∧ S.livingFaith .sleeper .son ∧
    PerseveranceConfession departed .sleeper .son 2 5 R ∧
    ¬ (departed.outcome departed.actual).belongs .sleeper .son 6 ∧
    ¬ GlorificationConfession (departed.outcome departed.actual) .sleeper .son 6 :=
  ⟨sanctified _ (.inl rfl), common_without_guarantee.2.1,
    perseverance_of_sanctification (sanctified _ (.inl rfl))
      (horizonFor .abandoned _ _ (.inl rfl)) commonTexts (commonBridgeFor .abandoned _),
    common_without_guarantee.2.2.2⟩

theorem person_shift :
    base.faith .retained .living .son 6 ∧ ¬ base.faith .retained .outsider .son 6 ∧
    ¬ base.faith .retained .living .outsider 6 ∧ ¬ Complete .outsider :=
  ⟨actual_end _ (.inr rfl),
    (fun h => h.1.elim (by intro k; cases k) (by intro k; cases k)),
    (fun h => by cases h.2.1), fun a => outside a.2.1⟩

-- A specific denial and commission give no commission to the other subjects.
def prayer (x : Person) := x = .sleeper
def commission (x : Person) := x = .sleeper

theorem case_of_peter :
    PeterCase base .sleeper .son 2 5 R prayer commission := by
  have back := restored_at_four (h := .retained) (fun e => by cases e) (.inl rfl)
  refine ⟨rfl, ⟨3, back.fall⟩, ?_, fun _ _ => rfl⟩
  intro t f _
  have same : t = 3 := f.sin.1.2.1
  subst t
  exact ⟨⟨.inl rfl, trivial, trivial⟩, 4, back.later, back.withinLife, back.trust⟩

theorem individual_return :
    (∃ t b, Fall base .sleeper 2 5 R base.actual t ∧ R.precedes t b ∧ During base .sleeper 2 5 R b ∧
      base.returnsTo base.actual .sleeper .son b ∧ base.helped base.actual .sleeper t ∧ commission .sleeper) ∧
    ¬ commission .living :=
  ⟨peter_restored (B := B allOn) (C := C) (intercedes := prayer)
    (readings .peterReturns) (fun _ => case_of_peter), fun h => by cases h⟩

theorem duty_of_neighbors : faithful .sleeper ∧ .sleeper ≠ Person.outsider :=
  gentle_restoration (P := base) (C := C) (B := B allOn) (t := 3) (p := .sleeper)
    (duty := faithful) (watch := fun x => x ≠ .outsider) (readings .restore)
    (fun _ _ f => ⟨f.1.1, fun e => f.1.1.elim
      (fun a => by cases a.symm.trans e) (fun a => by cases a.symm.trans e)⟩)
    (fall_at_three (h := .retained) (fun e => by cases e)).sin

-- The pastoral applications are local. The general promise remains inhabited.
def CounterPrayer (x : Person) := x = .living
def CounterDuty (x : Person) := x = .living

def PeterApplication (i : Gates) :=
  (B i).reading .peterReturns C.christ → PeterCase base .sleeper .son 2 5 R CounterPrayer commission

def NeighborApplication (i : Gates) :=
  ∀ x, (B i).reading .restore C.christ → base.sins base.actual x 3 → CounterDuty x ∧ faithful x

theorem no_case_text :
    PeterApplication (dropText .peterReturns) ∧
    ¬ PeterCase base .sleeper .son 2 5 R CounterPrayer commission ∧
    (B (dropText .peterReturns)).reading .restore .son ∧ Conf allOn :=
  ⟨fun g => False.elim (g.2 rfl), (fun h => by cases h.prayer),
    ⟨rfl, (fun e => by cases e)⟩, simultaneous.1.1⟩

theorem no_restore_text :
    NeighborApplication (dropText .restore) ∧ base.sins base.actual .sleeper 3 ∧
    ¬ CounterDuty .sleeper ∧ (B (dropText .restore)).reading .peterReturns .son ∧ Conf allOn :=
  ⟨fun _ h => False.elim (h.2 rfl), (fall_at_three (fun e => by cases e)).sin,
    (fun e => by cases e), ⟨rfl, (fun e => by cases e)⟩, simultaneous.1.1⟩

theorem no_individual_rule :
    PerseverancePremises (B allOn) ∧ Conf allOn ∧ ¬ PeterApplication allOn ∧
    faithful .sleeper ∧ .sleeper ≠ Person.outsider :=
  ⟨readings, simultaneous.1.1, (fun k => no_case_text.2.1 (k (readings .peterReturns))),
    duty_of_neighbors⟩

theorem no_duty_rule : PerseverancePremises (B allOn) ∧ Conf allOn ∧
    PeterCase base .sleeper .son 2 5 R prayer commission ∧ ¬ NeighborApplication allOn :=
  ⟨readings, simultaneous.1.1, case_of_peter, fun k =>
    no_restore_text.2.2.1 (k .sleeper (readings .restore) no_restore_text.2.1).1⟩

theorem date_person_and_terminal :
    base.faith base.actual .living .son 6 ∧ ¬ base.dies .living 5 ∧
    base.dies .sleeper 5 ∧ ¬ (base.outcome .retained).belongs .son .son 6 ∧
    S.livingFaith .sleeper .son ∧ ¬ (base.outcome .retained).belongs .sleeper .father 6 :=
  ⟨actual_end _ (.inr rfl), (fun q => by cases q.1), ⟨rfl, rfl⟩,
    fun q => q.1.1.elim (fun e => by cases e) (fun e => by cases e),
    ⟨.inl rfl, rfl⟩, (fun h => by cases h.2.1)⟩

theorem no_actual_continuity_needed :
    ¬ (base.faith .abandoned .sleeper .son 2 → base.faith .abandoned .sleeper .son 5) ∧
    base.allowed .abandoned ∧ ¬ base.returnsTo .abandoned .sleeper .son 4 := by
  have no := common_without_guarantee.2.2.2.1
  refine ⟨?_, trivial, fun a => a.2.2.1.elim (fun e => by cases e)
    (fun y => y.elim (fun e => by cases e) (fun e => by cases e))⟩
  intro g
  have v := g ⟨.inl rfl, rfl, .inl (Nat.le_refl _), trivial⟩
  exact no ⟨⟨v.1, v.2.2.1, fun _ => ⟨trivial,trivial,trivial,trivial⟩, fun e => by cases e⟩, rfl, rfl⟩

theorem no_glory_from_other_person :
    (base.outcome base.actual).belongs .living .son 6 ∧
    ¬ (base.outcome .abandoned).belongs .sleeper .son 6 ∧
    ¬ (base.outcome base.actual).belongs .outsider .son 6 :=
  ⟨simultaneous.2.1.2.1, common_without_guarantee.2.2.2.1, outside⟩

theorem revelation_without_access :
    SanctificationConfession C J S 0 .sleeper ∧
    (paths { recognized := False }).repents .retained .sleeper 3 4 ∧
    ¬ (paths { recognized := False }).faith .retained .sleeper .son 2 ∧ J.trusts .sleeper .son :=
  ⟨sanctified _ (.inl rfl), (restored_at_four (h := .retained) (fun e => by cases e) (.inl rfl)).repentance,
    fun a => a.2.2.2, .inl rfl, rfl⟩

theorem repentance_before_confession :
    let i : Gates := { confess := False }
    Return (paths i) .sleeper .son 2 5 R .retained 3 4 ∧
    ¬ (paths i).confesses .retained .sleeper 3 4 ∧
    ¬ (paths i).forgiven .retained .sleeper .son 3 4 :=
  ⟨valid_back trivial trivial trivial trivial trivial trivial, fun q => q.2.2.2,
    fun h => h.2.2.2.2.2.2.1⟩

theorem confession_without_pardon :
    let i : Gates := { pardon := False }
    Return (paths i) .sleeper .son 2 5 R .retained 3 4 ∧
    (paths i).confesses .retained .sleeper 3 4 ∧
    ¬ (paths i).forgiven .retained .sleeper .son 3 4 :=
  ⟨valid_back trivial trivial trivial trivial trivial trivial,
    ⟨(fall_at_three (h := .retained) (by intro e; cases e)).sin.1, .inl rfl, rfl, trivial⟩,
    fun q => q.2.2.2.2.2.2.2.1⟩

theorem previous_exposure_independent :
    (∀ t, ¬ base.sins .quiet .sleeper t) ∧
    Possible base (fun h => base.sins h .sleeper 3) ∧ base.helped .quiet .sleeper 3 ∧
    base.helped .retained .sleeper 3 :=
  ⟨fun _ h => h.1.2.2 rfl, ⟨.retained, trivial, (fall_at_three (fun e => by cases e)).sin⟩,
    ⟨.inl rfl, trivial, trivial⟩, ⟨.inl rfl, trivial, trivial⟩⟩

theorem refuses_wrong_final_instant :
    ¬ Horizon base .sleeper .son 2 6 6 R ∧ ¬ Horizon base .living .son 2 5 6 R ∧
    ¬ base.diesInChrist .retained .sleeper .son 4 :=
  ⟨fun h => Nat.lt_irrefl 6 h.boundary.2,
    fun h => Nat.ne_of_lt (Nat.lt_succ_self 5) h.boundary.1,
    fun h => Nat.ne_of_lt (Nat.lt_succ_self 4) h.2.2.2.2.1⟩

theorem credibility_of_gate : ¬ wide.initial .trueBeliever .outsider ∧
    wide.initial .trueBeliever .living ∧
    ¬ Secured wide .trueBeliever .faith .living := by
  refine ⟨(fun h => h.2.elim (fun e => by cases e) (fun e => by cases e)),
    ⟨⟨.inr rfl,rfl⟩,.inr rfl⟩, ?_⟩
  intro g
  have later := (g ⟨⟨.inr rfl,rfl⟩,.inr rfl⟩ .abandoned trivial).2.2.1
  exact later.elim (fun k => Nat.not_succ_le_self 2 (Nat.le_trans
    (Nat.le_succ_of_le (Nat.le_succ_of_le (Nat.le_succ 3))) k)) (fun a => a.elim
      (fun e => by cases e) (fun b => b.elim (fun e => by cases e)
        (fun y => y.elim (fun r => by cases r.1) (fun r => by cases r.1))))

theorem no_universal_return :
    base.sins .abandoned .sleeper 3 ∧
    ¬ (∃ t, base.repents .abandoned .sleeper 3 t) ∧
    ¬ (∃ t, base.forgiven .abandoned .sleeper .son 3 t) := by
  have n : ¬ back .abandoned :=
    fun k => k.elim (fun e => by cases e) (fun v => v.elim (fun e => by cases e) (fun e => by cases e))
  exact ⟨(fall_at_three (fun e => by cases e)).sin, fun h => h.elim (fun _ a => n a.2.1),
    fun h => h.elim (fun _ a => n a.2.1)⟩


-- A certificate on the restricted range can be applied to its actual outcome only.
theorem scope_of_guarantee :
    (∀ h, (selected (fun j => j = .quiet ∨ j = .retained ∨ j = .restored)
      (.inr (.inl rfl))).allowed h → (base.outcome h).belongs .sleeper .son 6) ∧
    ¬ Guaranteed base (fun h => (base.outcome h).belongs .sleeper .son 6) ∧
    Complete .sleeper := by
  have s := sanctified .sleeper (.inl rfl)
  have id : restricted.initial .trueBeliever .sleeper := ⟨s.justified.faith, s.renewed⟩
  refine ⟨?_, common_without_guarantee.2.2.1, by_profile _ (.inl rfl)⟩
  intro h allowed
  have fin := (baptist_profile .sleeper).trueFaith id h allowed
  have died := (membership 5).death h .sleeper trivial rfl fin ⟨rfl, rfl⟩
  exact (membership 5).includeDead h .sleeper trivial rfl rfl died rfl ⟨rfl, rfl⟩

theorem same_actual_different_range :
    (selected (fun j => j = .quiet ∨ j = .retained ∨ j = .restored)
      (.inr (.inl rfl))).actual = base.actual ∧
    ¬ ((fun j => j = Path.quiet ∨ j = .retained ∨ j = .restored) .abandoned) ∧
    base.allowed .abandoned :=
  ⟨rfl, fun z => z.elim (fun e => by cases e)
    (fun y => y.elim (fun e => by cases e) (fun e => by cases e)), trivial⟩

-- Audits
#print axioms TheoLib.Scripture.Perseverance.perseverance_claim_holds
#print axioms TheoLib.Soteriology.unbroken_implies_end
#print axioms TheoLib.Soteriology.perseverance_of_sanctification
#print axioms TheoLib.Soteriology.forgiveness_after_return
#print axioms TheoLib.Soteriology.resistance_and_risk
#print axioms TheoLib.Soteriology.peter_restored
#print axioms TheoLib.Soteriology.gentle_restoration
#print axioms TheoLib.Soteriology.belonging_of_perseverance
#print axioms TheoLib.Soteriology.glorification_of_perseverance
#print axioms renewed
#print axioms accepted
#print axioms sanctified
#print axioms incarnate
#print axioms cross
#print axioms risen
#print axioms gloryRules
#print axioms readings
#print axioms commonTexts
#print axioms life_order
#print axioms after_trial
#print axioms horizonFor
#print axioms commonBridgeFor
#print axioms horizon
#print axioms commonBridge
#print axioms membership
#print axioms common
#print axioms composed
#print axioms actual_end
#print axioms simultaneous
#print axioms can_resist_and_fall
#print axioms fall_at_three
#print axioms restored_at_four
#print axioms continuous_return
#print axioms absent_at_three
#print axioms interrupted
#print axioms later_departure
#print axioms quiet_life
#print axioms outside
#print axioms baptist_profile
#print axioms by_profile
#print axioms common_without_guarantee
#print axioms others
#print axioms attribution
#print axioms valid_back
#print axioms no_risk_when
#print axioms no_pardon_when
#print axioms omit_recognized
#print axioms omit_duty
#print axioms omit_care
#print axioms omit_trialOpen
#print axioms omit_risk
#print axioms omit_confess
#print axioms omit_pardon
#print axioms missing_hebrewsThree
#print axioms missing_peter
#print axioms missing_corinthians
#print axioms missing_advocate
#print axioms missing_confession
#print axioms no_advocate_pardon
#print axioms regret_alone
#print axioms renewed_trust_alone
#print axioms different_christ
#print axioms out_of_order
#print axioms before_death
#print axioms remaining_passages
#print axioms no_death_bridge
#print axioms no_dead_inclusion
#print axioms no_living_inclusion
#print axioms firstfruits_removed
#print axioms gathering_removed
#print axioms additional_only
#print axioms common_case_still_open
#print axioms person_shift
#print axioms case_of_peter
#print axioms individual_return
#print axioms duty_of_neighbors
#print axioms no_case_text
#print axioms no_restore_text
#print axioms no_individual_rule
#print axioms no_duty_rule
#print axioms date_person_and_terminal
#print axioms no_actual_continuity_needed
#print axioms no_glory_from_other_person
#print axioms revelation_without_access
#print axioms repentance_before_confession
#print axioms confession_without_pardon
#print axioms previous_exposure_independent
#print axioms refuses_wrong_final_instant
#print axioms credibility_of_gate
#print axioms no_universal_return
#print axioms scope_of_guarantee
#print axioms same_actual_different_range

end TheoLib.Tests.Perseverance
