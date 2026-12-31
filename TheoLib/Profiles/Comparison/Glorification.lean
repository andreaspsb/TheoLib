import TheoLib.Profiles.Westminster.Glorification
import TheoLib.Profiles.Wesleyan.Glorification

set_option autoImplicit false

namespace TheoLib.Profiles

open TheoLib.Soteriology

universe v w u z

variable {O : Ontology.{v}} {TM : TemporalModel.{v,w} O}
    (H : HolinessModel.{v,u,z} O) (G : GlorificationModel TM) (p c : O.Person)
    (now middle last : TM.Moment)

namespace Comparison

open Westminster Wesleyan

variable {G H p c now middle last} {L : PersonalHistory H TM}

theorem soul_and_waiting (a : Awaiting H p middle L)
    (w : WaitingExcludes H G p c middle L) : ¬ GlorifiedBody G p c middle :=
  w a.2.2.2

theorem love_implication_conflict (a : LoveNow H p now L)
    (corrupt : ¬ G.incorruptible p now)
    (extra : PerfectLove H p (H.current p) → GlorifiedBody G p c now) : False :=
  corrupt (extra a.2.1.1).1

theorem soul_implication_conflict (a : Awaiting H p middle L)
    (w : WaitingExcludes H G p c middle L)
    (extra : L.perfectSoul p middle → GlorifiedBody G p c middle) : False :=
  soul_and_waiting a w (extra a.2.1)

theorem bodily_fulfillment (g : GlorificationConfession G p c last) : LastDay G p c last :=
  ⟨g.arrival, g.body⟩

end Comparison

end TheoLib.Profiles
