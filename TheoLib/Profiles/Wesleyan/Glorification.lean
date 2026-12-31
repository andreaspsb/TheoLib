import TheoLib.Profiles.Glorification
import TheoLib.Profiles.Wesleyan.Sanctification

set_option autoImplicit false

namespace TheoLib.Profiles

open TheoLib.Soteriology

universe v w u z

variable {O : Ontology.{v}} {TM : TemporalModel.{v,w} O}
    (H : HolinessModel.{v,u,z} O) (G : GlorificationModel TM) (p c : O.Person)
    (now middle last : TM.Moment)

namespace Wesleyan

def LoveNow (L : PersonalHistory H TM) : Prop :=
  L.duringLife p (H.current p) now ∧ Entire H p (H.current p) ∧ H.maySinLater p (H.current p)

theorem possibility_of_actual {L : PersonalHistory H TM} (a : LoveNow H p now L) :
    ArticleXI H p := ⟨_, L.valid _ _ _ a.1, a.2⟩

end Wesleyan

end TheoLib.Profiles
