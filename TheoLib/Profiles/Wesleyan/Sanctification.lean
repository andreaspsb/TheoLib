import TheoLib.Profiles.Sanctification

set_option autoImplicit false

namespace TheoLib.Profiles

universe v u w

namespace Wesleyan

variable {O : Ontology.{v}} (M : HolinessModel O) (p : O.Person)

def ArticleXI : Prop :=
  ∃ s, M.admissible p s ∧ Entire M p s ∧ M.maySinLater p s

end Wesleyan

end TheoLib.Profiles
