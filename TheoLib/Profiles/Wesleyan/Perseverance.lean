import TheoLib.Profiles.Perseverance

set_option autoImplicit false

namespace TheoLib.Profiles.Wesleyan

open TheoLib.Soteriology

universe v w

variable {O : Ontology.{v}} {TM : TemporalModel.{v,w} O}
    {P : PerseveranceModel TM} (L : Course P) (x : O.Person)

structure GraceAndWatch (prior : TM.Moment → TM.Moment → Prop) : Prop where
  articlesXII : Recovery L .receivedSpirit .grace x prior
  eubIX : Recovery L .regenerate .grace x prior
  watch : L.initial .entire x → L.vigilant x

theorem even_after_entire (a : L.initial .entire x)
    {prior : TM.Moment → TM.Moment → Prop} (g : GraceAndWatch L x prior) :
    L.vigilant x ∧ Recovery L .regenerate .grace x prior := ⟨g.watch a, g.eubIX⟩

end TheoLib.Profiles.Wesleyan
