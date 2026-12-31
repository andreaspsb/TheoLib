import TheoLib.Profiles.RegenerationIndwelling

set_option autoImplicit false

namespace TheoLib.Profiles

open TheoLib.Christology TheoLib.Soteriology TheoLib.Pneumatology

universe v w u z

variable {O : Ontology.{v}} {TM : TemporalModel.{v,w} O} {P : PerseveranceModel.{v,w,u} TM}
    {SM : StateModel.{v,w,z} TM} {R : ResurrectionModel TM SM}
    {N : RegenerationIndwellingModel P} {V : SpiritEvents N}
    {h : P.History} {x c E : O.Person} {b t : TM.Moment}

namespace Bfm2000

/-- II.C and IV.A,C, instantiated for the same regenerate believer. -/
structure IncorporationAtBirth (V : SpiritEvents N) (h : P.History) (x c E : O.Person)
    (b : TM.Moment) : Prop where
  believer : Beneficiary (N := N) h x c E b
  intoBody : ∃ i, Incorporation V h x c E b i
  resident : N.indwells h E x b

theorem member_and_temple (f : IncorporationAtBirth V h x c E b) :
    (∃ i, Incorporation V h x c E b i) ∧ N.indwells h E x b :=
  ⟨f.intoBody, f.resident⟩

end Bfm2000

end TheoLib.Profiles
