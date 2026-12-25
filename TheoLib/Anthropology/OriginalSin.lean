import TheoLib.Core.Ontology

/-!
# Neutral anthropological vocabulary for sin and original sin (H1, H2, H3)

Reuses `TheoLib.Core.Ontology` without modifying it. Keeps H1 (historical Fall
and entry of sin/death), H2 (post-Fall corruption/inclination and need for
grace), and H3 (universality of sin among non-exempt post-Fall humans) strictly
independent, with an explicit exemption guard (`isExemptFromPostFallSinScope`)
so Christ's factual sinlessness is never implied or contradicted silently.
Excludes confessional divergences: immediate imputed Adamic guilt, concupiscence
as properly sin, total inability vs. prevenient grace, infant status, and
entire sanctification.
-/

set_option autoImplicit false

namespace TheoLib.Anthropology

universe u

/-- Explicit hamartiological data over a supplied ontology model.
All eight fields remain mutually independent data supplied by each model. -/
structure OriginalSinModel (O : Ontology.{u}) where
  historicalFallOccurred : Prop
  sinAndDeathEnteredHumanHistory : Prop
  inPostFallScope : O.Person → Prop
  isExemptFromPostFallSinScope : O.Person → Prop
  hasOriginalRighteousness : O.Person → Prop
  corruptedOrInclinedToSin : O.Person → Prop
  underSin : O.Person → Prop
  needsDivineGrace : O.Person → Prop

/-- H1: historical transgression/Fall and entry of sin and death into human history.
Does not imply H2 or H3. -/
structure HistoricalFallAndSinEntry {O : Ontology.{u}}
    (M : OriginalSinModel.{u} O) : Prop where
  fallOccurred : M.historicalFallOccurred
  sinAndDeathEntered : M.sinAndDeathEnteredHumanHistory

/-- H2: non-exempt post-Fall humans are corrupted or inclined to sin, lack
original righteousness, and depend on divine grace. Does not imply H1 or H3. -/
structure PostFallCorruptionAndGraceNeed {O : Ontology.{u}}
    (M : OriginalSinModel.{u} O) : Prop where
  corruptedOrInclined : ∀ p : O.Person,
    O.HasHumanNature p → M.inPostFallScope p → ¬ M.isExemptFromPostFallSinScope p →
      M.corruptedOrInclinedToSin p
  lacksOriginalRighteousness : ∀ p : O.Person,
    O.HasHumanNature p → M.inPostFallScope p → ¬ M.isExemptFromPostFallSinScope p →
      ¬ M.hasOriginalRighteousness p
  needsGrace : ∀ p : O.Person,
    O.HasHumanNature p → M.inPostFallScope p → ¬ M.isExemptFromPostFallSinScope p →
      M.needsDivineGrace p

/-- H3: non-exempt post-Fall humans are under sin and need divine grace.
Does not imply H1 or H2, and never applies implicitly to exempt persons. -/
structure PostFallUniversalityOfSin {O : Ontology.{u}}
    (M : OriginalSinModel.{u} O) : Prop where
  allNonExemptPostFallHumansUnderSin : ∀ p : O.Person,
    O.HasHumanNature p → M.inPostFallScope p → ¬ M.isExemptFromPostFallSinScope p →
      M.underSin p
  allNonExemptPostFallHumansNeedGrace : ∀ p : O.Person,
    O.HasHumanNature p → M.inPostFallScope p → ¬ M.isExemptFromPostFallSinScope p →
      M.needsDivineGrace p

/-- Direct application of H1 (R2). -/
theorem historical_fall_entered_sin_and_death
    {O : Ontology.{u}} (M : OriginalSinModel.{u} O)
    (hH1 : HistoricalFallAndSinEntry M) :
    M.historicalFallOccurred ∧ M.sinAndDeathEnteredHumanHistory :=
  ⟨hH1.fallOccurred, hH1.sinAndDeathEntered⟩

/-- Direct application of H2 to a non-exempt post-Fall human (R3). -/
theorem post_fall_human_corrupted_and_needs_grace
    {O : Ontology.{u}} (M : OriginalSinModel.{u} O)
    (hH2 : PostFallCorruptionAndGraceNeed M)
    (p : O.Person) (hHuman : O.HasHumanNature p)
    (hPostFall : M.inPostFallScope p)
    (hNotExempt : ¬ M.isExemptFromPostFallSinScope p) :
    M.corruptedOrInclinedToSin p ∧ ¬ M.hasOriginalRighteousness p ∧ M.needsDivineGrace p :=
  ⟨hH2.corruptedOrInclined p hHuman hPostFall hNotExempt,
   hH2.lacksOriginalRighteousness p hHuman hPostFall hNotExempt,
   hH2.needsGrace p hHuman hPostFall hNotExempt⟩

/-- Direct application of H3 to a non-exempt post-Fall human (R4). -/
theorem post_fall_human_under_sin_and_needs_grace
    {O : Ontology.{u}} (M : OriginalSinModel.{u} O)
    (hH3 : PostFallUniversalityOfSin M)
    (p : O.Person) (hHuman : O.HasHumanNature p)
    (hPostFall : M.inPostFallScope p)
    (hNotExempt : ¬ M.isExemptFromPostFallSinScope p) :
    M.underSin p ∧ M.needsDivineGrace p :=
  ⟨hH3.allNonExemptPostFallHumansUnderSin p hHuman hPostFall hNotExempt,
   hH3.allNonExemptPostFallHumansNeedGrace p hHuman hPostFall hNotExempt⟩

/-- Explicit combination of H1, H2, and H3 when all three premises are supplied (R5).
None of the three laws is inferred from the others. -/
theorem post_fall_hamartiology_combined
    {O : Ontology.{u}} (M : OriginalSinModel.{u} O)
    (hH1 : HistoricalFallAndSinEntry M)
    (hH2 : PostFallCorruptionAndGraceNeed M)
    (hH3 : PostFallUniversalityOfSin M)
    (p : O.Person) (hHuman : O.HasHumanNature p)
    (hPostFall : M.inPostFallScope p)
    (hNotExempt : ¬ M.isExemptFromPostFallSinScope p) :
    (M.historicalFallOccurred ∧ M.sinAndDeathEnteredHumanHistory) ∧
      (M.corruptedOrInclinedToSin p ∧ ¬ M.hasOriginalRighteousness p) ∧
      M.underSin p ∧ M.needsDivineGrace p :=
  ⟨⟨hH1.fallOccurred, hH1.sinAndDeathEntered⟩,
   ⟨hH2.corruptedOrInclined p hHuman hPostFall hNotExempt,
    hH2.lacksOriginalRighteousness p hHuman hPostFall hNotExempt⟩,
   hH3.allNonExemptPostFallHumansUnderSin p hHuman hPostFall hNotExempt,
   hH3.allNonExemptPostFallHumansNeedGrace p hHuman hPostFall hNotExempt⟩

end TheoLib.Anthropology
