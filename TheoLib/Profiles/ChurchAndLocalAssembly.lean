import TheoLib.Ecclesiology.ChurchAndLocalAssembly

set_option autoImplicit false

namespace TheoLib.Profiles

universe a b

/-- One snapshot, at a fixed community, date and history. Judgments below can
vary with the documentary scope while keeping these observations fixed. -/
structure ChurchFacts (W : Ontology.{a}) where
  professes : W.Person → Prop
  believingParent : W.Person → Prop
  child : W.Person → Prop
  united : W.Person → Prop
  reborn : W.Person → Prop
  immersedAsBeliever : W.Person → Prop
  covenanted : W.Person → Prop
  recognizedMinister : W.Person → Prop
  wicked : W.Person → Prop
  understands : W.Person → Prop
  inNeed : W.Person → Prop
  canShare : W.Person → Prop
  activeVoter : W.Person → Prop
  voters : Nat
  votersCounted : ∃ roll : Fin voters → W.Person, (∀ i, activeVoter (roll i)) ∧
    (∀ i j, roll i = roll j → i = j) ∧ (∀ p, activeVoter p → ∃ i, roll i = p)
  gospel : Prop
  welcomed : Prop
  ordinances : Prop
  rightUse : Prop
  baptizedChildren : Prop
  publicWorship : Prop
  tableToday : Prop
  wordToday : Prop
  validCall : Prop
  rites : Nat
  autonomy : Prop
  mission : Prop
  mercy : Prop
  edification : Prop
  requested : Prop
  certificate : Prop
  localStandard : Prop
  acceptsFaith : Prop

/-- A visible bond, judgment of a celebration and administrative recognition
are distinct outputs. -/
structure ChurchJudgments (W : Ontology.{a}) where
  visible : W.Person → Prop
  localMember : W.Person → Prop
  office : W.Person → Prop
  shares : W.Person → W.Person → Prop
  acknowledged : Prop
  orderly : Prop
  affiliated : Prop
  effective : W.Person → Prop
  inBody : W.Person → Prop

variable {W : Ontology.{a}} {f : ChurchFacts W} {v : ChurchJudgments W}

structure Survey (W : Ontology.{a}) where
  observations : ChurchFacts W
  assessment : ChurchJudgments W
  gathering : Prop
  teaches : Prop
  prayers : Prop
  tookPart : W.Person → Prop
  localBond : W.Person → Prop

/- Bind the profile observation to a specific actual meeting. -/
open TheoLib.Pneumatology TheoLib.Ecclesiology TheoLib.Soteriology
universe m
variable {TM : TemporalModel.{a,b} W} {P : PerseveranceModel.{a,b,m} TM}
    {N : RegenerationIndwellingModel P} {U : BodyLife N} {A : Speech U}

structure Observes (X : Survey W) (G : LocalChurch A) (k : P.History)
    (d : G.Community) (r : A.Meeting) (t : TM.Moment) : Prop where
  location : G.host r = d
  time : G.time r = t
  occurs : X.gathering ↔ G.held k r
  linked : ∀ p, X.localBond p ↔ G.attached k p d t
  attends : ∀ p, X.tookPart p ↔ Present G k p r
  decision : X.assessment.acknowledged ↔ G.recognized k d t
  admission : ∀ p, X.assessment.localMember p ↔ G.onRoll k p d t

inductive Support where
  | affirms | opposes | undecided

def Consistent (s : Support) (q : Prop) : Prop :=
  (s = .affirms → q) ∧ (s = .opposes → ¬ q)

theorem silence_is_open (q : Prop) : Consistent .undecided q ∧ Consistent .undecided (¬ q) :=
  ⟨⟨(fun e => by cases e),fun e => by cases e⟩,(fun e => by cases e),fun e => by cases e⟩

end TheoLib.Profiles
