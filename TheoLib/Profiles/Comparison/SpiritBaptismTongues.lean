import TheoLib.Profiles.Comparison.RegenerationIndwelling
import TheoLib.Profiles.Bfm2000.SpiritBaptismTongues
import TheoLib.Profiles.AssembliesOfGod.SpiritBaptismTongues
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


namespace Comparison
open Bfm2000 AssembliesOfGod

variable {F : Evidence V A} {j : V.Event}

theorem waiting_with_service (f : BodyAtBirth V U h x C.christ T.spirit b)
    (ag : FullWitness F R h x C.christ T.spirit b) (strict : StrictChronology R)
    (id : Agents B T C) (same : Alignment L B) (body : Reading L .body)
    (serve : Reading L .service) (rules : Participation U L)
    (read : PresenceReadings B) (ad : AdoptionBridge N B T C) (personal : PersonalPresence N B T C) :
    BodyService U h x C.christ T.spirit b ∧ (∃ i, Incorporation V h x C.christ T.spirit b i) ∧
    V.promised h x ∧ V.seek h x ∧ ¬ EarlierGift V h x C.christ T.spirit b R := by
  have z := two_uses_one_resident f.earlier ag.previous strict
  have p := f.earlier.believer
  exact ⟨one_body_and_service_of_belonging id read ad personal p.present p.belongs same body serve rules,z.2⟩

theorem evidence_in_period (claim : InitialEvidence F h x c E)
    (act : Experienced F h x c E) : Evidenced F h x c E := by
  obtain ⟨i,d,e,within⟩ := act
  obtain ⟨a,w⟩ := claim.sign i d e
  exact ⟨i,d,a,e,within,w⟩

theorem distribution_conflict {M G I D : O.Person → Prop}
    (received : ∀ p, M p → G p) (initial : ∀ p, G p → I p)
    (transfer : ∀ p, I p → D p) (other : ∃ p, M p ∧ ¬ D p) : False :=
  other.elim fun p w => w.2 (transfer p (initial p (received p w.1)))

theorem conflict_in_body {M : O.Person → Prop} {p : O.Person}
    (read : Reads B .oneBody) (question : Reading L .members)
    (reading : Reading L .members → B.inChrist .oneBody B.christ B.spirit →
      M x ∧ M p ∧ Ministered F h x E ∧ ¬ Ministered F h p E)
    (all : ∀ y, M y → Experienced F h y c E)
    (profile : ∀ y, M y → InitialEvidence F h y c E)
    (sameUse : ∀ y, Evidenced F h y c E → Ministered F h y E) : False := by
  obtain ⟨y,m,no⟩ := (diverse_exercise (x := x) (p := p) (M := M) (Dm := fun y => Ministered F h y E) read question reading).2.2.2.2
  exact no (sameUse y (evidence_in_period (profile y m) (all y m)))

theorem local_obstruction (ag : InitialEvidence F h x c E)
    (gift : Experienced F h x c E) (without : ¬ Ministered F h x E)
    (transfer : Evidenced F h x c E → Ministered F h x E) : False :=
  without (transfer (evidence_in_period ag gift))

theorem no_speech (act : Empowerment V h x c E t j) (dates : UniqueDate V)
    (none : ¬ Utterance A h x E t) : ¬ InitialEvidence F h x c E :=
  fun ag => none (speech_at_event ag dates act)

theorem sign_under_order {i : A.Act} {g : A.Meeting} (s : Initial F h j i)
    (publicUse : A.addressed i g) (D : Discipline A L) (text : Reading L .meaning) :
    D.ought (∃ p, A.interpreter g p ∧ A.translates p i g) :=
  D.meaning text h i g ⟨s.2.2.1,publicUse⟩

end Comparison
end TheoLib.Profiles
