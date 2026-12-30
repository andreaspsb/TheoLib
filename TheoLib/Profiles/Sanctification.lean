import TheoLib.Soteriology.Sanctification

set_option autoImplicit false

namespace TheoLib.Profiles

universe v u w

structure HolinessModel (O : Ontology.{v}) where
  State : Type u
  Part : Type w
  part : Part
  regenerate : O.Person → Prop
  current : O.Person → State
  admissible : O.Person → State → Prop
  present : ∀ p, admissible p (current p)
  remnant : O.Person → State → Part → Prop
  struggle : O.Person → State → Prop
  lovesGodFully : O.Person → State → Prop
  lovesNeighborFully : O.Person → State → Prop
  righteous : O.Person → State → Prop
  holy : O.Person → State → Prop
  freeFromDominion : O.Person → State → Prop
  maySinLater : O.Person → State → Prop
  infirmity : O.Person → State → Prop
  ignorance : O.Person → State → Prop
  mistake : O.Person → State → Prop

variable {O : Ontology.{v}} (M : HolinessModel O) (p : O.Person) (s : M.State)

def PerfectLove : Prop := M.lovesGodFully p s ∧ M.lovesNeighborFully p s

def Entire : Prop :=
  PerfectLove M p s ∧ M.righteous p s ∧ M.holy p s ∧ M.freeFromDominion p s

def Exclusion : Prop :=
  ∀ a, M.admissible p a → PerfectLove M p a → ∀ i, ¬ M.remnant p a i

end TheoLib.Profiles
