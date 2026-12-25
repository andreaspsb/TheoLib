import TheoLib.Core.Ontology
import TheoLib.Core.Contexts
import TheoLib.Scripture.Incarnation

/-!
# Shared Christological Incarnation vocabulary and biblical bridge

Extends `Ontology` and `ChristologyContext` with explicit predicates for
complete human nature and factual sinlessness, local distinctness and
non-confusion of natures, personal identity with the Son, and a separate
bridge from `TheoLib.Scripture.Incarnation`. Makes no claim about
*communicatio idiomatum*, modal impeccability, temporality, Mark 13:32 or
Luke 2:52.
-/

set_option autoImplicit false

namespace TheoLib.Christology

universe u v

/-- Explicit predicates for human-nature completeness and factual sinlessness.
Contains no *communicatio idiomatum*, modal impeccability or temporal fields. -/
structure IncarnationModel (O : Ontology.{v}) where
  isCompleteHumanNature : O.Nature → Prop
  isSinless : O.Person → Prop

/-- Explicit personal identification between the Christological and Trinitarian designators. -/
def SamePersonAsSon {O : Ontology.{v}}
    (T : TrinityContext O) (C : ChristologyContext O) : Prop :=
  C.christ = T.son

/-- Optional explicit identification of the designated divine nature across both contexts. -/
def SharesTrinityDivineNature {O : Ontology.{v}}
    (T : TrinityContext O) (C : ChristologyContext O) : Prop :=
  C.divineNature = T.divineNature

/-- Local distinctness and non-confusion of the two designated natures.
Does not impose global uniqueness or global disjointness across `O.Nature`. -/
def DistinctUnconfusedNatures (O : Ontology.{v})
    (C : ChristologyContext O) : Prop :=
  C.divineNature ≠ C.humanNature ∧
    ¬ O.isHumanNature C.divineNature ∧
    ¬ O.isDivineNature C.humanNature

/-- Complete human nature and factual sinlessness attributed to the Christological context. -/
def CompleteSinlessHumanity (O : Ontology.{v}) (M : IncarnationModel O)
    (C : ChristologyContext O) : Prop :=
  M.isCompleteHumanNature C.humanNature ∧ M.isSinless C.christ

/-- Target shared formulation of the Incarnation (refining C3).
Does not include *communicatio idiomatum*, *kenosis* theories or modal impeccability. -/
structure IncarnationConfession (O : Ontology.{v}) (M : IncarnationModel O)
    (T : TrinityContext O) (C : ChristologyContext O) : Prop where
  hasBothNatures : C.HasDivineAndHumanNatures
  samePersonAsSon : SamePersonAsSon T C
  distinctUnconfused : DistinctUnconfusedNatures O C
  completeSinlessHumanity : CompleteSinlessHumanity O M C

/-- Explicit semantic transports from the interpreted biblical context to ontology.
`DistinctUnconfusedNatures` is kept outside this bridge as a separate structural premise. -/
structure IncarnationBridge
    (B : TheoLib.Scripture.Incarnation.IncarnationBiblicalContext.{u})
    {O : Ontology.{v}} (M : IncarnationModel O)
    (T : TrinityContext O) (C : ChristologyContext O) : Prop where
  wordDivineToDivineNature :
    B.wordIsDivine B.incarnate →
      O.isDivineNature C.divineNature ∧ O.hasNature C.christ C.divineNature
  fullDeityToIdentityWithSon :
    B.fullDeityDwellsBodily B.incarnate →
      SamePersonAsSon T C
  fleshAndServantToHumanNature :
    B.becameFlesh B.incarnate →
    B.assumedServantHumanity B.incarnate →
      O.isHumanNature C.humanNature ∧ O.hasNature C.christ C.humanNature
  realFleshToCompleteHumanity :
    B.sharesRealFleshAndBlood B.incarnate →
      M.isCompleteHumanNature C.humanNature
  temptedWithoutSinToSinless :
    B.temptedWithoutSin B.incarnate →
      M.isSinless C.christ

/-- Derive `HasDivineAndHumanNatures` from `PB-INC1`, `PB-INC2` and their explicit transports. -/
theorem christ_has_both_natures_of_scripture
    (B : TheoLib.Scripture.Incarnation.IncarnationBiblicalContext.{u})
    {O : Ontology.{v}} (C : ChristologyContext O)
    (hJohn : (TheoLib.Scripture.Incarnation.scripture B).meaning .john1114WordBecameFlesh)
    (hPhil : (TheoLib.Scripture.Incarnation.scripture B).meaning .phil2511EmptiedAssumedHumanity)
    (hWordDivine : B.wordIsDivine B.incarnate →
      O.isDivineNature C.divineNature ∧ O.hasNature C.christ C.divineNature)
    (hFleshAndServant : B.becameFlesh B.incarnate →
      B.assumedServantHumanity B.incarnate →
        O.isHumanNature C.humanNature ∧ O.hasNature C.christ C.humanNature) :
    C.HasDivineAndHumanNatures :=
  let hDiv := hWordDivine hJohn.1
  let hHum := hFleshAndServant hJohn.2 hPhil.2
  ⟨hDiv.1, hHum.1, hDiv.2, hHum.2⟩

/-- Derive `CompleteSinlessHumanity` from `PB-INC4`, `PB-INC5` and their explicit transports. -/
theorem christ_complete_sinless_humanity_of_scripture
    (B : TheoLib.Scripture.Incarnation.IncarnationBiblicalContext.{u})
    {O : Ontology.{v}} (M : IncarnationModel O) (C : ChristologyContext O)
    (hHeb2 : (TheoLib.Scripture.Incarnation.scripture B).meaning .heb21417RealFleshAndBlood)
    (hHeb4 : (TheoLib.Scripture.Incarnation.scripture B).meaning .heb415TemptedWithoutSin)
    (hRealFlesh : B.sharesRealFleshAndBlood B.incarnate →
      M.isCompleteHumanNature C.humanNature)
    (hTemptedWithoutSin : B.temptedWithoutSin B.incarnate →
      M.isSinless C.christ) :
    CompleteSinlessHumanity O M C :=
  ⟨hRealFlesh hHeb2, hTemptedWithoutSin hHeb4⟩

/-- Integrated conditional bridge from `PB-INC1`–`PB-INC5`, explicit transports
and local distinctness/non-confusion to `IncarnationConfession`. -/
theorem incarnation_confession_of_scripture
    (B : TheoLib.Scripture.Incarnation.IncarnationBiblicalContext.{u})
    {O : Ontology.{v}} (M : IncarnationModel O)
    (T : TrinityContext O) (C : ChristologyContext O)
    (hPremises : TheoLib.Scripture.Incarnation.IncarnationPremises B)
    (hBridge : IncarnationBridge B M T C)
    (hDistinctUnconfused : DistinctUnconfusedNatures O C) :
    IncarnationConfession O M T C :=
  { hasBothNatures :=
      christ_has_both_natures_of_scripture B C
        hPremises.john1114WordBecameFlesh
        hPremises.phil2511EmptiedAssumedHumanity
        hBridge.wordDivineToDivineNature
        hBridge.fleshAndServantToHumanNature
    samePersonAsSon :=
      hBridge.fullDeityToIdentityWithSon hPremises.col29FullDeityBodily
    distinctUnconfused := hDistinctUnconfused
    completeSinlessHumanity :=
      christ_complete_sinless_humanity_of_scripture B M C
        hPremises.heb21417RealFleshAndBlood
        hPremises.heb415TemptedWithoutSin
        hBridge.realFleshToCompleteHumanity
        hBridge.temptedWithoutSinToSinless }

/-- Interoperability with `TheoLib.Core.Contexts`: derive that the Trinitarian Son
is both a divine person and has a human nature from `IncarnationConfession`. -/
theorem son_is_divine_and_human_of_incarnation
    {O : Ontology.{v}} (M : IncarnationModel O)
    (T : TrinityContext O) (C : ChristologyContext O)
    (hConf : IncarnationConfession O M T C) :
    O.IsDivinePerson T.son ∧ O.HasHumanNature T.son :=
  ⟨hConf.samePersonAsSon ▸
      (show O.IsDivinePerson C.christ from
        ⟨C.divineNature, hConf.hasBothNatures.2.2.1, hConf.hasBothNatures.1⟩),
    C.son_has_human_nature T hConf.hasBothNatures hConf.samePersonAsSon⟩

end TheoLib.Christology
