import TheoLib.Anthropology.ImagoDeiPostFall
import TheoLib.Anthropology.ImagoDeiEthics

set_option autoImplicit false

namespace TheoLib.Anthropology

universe u

/-- The broad image suffices for the ethical reading within the post-Fall scope. -/
def BroadImageSupportsEthics {O : Ontology.{u}} (B : ImagoDeiPostFallModel O)
    (E : ImagoDeiEthicsModel O) : Prop :=
  ∀ p, O.HasHumanNature p → B.inPostFallScope p → B.bearsBroadImageOfGod p → E.bearsImageOfGod p

theorem post_fall_image_ethics {O : Ontology.{u}} {B : ImagoDeiPostFallModel O}
    {E : ImagoDeiEthicsModel O} (hB : PostFallHumanityBearsBroadImagoDei B)
    (link : BroadImageSupportsEthics B E)
    (kill : ImagoDeiGroundsUnjustKillingProhibition E)
    (curse : ImagoDeiGroundsCursingProhibition E) (dignity : ImagoDeiGroundsInherentDignity E)
    (p : O.Person) (human : O.HasHumanNature p) (scope : B.inPostFallScope p) :
    E.unjustKillingProhibited p ∧ E.cursingProhibited p ∧ E.hasInherentDignity p :=
  let image := link p human scope (hB.allPostFallHumansBearBroadImage p human scope)
  ⟨kill.prohibitsUnjustKilling p human image, curse.prohibitsCursing p human image,
    dignity.grantsDignity p human image⟩

end TheoLib.Anthropology
