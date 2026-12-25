import TheoLib.Core.Ontology

/-!
# Neutral anthropological vocabulary for post-Fall image-bearing (Option 1: B1 and B2)

Reuses `TheoLib.Core.Ontology` without modifying it. Keeps B1 (creaturehood
without original righteousness) and B2 (broad creational image/likeness status)
strictly independent, preserving confessional terminological distinctions
without adopting the legacy `imago`/`similitudo` dichotomy or ethical norms.
-/

set_option autoImplicit false

namespace TheoLib.Anthropology

universe u

/-- Explicit post-Fall anthropological data over a supplied ontology model.
All four predicates remain independent data supplied by each model. -/
structure ImagoDeiPostFallModel (O : Ontology.{u}) where
  inPostFallScope : O.Person → Prop
  hasOriginalRighteousness : O.Person → Prop
  remainsCreatedWorkOfGod : O.Person → Prop
  bearsBroadImageOfGod : O.Person → Prop

/-- B1: post-Fall humans lack original righteousness while remaining
creatures and works of God. Does not imply B2. -/
structure PostFallCreaturehoodWithoutOriginalRighteousness {O : Ontology.{u}}
    (M : ImagoDeiPostFallModel.{u} O) : Prop where
  lacksOriginalRighteousness : ∀ p : O.Person,
    O.HasHumanNature p → M.inPostFallScope p → ¬ M.hasOriginalRighteousness p
  remainsCreature : ∀ p : O.Person,
    O.HasHumanNature p → M.inPostFallScope p → M.remainsCreatedWorkOfGod p

/-- B2: post-Fall humans retain the broad creational image/likeness status
(distinct from lost original righteousness). Does not imply B1 or ethics. -/
structure PostFallHumanityBearsBroadImagoDei {O : Ontology.{u}}
    (M : ImagoDeiPostFallModel.{u} O) : Prop where
  allPostFallHumansBearBroadImage : ∀ p : O.Person,
    O.HasHumanNature p → M.inPostFallScope p → M.bearsBroadImageOfGod p

/-- Direct application of B1 (R2). -/
theorem post_fall_human_remains_creature_without_original_righteousness
    {O : Ontology.{u}} (M : ImagoDeiPostFallModel.{u} O)
    (hB1 : PostFallCreaturehoodWithoutOriginalRighteousness M)
    (p : O.Person) (hHuman : O.HasHumanNature p) (hPostFall : M.inPostFallScope p) :
    ¬ M.hasOriginalRighteousness p ∧ M.remainsCreatedWorkOfGod p :=
  ⟨hB1.lacksOriginalRighteousness p hHuman hPostFall,
   hB1.remainsCreature p hHuman hPostFall⟩

/-- Direct application of B2 (R3). -/
theorem post_fall_human_bears_broad_imago_dei
    {O : Ontology.{u}} (M : ImagoDeiPostFallModel.{u} O)
    (hB2 : PostFallHumanityBearsBroadImagoDei M)
    (p : O.Person) (hHuman : O.HasHumanNature p) (hPostFall : M.inPostFallScope p) :
    M.bearsBroadImageOfGod p :=
  hB2.allPostFallHumansBearBroadImage p hHuman hPostFall

/-- Explicit combination of B1 and B2 when both premises are supplied (R4).
Neither law is inferred from the other. -/
theorem post_fall_human_bears_broad_image_without_original_righteousness
    {O : Ontology.{u}} (M : ImagoDeiPostFallModel.{u} O)
    (hB1 : PostFallCreaturehoodWithoutOriginalRighteousness M)
    (hB2 : PostFallHumanityBearsBroadImagoDei M)
    (p : O.Person) (hHuman : O.HasHumanNature p) (hPostFall : M.inPostFallScope p) :
    M.bearsBroadImageOfGod p ∧ M.remainsCreatedWorkOfGod p ∧ ¬ M.hasOriginalRighteousness p :=
  ⟨hB2.allPostFallHumansBearBroadImage p hHuman hPostFall,
   hB1.remainsCreature p hHuman hPostFall,
   hB1.lacksOriginalRighteousness p hHuman hPostFall⟩

end TheoLib.Anthropology
