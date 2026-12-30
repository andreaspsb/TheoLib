import TheoLib.Profiles.Sanctification

set_option autoImplicit false

namespace TheoLib.Profiles

universe v u w

namespace Westminster

variable {O : Ontology.{v}} (M : HolinessModel O) (p : O.Person)

def Incomplete (s : M.State) : Prop :=
  (∀ i, M.remnant p s i) ∧ M.struggle p s

def WestminsterXIII : Prop :=
  ∀ s, M.admissible p s → Incomplete M p s

end Westminster

end TheoLib.Profiles
