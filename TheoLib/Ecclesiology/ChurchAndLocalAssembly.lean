import TheoLib.Scripture.ChurchAndLocalAssembly
import TheoLib.Pneumatology.SpiritBaptismTongues

set_option autoImplicit false
namespace TheoLib.Ecclesiology
open TheoLib.Christology TheoLib.Soteriology TheoLib.Pneumatology
open TheoLib.Scripture.RegenerationIndwelling
open TheoLib.Scripture.SpiritBaptismTongues
open TheoLib.Scripture.ChurchAndLocalAssembly

universe v w u z y
variable {O : Ontology.{v}} {TM : TemporalModel.{v,w} O} {P : PerseveranceModel.{v,w,u} TM}
    {SM : StateModel.{v,w,z} TM} {R : ResurrectionModel TM SM}
    {N : RegenerationIndwellingModel P} {h : P.History} {x p c E : O.Person} {a b t : TM.Moment}
    {B : RegenerationIndwellingBiblicalContext O.Person} {T : TrinityContext O}
    {C : ChristologyContext O} {L : Testimony O.Person} {K : ChurchText O.Person}
    {U : BodyLife N} {A : Speech U}

structure LocalChurch (A : Speech U) where
  Community : Type y
  host : A.Meeting → Community
  time : A.Meeting → TM.Moment
  held : P.History → A.Meeting → Prop
  attends : P.History → O.Person → A.Meeting → Prop
  recognized : P.History → Community → TM.Moment → Prop
  manifests : P.History → Community → U.Body → TM.Moment → Prop
  attached : P.History → O.Person → Community → TM.Moment → Prop
  received : P.History → O.Person → Community → TM.Moment → Prop
  onRoll : P.History → O.Person → Community → TM.Moment → Prop
  hears : P.History → O.Person → A.Meeting → Prop
  worships : P.History → O.Person → A.Meeting → Prop
  wordAim : P.History → A.Meeting → Prop
  worshipAim : P.History → A.Meeting → Prop
  head : U.Body → O.Person → Prop
  publicOffice : P.History → O.Person → Community → TM.Moment → Prop
  localAbility : P.History → O.Person → Community → TM.Moment → Prop
  regularWorship : P.History → O.Person → Community → Prop
  buildingAim : P.History → A.Act → A.Meeting → Prop
  inside : P.History → O.Person → Community → TM.Moment → Prop
  leader : P.History → O.Person → Community → TM.Moment → Prop

variable {G : LocalChurch A} {g j : G.Community} {r : A.Meeting}

def Present (G : LocalChurch A) (k : P.History) (s : O.Person) (i : A.Meeting) :=
  G.held k i ∧ G.attends k s i

structure Gathering (G : LocalChurch A) (k : P.History) (d : G.Community)
    (i : A.Meeting) (m : TM.Moment) : Prop where
  valid : P.allowed k
  occurred : G.held k i
  location : G.host i = d
  date : G.time i = m
  community : G.recognized k d m
  body : A.assembly i = U.church

structure Names (K : ChurchText O.Person) (L : Testimony O.Person) : Prop where
  christ : K.christ = L.christ
  spirit : K.spirit = L.spirit

structure LocalRule (G : LocalChurch A) (K : ChurchText O.Person) : Prop where
  headship : K.understands .head K.christ K.spirit → U.ofChrist U.church K.christ →
    G.head U.church K.christ
  manifest : K.understands .parts K.christ K.spirit → ∀ k d m,
    G.recognized k d m → G.head U.church K.christ → G.manifests k d U.church m
  equip : K.understands .growth K.christ K.spirit → ∀ k s d m,
    G.manifests k d U.church m → G.attached k s d m → U.member k s U.church m →
    U.able k s U.church m → G.localAbility k s d m

structure LocalTexts (K : ChurchText O.Person) : Prop where
  head : Interpreted K .head
  growth : Interpreted K .growth
  parts : Interpreted K .parts

structure LocalService (G : LocalChurch A) (k : P.History) (s m u : O.Person)
    (d : G.Community) (i : TM.Moment) : Prop where
  previous : BodyService U k s m u i
  head : G.head U.church m
  represents : G.manifests k d U.church i
  link : G.attached k s d i
  canHelp : G.localAbility k s d i

theorem apply_local (name : K.christ = c) (read : LocalTexts K) (rule : LocalRule G K)
    (old : BodyService U h x c E t) (known : G.recognized h g t) (link : G.attached h x g t) :
    LocalService G h x c E g t := by
  have hd := rule.headship read.head.2 (name.symm ▸ old.lord)
  have showBody := rule.manifest read.parts.2 h g t known hd
  exact ⟨old,name ▸ hd,showBody,link,rule.equip read.growth.2 h x g t showBody link old.part old.ready⟩

theorem local_service_of_belonging (id : Agents B T C) (read : PresenceReadings B)
    (ad : AdoptionBridge N B T C) (personal : PersonalPresence N B T C)
    (ok : RecipientAt P h x t) (m : N.belongsNow h x C.christ t)
    (same : Alignment L B) (body : Reading L .body) (work : Reading L .service)
    (rules : Participation U L) (names : Names K L) (texts : LocalTexts K)
    (pass : LocalRule G K) (known : G.recognized h g t) (link : G.attached h x g t) :
    LocalService G h x C.christ T.spirit g t :=
  apply_local (names.christ.trans (same.son.trans id.christ)) texts pass
    (one_body_and_service_of_belonging id read ad personal ok m same body work rules) known link

theorem two_communities_one_body (s : LocalService G h x c E g t)
    (u : LocalService G h p c E j b) (different : g ≠ j) :
    g ≠ j ∧ ∃ group, U.member h x group t ∧ U.member h p group b :=
  ⟨different,same_body s.previous u.previous⟩

structure Purpose (G : LocalChurch A) where
  recorded : P.History → A.Meeting → Prop
  apostolic : P.History → A.Meeting → Prop
  prayers : P.History → A.Meeting → Prop
  sharing : P.History → A.Meeting → Prop
  bread : P.History → A.Meeting → Prop
  added : P.History → A.Meeting → O.Person → Prop
  welcomed : P.History → A.Meeting → O.Person → Prop
  baptized : P.History → A.Meeting → O.Person → Prop
  care : P.History → A.Meeting → Prop

def Jerusalem (J : Purpose G) (k : P.History) (i : A.Meeting) (y : O.Person) :=
  J.welcomed k i y ∧ J.baptized k i y ∧ J.added k i y ∧ J.apostolic k i ∧
  J.sharing k i ∧ J.bread k i ∧ J.prayers k i ∧ J.care k i

theorem aims_of_meeting {J : Purpose G} {i : A.Meeting} {k : P.History} {y : O.Person}
    (read : Interpreted K .jerusalem) (report : K.understands .jerusalem c E → Jerusalem J k i y)
    (id : K.christ = c) (agent : K.spirit = E)
    (transfer : J.apostolic k i → J.prayers k i → Gathering G h g r t →
      G.wordAim h r ∧ G.worshipAim h r) (event : Gathering G h g r t) :
    Jerusalem J k i y ∧ G.wordAim h r ∧ G.worshipAim h r :=
  let z := report (interpret_at K _ read id agent)
  ⟨z,transfer z.2.2.2.1 z.2.2.2.2.2.2.1 event⟩

theorem distinct_scopes (inside : Interpreted K .inside) (guides : Interpreted K .guides)
    (outsider : O.Person → Prop) (out : outsider p)
    (rule : K.understands .inside K.christ K.spirit → ∀ v, outsider v → ¬ G.inside h v g t)
    (lead : K.understands .guides K.christ K.spirit → G.leader h x g t → G.inside h x g t)
    (guide : G.leader h x g t) : G.inside h x g t ∧ ¬ G.inside h p g t :=
  let m := lead guides.2 guide
  ⟨m,rule inside.2 p out⟩

/-- The duty is indexed by the actual community, person in need and occasion.
A service goal is deliberately distinct from performance and effect. -/
inductive Task where
  | assemble | care | comfort | support | warn | contribute | waitForOthers

structure Care (G : LocalChurch A) where
  due : P.History → G.Community → TM.Moment → O.Person → O.Person → Task → Prop
  responsible : P.History → O.Person → O.Person → G.Community → TM.Moment → Prop
  knownLow : P.History → O.Person → O.Person → TM.Moment → Prop
  weak : P.History → O.Person → TM.Moment → Prop
  disorderly : P.History → O.Person → TM.Moment → Prop
  suitable : P.History → O.Person → U.Gift → O.Person → TM.Moment → Prop
  opportunity : P.History → O.Person → O.Person → G.Community → TM.Moment → Prop
  encourages : P.History → O.Person → O.Person → TM.Moment → Prop
  benefits : P.History → O.Person → O.Person → TM.Moment → Prop
  forLove : P.History → O.Person → O.Person → TM.Moment → Prop
  impeded : P.History → O.Person → TM.Moment → Prop
  abandoned : P.History → O.Person → G.Community → Prop
  atHome : P.History → O.Person → TM.Moment → Prop
  humiliated : P.History → O.Person → A.Meeting → Prop
  divisions : P.History → A.Meeting → Prop

variable {D : Care G}

structure Opportunity (D : Care G) (k : P.History) (d : G.Community)
    (s y : O.Person) (i : TM.Moment) : Prop where
  distinct : s ≠ y
  neighbor : RecipientAt P k y i
  relation : D.responsible k s y d i
  need : D.knownLow k s y i
  opening : D.opportunity k s y d i

structure GiftUse (U : BodyLife N) (L : Testimony O.Person) (k : P.History) (i : TM.Moment) : Prop where
  variety : Reading L .variety
  stewardship : Reading L .stewardship
  give : Reading L .variety → ∀ s, U.member k s U.church i → ∃ f, U.gives k L.spirit s f i
  purpose : Reading L .stewardship → ∀ s f, U.gives k L.spirit s f i → U.usefulFor f U.church

structure Exhortation (D : Care G) (K : ChurchText O.Person) : Prop where
  reciprocal : K.understands .mutual K.christ K.spirit → ∀ k d m s q,
    G.attached k s d m → D.responsible k s q d m → s ≠ q → D.due k d m s q .care
  entrust : K.understands .entrusted K.christ K.spirit → ∀ k d m s q f,
    D.due k d m s q .care → G.localAbility k s d m → U.gives k K.spirit s f m →
    U.usefulFor f U.church → D.forLove k s q m
  console : K.understands .comfort K.christ K.spirit → ∀ k d m s q f,
    D.forLove k s q m → D.suitable k s f q m → D.knownLow k s q m →
    D.opportunity k s q d m → D.due k d m s q .comfort

structure Encouragement (D : Care G) (k : P.History) (d : G.Community) (s q : O.Person)
    (m : TM.Moment) : Prop where
  general : D.due k d m s q .care
  purpose : D.forLove k s q m
  obligation : D.due k d m s q .comfort

theorem encouragement_due (s : LocalService G h x c E g t) (same : Names K L)
    (gifts : GiftUse U L h t) (reciprocal : Interpreted K .mutual) (st : Interpreted K .entrusted)
    (enc : Interpreted K .comfort) (rules : Exhortation D K) (chance : Opportunity D h g x p t)
    (fit : ∀ f, U.gives h L.spirit x f t → U.usefulFor f U.church → D.suitable h x f p t) :
    Encouragement D h g x p t := by
  obtain ⟨f,has,good⟩ := distributed_for_all gifts.variety gifts.stewardship gifts.give
    gifts.purpose s.previous.part
  have care := rules.reciprocal reciprocal.2 h g t x p s.link chance.relation chance.distinct
  have aim := rules.entrust st.2 h g t x p f care s.canHelp (same.spirit.symm ▸ has) good
  exact ⟨care,aim,rules.console enc.2 h g t x p f aim (fit f has good) chance.need chance.opening⟩

theorem integrated_local_encouragement {J : JustificationModel TM} {S : SanctificationModel O}
    {d start finish : TM.Moment} (s : SanctificationConfession C J S d x)
    (trust : J.trusts x C.christ → P.faith P.actual x C.christ start)
    (atStart : RecipientAt P P.actual x start) (birth : BirthReadings B) (read : PresenceReadings B)
    (bridge : RegenerationIndwellingBridge N R B T C) (maps : Continuity N T C S start)
    (prev : PerseveranceConfession P x C.christ start finish R)
    (ok : RecipientAt P h x t) (during : During P x start finish R t) (faith : P.faith h x C.christ t)
    (id : Alignment L B) (body : Reading L .body) (work : Reading L .service)
    (rules : Participation U L) (names : Names K L) (texts : LocalTexts K)
    (loc : LocalRule G K) (known : G.recognized h g t) (link : G.attached h x g t)
    (gifts : GiftUse U L h t) (reciprocal : Interpreted K .mutual) (st : Interpreted K .entrusted)
    (enc : Interpreted K .comfort) (apply : Exhortation D K) (chance : Opportunity D h g x p t)
    (fit : ∀ f, U.gives h L.spirit x f t → U.usefulFor f U.church → D.suitable h x f p t)
    (living : S.livingFaith x C.christ) :
    RegeneratedBy N R P.actual x C.christ T.spirit start ∧ PersonalAid N h x C.christ T.spirit t ∧
    LocalService G h x C.christ T.spirit g t ∧ Encouragement D h g x p t ∧
    S.servesNeighborInLove x C.christ := by
  have z := integrated_birth_body_and_service s trust atStart birth read bridge maps prev ok
    during faith id body work rules
  have here := apply_local (names.christ.trans (id.son.trans bridge.names.christ))
    texts loc z.2.2.2.1 known link
  exact ⟨z.1,z.2.2.1,here,encouragement_due here names gifts reciprocal st enc apply chance fit,
    z.2.2.2.2 living⟩

theorem visit_after_meeting (prior : LocalService G h x c E g a)
    (meeting : Gathering G h g r a) (there : Present G h x r)
    (ill : D.impeded h p a) (absent : ¬ G.attends h p r) (later : R.precedes a t)
    (house : D.atHome h p t) (move : R.precedes a t → G.localAbility h x g a →
      G.attached h x g a → LocalService G h x c E g t)
    (caseRule : LocalService G h x c E g t → D.atHome h p t → Encouragement D h g x p t) :
    G.held h r ∧ G.attends h x r ∧ D.impeded h p a ∧ ¬ Present G h p r ∧ Encouragement D h g x p t :=
  ⟨meeting.occurred,there.2,ill,(fun f => absent f.2),caseRule (move later prior.canHelp prior.link) house⟩

theorem service_and_omission (duty : Encouragement D h g x p t)
    (failure : ¬ D.encourages h x p t) :
    D.due h g t x p .comfort ∧ ¬ D.encourages h x p t := ⟨duty.obligation,failure⟩

theorem ordinary_gathering (read : Interpreted K .assemble)
    (discipline : K.understands .assemble K.christ K.spirit → G.attached h x g t →
      D.due h g t x x .assemble)
    (link : G.attached h x g t) (imp : D.impeded h x t)
    (excuse : D.impeded h x t → ¬ D.abandoned h x g) :
    D.due h g t x x .assemble ∧ ¬ D.abandoned h x g :=
  ⟨discipline read.2 link,excuse imp⟩

theorem faulty_meeting (event : Gathering G h g r t) (read : Interpreted K .poor)
    (caseRule : K.understands .poor K.christ K.spirit → D.divisions h r ∧ D.humiliated h p r) :
    G.recognized h g t ∧ G.held h r ∧ D.divisions h r ∧ D.humiliated h p r :=
  ⟨event.community,event.occurred,caseRule read.2⟩

theorem public_service_with_order {i : A.Act} (event : Gathering G h g r t)
    (seen : Present G h x r) (localWork : LocalService G h x c E g t)
    (msg : Message A h i r) (speaker : A.speaker i = x) (date : A.date i = t)
    (source : A.source i = E) (rule : Discipline A L) (read : Reading L .meaning)
    (build : Reading L .service) (turns : Reading L .turns)
    (assembly : Interpreted K .gathering) (call : rule.called x r)
    (none : ¬ ∃ w, A.interpreter r w)
    (aim : K.understands .gathering K.christ K.spirit → G.manifests h g U.church t →
      Present G h (A.speaker i) r → A.date i = G.time r → A.source i = E →
      rule.ought (A.edifies i r) → G.buildingAim h i r) :
    G.buildingAim h i r ∧ rule.ought (Silent A h x r ∧ rule.inward x r) ∧
    ∃ q : Prop, rule.ought q ∧ ¬ q :=
  ⟨aim assembly.2 localWork.represents (speaker.symm ▸ seen) (date.trans event.date.symm)
      source (rule.build build _ _ _ msg),
    silence_without_interpreter rule turns call none,
    violation rule read msg (fun z => z.elim fun w a => none ⟨w,a.1⟩)⟩


/-- Apply the Corinthian address to the identified host. No converse from an
audience or from the goals of worship to recognition is used. -/
theorem local_address (text : Interpreted K .corinth)
    (couple : Names K L) (lord : L.christ = c) (agent : L.spirit = E)
    (salutation : K.understands .corinth c E → G.recognized h g t)
    (valid : P.allowed h) (meeting : G.held h r) (whereAt : G.host r = g)
    (whenAt : G.time r = t) (one : A.assembly r = U.church) :
    Gathering G h g r t :=
  ⟨valid,meeting,whereAt,whenAt,salutation (interpret_at K _ text (couple.christ.trans lord)
    (couple.spirit.trans agent)),one⟩

structure InMeeting (D : Care G) (k : P.History) (d : G.Community) (r : A.Meeting)
    (s p : O.Person) (m : TM.Moment) : Prop where
  event : Gathering G k d r m
  helper : Present G k s r
  helped : Present G k p r
  occasion : Opportunity D k d s p m

theorem meeting_encouragement (occasion : InMeeting D h g r x p t)
    (localWork : LocalService G h x c E g t) (same : Names K L)
    (gifts : GiftUse U L h t) (reciprocal : Interpreted K .mutual)
    (st : Interpreted K .entrusted) (enc : Interpreted K .comfort)
    (rule : Exhortation D K)
    (fit : ∀ f, U.gives h L.spirit x f t → U.usefulFor f U.church → D.suitable h x f p t) :
    A.assembly r = U.church ∧ G.attends h p r ∧ G.attends h x r ∧
    Encouragement D h g x p t :=
  ⟨occasion.event.body,occasion.helped.2,occasion.helper.2,
    encouragement_due localWork same gifts reciprocal st enc rule occasion.occasion fit⟩

theorem appropriate_response (read : Interpreted K .comfort)
    (adapt : K.understands .comfort K.christ K.spirit →
      (D.weak h p t → D.due h g t x p .support) ∧
      (D.disorderly h p t → D.due h g t x p .warn))
    (situation : D.weak h p t ∨ D.disorderly h p t) :
    D.due h g t x p .support ∨ D.due h g t x p .warn :=
  situation.imp (adapt read.2).1 (adapt read.2).2

theorem disclosure_without_translation {i : A.Act} (k : Discipline A L)
    (read : Reading L .meaning) (publicMsg : Message A h i r)
    (noRendering : ∀ w, A.interpreter r w → ¬ A.translates w i r) :
    ∃ q : Prop, k.ought q ∧ ¬ q :=
  violation k read publicMsg (fun e => e.elim fun _ facts => noRendering _ facts.1 facts.2)

end TheoLib.Ecclesiology
