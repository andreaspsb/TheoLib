import TheoLib.Scripture.Glorification
import TheoLib.Soteriology.Sanctification
import TheoLib.Christology.Resurrection

set_option autoImplicit false

namespace TheoLib.Soteriology

open TheoLib.Christology TheoLib.Scripture.Glorification

universe u v w z

inductive AtComing where
  | dead | alive

variable {O : Ontology.{v}} {TM : TemporalModel.{v,w} O}

structure GlorificationConditions (TM : TemporalModel.{v,w} O) where
  additional : O.Person → TM.Moment → Prop

structure GlorificationModel (TM : TemporalModel.{v,w} O) where
  coming : O.Person → TM.Moment → Prop
  firstfruits : O.Person → TM.Moment → Prop
  called : O.Person → O.Person → Prop
  belongs : O.Person → O.Person → TM.Moment → Prop
  promised : O.Person → O.Person → TM.Moment → Prop
  before : O.Person → TM.Moment → AtComing
  raised : O.Person → TM.Moment → Prop
  toLife : O.Person → TM.Moment → Prop
  toJudgment : O.Person → TM.Moment → Prop
  changedAlive : O.Person → TM.Moment → Prop
  incorruptible : O.Person → TM.Moment → Prop
  conformed : O.Person → O.Person → TM.Moment → Prop
  sharesGlory : O.Person → O.Person → TM.Moment → Prop
  foreverWith : O.Person → O.Person → TM.Moment → Prop
  hopesForLikeness : O.Person → O.Person → Prop
  seeksPurity : O.Person → Prop

variable (G : GlorificationModel TM) (p c : O.Person) (vnd : TM.Moment)

def Arrival : Prop :=
  match G.before p vnd with
  | .dead => G.raised p vnd ∧ G.toLife p vnd
  | .alive => G.changedAlive p vnd

def GlorifiedBody : Prop := G.incorruptible p vnd ∧ G.conformed p c vnd

structure GlorificationConfession : Prop where
  arrival : Arrival G p vnd
  body : GlorifiedBody G p c vnd
  glory : G.sharesGlory p c vnd
  communion : G.foreverWith p c vnd

variable (B : GlorificationBiblicalContext O.Person) (C : ChristologyContext O)
    (J : JustificationModel TM) (S : SanctificationModel O)
    (SM : StateModel.{v,w,z} TM) (R : ResurrectionModel TM SM)
    (K : GlorificationConditions TM) (r : TM.Moment)

/-- Each rule is independently testable, even for a single beneficiary. -/
structure GlorificationBridge : Prop where
  sameChrist : B.christ = C.christ
  call : ∀ x, B.reading .calling C.christ → S.renewedBySpirit x → J.trusts x C.christ →
    G.called x C.christ
  first : B.reading .firstfruits C.christ → SM.stateAt C.christ r R.bodilyRisenState →
    R.isBodilyState R.bodilyRisenState → R.precedes r vnd → G.firstfruits C.christ r
  applyPromise : ∀ x, B.reading .spirit C.christ → G.firstfruits C.christ r →
    S.renewedBySpirit x → G.called x C.christ → G.belongs x C.christ vnd →
    G.coming C.christ vnd → K.additional x vnd → G.promised x C.christ vnd
  raiseDead : ∀ x, B.reading .change C.christ → G.promised x C.christ vnd →
    G.before x vnd = .dead → (G.raised x vnd ∧ G.toLife x vnd) ∧ G.incorruptible x vnd
  changeLiving : ∀ x, B.reading .change C.christ → G.promised x C.christ vnd →
    G.before x vnd = .alive → G.changedAlive x vnd ∧ G.incorruptible x vnd
  conform : ∀ x, B.reading .likeness C.christ → G.promised x C.christ vnd →
    Arrival G x vnd → G.incorruptible x vnd → G.conformed x C.christ vnd
  gather : ∀ x, B.reading .gathering C.christ → G.promised x C.christ vnd →
    Arrival G x vnd → G.foreverWith x C.christ vnd
  fulfill : ∀ x, B.reading .calling C.christ → G.called x C.christ →
    GlorifiedBody G x C.christ vnd → G.sharesGlory x C.christ vnd

variable {G p c vnd B C J S SM R K r} {d : TM.Moment}
    {M : IncarnationModel O} {T : TrinityContext O}

theorem glorification_of_sanctification_and_resurrection
    (s : SanctificationConfession C J S d p)
    (res : ResurrectionConfession M T C TM SM R d r)
    (h : CoreReadings B) (b : GlorificationBridge G vnd B C J S SM R K r)
    (coming : G.coming C.christ vnd) (order : R.precedes r vnd)
    (member : G.belongs p C.christ vnd) (extra : K.additional p vnd) :
    GlorificationConfession G p C.christ vnd := by
  have read : ∀ a, a ≠ Claim.hope → a ≠ Claim.judgment → B.reading a C.christ :=
    fun a n m => b.sameChrist ▸ h a n m
  have call := b.call p (read .calling (by intro e; cases e) (by intro e; cases e))
    s.renewed s.justified.faith
  have first := b.first (read .firstfruits (by intro e; cases e) (by intro e; cases e))
    res.risenAt res.bodilyRisen order
  have promise := b.applyPromise p (read .spirit (by intro e; cases e) (by intro e; cases e))
    first s.renewed call member coming extra
  have change := read .change (by intro e; cases e) (by intro e; cases e)
  have outcome : Arrival G p vnd ∧ G.incorruptible p vnd := by
    unfold Arrival
    cases e : G.before p vnd with
    | dead => exact b.raiseDead p change promise e
    | alive => exact b.changeLiving p change promise e
  have body : GlorifiedBody G p C.christ vnd :=
    ⟨outcome.2, b.conform p (read .likeness (by intro e; cases e) (by intro e; cases e))
      promise outcome.1 outcome.2⟩
  exact ⟨outcome.1, body, b.fulfill p (read .calling (by intro e; cases e) (by intro e; cases e))
    call body, b.gather p (read .gathering (by intro e; cases e) (by intro e; cases e)) promise outcome.1⟩

theorem glorification_of_scripture_and_justification
    {D : TheoLib.Scripture.Resurrection.ResurrectionBiblicalContext.{u}}
    {F : TheoLib.Scripture.Sanctification.SanctificationBiblicalContext O.Person}
    (readings : TheoLib.Scripture.Resurrection.ResurrectionPremises D)
    (cross : ResurrectionBridge D C TM SM R d r)
    (inc : IncarnationConfession O M T C) (distinct : R.deadBuriedState ≠ R.bodilyRisenState)
    (j : JustificationConfession C J d p)
    (texts : TheoLib.Scripture.Sanctification.SanctificationPremises F)
    (renew : SanctificationBridge F C J S d)
    (h : CoreReadings B) (b : GlorificationBridge G vnd B C J S SM R K r)
    (coming : G.coming C.christ vnd) (order : R.precedes r vnd)
    (member : G.belongs p C.christ vnd) (extra : K.additional p vnd) :
    ResurrectionConfession M T C TM SM R d r ∧ SanctificationConfession C J S d p ∧
    GlorificationConfession G p C.christ vnd := by
  have res := resurrection_confession_of_scripture D M T C TM SM R d r readings cross inc distinct
  have s := sanctification_of_justification j texts renew
  exact ⟨res, s, glorification_of_sanctification_and_resurrection s res h b coming order member extra⟩

theorem order_of_coming (res : ResurrectionConfession M T C TM SM R d r)
    (h : R.precedes r vnd) :
    R.precedes d vnd ∧ d ≠ r ∧ r ≠ vnd ∧ d ≠ vnd := by
  have dv := res.chronology.trans d r vnd res.precedes h
  have ne : ∀ a b, R.precedes a b → a ≠ b := by
    intro a b ab eq
    subst b
    exact res.chronology.irrefl a ab
  exact ⟨dv, ne _ _ res.precedes, ne _ _ h, ne _ _ dv⟩

theorem dead_to_life (g : GlorificationConfession G p c vnd) (h : G.before p vnd = .dead) :
    G.raised p vnd ∧ G.toLife p vnd := by
  have a := g.arrival
  unfold Arrival at a
  rw [h] at a
  exact a

theorem living_transformed (g : GlorificationConfession G p c vnd) (h : G.before p vnd = .alive) :
    G.changedAlive p vnd := by
  have a := g.arrival
  unfold Arrival at a
  rw [h] at a
  exact a

theorem together_at_coming {q : O.Person} (dead : GlorificationConfession G p c vnd)
    (live : GlorificationConfession G q c vnd) (a : G.before p vnd = .dead)
    (b : G.before q vnd = .alive) :
    p ≠ q ∧ G.toLife p vnd ∧ G.changedAlive q vnd ∧ G.foreverWith p c vnd ∧ G.foreverWith q c vnd := by
  refine ⟨?_, (dead_to_life dead a).2, living_transformed live b, dead.communion, live.communion⟩
  intro e
  subst q
  rw [a] at b
  cases b

theorem purification_from_hope (h : B.reading .hope C.christ)
    (rule : ∀ x, B.reading .hope C.christ → G.hopesForLikeness x C.christ → G.seeksPurity x)
    (hope : G.hopesForLikeness p C.christ) : G.seeksPurity p := rule p h hope

theorem judgment_limit (h : B.reading .judgment C.christ)
    (rule : ∀ x, B.reading .judgment C.christ → G.toJudgment x vnd → ¬ G.toLife x vnd)
    (life : G.sharesGlory p C.christ vnd → G.foreverWith p C.christ vnd)
    (separate : G.foreverWith p C.christ vnd → ¬ G.toJudgment p vnd)
    (judged : G.toJudgment p vnd) :
    ¬ G.toLife p vnd ∧ ¬ G.sharesGlory p C.christ vnd :=
  ⟨rule p h judged, fun glory => separate (life glory) judged⟩

end TheoLib.Soteriology
