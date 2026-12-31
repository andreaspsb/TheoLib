import TheoLib.Profiles.Perseverance

set_option autoImplicit false

namespace TheoLib.Profiles.Bfm2000

open TheoLib.Soteriology

universe v w

variable {O : Ontology.{v}} {TM : TemporalModel.{v,w} O}
    {P : PerseveranceModel TM} (L : Course P) (x : O.Person)

structure ArticleV : Prop where
  trueFaith : Secured L .trueBeliever .faith x
  guarded : L.initial .accepted x → L.initial .sanctified x →
    Guaranteed P (fun h => ∀ t, L.relevant x t → L.holds .grace h x t)
  harm : ∀ h t, P.allowed h → L.grave h x t → ¬ L.holds .comfort h x t

theorem true_believer_end (b : ArticleV L x) (a : L.initial .trueBeliever x) :
    P.faith P.actual x L.christ (L.last x) := faith_by_guarantee b.trueFaith a

theorem accepted_end (b : ArticleV L x) (a : L.initial .accepted x) (s : L.initial .sanctified x)
    (link : ToFaith L .grace x) : P.faith P.actual x L.christ (L.last x) :=
  link _ P.realized (b.guarded a s _ P.realized _ (L.endInRange x))

end TheoLib.Profiles.Bfm2000
