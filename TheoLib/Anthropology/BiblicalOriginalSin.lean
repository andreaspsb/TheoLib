import TheoLib.Scripture.OriginalSin
import TheoLib.Anthropology.OriginalSin

/-!
# Biblical bridges for sin and original sin (H1, H2, H3)

Connects `TheoLib.Scripture.OriginalSin` (universe `u`) to
`TheoLib.Anthropology.OriginalSin` (universe `v`) using explicit representation
and preservation hypotheses with joint witnesses, without hidden fields,
circularity, or global axioms.
-/

set_option autoImplicit false

namespace TheoLib.Anthropology

universe u v

/-- Explicit correspondence relation between target ontology persons and source
biblical subjects. Imposes no uniqueness, functionality, or injectivity. -/
structure OriginalSinRepresentation
    (C : TheoLib.Scripture.OriginalSin.OriginalSinContext.{u})
    {O : Ontology.{v}}
    (M : OriginalSinModel.{v} O) where
  represents : O.Person → C.Subject → Prop

/-- Derive H1 from `PB-SIN1` (Genesis 3:1–7, 17–19) and an explicit Fall bridge (R6a). -/
theorem historical_fall_of_genesis3
    (C : TheoLib.Scripture.OriginalSin.OriginalSinContext.{u})
    {O : Ontology.{v}} (M : OriginalSinModel.{v} O)
    (hPremise : TheoLib.Scripture.OriginalSin.BiblicalOriginalSinPremise C .genesis3FallAndDeath)
    (hFallBridge : C.historicalFallEnteredSinAndDeath →
      M.historicalFallOccurred ∧ M.sinAndDeathEnteredHumanHistory) :
    HistoricalFallAndSinEntry M :=
  let h := hFallBridge (TheoLib.Scripture.OriginalSin.biblical_original_sin_holds
    C .genesis3FallAndDeath hPremise)
  ⟨h.1, h.2⟩

/-- Derive H1 from `PB-SIN3` (Romans 5:12–19) and an explicit Fall bridge (R6b). -/
theorem historical_fall_of_romans5
    (C : TheoLib.Scripture.OriginalSin.OriginalSinContext.{u})
    {O : Ontology.{v}} (M : OriginalSinModel.{v} O)
    (hPremise : TheoLib.Scripture.OriginalSin.BiblicalOriginalSinPremise C
      .romans51219FallAndUniversality)
    (hFallBridge : C.historicalFallEnteredSinAndDeath →
      M.historicalFallOccurred ∧ M.sinAndDeathEnteredHumanHistory) :
    HistoricalFallAndSinEntry M :=
  let h := hFallBridge (TheoLib.Scripture.OriginalSin.biblical_original_sin_holds
    C .romans51219FallAndUniversality hPremise).1
  ⟨h.1, h.2⟩

/-- Derive H2 from `PB-SIN5` (Ephesians 2:1–3), joint-witness reflection, and
explicit preservation/loss bridges (R7). -/
theorem post_fall_corruption_of_ephesians2
    (C : TheoLib.Scripture.OriginalSin.OriginalSinContext.{u})
    {O : Ontology.{v}} (M : OriginalSinModel.{v} O)
    (R : OriginalSinRepresentation C M)
    (hPremise : TheoLib.Scripture.OriginalSin.BiblicalOriginalSinPremise C
      .ephesians213CorruptedAndNeedsGrace)
    (hReflection : ∀ p : O.Person,
      O.HasHumanNature p → M.inPostFallScope p → ¬ M.isExemptFromPostFallSinScope p →
        ∃ s : C.Subject, C.inPostFallHumanScope s ∧ R.represents p s)
    (hCorruptionPreservation : ∀ p : O.Person, ∀ s : C.Subject,
      R.represents p s → C.corruptedOrInclinedToSin s → M.corruptedOrInclinedToSin p)
    (hRighteousnessLossBridge : ∀ p : O.Person,
      O.HasHumanNature p → M.inPostFallScope p → ¬ M.isExemptFromPostFallSinScope p →
        M.corruptedOrInclinedToSin p → ¬ M.hasOriginalRighteousness p)
    (hGraceNeedPreservation : ∀ p : O.Person, ∀ s : C.Subject,
      R.represents p s → C.needsDivineGrace s → M.needsDivineGrace p) :
    PostFallCorruptionAndGraceNeed M :=
  let hSrc := TheoLib.Scripture.OriginalSin.biblical_original_sin_holds
    C .ephesians213CorruptedAndNeedsGrace hPremise
  { corruptedOrInclined := fun p hHuman hPostFall hNotExempt =>
      match hReflection p hHuman hPostFall hNotExempt with
      | ⟨s, hScope, hRep⟩ => hCorruptionPreservation p s hRep (hSrc s hScope).1
    lacksOriginalRighteousness := fun p hHuman hPostFall hNotExempt =>
      match hReflection p hHuman hPostFall hNotExempt with
      | ⟨s, hScope, hRep⟩ =>
          hRighteousnessLossBridge p hHuman hPostFall hNotExempt
            (hCorruptionPreservation p s hRep (hSrc s hScope).1)
    needsGrace := fun p hHuman hPostFall hNotExempt =>
      match hReflection p hHuman hPostFall hNotExempt with
      | ⟨s, hScope, hRep⟩ => hGraceNeedPreservation p s hRep (hSrc s hScope).2 }

/-- Derive H3 from `PB-SIN6` (1 John 1:8–10), joint-witness reflection, and
explicit preservation hypotheses (R8a). -/
theorem post_fall_universality_of_first_john1
    (C : TheoLib.Scripture.OriginalSin.OriginalSinContext.{u})
    {O : Ontology.{v}} (M : OriginalSinModel.{v} O)
    (R : OriginalSinRepresentation C M)
    (hPremise : TheoLib.Scripture.OriginalSin.BiblicalOriginalSinPremise C
      .firstJohn1810UnderSinNeedsGrace)
    (hReflection : ∀ p : O.Person,
      O.HasHumanNature p → M.inPostFallScope p → ¬ M.isExemptFromPostFallSinScope p →
        ∃ s : C.Subject, C.inPostFallHumanScope s ∧ R.represents p s)
    (hUnderSinPreservation : ∀ p : O.Person, ∀ s : C.Subject,
      R.represents p s → C.underSin s → M.underSin p)
    (hGraceNeedPreservation : ∀ p : O.Person, ∀ s : C.Subject,
      R.represents p s → C.needsDivineGrace s → M.needsDivineGrace p) :
    PostFallUniversalityOfSin M :=
  let hSrc := TheoLib.Scripture.OriginalSin.biblical_original_sin_holds
    C .firstJohn1810UnderSinNeedsGrace hPremise
  { allNonExemptPostFallHumansUnderSin := fun p hHuman hPostFall hNotExempt =>
      match hReflection p hHuman hPostFall hNotExempt with
      | ⟨s, hScope, hRep⟩ => hUnderSinPreservation p s hRep (hSrc s hScope).1
    allNonExemptPostFallHumansNeedGrace := fun p hHuman hPostFall hNotExempt =>
      match hReflection p hHuman hPostFall hNotExempt with
      | ⟨s, hScope, hRep⟩ => hGraceNeedPreservation p s hRep (hSrc s hScope).2 }

/-- Derive H3 from `PB-SIN2` (Romans 3:9–23) and `PB-SIN5` (Ephesians 2:1–3),
with joint-witness reflection and explicit preservation hypotheses (R8b). -/
theorem post_fall_universality_of_romans3_and_grace
    (C : TheoLib.Scripture.OriginalSin.OriginalSinContext.{u})
    {O : Ontology.{v}} (M : OriginalSinModel.{v} O)
    (R : OriginalSinRepresentation C M)
    (hRom3 : TheoLib.Scripture.OriginalSin.BiblicalOriginalSinPremise C
      .romans3923AllUnderSin)
    (hEph2 : TheoLib.Scripture.OriginalSin.BiblicalOriginalSinPremise C
      .ephesians213CorruptedAndNeedsGrace)
    (hReflection : ∀ p : O.Person,
      O.HasHumanNature p → M.inPostFallScope p → ¬ M.isExemptFromPostFallSinScope p →
        ∃ s : C.Subject, C.inPostFallHumanScope s ∧ R.represents p s)
    (hUnderSinPreservation : ∀ p : O.Person, ∀ s : C.Subject,
      R.represents p s → C.underSin s → M.underSin p)
    (hGraceNeedPreservation : ∀ p : O.Person, ∀ s : C.Subject,
      R.represents p s → C.needsDivineGrace s → M.needsDivineGrace p) :
    PostFallUniversalityOfSin M :=
  let hRom3Src := TheoLib.Scripture.OriginalSin.biblical_original_sin_holds
    C .romans3923AllUnderSin hRom3
  let hEph2Src := TheoLib.Scripture.OriginalSin.biblical_original_sin_holds
    C .ephesians213CorruptedAndNeedsGrace hEph2
  { allNonExemptPostFallHumansUnderSin := fun p hHuman hPostFall hNotExempt =>
      match hReflection p hHuman hPostFall hNotExempt with
      | ⟨s, hScope, hRep⟩ => hUnderSinPreservation p s hRep (hRom3Src s hScope)
    allNonExemptPostFallHumansNeedGrace := fun p hHuman hPostFall hNotExempt =>
      match hReflection p hHuman hPostFall hNotExempt with
      | ⟨s, hScope, hRep⟩ => hGraceNeedPreservation p s hRep (hEph2Src s hScope).2 }

/-- Derive H3 from `PB-SIN3` (Romans 5:12–19) and `PB-SIN5` (Ephesians 2:1–3),
with joint-witness reflection and explicit preservation hypotheses (R8c). -/
theorem post_fall_universality_of_romans5_and_grace
    (C : TheoLib.Scripture.OriginalSin.OriginalSinContext.{u})
    {O : Ontology.{v}} (M : OriginalSinModel.{v} O)
    (R : OriginalSinRepresentation C M)
    (hRom5 : TheoLib.Scripture.OriginalSin.BiblicalOriginalSinPremise C
      .romans51219FallAndUniversality)
    (hEph2 : TheoLib.Scripture.OriginalSin.BiblicalOriginalSinPremise C
      .ephesians213CorruptedAndNeedsGrace)
    (hReflection : ∀ p : O.Person,
      O.HasHumanNature p → M.inPostFallScope p → ¬ M.isExemptFromPostFallSinScope p →
        ∃ s : C.Subject, C.inPostFallHumanScope s ∧ R.represents p s)
    (hUnderSinPreservation : ∀ p : O.Person, ∀ s : C.Subject,
      R.represents p s → C.underSin s → M.underSin p)
    (hGraceNeedPreservation : ∀ p : O.Person, ∀ s : C.Subject,
      R.represents p s → C.needsDivineGrace s → M.needsDivineGrace p) :
    PostFallUniversalityOfSin M :=
  let hRom5Src := (TheoLib.Scripture.OriginalSin.biblical_original_sin_holds
    C .romans51219FallAndUniversality hRom5).2
  let hEph2Src := TheoLib.Scripture.OriginalSin.biblical_original_sin_holds
    C .ephesians213CorruptedAndNeedsGrace hEph2
  { allNonExemptPostFallHumansUnderSin := fun p hHuman hPostFall hNotExempt =>
      match hReflection p hHuman hPostFall hNotExempt with
      | ⟨s, hScope, hRep⟩ => hUnderSinPreservation p s hRep (hRom5Src s hScope)
    allNonExemptPostFallHumansNeedGrace := fun p hHuman hPostFall hNotExempt =>
      match hReflection p hHuman hPostFall hNotExempt with
      | ⟨s, hScope, hRep⟩ => hGraceNeedPreservation p s hRep (hEph2Src s hScope).2 }

end TheoLib.Anthropology
