import TheoLib.Pneumatology.RegenerationIndwelling

set_option autoImplicit false

namespace TheoLib.Profiles

open TheoLib.Christology TheoLib.Soteriology TheoLib.Pneumatology
open TheoLib.Scripture.RegenerationIndwelling

universe v w u z y

variable {O : Ontology.{v}} {TM : TemporalModel.{v,w} O} {P : PerseveranceModel.{v,w,u} TM}
    {SM : StateModel.{v,w,z} TM}

structure SpiritEvents (N : RegenerationIndwellingModel P) where
  Event : Type y
  occurs : Event → TM.Moment → Prop
  agent : Event → O.Person
  beneficiary : Event → O.Person
  lord : Event → O.Person
  incorporates : Event → Prop
  forWitness : Event → Prop
  water : Event → Prop
  promised : P.History → O.Person → Prop
  seek : P.History → O.Person → Prop
  observed : P.History → Event → Prop
  occursIn : P.History → Event → Prop

variable {N : RegenerationIndwellingModel P} (V : SpiritEvents N)
    (h : P.History) (x c E : O.Person) (b : TM.Moment)

def Corresponds (i : V.Event) : Prop :=
  V.occursIn h i ∧ V.beneficiary i = x ∧ V.lord i = c ∧ V.agent i = E

def Incorporation (i : V.Event) : Prop :=
  Corresponds V h x c E i ∧ V.incorporates i ∧ V.occurs i b

def Empowerment (i : V.Event) : Prop :=
  Corresponds V h x c E i ∧ V.forWitness i ∧ V.occurs i b

def UniqueDate : Prop := ∀ i t r, V.occurs i t → V.occurs i r → t = r

def EarlierGift (R : ResurrectionModel TM SM) : Prop :=
  ∃ i t, Empowerment V h x c E t i ∧ (t = b ∨ R.precedes t b)

/-- A record without an observed experience is epistemically weaker than actual absence. -/
def Unobserved : Prop := ¬ ∃ i t, Empowerment V h x c E t i ∧ V.observed h i

structure Beneficiary : Prop where
  present : RecipientAt P h x b
  birth : Regenerated N h x c E b
  belongs : N.belongsNow h x c b

/-- The narrative controls use separate observations rather than translating
every reception event into a first indwelling. -/
structure ActsRecord (TM : TemporalModel.{v,w} O) where
  heard : O.Person → TM.Moment → Prop
  water : O.Person → TM.Moment → Prop
  hands : O.Person → TM.Moment → Prop
  reception : O.Person → O.Person → TM.Moment → Prop
  johnOnly : O.Person → TM.Moment → Prop
  instructed : O.Person → O.Person → TM.Moment → Prop
  publiclyShown : O.Person → TM.Moment → Prop
  empowered : O.Person → TM.Moment → Prop

structure Samaria (D : ActsRecord TM) (R : ResurrectionModel TM SM)
    (p s : O.Person) (word baptism hands : TM.Moment) : Prop where
  heard : D.heard p word
  baptized : D.water p baptism
  layingOn : D.hands p hands
  gift : D.reception p s hands
  order : R.precedes word baptism ∧ R.precedes baptism hands

structure Caesarea (D : ActsRecord TM) (R : ResurrectionModel TM SM)
    (p s : O.Person) (speech baptism : TM.Moment) : Prop where
  word : D.heard p speech
  gift : D.reception p s speech
  water : D.water p baptism
  prior : R.precedes speech baptism

structure Ephesus (D : ActsRecord TM) (R : ResurrectionModel TM SM)
    (p c s : O.Person) (john teaching baptism hands : TM.Moment) : Prop where
  prior : D.johnOnly p john
  word : D.instructed p c teaching
  water : D.water p baptism
  layingOn : D.hands p hands
  gift : D.reception p s hands
  order : R.precedes john teaching ∧ R.precedes teaching baptism ∧ R.precedes baptism hands

variable {D : ActsRecord TM} {R : ResurrectionModel TM SM}
    {p s : O.Person} {a t r j : TM.Moment}
    {B : RegenerationIndwellingBiblicalContext O.Person}

theorem samaritan_sequence (text : Reads B .samaria) (id : B.spirit = s)
    (rule : B.inChrist .samaria B.christ s → Samaria D R p s a t r) :
    D.water p t ∧ R.precedes t r ∧ D.reception p s r :=
  let z := rule (id ▸ text)
  ⟨z.baptized, z.order.2, z.gift⟩

theorem gentile_sequence (text : Reads B .cornelius) (id : B.spirit = s)
    (rule : B.inChrist .cornelius B.christ s → Caesarea D R p s a t) :
    D.reception p s a ∧ R.precedes a t ∧ D.water p t :=
  let z := rule (id ▸ text)
  ⟨z.gift, z.prior, z.water⟩

theorem ephesus_sequence (text : Reads B .ephesus) (id : B.spirit = s)
    (rule : B.inChrist .ephesus B.christ s → Ephesus D R p B.christ s j a t r) :
    D.johnOnly p j ∧ D.instructed p B.christ a ∧ R.precedes t r ∧ D.reception p s r :=
  let z := rule (id ▸ text)
  ⟨z.prior, z.word, z.order.2.2, z.gift⟩

theorem one_body_many_gifts {x y : O.Person} {member gift : O.Person → Prop}
    (text : Reads B .oneBody)
    (apply : B.inChrist .oneBody B.christ B.spirit → member x ∧ member y ∧ gift x ∧ ¬ gift y) :
    x ≠ y ∧ member x ∧ member y ∧ ¬ (∀ p, member p → gift p) := by
  obtain ⟨a,b,g,n⟩ := apply text
  exact ⟨fun eq => n (eq ▸ g), a, b, fun all => n (all y b)⟩

end TheoLib.Profiles
