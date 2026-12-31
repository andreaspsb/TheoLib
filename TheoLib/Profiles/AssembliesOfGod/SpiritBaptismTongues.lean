import TheoLib.Profiles.SpiritBaptismTongues
import TheoLib.Profiles.AssembliesOfGod.RegenerationIndwelling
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


namespace AssembliesOfGod

structure InitialEvidence (F : Evidence V A) (k : P.History) (p m s : O.Person) : Prop where
  sign : ∀ i d, Empowerment V k p m s d i → ∃ a, Initial F k i a

structure FullWitness (F : Evidence V A) (R : ResurrectionModel TM SM)
    (k : P.History) (p m s : O.Person) (a : TM.Moment) : Prop where
  previous : AlreadyIndwelt V R k p m s a
  evidence : InitialEvidence F k p m s

theorem speech_at_event {F : Evidence V A} {i : V.Event}
    (claim : InitialEvidence F h x c E) (whenOnly : UniqueDate V)
    (act : Empowerment V h x c E t i) : Utterance A h x E t := by
  obtain ⟨a,_,_,real,who,agent,date⟩ := claim.sign i t act
  exact ⟨a,real,who.trans act.1.2.1,agent.trans act.1.2.2.2,whenOnly i _ _ date act.2.2⟩

end AssembliesOfGod
end TheoLib.Profiles
