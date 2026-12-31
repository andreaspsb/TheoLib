import TheoLib.Soteriology.Perseverance

set_option autoImplicit false

namespace TheoLib.Profiles

open TheoLib.Soteriology

universe v w u

inductive Benefit where
  | justification | grace | Spirit | salvation | comfort | faith

inductive Recipient where
  | justified | accepted | effectual | sanctified | trueBeliever | receivedSpirit | elect
  | regenerate | entire | onceSaved | sheep | branch | hearer | participant

variable {O : Ontology.{v}} {TM : TemporalModel.{v,w} O}

/-- Subjects are classified at the initial observation, independently of the outcome. -/
structure Course (P : PerseveranceModel.{v,w,u} TM) where
  christ : O.Person
  now : TM.Moment
  last : O.Person → TM.Moment
  relevant : O.Person → TM.Moment → Prop
  endInRange : ∀ x, relevant x (last x)
  initial : Recipient → O.Person → Prop
  holds : Benefit → P.History → O.Person → TM.Moment → Prop
  common : ∀ h, P.allowed h → ∀ b x, holds b h x now ↔ holds b P.actual x now
  faith : ∀ h x t, holds .faith h x t ↔ P.faith h x christ t
  grave : P.History → O.Person → TM.Moment → Prop
  fatherlyDispleasure : P.History → O.Person → TM.Moment → Prop
  resistsSpirit : P.History → O.Person → TM.Moment → Prop
  vigilant : O.Person → Prop

variable {P : PerseveranceModel TM} (L : Course P) (s : Recipient) (b : Benefit)
    (x : O.Person)

def Preserved : Prop :=
  L.initial s x → Guaranteed P (fun h => ∀ t, L.relevant x t → L.holds b h x t)

def Secured : Prop :=
  L.initial s x → Guaranteed P (fun h => L.holds b h x (L.last x))

def Loss : Prop :=
  L.initial s x ∧ L.holds b P.actual x L.now ∧
    Possible P (fun h => ∃ t, L.relevant x t ∧ ¬ L.holds b h x t)

def FinalLoss : Prop :=
  L.initial s x ∧ L.holds b P.actual x L.now ∧
    Possible P (fun h => ¬ L.holds b h x (L.last x))

def Recovery (earlier : TM.Moment → TM.Moment → Prop) : Prop :=
  L.initial s x ∧ L.holds b P.actual x L.now ∧ Possible P (fun h =>
    ∃ t r, earlier L.now t ∧ earlier t r ∧ L.relevant x t ∧ L.relevant x r ∧
      ¬ L.holds b h x t ∧ L.holds b h x r ∧ P.repents h x t r ∧ P.returnsTo h x L.christ r)

/-- A disclosed interpretation from a protected benefit to personal faith. -/
def ToFaith : Prop :=
  ∀ h, P.allowed h → L.holds b h x (L.last x) → P.faith h x L.christ (L.last x)

variable {L s b x}

theorem end_of_preservation (h : Preserved L s b x) : Secured L s b x :=
  fun a k ok => h a k ok _ (L.endInRange x)

theorem actual_terminal_faith (h : Secured L s b x) (a : L.initial s x)
    (interpret : ToFaith L b x) : P.faith P.actual x L.christ (L.last x) :=
  interpret _ P.realized (h a _ P.realized)

theorem faith_by_guarantee (h : Secured L s .faith x) (a : L.initial s x) :
    P.faith P.actual x L.christ (L.last x) :=
  (L.faith _ _ _).mp (h a _ P.realized)

theorem sheep_promise {B : Scripture.Perseverance.PerseveranceBiblicalContext O.Person}
    (same : B.christ = L.christ) (text : B.reading .sheep B.christ)
    (identify : L.initial .sheep x)
    (promise : B.reading .sheep L.christ → L.initial .sheep x →
      Guaranteed P (fun h => L.holds .salvation h x (L.last x)))
    (connect : ToFaith L .salvation x) :
    P.faith P.actual x L.christ (L.last x) :=
  connect _ P.realized (promise (same ▸ text) identify _ P.realized)

end TheoLib.Profiles
