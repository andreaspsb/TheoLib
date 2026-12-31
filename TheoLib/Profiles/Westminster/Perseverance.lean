import TheoLib.Profiles.Perseverance

set_option autoImplicit false

namespace TheoLib.Profiles.Westminster

open TheoLib.Soteriology

universe v w

variable {O : Ontology.{v}} {TM : TemporalModel.{v,w} O}
    {P : PerseveranceModel TM} (L : Course P) (x : O.Person)

structure ChapterXI : Prop where
  retained : Preserved L .justified .justification x

def CalledSaint : Prop :=
  L.initial .accepted x ∧ L.initial .effectual x ∧ L.initial .sanctified x

structure ChapterXVII : Prop where
  keep : CalledSaint L x → Guaranteed P (fun h => ∀ t, L.relevant x t → L.holds .grace h x t)
  serious : ∀ h t, P.allowed h → L.grave h x t → L.fatherlyDispleasure h x t

theorem conservation (w : ChapterXVII L x) (saint : CalledSaint L x) :
    Preserved L .accepted .grace x := fun _ => w.keep saint

theorem via_call (w : ChapterXVII L x) (saint : CalledSaint L x)
    (link : ToFaith L .grace x) : P.faith P.actual x L.christ (L.last x) :=
  actual_terminal_faith (end_of_preservation (conservation L x w saint)) saint.1 link

theorem via_justification (w : ChapterXI L x) (j : L.initial .justified x)
    (link : ToFaith L .justification x) : P.faith P.actual x L.christ (L.last x) :=
  actual_terminal_faith (end_of_preservation w.retained) j link

end TheoLib.Profiles.Westminster
