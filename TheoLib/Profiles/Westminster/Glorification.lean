import TheoLib.Profiles.Glorification

set_option autoImplicit false

namespace TheoLib.Profiles

open TheoLib.Soteriology

universe v w u z

variable {O : Ontology.{v}} {TM : TemporalModel.{v,w} O}
    (H : HolinessModel.{v,u,z} O) (G : GlorificationModel TM) (p c : O.Person)
    (now middle last : TM.Moment)

namespace Westminster

def Awaiting (L : PersonalHistory H TM) : Prop :=
  L.deceased p middle ∧ L.perfectSoul p middle ∧ L.soulInGlory p middle ∧ L.awaitsBody p middle

def LastDay : Prop :=
  Arrival G p last ∧ GlorifiedBody G p c last

end Westminster

end TheoLib.Profiles
