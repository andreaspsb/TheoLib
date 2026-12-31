import TheoLib.Profiles.RegenerationIndwelling
import TheoLib.Pneumatology.SpiritBaptismTongues

set_option autoImplicit false

namespace TheoLib.Profiles
open TheoLib.Pneumatology

open TheoLib.Christology TheoLib.Soteriology
open TheoLib.Scripture.RegenerationIndwelling
open TheoLib.Scripture.SpiritBaptismTongues

universe v w u z y
variable {O : Ontology.{v}} {TM : TemporalModel.{v,w} O} {P : PerseveranceModel.{v,w,u} TM}
    {SM : StateModel.{v,w,z} TM} {R : ResurrectionModel TM SM}
    {N : RegenerationIndwellingModel P} {h : P.History} {x c E : O.Person} {b t : TM.Moment}
    {B : RegenerationIndwellingBiblicalContext O.Person} {T : TrinityContext O}
    {C : ChristologyContext O} {L : Testimony O.Person}

variable {V : SpiritEvents N} {U : BodyLife N} {A : Speech U}


structure Evidence (V : SpiritEvents N) (A : Speech U) where
  associated : P.History → V.Event → A.Act → Prop
  first : V.Event → A.Act → Prop
  notices : P.History → O.Person → A.Act → TM.Moment → Prop
  inPeriod : TM.Moment → Prop
  eligible : P.History → O.Person → TM.Moment → Prop
  corroborates : P.History → O.Person → V.Event → Prop

variable (F : Evidence V A)

def Initial (k : P.History) (j : V.Event) (i : A.Act) :=
  F.associated k j i ∧ F.first j i ∧ A.occurs k i ∧ A.speaker i = V.beneficiary j ∧
  A.source i = V.agent j ∧ V.occurs j (A.date i)

def SeenInitial (k : P.History) (j : V.Event) :=
  ∃ i w d, Initial F k j i ∧ F.notices k w i d

def Experienced (k : P.History) (p m s : O.Person) :=
  ∃ j d, Empowerment V k p m s d j ∧ F.inPeriod d

def Evidenced (k : P.History) (p m s : O.Person) :=
  ∃ j d i, Empowerment V k p m s d j ∧ F.inPeriod d ∧ Initial F k j i

def Ministered (k : P.History) (p s : O.Person) :=
  ∃ i g, Message A k i g ∧ A.speaker i = p ∧ A.source i = s ∧ A.ministry i ∧
    A.assembly g = U.church ∧ F.inPeriod (A.date i) ∧ U.exercises k p U.tongues (A.date i)

structure Narration (A : Speech U) (D : ActsRecord TM) where
  flames : TM.Moment → Prop
  recognizes : O.Person → A.Act → Prop
  praises : O.Person → TM.Moment → Prop
  prophesies : O.Person → TM.Moment → Prop
  recalls : O.Person → O.Person → TM.Moment → Prop
  sees : O.Person → O.Person → TM.Moment → Prop
  bold : O.Person → TM.Moment → Prop
  hearer : O.Person → TM.Moment → Prop
  herald : O.Person → O.Person → Prop
  power : O.Person → TM.Moment → Prop
  pours : O.Person → O.Person → TM.Moment → Prop

variable {D : ActsRecord TM} {H : Narration A D} {a d j lesson m : TM.Moment}
    {p q : O.Person}

structure ActsWitness (H : Narration A D) (R : ResurrectionModel TM SM)
    (k : P.History) (L : Testimony O.Person) (x p q : O.Person)
    (a b d j lesson m : TM.Moment) : Prop where
  pentecost : Reading L .pentecost → H.flames a ∧
    ∃ i w, A.occurs k i ∧ A.source i = L.spirit ∧ A.date i = a ∧ A.speaker i = x ∧
      H.recognizes w i ∧ A.speaker i ≠ w
  house : D.reception p L.spirit b → Utterance A k p L.spirit b ∧ H.praises p b
  memory : Reading L .remembrance → H.praises p b → H.recalls L.christ L.spirit b
  city : Reading L .prophecy → D.reception q L.spirit m →
    Utterance A k q L.spirit m ∧ H.prophesies q m
  distinct : x ≠ p ∧ x ≠ q ∧ p ≠ q
  valid : RecipientAt P k x a ∧ RecipientAt P k p b ∧ RecipientAt P k q m
  chronology : R.precedes j lesson ∧ R.precedes lesson d
  reference : R.precedes a b ∧ R.precedes b m ∧ R.precedes j m

theorem tongues_in_acts (witness : ActsWitness H R h L x p q a b d j lesson m)
    (same : Alignment L B) (read : Reading L .pentecost) (memory : Reading L .remembrance)
    (prophecy : Reading L .prophecy) (corn : Reads B .cornelius) (eph : Reads B .ephesus)
    (italy : B.inChrist .cornelius B.christ L.spirit → Caesarea D R p L.spirit b d)
    (asia : B.inChrist .ephesus B.christ L.spirit → Ephesus D R q B.christ L.spirit j lesson d m) :
    Utterance A h x L.spirit a ∧ Utterance A h p L.spirit b ∧ Utterance A h q L.spirit m ∧
    H.recalls L.christ L.spirit b ∧ H.prophesies q m ∧ R.precedes b d ∧ R.precedes d m := by
  obtain ⟨_,i,_,real,agent,date,who,_⟩ := witness.pentecost read
  have g := gentile_sequence corn same.spirit.symm italy
  have e := ephesus_sequence eph same.spirit.symm asia
  have house := witness.house g.1
  have city := witness.city prophecy e.2.2.2
  exact ⟨⟨i,real,who,agent,date⟩,house.1,city.1,witness.memory memory house.2,
    city.2,g.2.1,e.2.2.1⟩

theorem samaria_observed (read : Reads B .samaria)
    (rule : B.inChrist .samaria B.christ B.spirit → Samaria D R x B.spirit a b m)
    (seen : Reading L .seen) (view : Reading L .seen → D.reception x B.spirit m → H.sees p x m) :
    D.water x b ∧ R.precedes b m ∧ H.sees p x m :=
  let z := samaritan_sequence read rfl rule
  ⟨z.1,z.2.1,view seen z.2.2⟩

theorem promised_witness (voice : Reading L .herald) (gift : Reading L .power)
    (pour : Reading L .preaching) (identify : Reading L .herald → H.herald L.christ L.spirit)
    (apply : Reading L .power → H.herald L.christ L.spirit → H.power x t)
    (exalt : Reading L .preaching → H.power x t → H.pours L.christ L.spirit t) :
    H.power x t ∧ H.pours L.christ L.spirit t :=
  let a := apply gift (identify voice)
  ⟨a,exalt pour a⟩

theorem diverse_exercise {M Dm : O.Person → Prop} (passage : Reads B .oneBody)
    (question : Reading L .members)
    (interpret : Reading L .members → B.inChrist .oneBody B.christ B.spirit →
      M x ∧ M p ∧ Dm x ∧ ¬ Dm p) :
    x ≠ p ∧ M x ∧ M p ∧ ¬ (∀ u, M u → Dm u) ∧ ∃ u, M u ∧ ¬ Dm u :=
  ⟨(one_body_many_gifts passage (interpret question)).1,
    (one_body_many_gifts passage (interpret question)).2.1,
    (one_body_many_gifts passage (interpret question)).2.2.1,
    (one_body_many_gifts passage (interpret question)).2.2.2,
    p,(interpret question passage).2.1,(interpret question passage).2.2.2⟩


theorem bold_after_prayer (text : Reading L .boldness) (power : D.empowered x t)
    (apply : Reading L .boldness → D.empowered x t → H.bold x t) : H.bold x t :=
  apply text power

theorem later_notice {F : Evidence V A} {i : A.Act} {j : V.Event}
    (real : Initial F h j i) (w : F.notices h x i d) (after : R.precedes (A.date i) d) :
    SeenInitial F h j ∧ R.precedes (A.date i) d := ⟨⟨i,x,d,real,w⟩,after⟩

theorem sign_recognized {F : Evidence V A} {i : A.Act} {j : V.Event}
    (real : Initial F h j i) (w : F.notices h x i d)
    (judge : ∀ e a, Initial F h e a → F.notices h x a d → F.corroborates h x e) :
    F.corroborates h x j := judge _ _ real w

theorem eligible_at_birth {F : Evidence V A}
    (a : Beneficiary (N := N) h x c E b)
    (rule : ∀ y, N.belongsNow h y c b → F.eligible h y b) : F.eligible h x b :=
  rule x a.belongs


/-- Keep the event, participant and period together before projecting a person. -/
structure QualifiedEvent (F : Evidence V A) (k : P.History)
    (p m s : O.Person) (d : TM.Moment) (j : V.Event) : Prop where
  person : RecipientAt P k p d
  divine : O.IsDivinePerson s
  different : m ≠ s
  act : Empowerment V k p m s d j
  period : F.inPeriod d

theorem occasion_of_sign {F : Evidence V A} {e : V.Event} {u : A.Act}
    (whenOnly : UniqueDate V) (qf : QualifiedEvent F h x c E t e) (a : Initial F h e u) :
    RecipientAt P h (A.speaker u) (A.date u) ∧ A.source u = E ∧ A.date u = t ∧
    A.speaker u = x ∧ F.inPeriod (A.date u) := by
  have date := whenOnly e _ _ a.2.2.2.2.2 qf.act.2.2
  have who := a.2.2.2.1.trans qf.act.1.2.1
  exact ⟨who.symm ▸ date.symm ▸ qf.person,a.2.2.2.2.1.trans qf.act.1.2.2.2,date,who,date.symm ▸ qf.period⟩

theorem story_and_application {F : Evidence V A} {e : V.Event}
    (recorded : D.reception x E t) (speech : Utterance A h x E t)
    (identify : D.reception x E t → Empowerment V h x c E t e)
    (purpose : ∀ i, A.occurs h i → A.speaker i = x → A.source i = E → A.date i = t →
      Empowerment V h x c E t e → F.associated h e i ∧ F.first e i) :
    Empowerment V h x c E t e ∧ ∃ i, Initial F h e i := by
  obtain ⟨i,f,s,u,atDate⟩ := speech
  have event := identify recorded
  have fit := purpose i f s u atDate event
  exact ⟨event,i,fit.1,fit.2,f,s.trans event.1.2.1.symm,u.trans event.1.2.2.2.symm,
    atDate.symm ▸ event.2.2⟩

theorem beyond_collective {group : O.Person → Prop}
    (report : ∃ p, group p ∧ Utterance A h p E t)
    (extend : ∀ p, group p → (∃ y, group y ∧ Utterance A h y E t) → Utterance A h p E t) :
    ∀ p, group p → Utterance A h p E t := fun p m => extend p m report

theorem ordered_observation {F : Evidence V A} {e : V.Event} {u : A.Act}
    (outside : ¬ F.inPeriod d) (inWindow : F.inPeriod (A.date u))
    (signal : Initial F h e u) (saw : F.notices h x u d) :
    SeenInitial F h e ∧ A.date u ≠ d :=
  ⟨⟨u,x,d,signal,saw⟩,fun eq => outside (eq ▸ inWindow)⟩

end TheoLib.Profiles
