import TheoLib.Profiles.Perseverance

set_option autoImplicit false

namespace TheoLib.Profiles.Anglican

open TheoLib.Soteriology

universe v w

variable {O : Ontology.{v}} {TM : TemporalModel.{v,w} O}
    {P : PerseveranceModel TM} (L : Course P) (x : O.Person)

structure ArticlesXVIandXVII (prior : TM.Moment → TM.Moment → Prop) : Prop where
  departureAndReturn : Recovery L .receivedSpirit .grace x prior
  election : Secured L .elect .salvation x

theorem elected_end {prior : TM.Moment → TM.Moment → Prop}
    (a : ArticlesXVIandXVII L x prior) (e : L.initial .elect x)
    (link : ToFaith L .salvation x) : P.faith P.actual x L.christ (L.last x) :=
  actual_terminal_faith a.election e link

end TheoLib.Profiles.Anglican
