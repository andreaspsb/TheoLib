import TheoLib.Profiles.Imputation

set_option autoImplicit false

namespace TheoLib.Profiles.Westminster

open TheoLib.Christology TheoLib.Soteriology

universe v w z

variable {O : Ontology.{v}} {TM : TemporalModel.{v, w} O}

/-- WCF XI.1–2 restricted to the act of believing and reception of Christ. -/
structure WestminsterXIProfile
    (C : ChristologyContext O) (J : JustificationModel TM)
    (tDead : TM.Moment) (p : O.Person) (I : ImputationModel O) : Prop where
  common : JustificationConfession C J tDead p
  accepted : I.acceptedAsRighteous p
  obedience : I.obedienceCredited p C.christ
  satisfaction : I.satisfactionCredited p C.christ
  excludesAct : ¬ I.actCreditedAsRighteousness p
  receives : I.receivesChristAndRighteousness p C.christ
  sole : I.faithSoleInstrument p C.christ

end TheoLib.Profiles.Westminster
