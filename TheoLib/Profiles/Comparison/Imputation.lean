import TheoLib.Profiles.Augsburg.Imputation
import TheoLib.Profiles.Westminster.Imputation

set_option autoImplicit false

namespace TheoLib.Profiles.Comparison

open TheoLib.Christology TheoLib.Soteriology

universe v w z

variable {O : Ontology.{v}} {TM : TemporalModel.{v, w} O}

open TheoLib.Profiles.Augsburg TheoLib.Profiles.Westminster TheoLib.Scripture.Justification

variable {C : ChristologyContext O} {J : JustificationModel TM}
    {tDead : TM.Moment} {p : O.Person} {I : ImputationModel O}

theorem receptive_acceptance_of_justification
    {SM : StateModel.{v, w, z} TM} {R : ResurrectionModel TM SM} {A : AtonementModel TM}
    {B : JustificationBiblicalContext O.Person} {K : ApplicationConditions O}
    (death : AtonementConfession C SM R A tDead) (h : JustificationPremises B)
    (bridge : JustificationBridge B C SM R A J K tDead)
    (sin : J.sinner p) (faith : J.trusts p C.christ) (conditions : K.additional p)
    (counted : I.faithCountedAsRighteousness p C.christ)
    (reading : ReceptiveReading C J tDead p I) :
    AugsburgIVProfile C J tDead p I ∧ I.acceptedAsRighteous p ∧
    I.receivesChristAndRighteousness p C.christ ∧ I.obedienceCredited p C.christ := by
  have j := justification_of_atonement_and_faith death h bridge sin faith conditions
  exact ⟨⟨j, counted⟩, reading counted j.faith j.reception j.ground⟩

/-- Extend a fixed justification witness, restricting positive claims to this pair. -/
theorem receptive_profiles_coexist (j : JustificationConfession C J tDead p) :
    ∃ D : ImputationModel O, AugsburgIVProfile C J tDead p D ∧
      ReceptiveReading C J tDead p D ∧ WestminsterXIProfile C J tDead p D ∧
      ¬ D.actCreditedAsRighteousness p := by
  let pair : O.Person → O.Person → Prop := fun q x => q = p ∧ x = C.christ
  let D : ImputationModel O := ⟨pair, fun _ => False, pair, pair, fun q => q = p, pair, pair⟩
  have here : pair p C.christ := ⟨rfl, rfl⟩
  exact ⟨D, ⟨j, here⟩, fun _ _ _ _ => ⟨rfl, here, here⟩,
    ⟨j, rfl, here, here, fun h => h, here, here⟩, fun h => h⟩

theorem substitutive_reading_conflicts_with_westminster
    (a : AugsburgIVProfile C J tDead p I) (s : SubstitutiveReading C J tDead p I) :
    I.actCreditedAsRighteousness p ∧ ¬ WestminsterXIProfile C J tDead p I := by
  have act := s a.attribution a.common.faith a.common.reception a.common.ground
  exact ⟨act, fun w => w.excludesAct act⟩

theorem westminster_excludes_substitutive_reading
    (a : AugsburgIVProfile C J tDead p I) (w : WestminsterXIProfile C J tDead p I) :
    ¬ SubstitutiveReading C J tDead p I :=
  fun s => (substitutive_reading_conflicts_with_westminster a s).2 w

end TheoLib.Profiles.Comparison
