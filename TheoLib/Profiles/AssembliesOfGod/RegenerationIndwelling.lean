import TheoLib.Profiles.RegenerationIndwelling

set_option autoImplicit false

namespace TheoLib.Profiles

open TheoLib.Christology TheoLib.Soteriology TheoLib.Pneumatology

universe v w u z

variable {O : Ontology.{v}} {TM : TemporalModel.{v,w} O} {P : PerseveranceModel.{v,w,u} TM}
    {SM : StateModel.{v,w,z} TM} {R : ResurrectionModel TM SM}
    {N : RegenerationIndwellingModel P} {V : SpiritEvents N}
    {h : P.History} {x c E : O.Person} {b t : TM.Moment}

namespace AssembliesOfGod

/-- V.5,7,9 and the approved 2010 interpretation. The two descriptions of
the baptism have not been identified across traditions. -/
structure AlreadyIndwelt (V : SpiritEvents N) (R : ResurrectionModel TM SM)
    (h : P.History) (x c E : O.Person) (b : TM.Moment) : Prop where
  believer : Beneficiary (N := N) h x c E b
  resident : N.indwells h E x b
  promise : V.promised h x
  seek : V.seek h x
  later : ∀ i m, Empowerment V h x c E m i → R.precedes b m
  distinctBirth : ∃ j, Corresponds V h x c E j ∧ V.occurs j b ∧
    ∀ i m, Empowerment V h x c E m i → i ≠ j

theorem waiting_at_birth (g : AlreadyIndwelt V R h x c E b)
    (strict : StrictChronology R) : N.indwells h E x b ∧ ¬ EarlierGift V h x c E b R := by
  refine ⟨g.resident, ?_⟩
  intro earliest
  obtain ⟨i,m,gift,order⟩ := earliest
  have after := g.later i m gift
  exact strict.irrefl b (order.elim (fun eq => eq ▸ after) (strict.trans b m b after))

end AssembliesOfGod

end TheoLib.Profiles
