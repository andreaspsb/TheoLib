import TheoLib.Core.Scripture

set_option autoImplicit false
namespace TheoLib.Scripture.SpiritBaptismTongues

universe u

inductive Passage where
  | body | variety | members | service | stewardship | love | endOfGifts
  | meaning | visitors | turns | order | herald | power | pentecost | preaching
  | boldness | seen | remembrance | prophecy

structure Testimony (A : Type u) where
  father : A
  christ : A
  spirit : A
  professes : Passage → A → A → A → Prop

variable {A : Type u} (L : Testimony A)

def text : ScriptureModel.{0} where
  Claim := Passage
  affirmed _ := True
  meaning q := L.professes q L.father L.christ L.spirit

abbrev Reading (q : Passage) := (text L).meaning q

theorem meaning_of_passage (all : ∀ q, Reading L q) (q : Passage) :
    L.professes q L.father L.christ L.spirit := all q

end TheoLib.Scripture.SpiritBaptismTongues
