import TheoLib.Profiles.Perseverance

set_option autoImplicit false

namespace TheoLib.Profiles.Augsburg

open TheoLib.Soteriology

universe v w

variable {O : Ontology.{v}} {TM : TemporalModel.{v,w} O}
    {P : PerseveranceModel TM} (L : Course P) (x : O.Person)

/-- AC XII: losing the Spirit is not identified with the loss of every benefit. -/
structure ArticleXII : Prop where
  justified : L.initial .justified x
  possibleLoss : Loss L .justified .Spirit x
  absolution : ∀ h t r, P.allowed h → P.sins h x t → P.repents h x t r →
    P.returnsTo h x L.christ r → P.forgiven h x L.christ t r

theorem spirit_can_be_lost (a : ArticleXII L x) : Loss L .justified .Spirit x :=
  a.possibleLoss

end TheoLib.Profiles.Augsburg
