import TheoLib.Soteriology.Justification

set_option autoImplicit false

namespace TheoLib.Profiles

universe v

/-- One judgment context. The wording about faith and the crediting of the
act itself remain independent until a reading is supplied. -/
structure ImputationModel (O : Ontology.{v}) where
  faithCountedAsRighteousness : O.Person → O.Person → Prop
  actCreditedAsRighteousness : O.Person → Prop
  obedienceCredited : O.Person → O.Person → Prop
  satisfactionCredited : O.Person → O.Person → Prop
  acceptedAsRighteous : O.Person → Prop
  receivesChristAndRighteousness : O.Person → O.Person → Prop
  faithSoleInstrument : O.Person → O.Person → Prop

end TheoLib.Profiles
