import TheoLib.Profiles.SpiritBaptismTongues
import TheoLib.Profiles.Bfm2000.RegenerationIndwelling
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


namespace Bfm2000

structure BodyAtBirth (V : SpiritEvents N) (U : BodyLife N)
    (k : P.History) (p m s : O.Person) (a : TM.Moment) : Prop where
  earlier : IncorporationAtBirth V k p m s a
  identify : ∀ i, Incorporation V k p m s a i → U.joins k p s U.church a

theorem joins_at_birth (f : BodyAtBirth V U h x c E b) :
    U.joins h x E U.church b ∧ N.indwells h E x b :=
  let a := member_and_temple f.earlier
  ⟨a.1.elim f.identify,a.2⟩

end Bfm2000
end TheoLib.Profiles
