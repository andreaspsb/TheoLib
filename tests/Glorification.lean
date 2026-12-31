import TheoLib.Profiles.Comparison.Glorification

set_option autoImplicit false

namespace TheoLib.Tests.Glorification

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

-- 0 = death of Christ, 1 = Easter, 2 = present, 3 = after death, 4 = coming.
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

theorem later : R.precedes 1 4 := Nat.lt_succ_of_lt (Nat.lt_succ_of_lt (Nat.lt_succ_self 1))

theorem historical_order : R.precedes 0 4 ∧ (0 : Nat) ≠ 1 ∧ (1 : Nat) ≠ 4 ∧ (0 : Nat) ≠ 4 :=
  order_of_coming risen later

inductive Step where
  | call | first | applyPromise | raiseDead | changeLiving | conform | gather | fulfill
  | purify | distinguish | permanent | excludeJudgment

structure Inputs where
  read : Claim → Prop := fun _ => True
  rule : Step → Prop := fun _ => True
  member : Person → Prop := faithful
  extra : Prop := True
  returns : Prop := True
  renewal : Prop := True
  bodily : Prop := True
  inOrder : Prop := True

def textOf (i : Inputs) : GlorificationBiblicalContext world.Person :=
  ⟨.son, fun a x => x = .son ∧ i.read a⟩

def conditions (i : Inputs) : GlorificationConditions time :=
  ⟨fun _ _ => i.extra⟩

noncomputable def start (x : Person) : AtComing :=
  Person.rec (motive := fun _ => AtComing) .dead .dead .dead .dead .alive .dead x

structure PromiseData (i : Inputs) (x : Person) : Prop where
  believer : faithful x
  member : i.member x
  extra : i.extra
  returns : i.returns
  renewed : i.renewal
  bodily : i.bodily
  order : i.inOrder
  calling : i.read .calling
  firstfruits : i.read .firstfruits
  spirit : i.read .spirit
  call : i.rule .call
  first : i.rule .first
  applyPromise : i.rule .applyPromise

structure Outcome (i : Inputs) (x : Person) : Prop where
  promise : PromiseData i x
  change : i.read .change
  branch : match start x with
    | .dead => i.rule .raiseDead
    | .alive => i.rule .changeLiving

noncomputable def model (i : Inputs) : GlorificationModel time where
  coming x t := x = .son ∧ t = 4 ∧ i.returns
  firstfruits x t := x = .son ∧ t = 1 ∧ i.read .firstfruits ∧ i.rule .first ∧ i.bodily ∧ i.inOrder
  called x c := faithful x ∧ c = .son ∧ i.renewal ∧ i.read .calling ∧ i.rule .call
  belongs x c t := i.member x ∧ c = .son ∧ t = 4
  promised x c t := PromiseData i x ∧ c = .son ∧ t = 4
  before x _ := start x
  raised x t := t = 4 ∧ (x = .outsider ∨ (Outcome i x ∧ start x = .dead))
  toLife x t := t = 4 ∧ Outcome i x ∧ start x = .dead
  toJudgment x t := x = .outsider ∧ t = 4
  changedAlive x t := t = 4 ∧ Outcome i x ∧ start x = .alive
  incorruptible x t := t = 4 ∧ Outcome i x
  conformed x c t := t = 4 ∧ c = .son ∧ Outcome i x ∧ i.read .likeness ∧ i.rule .conform
  sharesGlory x c t := t = 4 ∧ c = .son ∧ Outcome i x ∧ i.read .likeness ∧ i.rule .conform ∧ i.rule .fulfill
  foreverWith x c t := t = 4 ∧ c = .son ∧ Outcome i x ∧ i.read .gathering ∧ i.rule .gather
  hopesForLikeness x c := faithful x ∧ c = .son
  seeksPurity x := faithful x ∧ i.read .hope ∧ i.rule .purify

-- Disable an input independently of the other readings and other rules.
def spiritOf (i : Inputs) : SanctificationModel world :=
  { S with renewedBySpirit := fun p => faithful p ∧ i.renewal }

def historical (i : Inputs) : ResurrectionModel time states :=
  { R with isBodilyState := fun s => s = true ∧ i.bodily
           precedes := fun a b => Nat.lt a b ∧ (a = 1 → i.inOrder) }

structure Remaining (i : Inputs) : Prop where
  call : i.rule .call → ∀ x, (textOf i).reading .calling C.christ →
    (spiritOf i).renewedBySpirit x → J.trusts x C.christ → (model i).called x C.christ
  first : i.rule .first → (textOf i).reading .firstfruits C.christ →
    states.stateAt C.christ 1 (historical i).bodilyRisenState →
    (historical i).isBodilyState (historical i).bodilyRisenState →
    (historical i).precedes 1 4 → (model i).firstfruits C.christ 1
  applyPromise : i.rule .applyPromise → ∀ x, (textOf i).reading .spirit C.christ →
    (model i).firstfruits C.christ 1 → (spiritOf i).renewedBySpirit x →
    (model i).called x C.christ → (model i).belongs x C.christ 4 →
    (model i).coming C.christ 4 → (conditions i).additional x 4 → (model i).promised x C.christ 4
  raiseDead : i.rule .raiseDead → ∀ x, (textOf i).reading .change C.christ →
    (model i).promised x C.christ 4 → start x = .dead →
    ((model i).raised x 4 ∧ (model i).toLife x 4) ∧ (model i).incorruptible x 4
  changeLiving : i.rule .changeLiving → ∀ x, (textOf i).reading .change C.christ →
    (model i).promised x C.christ 4 → start x = .alive →
    (model i).changedAlive x 4 ∧ (model i).incorruptible x 4
  conform : i.rule .conform → ∀ x, (textOf i).reading .likeness C.christ →
    (model i).promised x C.christ 4 → Arrival (model i) x 4 →
    (model i).incorruptible x 4 → (model i).conformed x C.christ 4
  gather : i.rule .gather → ∀ x, (textOf i).reading .gathering C.christ →
    (model i).promised x C.christ 4 → Arrival (model i) x 4 → (model i).foreverWith x C.christ 4
  fulfill : i.rule .fulfill → ∀ x, (textOf i).reading .calling C.christ →
    (model i).called x C.christ → GlorifiedBody (model i) x C.christ 4 →
    (model i).sharesGlory x C.christ 4

theorem retained (i : Inputs) : Remaining i where
  call := fun k _ t n _ => ⟨n.1, rfl, n.2, t.2, k⟩
  first := fun k t _ b o => ⟨rfl, rfl, t.2, k, b.2, o.2 rfl⟩
  applyPromise := fun k _ t f n a m v e =>
    ⟨⟨n.1, m.1, e, v.2.2, n.2, f.2.2.2.2.1, f.2.2.2.2.2,
      a.2.2.2.1, f.2.2.1, t.2, a.2.2.2.2, f.2.2.2.1, k⟩, rfl, rfl⟩
  raiseDead := by
    intro k x t h dead
    have branch : Outcome i x := ⟨h.1, t.2, by rw [dead]; exact k⟩
    exact ⟨⟨⟨rfl, .inr ⟨branch, dead⟩⟩, ⟨rfl, branch, dead⟩⟩, ⟨rfl, branch⟩⟩
  changeLiving := by
    intro k x t h alive
    have branch : Outcome i x := ⟨h.1, t.2, by rw [alive]; exact k⟩
    exact ⟨⟨rfl, branch, alive⟩, ⟨rfl, branch⟩⟩
  conform := fun k _ t _ _ inc => ⟨rfl, rfl, inc.2, t.2, k⟩
  gather := by
    intro k x t _ a
    have out : Outcome i x := by
      unfold Arrival at a
      cases e : start x with
      | dead =>
        change (match start x with
          | .dead => (model i).raised x 4 ∧ (model i).toLife x 4
          | .alive => (model i).changedAlive x 4) at a
        rw [e] at a
        exact a.2.2.1
      | alive =>
        change (match start x with
          | .dead => (model i).raised x 4 ∧ (model i).toLife x 4
          | .alive => (model i).changedAlive x 4) at a
        rw [e] at a
        exact a.2.1
    exact ⟨rfl, rfl, out, t.2, k⟩
  fulfill := fun k _ _ _ h => ⟨rfl, rfl, h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2, k⟩

abbrev full : Inputs := {}

theorem texts : GlorificationPremises (textOf full) := fun _ => ⟨rfl, trivial⟩

theorem bridge : GlorificationBridge (model full) 4 (textOf full) C J S states R (conditions full) 1 := by
  have a := retained full
  exact ⟨rfl, (fun x t n => a.call trivial x t ⟨n, trivial⟩), fun t e b o => a.first trivial t e ⟨b, trivial⟩ ⟨o, fun _ => trivial⟩,
    fun x t f n => a.applyPromise trivial x t f ⟨n, trivial⟩, a.raiseDead trivial,
    a.changeLiving trivial, a.conform trivial, a.gather trivial, a.fulfill trivial⟩

abbrev Final (i : Inputs) (x : Person) := GlorificationConfession (model i) x .son 4

theorem integrated (x : Person) (a : faithful x) :
    ResurrectionConfession M T C time states R 0 1 ∧ SanctificationConfession C J S 0 x ∧ Final full x :=
  glorification_of_scripture_and_justification (D := D) ⟨⟨rfl, rfl⟩, rfl, rfl⟩ cross
    incarnate (by intro h; cases h) (accepted x a) (show Scripture.Sanctification.SanctificationPremises F from ⟨trivial, trivial, trivial, trivial, trivial, trivial⟩)
    renewed (fun c _ _ => texts c) bridge ⟨rfl, rfl, trivial⟩ later ⟨a, rfl, rfl⟩ trivial

theorem both :
    Person.sleeper ≠ Person.living ∧ (model full).toLife .sleeper 4 ∧
    (model full).changedAlive .living 4 ∧ (model full).foreverWith .sleeper .son 4 ∧
    (model full).foreverWith .living .son 4 :=
  together_at_coming (integrated .sleeper (.inl rfl)).2.2 (integrated .living (.inr rfl)).2.2 rfl rfl

theorem outsider_judged : (model full).raised .outsider 4 ∧
    ¬ (model full).toLife .outsider 4 ∧ ¬ (model full).sharesGlory .outsider .son 4 := by
  have rule : ∀ x, (textOf full).reading .judgment C.christ →
      (model full).toJudgment x 4 → ¬ (model full).toLife x 4 := by
    intro x _ j l
    have f := l.2.1.promise.believer
    change x = Person.outsider ∧ _ at j
    rw [j.1] at f
    cases f with
    | inl e => cases e
    | inr e => cases e
  exact ⟨⟨rfl, .inl rfl⟩, judgment_limit (G := model full) (C := C) (B := textOf full)
    (p := .outsider) (vnd := 4) (texts .judgment) rule
    (fun h => ⟨rfl, rfl, h.2.2.1, trivial, trivial⟩)
    (fun h _ => h.2.2.1.promise.believer.elim ((fun e => by cases e)) ((fun e => by cases e)))
    ⟨rfl, rfl⟩⟩

theorem present_purity : (model full).seeksPurity .living :=
  purification_from_hope (G := model full) (C := C) (B := textOf full) (p := .living)
    (texts .hope) (fun _ h a => ⟨a.1, h.2, trivial⟩) ⟨.inr rfl, rfl⟩

theorem requires_outcome {i : Inputs} {x : Person} (h : Final i x) : Outcome i x := h.body.1.2

def Retains (i : Inputs) : Prop :=
  Remaining i ∧ (model i).coming .son 4 ∧
  ∀ x, faithful x → SanctificationConfession C J S 0 x ∧ (model i).belongs x .son 4 ∧
    (conditions i).additional x 4

def FailsBoth (i : Inputs) : Prop := ¬ Final i .sleeper ∧ ¬ Final i .living

theorem fails_both {i : Inputs} (h : ∀ x, Final i x → False) : FailsBoth i :=
  ⟨h _, h _⟩

def omitText (a : Claim) : Inputs := { read := fun b => b ≠ a }

theorem retain_text (a : Claim) : Retains (omitText a) ∧
    (scripture (textOf (omitText a))).affirmed a ∧ ¬ (scripture (textOf (omitText a))).meaning a ∧
    ∀ b, b ≠ a → (scripture (textOf (omitText a))).meaning b :=
  ⟨⟨retained _, ⟨rfl, rfl, trivial⟩, fun x f => ⟨sanctified x f, ⟨f, rfl, rfl⟩, trivial⟩⟩,
    trivial, fun h => h.2 rfl, fun _ ne => ⟨rfl, ne⟩⟩

theorem missing_calling : Retains (omitText .calling) ∧ FailsBoth (omitText .calling) :=
  ⟨(retain_text _).1, fails_both (fun _ h => (requires_outcome h).promise.calling rfl)⟩

theorem missing_spirit : Retains (omitText .spirit) ∧ FailsBoth (omitText .spirit) :=
  ⟨(retain_text _).1, fails_both (fun _ h => (requires_outcome h).promise.spirit rfl)⟩

theorem missing_firstfruits : Retains (omitText .firstfruits) ∧ FailsBoth (omitText .firstfruits) :=
  ⟨(retain_text _).1, fails_both (fun _ h => (requires_outcome h).promise.firstfruits rfl)⟩

theorem missing_change : Retains (omitText .change) ∧ FailsBoth (omitText .change) :=
  ⟨(retain_text _).1, fails_both (fun _ h => (requires_outcome h).change rfl)⟩

theorem missing_likeness : Retains (omitText .likeness) ∧ FailsBoth (omitText .likeness) :=
  ⟨(retain_text _).1, fails_both (fun _ h => h.body.2.2.2.2.1 rfl)⟩

theorem missing_gathering : Retains (omitText .gathering) ∧ FailsBoth (omitText .gathering) :=
  ⟨(retain_text _).1, fails_both (fun _ h => h.communion.2.2.2.1 rfl)⟩

def omitRule (a : Step) : Inputs := { rule := fun b => b ≠ a }

theorem retain_rule (a : Step) : Retains (omitRule a) ∧ GlorificationPremises (textOf (omitRule a)) ∧
    ¬ (omitRule a).rule a ∧ ∀ b, b ≠ a → (omitRule a).rule b :=
  ⟨⟨retained _, ⟨rfl, rfl, trivial⟩, fun x f => ⟨sanctified x f, ⟨f, rfl, rfl⟩, trivial⟩⟩,
    texts, fun h => h rfl, fun _ h => h⟩

theorem without_call : Retains (omitRule .call) ∧ FailsBoth (omitRule .call) :=
  ⟨(retain_rule _).1, fails_both (fun _ h => (requires_outcome h).promise.call rfl)⟩

theorem without_first : Retains (omitRule .first) ∧ FailsBoth (omitRule .first) :=
  ⟨(retain_rule _).1, fails_both (fun _ h => (requires_outcome h).promise.first rfl)⟩

theorem without_applyPromise : Retains (omitRule .applyPromise) ∧ FailsBoth (omitRule .applyPromise) :=
  ⟨(retain_rule _).1, fails_both (fun _ h => (requires_outcome h).promise.applyPromise rfl)⟩

theorem without_conform : Retains (omitRule .conform) ∧ FailsBoth (omitRule .conform) :=
  ⟨(retain_rule _).1, fails_both (fun _ h => h.body.2.2.2.2.2 rfl)⟩

theorem without_gather : Retains (omitRule .gather) ∧ FailsBoth (omitRule .gather) :=
  ⟨(retain_rule _).1, fails_both (fun _ h => h.communion.2.2.2.2 rfl)⟩

theorem without_fulfill : Retains (omitRule .fulfill) ∧ FailsBoth (omitRule .fulfill) :=
  ⟨(retain_rule _).1, fails_both (fun _ h => h.glory.2.2.2.2.2 rfl)⟩

theorem without_dead : Retains (omitRule .raiseDead) ∧ ¬ Final (omitRule .raiseDead) .sleeper ∧
    Final (omitRule .raiseDead) .living := by
  have o : Outcome (omitRule .raiseDead) .living :=
    ⟨⟨.inr rfl, .inr rfl, trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial,
      (fun e => by cases e), (fun e => by cases e), (fun e => by cases e)⟩, trivial, (fun e => by cases e)⟩
  exact ⟨(retain_rule _).1, fun h => (requires_outcome h).branch rfl,
    ⟨⟨rfl, o, rfl⟩, ⟨⟨rfl, o⟩, ⟨rfl, rfl, o, trivial, (fun e => by cases e)⟩⟩,
      ⟨rfl, rfl, o, trivial, (fun e => by cases e), (fun e => by cases e)⟩,
      ⟨rfl, rfl, o, trivial, (fun e => by cases e)⟩⟩⟩

theorem without_living : Retains (omitRule .changeLiving) ∧ ¬ Final (omitRule .changeLiving) .living ∧
    Final (omitRule .changeLiving) .sleeper := by
  have o : Outcome (omitRule .changeLiving) .sleeper :=
    ⟨⟨.inl rfl, .inl rfl, trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial,
      (fun e => by cases e), (fun e => by cases e), (fun e => by cases e)⟩, trivial, (fun e => by cases e)⟩
  exact ⟨(retain_rule _).1, fun h => (requires_outcome h).branch rfl,
    ⟨⟨⟨rfl, .inr ⟨o, rfl⟩⟩, ⟨rfl, o, rfl⟩⟩, ⟨⟨rfl, o⟩, ⟨rfl, rfl, o, trivial, (fun e => by cases e)⟩⟩,
      ⟨rfl, rfl, o, trivial, (fun e => by cases e), (fun e => by cases e)⟩,
      ⟨rfl, rfl, o, trivial, (fun e => by cases e)⟩⟩⟩

abbrev lost : Inputs := { member := fun p => p = .living }

theorem no_presumption :
    SanctificationConfession C J S 0 .sleeper ∧ S.livingFaith .sleeper .son ∧
    S.canResistSin .sleeper ∧ (model lost).firstfruits .son 1 ∧
    (conditions lost).additional .sleeper 4 ∧ Remaining lost ∧
    ¬ (model lost).belongs .sleeper .son 4 ∧ ¬ Final lost .sleeper :=
  ⟨sanctified _ (.inl rfl), ⟨.inl rfl, rfl⟩, .inl rfl,
    ⟨rfl, rfl, trivial, trivial, trivial, trivial⟩, trivial, retained _,
    (fun h => by cases h.1), (fun h => by cases (requires_outcome h).promise.member)⟩

theorem lacking_extra :
    let i : Inputs := { extra := False }
    Remaining i ∧ GlorificationPremises (textOf i) ∧ FailsBoth i :=
  ⟨retained _, texts, fails_both (fun _ h => (requires_outcome h).promise.extra)⟩

theorem lacking_returns :
    let i : Inputs := { returns := False }
    Remaining i ∧ GlorificationPremises (textOf i) ∧ FailsBoth i :=
  ⟨retained _, texts, fails_both (fun _ h => (requires_outcome h).promise.returns)⟩

theorem lacking_renewal :
    let i : Inputs := { renewal := False }
    Remaining i ∧ GlorificationPremises (textOf i) ∧ FailsBoth i :=
  ⟨retained _, texts, fails_both (fun _ h => (requires_outcome h).promise.renewed)⟩

theorem lacking_bodily :
    let i : Inputs := { bodily := False }
    Remaining i ∧ GlorificationPremises (textOf i) ∧ FailsBoth i :=
  ⟨retained _, texts, fails_both (fun _ h => (requires_outcome h).promise.bodily)⟩

theorem lacking_inOrder :
    let i : Inputs := { inOrder := False }
    Remaining i ∧ GlorificationPremises (textOf i) ∧ FailsBoth i :=
  ⟨retained _, texts, fails_both (fun _ h => (requires_outcome h).promise.order)⟩

theorem foreign_subject :
    let b : GlorificationBiblicalContext world.Person := ⟨.outsider, fun _ x => x = .outsider⟩
    GlorificationPremises b ∧ ¬ GlorificationBridge (model full) 4 b C J S states R (conditions full) 1 :=
  ⟨fun _ => rfl, fun h => by cases h.sameChrist⟩

theorem wrong_time : ¬ R.precedes 1 0 ∧ ¬ (model full).coming .son 0 ∧
    ¬ (model full).belongs .sleeper .son 0 ∧ ¬ GlorificationConfession (model full) .sleeper .son 0 :=
  ⟨Nat.not_lt_zero _, (fun h => by cases h.2.1), (fun h => by cases h.2.2),
    (fun h => by cases h.body.1.1)⟩

theorem no_death_for_living : (model full).changedAlive .living 4 ∧ ¬ (model full).raised .living 4 :=
  ⟨both.2.2.1, fun h => h.2.elim ((fun e => by cases e)) (fun a => by cases a.2)⟩

theorem mere_change :
    let g : GlorificationModel time := { model full with changedAlive := fun _ _ => True, toLife := fun _ _ => False }
    g.changedAlive .sleeper 4 ∧ ¬ GlorificationConfession g .sleeper .son 4 :=
  ⟨trivial, fun h => (dead_to_life h rfl).2⟩

-- Vary only the auxiliary reading or application. Core inputs remain available.
def Pastoral (i : Inputs) : Prop :=
  i.rule .purify → ∀ x, (textOf i).reading .hope C.christ →
    (model i).hopesForLikeness x C.christ → (model i).seeksPurity x

theorem pastoral_rules (i : Inputs) : Pastoral i :=
  fun k _ h a => ⟨a.1, h.2, k⟩

theorem no_hope_reading : Retains (omitText .hope) ∧ Pastoral (omitText .hope) ∧
    (model (omitText .hope)).hopesForLikeness .living .son ∧
    ¬ (model (omitText .hope)).seeksPurity .living :=
  ⟨(retain_text _).1, pastoral_rules _, ⟨.inr rfl, rfl⟩, fun h => h.2.1 rfl⟩

theorem no_purification_rule : Retains (omitRule .purify) ∧
    (model (omitRule .purify)).hopesForLikeness .living .son ∧
    ¬ (model (omitRule .purify)).seeksPurity .living :=
  ⟨(retain_rule _).1, ⟨.inr rfl, rfl⟩, fun h => h.2.2 rfl⟩

-- A third, judged person permits independent variations without changing either faithful case.
structure Limits (i : Inputs) (life glory presence : Prop) : Prop where
  distinguish : i.rule .distinguish → (textOf i).reading .judgment C.christ →
    (model i).toJudgment .outsider 4 → ¬ life
  permanent : i.rule .permanent → glory → presence
  excludeJudgment : i.rule .excludeJudgment → presence → ¬ (model i).toJudgment .outsider 4

theorem no_judgment_reading : Retains (omitText .judgment) ∧
    Limits (omitText .judgment) True False False ∧ (model (omitText .judgment)).toJudgment .outsider 4 :=
  ⟨(retain_text _).1, ⟨fun _ h _ _ => h.2 rfl, fun _ h => h, fun _ h _ => h⟩, rfl, rfl⟩

theorem no_distinction : Retains (omitRule .distinguish) ∧
    Limits (omitRule .distinguish) True False False ∧ (model (omitRule .distinguish)).toJudgment .outsider 4 :=
  ⟨(retain_rule _).1, ⟨fun h _ _ _ => h rfl, fun _ h => h, fun _ h _ => h⟩, rfl, rfl⟩

theorem no_permanence : Retains (omitRule .permanent) ∧
    Limits (omitRule .permanent) False True False ∧ (model (omitRule .permanent)).toJudgment .outsider 4 :=
  ⟨(retain_rule _).1, ⟨fun _ _ _ h => h, fun h _ => h rfl, fun _ h _ => h⟩, rfl, rfl⟩

theorem no_exclusion : Retains (omitRule .excludeJudgment) ∧
    Limits (omitRule .excludeJudgment) False True True ∧ (model (omitRule .excludeJudgment)).toJudgment .outsider 4 :=
  ⟨(retain_rule _).1, ⟨fun _ _ _ h => h, fun _ h => h, fun h _ _ => h rfl⟩, rfl, rfl⟩

theorem no_bodily_easter :
    SanctificationConfession C J S 0 .living ∧
    ¬ ResurrectionConfession M T C time states (historical { bodily := False }) 0 1 ∧
    FailsBoth { bodily := False } :=
  ⟨sanctified _ (.inr rfl), fun h => h.bodilyRisen.2, lacking_bodily.2.2⟩

theorem no_renewal :
    ResurrectionConfession M T C time states R 0 1 ∧
    JustificationConfession C J 0 .living ∧
    ¬ SanctificationConfession C J (spiritOf { renewal := False }) 0 .living ∧
    FailsBoth { renewal := False } :=
  ⟨risen, accepted _ (.inr rfl), fun h => h.renewed.2, lacking_renewal.2.2⟩

theorem actual_prior_coming :
    let g : GlorificationModel time := { model full with coming := fun x t => x = .son ∧ t = 0 }
    g.coming .son 0 ∧ ¬ R.precedes 1 0 ∧ ¬ GlorificationConfession g .living .son 0 :=
  ⟨⟨rfl, rfl⟩, Nat.not_lt_zero _, fun h => by cases h.body.1.1⟩

theorem mismatch_person : Final full .living ∧ ¬ Final full .outsider :=
  ⟨(integrated _ (.inr rfl)).2.2, fun g => outsider_judged.2.2 g.glory⟩

theorem isolate_incorruptible :
    let g : GlorificationModel time := { model full with incorruptible := fun _ _ => False }
    Arrival g .living 4 ∧ g.conformed .living .son 4 ∧ g.sharesGlory .living .son 4 ∧ g.foreverWith .living .son 4 ∧
    ¬ GlorificationConfession g .living .son 4 := by
  have h := (integrated .living (.inr rfl)).2.2
  exact ⟨h.arrival, h.body.2, h.glory, h.communion, fun a => a.body.1⟩

theorem isolate_conformed :
    let g : GlorificationModel time := { model full with conformed := fun _ _ _ => False }
    Arrival g .living 4 ∧ g.incorruptible .living 4 ∧ g.sharesGlory .living .son 4 ∧ g.foreverWith .living .son 4 ∧
    ¬ GlorificationConfession g .living .son 4 := by
  have h := (integrated .living (.inr rfl)).2.2
  exact ⟨h.arrival, h.body.1, h.glory, h.communion, fun a => a.body.2⟩

theorem isolate_sharesGlory :
    let g : GlorificationModel time := { model full with sharesGlory := fun _ _ _ => False }
    Arrival g .living 4 ∧ g.incorruptible .living 4 ∧ g.conformed .living .son 4 ∧ g.foreverWith .living .son 4 ∧
    ¬ GlorificationConfession g .living .son 4 := by
  have h := (integrated .living (.inr rfl)).2.2
  exact ⟨h.arrival, h.body.1, h.body.2, h.communion, fun a => a.glory⟩

theorem isolate_foreverWith :
    let g : GlorificationModel time := { model full with foreverWith := fun _ _ _ => False }
    Arrival g .living 4 ∧ g.incorruptible .living 4 ∧ g.conformed .living .son 4 ∧ g.sharesGlory .living .son 4 ∧
    ¬ GlorificationConfession g .living .son 4 := by
  have h := (integrated .living (.inr rfl)).2.2
  exact ⟨h.arrival, h.body.1, h.body.2, h.glory, fun a => a.communion⟩

open TheoLib.Profiles TheoLib.Profiles.Wesleyan TheoLib.Profiles.Westminster
open TheoLib.Profiles.Comparison

def holiness (actual : Bool) : HolinessModel.{0,0,0} world where
  State := Bool
  Part := Bool
  part := true
  regenerate := faithful
  current _ := actual
  admissible _ _ := True
  present _ := trivial
  remnant _ _ _ := False
  struggle _ _ := False
  lovesGodFully _ s := s = true
  lovesNeighborFully _ s := s = true
  righteous _ s := s = true
  holy _ s := s = true
  freeFromDominion _ s := s = true
  maySinLater _ _ := True
  infirmity _ _ := True
  ignorance _ _ := True
  mistake _ _ := True

def history (actual : Bool) : PersonalHistory (holiness actual) time where
  duringLife x s t := faithful x ∧ s = actual ∧ t = 2
  valid _ _ _ _ := trivial
  deceased x t := x = .sleeper ∧ t = 3
  perfectSoul x t := x = .sleeper ∧ t = 3
  awaitsBody x t := x = .sleeper ∧ t = 3
  soulInGlory x t := x = .sleeper ∧ t = 3

theorem love_present : LoveNow (TM := time) (holiness true) .sleeper 2 (history true) :=
  ⟨⟨.inl rfl, rfl, rfl⟩, ⟨⟨rfl, rfl⟩, rfl, rfl, rfl⟩, trivial⟩

theorem interim : Awaiting (TM := time) (holiness true) .sleeper 3 (history true) :=
  ⟨⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩


-- One beneficiary and a single chronology, ending with the actual composed proof.
theorem joint_history :
    R.precedes 2 3 ∧ R.precedes 3 4 ∧ (holiness true).regenerate .sleeper ∧
    SanctificationConfession C J S 0 .sleeper ∧
    LoveNow (TM := time) (holiness true) .sleeper 2 (history true) ∧
    ArticleXI (holiness true) .sleeper ∧
    ¬ GlorifiedBody (model full) .sleeper .son 2 ∧
    Awaiting (TM := time) (holiness true) .sleeper 3 (history true) ∧
    WaitingExcludes (holiness true) (model full) .sleeper .son 3 (history true) ∧
    (model full).before .sleeper 4 = .dead ∧
    LastDay (model full) .sleeper .son 4 ∧ Final full .sleeper := by
  have result := integrated .sleeper (.inl rfl)
  exact ⟨Nat.lt_succ_self 2, Nat.lt_succ_self 3, .inl rfl, result.2.1, love_present,
    possibility_of_actual (TM := time) (holiness true) .sleeper 2 love_present,
    fun g => Nat.ne_of_lt (Nat.lt_succ_of_lt (Nat.lt_succ_self 2)) g.1.1,
    interim, fun _ g => Nat.ne_of_lt (Nat.lt_succ_self 3) g.1.1,
    rfl, bodily_fulfillment result.2.2, result.2.2⟩

-- Audits
#print axioms glorification_of_sanctification_and_resurrection
#print axioms glorification_of_scripture_and_justification
#print axioms order_of_coming
#print axioms dead_to_life
#print axioms living_transformed
#print axioms together_at_coming
#print axioms purification_from_hope
#print axioms judgment_limit
#print axioms glorification_claim_holds
#print axioms renewed
#print axioms accepted
#print axioms sanctified
#print axioms incarnate
#print axioms cross
#print axioms risen
#print axioms later
#print axioms historical_order
#print axioms retained
#print axioms texts
#print axioms bridge
#print axioms integrated
#print axioms both
#print axioms outsider_judged
#print axioms present_purity
#print axioms requires_outcome
#print axioms fails_both
#print axioms retain_text
#print axioms missing_calling
#print axioms missing_spirit
#print axioms missing_firstfruits
#print axioms missing_change
#print axioms missing_likeness
#print axioms missing_gathering
#print axioms retain_rule
#print axioms without_call
#print axioms without_first
#print axioms without_applyPromise
#print axioms without_conform
#print axioms without_gather
#print axioms without_fulfill
#print axioms without_dead
#print axioms without_living
#print axioms no_presumption
#print axioms lacking_extra
#print axioms lacking_returns
#print axioms lacking_renewal
#print axioms lacking_bodily
#print axioms lacking_inOrder
#print axioms foreign_subject
#print axioms wrong_time
#print axioms no_death_for_living
#print axioms mere_change
#print axioms pastoral_rules
#print axioms no_hope_reading
#print axioms no_purification_rule
#print axioms no_judgment_reading
#print axioms no_distinction
#print axioms no_permanence
#print axioms no_exclusion
#print axioms no_bodily_easter
#print axioms no_renewal
#print axioms actual_prior_coming
#print axioms mismatch_person
#print axioms isolate_incorruptible
#print axioms isolate_conformed
#print axioms isolate_sharesGlory
#print axioms isolate_foreverWith
#print axioms love_present
#print axioms interim
#print axioms joint_history

end TheoLib.Tests.Glorification
