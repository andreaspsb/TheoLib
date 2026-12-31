import TheoLib.Profiles.Bfm2000.RegenerationIndwelling
import TheoLib.Profiles.AssembliesOfGod.RegenerationIndwelling

set_option autoImplicit false

namespace TheoLib.Profiles

open TheoLib.Christology TheoLib.Soteriology TheoLib.Pneumatology

universe v w u z

variable {O : Ontology.{v}} {TM : TemporalModel.{v,w} O} {P : PerseveranceModel.{v,w,u} TM}
    {SM : StateModel.{v,w,z} TM} {R : ResurrectionModel TM SM}
    {N : RegenerationIndwellingModel P} {V : SpiritEvents N}
    {h : P.History} {x c E : O.Person} {b t : TM.Moment}
namespace Comparison

open TheoLib.Scripture.RegenerationIndwelling
open Bfm2000 AssembliesOfGod

theorem two_uses_one_resident (f : IncorporationAtBirth V h x c E b)
    (ag : AlreadyIndwelt V R h x c E b) (chron : StrictChronology R) :
    N.indwells h E x b ∧ (∃ i, Incorporation V h x c E b i) ∧
    V.promised h x ∧ V.seek h x ∧ ¬ EarlierGift V h x c E b R :=
  ⟨f.resident, f.intoBody, ag.promise, ag.seek, (waiting_at_birth ag chron).2⟩

/-- Use only dating, never the profile's independent distinctness clause. -/
theorem temporal_obstruction {i j : V.Event} (strict : StrictChronology R)
    (unique : UniqueDate V) (birth : V.occurs i b) (experienced : V.occurs j t)
    (later : R.precedes b t) (same : i = j) : False := by
  subst j
  have eq := unique i b t birth experienced
  exact strict.irrefl b (eq.symm ▸ later)

theorem distinct_operations (ag : AlreadyIndwelt V R h x c E b)
    (strict : StrictChronology R) (unique : UniqueDate V) {i j : V.Event}
    (body : Incorporation V h x c E b i) (gift : Empowerment V h x c E t j) :
    i ≠ j :=
  temporal_obstruction strict unique body.2.2 gift.2.2 (ag.later j t gift)

theorem direct_distinction (ag : AlreadyIndwelt V R h x c E b)
    {i : V.Event} (gift : Empowerment V h x c E t i) :
    ∃ j, Corresponds V h x c E j ∧ V.occurs j b ∧ i ≠ j := by
  obtain ⟨j,person,date,other⟩ := ag.distinctBirth
  exact ⟨j,person,date,other i t gift⟩

theorem waiting_conflict (ag : AlreadyIndwelt V R h x c E b)
    (strict : StrictChronology R)
    (required : N.indwells h E x b → EarlierGift V h x c E b R) : False :=
  (waiting_at_birth ag strict).2 (required ag.resident)

theorem no_report {i : V.Event} (u : Unobserved V h x c E)
    (event : Empowerment V h x c E t i) : ¬ V.observed h i :=
  fun seen => u ⟨i,t,event,seen⟩

theorem before_hands_conflict {B : RegenerationIndwellingBiblicalContext O.Person}
    {T : TrinityContext O} {C : ChristologyContext O} {D : ActsRecord TM} {a m : TM.Moment}
    (account : Samaria D R x T.spirit a b m) (agents : Agents B T C)
    (rom : Reads B .romansNine) (body : Reads B .body) (sent : Reads B .adoption)
    (ad : AdoptionBridge N B T C) (personal : PersonalPresence N B T C)
    (present : RecipientAt P h x b) (belongs : N.belongsNow h x C.christ b)
    (firstReception : D.reception x T.spirit m → R.precedes b m → ¬ N.indwells h T.spirit x b) :
    False :=
  firstReception account.gift account.order.2 (presence_of_possession agents rom body personal present
    (spirit_of_belonging_by_adoption agents sent ad present belongs))

/-- A positive application to one identified Samaritan at one earlier date. -/
theorem compatible_manifestation {D : ActsRecord TM} {a m : TM.Moment}
    (account : Samaria D R x E a b m) (dw : N.indwells h E x b)
    (interpret : D.reception x E m → D.publiclyShown x m ∨ D.empowered x m) :
    N.indwells h E x b ∧ R.precedes b m ∧ (D.publiclyShown x m ∨ D.empowered x m) :=
  ⟨dw, account.order.2, interpret account.gift⟩

end Comparison

end TheoLib.Profiles
