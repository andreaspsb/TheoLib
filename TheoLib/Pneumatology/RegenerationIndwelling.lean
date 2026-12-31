import TheoLib.Scripture.RegenerationIndwelling
import TheoLib.Soteriology.Perseverance

set_option autoImplicit false

namespace TheoLib.Pneumatology

open TheoLib.Christology TheoLib.Soteriology TheoLib.Scripture.RegenerationIndwelling

universe v w z u

variable {O : Ontology.{v}} {TM : TemporalModel.{v,w} O} {P : PerseveranceModel.{v,w,u} TM}
    {SM : StateModel.{v,w,z} TM} {R : ResurrectionModel TM SM}
    {T : TrinityContext O} {C : ChristologyContext O}
    {B : RegenerationIndwellingBiblicalContext O.Person}
    {p c E : O.Person} {h : P.History} {a b d e t vnd : TM.Moment}

structure RegenerationIndwellingModel (P : PerseveranceModel TM) where
  newLifeIn : P.History → O.Person → O.Person → TM.Moment → Prop
  bornBy : P.History → O.Person → O.Person → TM.Moment → Prop
  belongsNow : P.History → O.Person → O.Person → TM.Moment → Prop
  adopted : P.History → O.Person → O.Person → TM.Moment → Prop
  hasSpirit : P.History → O.Person → O.Person → TM.Moment → Prop
  indwells : P.History → O.Person → O.Person → TM.Moment → Prop
  empowersResistance : P.History → O.Person → O.Person → TM.Moment → Prop
  empowersService : P.History → O.Person → O.Person → TM.Moment → Prop
  assistedBy : P.History → O.Person → O.Person → TM.Moment → Prop

variable (N : RegenerationIndwellingModel P)

structure RecipientAt (P : PerseveranceModel TM) (h : P.History) (p : O.Person)
    (t : TM.Moment) : Prop where
  admissible : P.allowed h
  alive : P.alive p t
  human : O.HasHumanNature p
  creature : ¬ O.IsDivinePerson p

structure Agents (B : RegenerationIndwellingBiblicalContext O.Person)
    (T : TrinityContext O) (C : ChristologyContext O) : Prop where
  persons : T.Distinct
  deity : T.ShareDivineNature
  son : SamePersonAsSon T C
  nature : SharesTrinityDivineNature T C
  father : B.father = T.father
  christ : B.christ = C.christ
  spirit : B.spirit = T.spirit

def Regenerated (h : P.History) (p c E : O.Person) (b : TM.Moment) : Prop :=
  N.newLifeIn h p c b ∧ N.bornBy h p E b

def RegeneratedBy (R : ResurrectionModel TM SM) (h : P.History)
    (p c E : O.Person) (t : TM.Moment) : Prop :=
  ∃ b, (b = t ∨ R.precedes b t) ∧ P.alive p b ∧ Regenerated N h p c E b

structure IndwellingConfession (h : P.History) (p c E : O.Person) (t : TM.Moment) : Prop where
  recipient : RecipientAt P h p t
  member : N.belongsNow h p c t
  possession : N.hasSpirit h p E t
  presence : N.indwells h E p t
  resistance : N.empowersResistance h E p t
  service : N.empowersService h E p t

structure RegenerationIndwellingConfession (R : ResurrectionModel TM SM) (h : P.History)
    (p c E : O.Person) (t : TM.Moment) : Prop where
  birth : RegeneratedBy N R h p c E t
  dwelling : IndwellingConfession N h p c E t

/-- Nominative readings. The evidence must follow the designated persons. -/
structure BirthBridge (R : ResurrectionModel TM SM) (B : RegenerationIndwellingBiblicalContext O.Person)
    (T : TrinityContext O) (C : ChristologyContext O) : Prop where
  lifeOfMember : B.sent .titus T.father C.christ T.spirit →
    ∀ k x i, RecipientAt P k x i → N.belongsNow k x C.christ i →
      ∃ j, (j = i ∨ R.precedes j i) ∧ P.alive x j ∧ N.newLifeIn k x C.christ j
  birthBySpirit : B.fromSpirit .johnThree T.spirit → B.sent .titus T.father C.christ T.spirit →
    ∀ k x j, RecipientAt P k x j → N.newLifeIn k x C.christ j → N.bornBy k x T.spirit j

structure NegativeTest (B : RegenerationIndwellingBiblicalContext O.Person)
    (T : TrinityContext O) (C : ChristologyContext O) : Prop where
  exclusion : B.inChrist .romansNine C.christ T.spirit → ∀ k x i,
    RecipientAt P k x i → ¬ N.hasSpirit k x T.spirit i → ¬ N.belongsNow k x C.christ i

structure AdoptionBridge (B : RegenerationIndwellingBiblicalContext O.Person)
    (T : TrinityContext O) (C : ChristologyContext O) : Prop where
  children : ∀ k x i, RecipientAt P k x i → N.belongsNow k x C.christ i → N.adopted k x T.father i
  mission : B.sent .adoption T.father C.christ T.spirit → ∀ k x i,
    RecipientAt P k x i → N.adopted k x T.father i → N.hasSpirit k x T.spirit i

structure PersonalPresence (B : RegenerationIndwellingBiblicalContext O.Person)
    (T : TrinityContext O) (C : ChristologyContext O) : Prop where
  presence : B.inChrist .romansNine C.christ T.spirit → B.inChrist .body C.christ T.spirit →
    ∀ k x i, RecipientAt P k x i → N.hasSpirit k x T.spirit i → N.indwells k T.spirit x i
  resist : B.fromSpirit .resist T.spirit → ∀ k x i, RecipientAt P k x i →
    N.indwells k T.spirit x i → N.empowersResistance k T.spirit x i
  serve : B.fromSpirit .walk T.spirit → ∀ k x i, RecipientAt P k x i →
    N.indwells k T.spirit x i → N.empowersService k T.spirit x i

structure RegenerationIndwellingBridge (R : ResurrectionModel TM SM)
    (B : RegenerationIndwellingBiblicalContext O.Person) (T : TrinityContext O)
    (C : ChristologyContext O) : Prop where
  names : Agents B T C
  life : BirthBridge N R B T C
  adoption : AdoptionBridge N B T C
  personal : PersonalPresence N B T C

variable {N}

theorem reading_of_sending {q : Claim} (id : Agents B T C)
    (read : B.sent q B.father B.christ B.spirit) : B.sent q T.father C.christ T.spirit :=
  id.father ▸ id.christ ▸ id.spirit ▸ read

theorem reading_of_union {q : Claim} (id : Agents B T C)
    (read : B.inChrist q B.christ B.spirit) : B.inChrist q C.christ T.spirit :=
  id.christ ▸ id.spirit ▸ read

theorem regeneration_of_new_life (id : Agents B T C) (read : BirthReadings B)
    (l : BirthBridge N R B T C) (x : RecipientAt P h p b) (life : N.newLifeIn h p C.christ b) :
    Regenerated N h p C.christ T.spirit b :=
  ⟨life, l.birthBySpirit (id.spirit ▸ read.origin) (reading_of_sending (q := .titus) id read.washing)
    h p b x life⟩

theorem no_absence_for_member (id : Agents B T C) (r : Reads B .romansNine)
    (test : NegativeTest N B T C) (x : RecipientAt P h p t)
    (m : N.belongsNow h p C.christ t) : ¬ ¬ N.hasSpirit h p T.spirit t :=
  fun no => test.exclusion (reading_of_union (q := .romansNine) id r) h p t x no m

theorem spirit_of_belonging_by_contraposition (id : Agents B T C) (r : Reads B .romansNine)
    (test : NegativeTest N B T C) (x : RecipientAt P h p t)
    (m : N.belongsNow h p C.christ t)
    (stable : (¬ ¬ N.hasSpirit h p T.spirit t) → N.hasSpirit h p T.spirit t) :
    N.hasSpirit h p T.spirit t :=
  stable (no_absence_for_member id r test x m)

theorem spirit_of_belonging_by_adoption (id : Agents B T C) (r : Reads B .adoption)
    (ad : AdoptionBridge N B T C) (x : RecipientAt P h p t) (m : N.belongsNow h p C.christ t) :
    N.hasSpirit h p T.spirit t :=
  ad.mission (reading_of_sending (q := .adoption) id r) h p t x (ad.children h p t x m)

theorem presence_of_possession (id : Agents B T C)
    (rom : Reads B .romansNine) (body : Reads B .body)
    (rule : PersonalPresence N B T C) (x : RecipientAt P h p t) (has : N.hasSpirit h p T.spirit t) :
    N.indwells h T.spirit p t :=
  rule.presence (reading_of_union (q := .romansNine) id rom)
    (reading_of_union (q := .body) id body) h p t x has

theorem indwelling_of_belonging (id : Agents B T C) (read : PresenceReadings B)
    (ad : AdoptionBridge N B T C) (rule : PersonalPresence N B T C)
    (x : RecipientAt P h p t) (m : N.belongsNow h p C.christ t) :
    IndwellingConfession N h p C.christ T.spirit t := by
  have has := spirit_of_belonging_by_adoption id read.sending ad x m
  have dw := presence_of_possession id read.belonging read.personal rule x has
  exact ⟨x, m, has, dw, rule.resist (id.spirit ▸ read.combat) h p t x dw,
    rule.serve (id.spirit ▸ read.obedience) h p t x dw⟩

theorem regeneration_and_indwelling_of_belonging
    (birth : BirthReadings B) (present : PresenceReadings B)
    (rules : RegenerationIndwellingBridge N R B T C) (x : RecipientAt P h p t)
    (m : N.belongsNow h p C.christ t) :
    RegenerationIndwellingConfession N R h p C.christ T.spirit t := by
  obtain ⟨j, earlier, alive, life⟩ := rules.life.lifeOfMember
    (reading_of_sending (q := .titus) rules.names birth.washing) h p t x m
  have born := regeneration_of_new_life rules.names birth rules.life
    (show RecipientAt P h p j from ⟨x.admissible, alive, x.human, x.creature⟩) life
  exact ⟨⟨j, earlier, alive, born⟩, indwelling_of_belonging rules.names present
    rules.adoption rules.personal x m⟩

/-- Temporal and soteriological transports. The earlier model's predicates
are deliberately not definitions of the new ones. -/
structure Continuity (N : RegenerationIndwellingModel P)
    (T : TrinityContext O) (C : ChristologyContext O)
    (S : SanctificationModel O) (a : TM.Moment) : Prop where
  receive : ∀ x, S.renewedBySpirit x → P.faith P.actual x C.christ a →
    N.belongsNow P.actual x C.christ a
  renewedForResistance : ∀ x, N.empowersResistance P.actual T.spirit x a → S.canResistSin x
  renewedForService : ∀ x, N.empowersService P.actual T.spirit x a → S.canLiveForGod x
  exercise : ∀ k x i, RecipientAt P k x i → P.faith k x C.christ i → N.belongsNow k x C.christ i
  identifyAid : ∀ k x i, RecipientAt P k x i → P.helped k x i → N.indwells k T.spirit x i →
    N.assistedBy k T.spirit x i

variable {J : JustificationModel TM} {S : SanctificationModel O}
    {F : TheoLib.Scripture.Perseverance.PerseveranceBiblicalContext O.Person}
    {K : TheoLib.Scripture.Sanctification.SanctificationBiblicalContext O.Person}

theorem capacities_in_sanctification (l : Continuity N T C S a)
    (w : IndwellingConfession N P.actual p C.christ T.spirit a) :
    S.canResistSin p ∧ S.canLiveForGod p :=
  ⟨l.renewedForResistance p w.resistance, l.renewedForService p w.service⟩

theorem regeneration_indwelling_of_sanctification (s : SanctificationConfession C J S d p)
    (identify : J.trusts p C.christ → P.faith P.actual p C.christ a)
    (x : RecipientAt P P.actual p a)
    (born : BirthReadings B) (now : PresenceReadings B)
    (bri : RegenerationIndwellingBridge N R B T C) (l : Continuity N T C S a) :
    RegenerationIndwellingConfession N R P.actual p C.christ T.spirit a ∧
    S.canResistSin p ∧ S.canLiveForGod p ∧
    (S.livingFaith p C.christ → S.servesNeighborInLove p C.christ) := by
  have m := l.receive p s.renewed (identify s.justified.faith)
  have work := regeneration_and_indwelling_of_belonging born now bri x m
  exact ⟨work, (capacities_in_sanctification l work.dwelling).1,
    (capacities_in_sanctification l work.dwelling).2, s.fruit⟩

structure PersonalAid (N : RegenerationIndwellingModel P) (h : P.History)
    (p c E : O.Person) (t : TM.Moment) : Prop where
  helped : P.helped h p t
  resident : N.indwells h E p t
  attribution : N.assistedBy h E p t
  member : N.belongsNow h p c t

theorem aid_during_faith (s : PerseveranceConfession P p C.christ a e R)
    (id : Agents B T C) (read : PresenceReadings B)
    (ad : AdoptionBridge N B T C) (rule : PersonalPresence N B T C)
    (l : Continuity N T C S a) (ok : RecipientAt P h p t)
    (period : During P p a e R t) (f : P.faith h p C.christ t) :
    PersonalAid N h p C.christ T.spirit t := by
  have m := l.exercise h p t ok f
  have dw := indwelling_of_belonging id read ad rule ok m
  have help := s.dependence h ok.admissible t period f
  exact ⟨help, dw.presence, l.identifyAid h p t ok help dw.presence, m⟩

theorem perseverance_with_indwelling
    (s : SanctificationConfession C J S d p) (x : Horizon P p C.christ a e vnd R)
    (texts : TheoLib.Scripture.Perseverance.CommonReadings F)
    (prior : PerseveranceBridge P p a e R F C J S)
    (human : O.HasHumanNature p) (ordinary : ¬ O.IsDivinePerson p)
    (born : BirthReadings B) (now : PresenceReadings B)
    (bri : RegenerationIndwellingBridge N R B T C) (l : Continuity N T C S a) :
    PerseveranceConfession P p C.christ a e R ∧
    RegenerationIndwellingConfession N R P.actual p C.christ T.spirit a ∧
    PersonalAid N P.actual p C.christ T.spirit a := by
  have prev := perseverance_of_sanctification s x texts prior
  have atNow : RecipientAt P P.actual p a := ⟨P.realized, x.living, human, ordinary⟩
  have work := (regeneration_indwelling_of_sanctification s prior.identify atNow born now bri l).1
  exact ⟨prev, work, prev.aid, work.dwelling.presence,
    l.identifyAid _ _ _ atNow prev.aid work.dwelling.presence, work.dwelling.member⟩

theorem living_with_risk (s : SanctificationConfession C J S d p)
    (prev : PerseveranceConfession P p C.christ a e R)
    (dw : IndwellingConfession N P.actual p C.christ T.spirit a) :
    N.indwells P.actual T.spirit p a ∧ N.empowersResistance P.actual T.spirit p a ∧
    S.canResistSin p ∧ ∃ k t, Fall P p a e R k t :=
  ⟨dw.presence, dw.resistance, resistance_and_risk s prev⟩

theorem integrated_renewal_and_pardon
    (j : JustificationConfession C J d p)
    (st : TheoLib.Scripture.Sanctification.SanctificationPremises K)
    (renew : SanctificationBridge K C J S d)
    (x : Horizon P p C.christ a e vnd R)
    (texts : TheoLib.Scripture.Perseverance.CommonReadings F)
    (prior : PerseveranceBridge P p a e R F C J S)
    (human : O.HasHumanNature p) (ordinary : ¬ O.IsDivinePerson p)
    (born : BirthReadings B) (now : PresenceReadings B)
    (bri : RegenerationIndwellingBridge N R B T C) (l : Continuity N T C S a)
    (applyTrust : ∀ k x i, P.allowed k → P.returnsTo k x C.christ i → P.faith k x C.christ i)
    (back : Return P p C.christ a e R h t b) :
    SanctificationConfession C J S d p ∧ RegenerationIndwellingConfession N R P.actual p C.christ T.spirit a ∧
    PerseveranceConfession P p C.christ a e R ∧ PersonalAid N P.actual p C.christ T.spirit a ∧
    PersonalAid N h p C.christ T.spirit b ∧ P.forgiven h p C.christ t b := by
  have s := sanctification_of_justification j st renew
  obtain ⟨prev, work, aid⟩ :=
    perseverance_with_indwelling s x texts prior human ordinary born now bri l
  have f := back.trust
  have aidOnReturn := aid_during_faith prev bri.names now bri.adoption bri.personal l
    (show RecipientAt P h p b from ⟨back.fall.allowed, back.withinLife.2.2, human, ordinary⟩)
    back.withinLife (applyTrust h p b back.fall.allowed f)
  exact ⟨s, work, prev, aid, aidOnReturn, forgiveness_after_return prev back⟩

/-- Communal referents have their own sort. The public promise and Timothy's
specific trust require explicit identification of their addressees. -/
structure Witnesses (P : PerseveranceModel TM) where
  Group : Type
  israel : Group
  corinth : Group
  promisedTo : O.Person → O.Person → Group → Prop
  gatheredTemple : O.Person → Group → Prop
  immature : Group → Prop
  disciple : O.Person → Prop
  comfortedBy : O.Person → O.Person → Prop
  loved : O.Person → Prop
  communionWith : O.Person → O.Person → Prop
  entrusted : O.Person → Prop
  guardsWith : O.Person → O.Person → Prop
  heard : O.Person → O.Person → TM.Moment → Prop
  trusted : O.Person → O.Person → TM.Moment → Prop
  received : O.Person → O.Person → TM.Moment → Prop
  sealedBy : O.Person → O.Person → TM.Moment → Prop
  paschalGift : O.Person → O.Person → TM.Moment → Prop

variable {W : Witnesses P}

theorem promised_to_israel (id : Agents B T C) (ez : Reads B .ezekiel)
    (rule : B.fromSpirit .ezekiel T.spirit → W.promisedTo T.father T.spirit W.israel) :
    W.promisedTo T.father T.spirit W.israel := rule (id.spirit ▸ ez)

theorem immature_temple (id : Agents B T C) (text : Reads B .temple)
    (rule : B.fromSpirit .temple T.spirit →
      W.gatheredTemple T.spirit W.corinth ∧ W.immature W.corinth) :
    W.gatheredTemple T.spirit W.corinth ∧ W.immature W.corinth :=
  rule (id.spirit ▸ text)

theorem comfort_for_disciples (id : Agents B T C) (text : Reads B .comforter)
    (give : B.sent .comforter T.father C.christ T.spirit →
      ∀ y, W.disciple y → W.comfortedBy T.spirit y)
    (disciple : W.disciple p) : W.comfortedBy T.spirit p :=
  give (reading_of_sending (q := .comforter) id text) p disciple

theorem communion_and_love (id : Agents B T C) (text : Reads B .communion)
    (rule : B.inChrist .communion C.christ T.spirit →
      ∀ y, W.loved y → N.hasSpirit h y T.spirit t → W.communionWith y T.father)
    (love : W.loved p) (received : N.hasSpirit h p T.spirit t) :
    W.communionWith p T.father :=
  rule (reading_of_union (q := .communion) id text) p love received

theorem entrusted_deposit (id : Agents B T C) (text : Reads B .deposit)
    (duty : B.fromSpirit .deposit T.spirit →
      ∀ y, W.entrusted y → N.indwells h T.spirit y t → W.guardsWith y T.spirit)
    (charge : W.entrusted p) (dw : N.indwells h T.spirit p t) : W.guardsWith p T.spirit :=
  duty (id.spirit ▸ text) p charge dw

theorem reception_and_seal (id : Agents B T C) (gal : Reads B .promise) (eph : Reads B .seal)
    (give : B.inChrist .promise C.christ T.spirit → ∀ y i, W.trusted y C.christ i → W.received y T.spirit i)
    (mark : B.inChrist .seal C.christ T.spirit → ∀ y i, W.heard y C.christ i →
      W.trusted y C.christ i → W.sealedBy y T.spirit i)
    (news : W.heard p C.christ t) (f : W.trusted p C.christ t) :
    W.received p T.spirit t ∧ W.sealedBy p T.spirit t :=
  ⟨give (reading_of_union (q := .promise) id gal) p t f,
    mark (reading_of_union (q := .seal) id eph) p t news f⟩

theorem gift_after_glorification (id : Agents B T C) (text : Reads B .glorified)
    (rule : B.inChrist .glorified C.christ T.spirit → ∀ i, W.paschalGift C.christ T.spirit i →
      R.precedes d i) (gift : W.paschalGift C.christ T.spirit t) :
    R.precedes d t := rule (reading_of_union (q := .glorified) id text) t gift

end TheoLib.Pneumatology
