import TheoLib.Profiles.Imputation

set_option autoImplicit false

namespace TheoLib.Profiles.Augsburg

open TheoLib.Christology TheoLib.Soteriology

universe v w z

variable {O : Ontology.{v}} {TM : TemporalModel.{v, w} O}

variable (C : ChristologyContext O) (J : JustificationModel TM)
    (tDead : TM.Moment) (p : O.Person) (I : ImputationModel O)

/-- AC IV.3 retains “this faith” before selecting a contextual reading. -/
structure AugsburgIVProfile : Prop where
  common : JustificationConfession C J tDead p
  attribution : I.faithCountedAsRighteousness p C.christ

/-- Contextual inference from Apology IV.56 and Solid Declaration III.9–10,30–31. -/
def ReceptiveReading : Prop :=
  I.faithCountedAsRighteousness p C.christ → J.trusts p C.christ →
  J.receivesByFaith p C.christ → J.groundedInWork p C.christ tDead →
  I.acceptedAsRighteous p ∧ I.receivesChristAndRighteousness p C.christ ∧
  I.obedienceCredited p C.christ

/-- Contrast hypothesis about the act itself, independent of the question of merit. -/
def SubstitutiveReading : Prop :=
  I.faithCountedAsRighteousness p C.christ → J.trusts p C.christ →
  J.receivesByFaith p C.christ → J.groundedInWork p C.christ tDead →
  I.actCreditedAsRighteousness p

end TheoLib.Profiles.Augsburg
