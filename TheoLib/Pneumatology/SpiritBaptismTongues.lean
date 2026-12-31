import TheoLib.Scripture.SpiritBaptismTongues
import TheoLib.Pneumatology.RegenerationIndwelling

set_option autoImplicit false

namespace TheoLib.Pneumatology

open TheoLib.Christology TheoLib.Soteriology
open TheoLib.Scripture.RegenerationIndwelling
open TheoLib.Scripture.SpiritBaptismTongues

universe v w u z y
variable {O : Ontology.{v}} {TM : TemporalModel.{v,w} O} {P : PerseveranceModel.{v,w,u} TM}
    {SM : StateModel.{v,w,z} TM} {R : ResurrectionModel TM SM}
    {N : RegenerationIndwellingModel P} {h : P.History} {x c E : O.Person} {b t : TM.Moment}
    {B : RegenerationIndwellingBiblicalContext O.Person} {T : TrinityContext O}
    {C : ChristologyContext O} {L : Testimony O.Person}

structure BodyLife (N : RegenerationIndwellingModel P) where
  Body : Type y
  Gift : Type y
  church : Body
  ofChrist : Body → O.Person → Prop
  joins : P.History → O.Person → O.Person → Body → TM.Moment → Prop
  member : P.History → O.Person → Body → TM.Moment → Prop
  able : P.History → O.Person → Body → TM.Moment → Prop
  serves : P.History → O.Person → Body → TM.Moment → Prop
  gives : P.History → O.Person → O.Person → Gift → TM.Moment → Prop
  usefulFor : Gift → Body → Prop
  exercises : P.History → O.Person → Gift → TM.Moment → Prop
  tongues : Gift

variable {U : BodyLife N}

structure Alignment (L : Testimony O.Person) (B : RegenerationIndwellingBiblicalContext O.Person) : Prop where
  father : L.father = B.father
  son : L.christ = B.christ
  spirit : L.spirit = B.spirit

structure Participation (U : BodyLife N) (L : Testimony O.Person) : Prop where
  body : Reading L .service → U.ofChrist U.church L.christ
  unite : Reading L .body → ∀ k p i, RecipientAt P k p i → N.belongsNow k p L.christ i →
    U.joins k p L.spirit U.church i
  place : Reading L .body → ∀ k p i, U.joins k p L.spirit U.church i → U.member k p U.church i
  use : Reading L .service → ∀ k p i, U.member k p U.church i →
    N.indwells k L.spirit p i → N.empowersService k L.spirit p i → U.able k p U.church i

structure BodyService (U : BodyLife N) (k : P.History) (p m s : O.Person) (i : TM.Moment) : Prop where
  home : IndwellingConfession N k p m s i
  lord : U.ofChrist U.church m
  united : U.joins k p s U.church i
  part : U.member k p U.church i
  ready : U.able k p U.church i

theorem service_of_resident (id : Agents B T C) (same : Alignment L B)
    (body : Reading L .body) (work : Reading L .service) (rules : Participation U L)
    (dw : IndwellingConfession N h x C.christ T.spirit t) :
    BodyService U h x C.christ T.spirit t := by
  have son := same.son.trans id.christ
  have agent := same.spirit.trans id.spirit
  have j := rules.unite body h x t dw.recipient (son.symm ▸ dw.member)
  have m := rules.place body h x t j
  exact ⟨dw,son ▸ rules.body work,agent ▸ j,m,
    rules.use work h x t m (agent.symm ▸ dw.presence) (agent.symm ▸ dw.service)⟩

theorem one_body_and_service_of_belonging (id : Agents B T C) (read : PresenceReadings B)
    (ad : AdoptionBridge N B T C) (personal : PersonalPresence N B T C)
    (ok : RecipientAt P h x t) (m : N.belongsNow h x C.christ t)
    (same : Alignment L B) (body : Reading L .body) (work : Reading L .service)
    (rules : Participation U L) : BodyService U h x C.christ T.spirit t :=
  service_of_resident id same body work rules (indwelling_of_belonging id read ad personal ok m)

theorem integrated_birth_body_and_service {J : JustificationModel TM} {S : SanctificationModel O}
    {d a e : TM.Moment} (s : SanctificationConfession C J S d x)
    (trust : J.trusts x C.christ → P.faith P.actual x C.christ a)
    (atStart : RecipientAt P P.actual x a) (born : BirthReadings B) (now : PresenceReadings B)
    (bri : RegenerationIndwellingBridge N R B T C) (l : Continuity N T C S a)
    (prev : PerseveranceConfession P x C.christ a e R)
    (ok : RecipientAt P h x t) (during : During P x a e R t) (faith : P.faith h x C.christ t)
    (same : Alignment L B) (body : Reading L .body) (work : Reading L .service)
    (rules : Participation U L) :
    RegeneratedBy N R P.actual x C.christ T.spirit a ∧
    BodyService U P.actual x C.christ T.spirit a ∧ PersonalAid N h x C.christ T.spirit t ∧
    BodyService U h x C.christ T.spirit t ∧
    (S.livingFaith x C.christ → S.servesNeighborInLove x C.christ) := by
  have z := regeneration_indwelling_of_sanctification s trust atStart born now bri l
  have help := aid_during_faith prev bri.names now bri.adoption bri.personal l ok during faith
  exact ⟨z.1.birth,service_of_resident bri.names same body work rules z.1.dwelling,help,
    one_body_and_service_of_belonging bri.names now bri.adoption bri.personal ok help.member
      same body work rules,z.2.2.2⟩

theorem same_body {p : O.Person} {k : TM.Moment}
    (a : BodyService U h x c E t) (d : BodyService U h p c E k) :
    ∃ g, U.member h x g t ∧ U.member h p g k := ⟨U.church,a.part,d.part⟩

theorem distributed_for_all (v : Reading L .variety) (st : Reading L .stewardship)
    (give : Reading L .variety → ∀ p, U.member h p U.church t → ∃ g, U.gives h L.spirit p g t)
    (purpose : Reading L .stewardship → ∀ p g, U.gives h L.spirit p g t → U.usefulFor g U.church)
    (m : U.member h x U.church t) :
    ∃ g, U.gives h L.spirit x g t ∧ U.usefulFor g U.church := by
  obtain ⟨g,a⟩ := give v x m
  exact ⟨g,a,purpose st x g a⟩

structure Speech (U : BodyLife N) where
  Act : Type y
  Meeting : Type y
  speaker : Act → O.Person
  source : Act → O.Person
  date : Act → TM.Moment
  occurs : P.History → Act → Prop
  assembly : Meeting → U.Body
  addressed : Act → Meeting → Prop
  interpreter : Meeting → O.Person → Prop
  translates : O.Person → Act → Meeting → Prop
  turn : Act → Nat
  privatePrayer : Act → Prop
  understood : Act → O.Person → Prop
  loving : Act → Prop
  edifies : Act → Meeting → Prop
  signToVisitor : Act → Prop
  ministry : Act → Prop

variable {A : Speech U} {r : A.Meeting} {i : A.Act}

def Utterance (A : Speech U) (k : P.History) (p s : O.Person) (m : TM.Moment) :=
  ∃ u, A.occurs k u ∧ A.speaker u = p ∧ A.source u = s ∧ A.date u = m

def Message (A : Speech U) (k : P.History) (u : A.Act) (g : A.Meeting) :=
  A.occurs k u ∧ A.addressed u g

def Silent (A : Speech U) (k : P.History) (p : O.Person) (g : A.Meeting) :=
  ¬ ∃ u, Message A k u g ∧ A.speaker u = p

structure Proper (A : Speech U) (u : A.Act) (g : A.Meeting) : Prop where
  interpreted : ∃ p, A.interpreter g p ∧ A.translates p u g
  love : A.loving u
  builds : A.edifies u g

structure Discipline (A : Speech U) (L : Testimony O.Person) where
  ought : Prop → Prop
  called : O.Person → A.Meeting → Prop
  inward : O.Person → A.Meeting → Prop
  blanketBan : A.Meeting → Prop
  meaning : Reading L .meaning → ∀ k u g, Message A k u g →
    ought (∃ p, A.interpreter g p ∧ A.translates p u g)
  quiet : Reading L .turns → ∀ k p g, called p g → ¬ (∃ y, A.interpreter g y) →
    ought (Silent A k p g ∧ inward p g)
  charity : Reading L .love → ∀ k u g, Message A k u g → ought (A.loving u)
  build : Reading L .service → ∀ k u g, Message A k u g → ought (A.edifies u g)
  liberty : Reading L .order → ∀ g, ought (¬ blanketBan g)

theorem violation (D : Discipline A L) (read : Reading L .meaning)
    (msg : Message A h i r) (miss : ¬ ∃ p, A.interpreter r p ∧ A.translates p i r) :
    ∃ q : Prop, D.ought q ∧ ¬ q := ⟨_,D.meaning read _ _ _ msg,miss⟩

theorem silence_without_interpreter (D : Discipline A L) (turns : Reading L .turns)
    (call : D.called x r) (empty : ¬ ∃ p, A.interpreter r p) :
    D.ought (Silent A h x r ∧ D.inward x r) := D.quiet turns h x r call empty

def InTurn (A : Speech U) (k : P.History) (g : A.Meeting) :=
  ∀ i j, Message A k i g → Message A k j g → i ≠ j → A.turn i ≠ A.turn j

def Speakers (A : Speech U) (k : P.History) (g : A.Meeting) (p : O.Person) :=
  ∃ u, Message A k u g ∧ A.speaker u = p

def Limited (A : Speech U) (k : P.History) (g : A.Meeting) :=
  ∃ p q z, p ≠ q ∧ Speakers A k g p ∧ Speakers A k g q ∧
    ∀ y, Speakers A k g y → y = p ∨ y = q ∨ y = z

theorem no_four {a b' d f : O.Person} (lim : Limited A h r)
    (s : Speakers A h r a) (g : Speakers A h r b') (j : Speakers A h r d)
    (k : Speakers A h r f) (ab : a ≠ b') (ad : a ≠ d) (af : a ≠ f)
    (bd : b' ≠ d) (bf : b' ≠ f) (df : d ≠ f) : False := by
  obtain ⟨p,q,z,_,_,_,cover⟩ := lim
  rcases cover _ s with a1 | a1 | a1 <;>
    rcases cover _ g with b1 | b1 | b1 <;>
    rcases cover _ j with d1 | d1 | d1 <;>
    rcases cover _ k with f1 | f1 | f1 <;>
    first | exact ab (a1.trans b1.symm) | exact ad (a1.trans d1.symm)
          | exact af (a1.trans f1.symm) | exact bd (b1.trans d1.symm)
          | exact bf (b1.trans f1.symm) | exact df (d1.trans f1.symm)

theorem ordered_meeting (D : Discipline A L) (rule : Reading L .turns)
    (application : Reading L .turns → (∃ a, Message A h a r) → D.ought (Limited A h r ∧ InTurn A h r))
    (someMessage : ∃ a, Message A h a r) : D.ought (Limited A h r ∧ InTurn A h r) :=
  application rule someMessage


theorem charity_and_building (D : Discipline A L) (love : Reading L .love)
    (service : Reading L .service) (msg : Message A h i r) :
    D.ought (A.loving i) ∧ D.ought (A.edifies i r) :=
  ⟨D.charity love _ _ _ msg,D.build service _ _ _ msg⟩

theorem visitor_and_order (D : Discipline A L) (guest : Reading L .visitors)
    (order : Reading L .order) (rule : Reading L .visitors → Message A h i r →
      A.signToVisitor i → ¬ A.understood i x → D.ought (A.edifies i r))
    (msg : Message A h i r) (sign : A.signToVisitor i) (foreign : ¬ A.understood i x) :
    D.ought (A.edifies i r) ∧ D.ought (¬ D.blanketBan r) :=
  ⟨rule guest msg sign foreign,D.liberty order r⟩

theorem future_limit {ceases : TM.Moment → Prop} (endText : Reading L .endOfGifts)
    (application : Reading L .endOfGifts → ∃ m, ceases m) : ∃ m, ceases m :=
  application endText

theorem not_all_possess {p : O.Person}
    (a : BodyService U h x c E t) (d : BodyService U h p c E t)
    (grant : U.gives h E x U.tongues t) (without : ¬ U.gives h E p U.tongues t) :
    x ≠ p ∧ ¬ (∀ y, U.member h y U.church t → U.gives h E y U.tongues t) ∧
    U.able h x U.church t ∧ U.able h p U.church t :=
  ⟨fun eq => without (eq ▸ grant),fun all => without (all p d.part),a.ready,d.ready⟩

end TheoLib.Pneumatology
