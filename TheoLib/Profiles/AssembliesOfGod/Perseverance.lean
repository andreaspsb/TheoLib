import TheoLib.Profiles.Perseverance

set_option autoImplicit false

namespace TheoLib.Profiles.AssembliesOfGod

open TheoLib.Soteriology

universe v w

variable {O : Ontology.{v}} {TM : TemporalModel.{v,w} O}
    {P : PerseveranceModel TM} (L : Course P) (x : O.Person)

/-- Constitution V.5,9 and the approved, topic-specific supplements. -/
structure LivingUnion : Prop where
  initial : L.initial .onceSaved x
  sustained : ∀ h t, P.allowed h → L.relevant x t → P.faith h x L.christ t →
    L.holds .salvation h x t
  returnPromise : ∀ h t r, P.allowed h → P.sins h x t → P.repents h x t r →
    P.returnsTo h x L.christ r → P.forgiven h x L.christ t r

def RejectUnconditional : Prop := ¬ Preserved L .onceSaved .salvation x

theorem possible_loss (a : LivingUnion L x) (reject : RejectUnconditional L x)
    (interpret : RejectUnconditional L x → Loss L .onceSaved .salvation x) :
    L.initial .onceSaved x ∧ Loss L .onceSaved .salvation x :=
  ⟨a.initial, interpret reject⟩

theorem grace_in_union (a : LivingUnion L x)
    (f : P.faith P.actual x L.christ (L.last x)) : L.holds .salvation P.actual x (L.last x) :=
  a.sustained _ _ P.realized (L.endInRange x) f

end TheoLib.Profiles.AssembliesOfGod
