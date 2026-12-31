import TheoLib.Scripture.Perseverance
import TheoLib.Soteriology.Glorification

set_option autoImplicit false

namespace TheoLib.Soteriology

open TheoLib.Christology TheoLib.Scripture.Perseverance

universe v w z u

variable {O : Ontology.{v}} {TM : TemporalModel.{v,w} O}

/-- A fixed person, Christ and terminal case across all admissible futures. -/
structure PerseveranceModel (TM : TemporalModel.{v,w} O) where
  History : Type u
  actual : History
  allowed : History → Prop
  realized : allowed actual
  outcome : History → GlorificationModel TM
  alive : O.Person → TM.Moment → Prop
  dies : O.Person → TM.Moment → Prop
  faith : History → O.Person → O.Person → TM.Moment → Prop
  helped : History → O.Person → TM.Moment → Prop
  calledToRemain : O.Person → O.Person → TM.Moment → TM.Moment → Prop
  tempted : History → O.Person → TM.Moment → Prop
  sins : History → O.Person → TM.Moment → Prop
  repents : History → O.Person → TM.Moment → TM.Moment → Prop
  returnsTo : History → O.Person → O.Person → TM.Moment → Prop
  confesses : History → O.Person → TM.Moment → TM.Moment → Prop
  forgiven : History → O.Person → O.Person → TM.Moment → TM.Moment → Prop
  diesInChrist : History → O.Person → O.Person → TM.Moment → Prop

variable (P : PerseveranceModel TM) (p c : O.Person) (a e vnd : TM.Moment)
    {SM : StateModel.{v,w,z} TM} (R : ResurrectionModel TM SM)

def Possible (f : P.History → Prop) : Prop := ∃ h, P.allowed h ∧ f h
def Guaranteed (f : P.History → Prop) : Prop := ∀ h, P.allowed h → f h

def During (t : TM.Moment) : Prop :=
  (a = t ∨ R.precedes a t) ∧ (t = e ∨ R.precedes t e) ∧ P.alive p t

structure Horizon : Prop where
  starts : R.precedes a e
  living : P.alive p a
  terminal : P.alive p e
  commonPast : ∀ h, P.allowed h → ∀ t, t = a ∨ R.precedes t a →
    (P.faith h p c t ↔ P.faith P.actual p c t) ∧
    (P.sins h p t ↔ P.sins P.actual p t) ∧ (P.helped h p t ↔ P.helped P.actual p t)
  priorActs : ∀ h, P.allowed h → ∀ t, t = a ∨ R.precedes t a →
    (P.tempted h p t ↔ P.tempted P.actual p t) ∧
    (P.returnsTo h p c t ↔ P.returnsTo P.actual p c t) ∧
    ∀ i, (P.repents h p i t ↔ P.repents P.actual p i t) ∧
      (P.confesses h p i t ↔ P.confesses P.actual p i t) ∧
      (P.forgiven h p c i t ↔ P.forgiven P.actual p c i t)
  sameEnd : ∀ h, P.allowed h → (P.outcome h).before p vnd = (P.outcome P.actual).before p vnd
  boundary : match (P.outcome P.actual).before p vnd with
    | .dead => P.dies p e ∧ R.precedes e vnd
    | .alive => e = vnd ∧ ∀ t, During P p a e R t → ¬ P.dies p t

def EndFaith (h : P.History) : Prop := P.faith h p c a ∧ P.faith h p c e

def Unbroken (h : P.History) : Prop := ∀ t, During P p a e R t → P.faith h p c t

structure Fall (h : P.History) (t : TM.Moment) : Prop where
  allowed : P.allowed h
  afterStart : R.precedes a t
  beforeEnd : R.precedes t e
  alive : P.alive p t
  tempted : P.tempted h p t
  sin : P.sins h p t

structure Return (h : P.History) (t b : TM.Moment) : Prop where
  fall : Fall P p a e R h t
  later : R.precedes t b
  withinLife : During P p a e R b
  repentance : P.repents h p t b
  trust : P.returnsTo h p c b

structure PerseveranceConfession : Prop where
  faith : P.faith P.actual p c a
  duty : P.calledToRemain p c a e
  aid : P.helped P.actual p a
  dependence : ∀ h, P.allowed h → ∀ t, During P p a e R t → P.faith h p c t → P.helped h p t
  risk : ∃ h t, Fall P p a e R h t
  pardon : ∀ h t b, Return P p c a e R h t b → P.forgiven h p c t b

variable (B : PerseveranceBiblicalContext O.Person) (C : ChristologyContext O)
    (J : JustificationModel TM) (S : SanctificationModel O)

/-- The death grounding justification and the believer's present are different indices. -/
structure PerseveranceBridge : Prop where
  sameChrist : B.christ = C.christ
  identify : J.trusts p C.christ → P.faith P.actual p C.christ a
  exhort : B.reading .hebrewsThree C.christ → P.faith P.actual p C.christ a →
    P.calledToRemain p C.christ a e
  sustain : B.reading .peter C.christ → S.renewedBySpirit p →
    ∀ h, P.allowed h → ∀ t, During P p a e R t → P.faith h p C.christ t → P.helped h p t
  exposure : P.faith P.actual p C.christ a →
    ∃ h t, P.allowed h ∧ R.precedes a t ∧ R.precedes t e ∧ P.alive p t ∧ P.tempted h p t
  vulnerable : B.reading .corinthians C.christ → B.reading .advocate C.christ →
    ∀ h t, P.allowed h → R.precedes a t → R.precedes t e → P.alive p t → P.tempted h p t →
    ∃ k, P.allowed k ∧ P.tempted k p t ∧ P.sins k p t
  acknowledge : ∀ h t b, Return P p C.christ a e R h t b → P.confesses h p t b
  pardon : B.reading .confession C.christ → B.reading .advocate C.christ →
    ∀ h t b, P.allowed h → P.sins h p t → P.repents h p t b → P.confesses h p t b → P.returnsTo h p C.christ b →
      P.forgiven h p C.christ t b

variable {P p c a e vnd R B C J S} {d r : TM.Moment}

theorem unbroken_implies_end {h : P.History} (x : Horizon P p c a e vnd R)
    (f : Unbroken P p c a e R h) : EndFaith P p c a e h :=
  ⟨f a ⟨.inl rfl, .inr x.starts, x.living⟩, f e ⟨.inr x.starts, .inl rfl, x.terminal⟩⟩

theorem perseverance_of_sanctification (s : SanctificationConfession C J S d p)
    (x : Horizon P p C.christ a e vnd R) (h : CommonReadings B)
    (b : PerseveranceBridge P p a e R B C J S) :
    PerseveranceConfession P p C.christ a e R := by
  have f := b.identify s.justified.faith
  have help := b.sustain (b.sameChrist ▸ h.peter) s.renewed
  obtain ⟨k,t,ok,atime,etime,alive,trial⟩ := b.exposure f
  obtain ⟨l,adm,tempt,sin⟩ := b.vulnerable (b.sameChrist ▸ h.corinthians)
    (b.sameChrist ▸ h.advocate) k t ok atime etime alive trial
  refine ⟨f, b.exhort (b.sameChrist ▸ h.hebrewsThree) f,
    help _ P.realized a ⟨.inl rfl, .inr x.starts, x.living⟩ f, help,
    ⟨l, t, adm, atime, etime, alive, tempt, sin⟩, ?_⟩
  intro u i j back
  exact b.pardon (b.sameChrist ▸ h.confession) (b.sameChrist ▸ h.advocate)
    u i j back.fall.allowed back.fall.sin back.repentance (b.acknowledge u i j back) back.trust

theorem forgiveness_after_return (h : PerseveranceConfession P p c a e R)
    {k : P.History} {t b : TM.Moment} (back : Return P p c a e R k t b) :
    P.forgiven k p c t b := h.pardon k t b back

theorem resistance_and_risk (s : SanctificationConfession C J S d p)
    (h : PerseveranceConfession P p C.christ a e R) :
    S.canResistSin p ∧ ∃ k t, Fall P p a e R k t := ⟨s.resist, h.risk⟩

/-- A historical application, with Peter identified separately from the beneficiary. -/
structure PeterCase (P : PerseveranceModel TM) (q c : O.Person) (a e : TM.Moment)
    (R : ResurrectionModel TM SM) (intercedes strengthens : O.Person → Prop) : Prop where
  prayer : intercedes q
  denial : ∃ t, Fall P q a e R P.actual t
  response : ∀ t, Fall P q a e R P.actual t → intercedes q → P.helped P.actual q t ∧
    ∃ b, R.precedes t b ∧ During P q a e R b ∧ P.returnsTo P.actual q c b
  commission : ∀ b, P.returnsTo P.actual q c b → strengthens q

theorem peter_restored {q : O.Person} {intercedes strengthens : O.Person → Prop}
    (reading : B.reading .peterReturns C.christ)
    (rule : B.reading .peterReturns C.christ → PeterCase P q C.christ a e R intercedes strengthens) :
    ∃ t b, Fall P q a e R P.actual t ∧ R.precedes t b ∧ During P q a e R b ∧
      P.returnsTo P.actual q C.christ b ∧ P.helped P.actual q t ∧ strengthens q := by
  have story := rule reading
  obtain ⟨t, fall⟩ := story.denial
  obtain ⟨aid,b,lt,valid,trust⟩ := story.response t fall story.prayer
  exact ⟨t,b,fall,lt,valid,trust,aid,story.commission _ trust⟩

theorem gentle_restoration {duty watch : O.Person → Prop} {t : TM.Moment}
    (reading : B.reading .restore C.christ)
    (rule : ∀ x, B.reading .restore C.christ → P.sins P.actual x t → duty x ∧ watch x)
    (sin : P.sins P.actual p t) : duty p ∧ watch p := rule p reading sin

open TheoLib.Scripture.Glorification in
structure MembershipBridge (P : PerseveranceModel TM) (C : ChristologyContext O)
    (B : GlorificationBiblicalContext O.Person) (e vnd : TM.Moment) : Prop where
  sameChrist : B.christ = C.christ
  death : ∀ h x, P.allowed h → B.reading .gathering C.christ →
    P.faith h x C.christ e → P.dies x e → P.diesInChrist h x C.christ e
  includeDead : ∀ h x, P.allowed h → B.reading .firstfruits C.christ →
    B.reading .gathering C.christ → P.diesInChrist h x C.christ e →
    (P.outcome h).before x vnd = .dead → (P.outcome h).coming C.christ vnd →
    (P.outcome h).belongs x C.christ vnd
  includeLiving : ∀ h x, P.allowed h → B.reading .firstfruits C.christ →
    B.reading .gathering C.christ → P.faith h x C.christ vnd →
    (P.outcome h).before x vnd = .alive → (P.outcome h).coming C.christ vnd →
    (P.outcome h).belongs x C.christ vnd

open TheoLib.Scripture.Glorification (GlorificationBiblicalContext CoreReadings)

variable {A : GlorificationBiblicalContext O.Person}

theorem belonging_of_perseverance (x : Horizon P p C.christ a e vnd R)
    (s : PerseveranceConfession P p C.christ a e R)
    (last : P.faith P.actual p C.christ e)
    (first : A.reading .firstfruits A.christ) (meet : A.reading .gathering A.christ)
    (b : MembershipBridge P C A e vnd) (coming : (P.outcome P.actual).coming C.christ vnd) :
    EndFaith P p C.christ a e P.actual ∧ (P.outcome P.actual).belongs p C.christ vnd := by
  have f : A.reading .firstfruits C.christ := b.sameChrist ▸ first
  have g : A.reading .gathering C.christ := b.sameChrist ▸ meet
  have endCase := x.boundary
  refine ⟨⟨s.faith, last⟩, ?_⟩
  cases eq : (P.outcome P.actual).before p vnd with
  | dead =>
    rw [eq] at endCase
    exact b.includeDead _ p P.realized f g (b.death _ p P.realized g last endCase.1) eq coming
  | alive =>
    rw [eq] at endCase
    exact b.includeLiving _ p P.realized f g (endCase.1 ▸ last) eq coming

theorem glorification_of_perseverance {M : IncarnationModel O} {T : TrinityContext O}
    {K : GlorificationConditions TM}
    (s : SanctificationConfession C J S d p) (res : ResurrectionConfession M T C TM SM R d r)
    (present : R.precedes r a) (x : Horizon P p C.christ a e vnd R)
    (h : CommonReadings B) (b : PerseveranceBridge P p a e R B C J S)
    (last : P.faith P.actual p C.christ e) (texts : CoreReadings A)
    (member : MembershipBridge P C A e vnd)
    (bridge : GlorificationBridge (P.outcome P.actual) vnd A C J S SM R K r)
    (coming : (P.outcome P.actual).coming C.christ vnd)
    (extra : K.additional p vnd) :
    PerseveranceConfession P p C.christ a e R ∧
    (P.outcome P.actual).belongs p C.christ vnd ∧
    GlorificationConfession (P.outcome P.actual) p C.christ vnd := by
  have toEnd := res.chronology.trans r a e present x.starts
  have order : R.precedes r vnd := by
    have bd := x.boundary
    cases eq : (P.outcome P.actual).before p vnd <;> rw [eq] at bd
    · exact res.chronology.trans r e vnd toEnd bd.2
    · exact bd.1 ▸ toEnd
  have common := perseverance_of_sanctification s x h b
  have pair := belonging_of_perseverance x common last
    (texts .firstfruits (by intro e; cases e) (by intro e; cases e))
    (texts .gathering (by intro e; cases e) (by intro e; cases e)) member coming
  exact ⟨common, pair.2, glorification_of_sanctification_and_resurrection s res texts bridge
    coming order pair.2 extra⟩

end TheoLib.Soteriology
