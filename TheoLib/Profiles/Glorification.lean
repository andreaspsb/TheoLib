import TheoLib.Soteriology.Glorification
import TheoLib.Profiles.Sanctification

set_option autoImplicit false

namespace TheoLib.Profiles

open TheoLib.Soteriology

universe v w u z

variable {O : Ontology.{v}} {TM : TemporalModel.{v,w} O}
    (H : HolinessModel.{v,u,z} O) (G : GlorificationModel TM) (p c : O.Person)
    (now middle last : TM.Moment)

structure PersonalHistory (H : HolinessModel.{v,u,z} O) (TM : TemporalModel.{v,w} O) where
  duringLife : O.Person → H.State → TM.Moment → Prop
  valid : ∀ x s t, duringLife x s t → H.admissible x s
  deceased : O.Person → TM.Moment → Prop
  perfectSoul : O.Person → TM.Moment → Prop
  awaitsBody : O.Person → TM.Moment → Prop
  soulInGlory : O.Person → TM.Moment → Prop

def WaitingExcludes (L : PersonalHistory H TM) : Prop :=
  L.awaitsBody p middle → ¬ GlorifiedBody G p c middle

end TheoLib.Profiles
