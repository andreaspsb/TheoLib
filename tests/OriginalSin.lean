import TheoLib.Anthropology.BiblicalOriginalSin
import TheoLib.Anthropology.ImagoDeiPostFall
import TheoLib.Christology.Incarnation

/-!
Synthetic constructive models auditing sin and original sin (H1, H2, H3),
compatibility with `ImagoDeiPostFall` (B1/B2) and `Incarnation` (`isSinless`),
independence of laws and bridges, non-derivation of confessional divergences,
independent universes, and zero-axiom proofs.
-/

set_option autoImplicit false

open TheoLib
open TheoLib.Scripture.OriginalSin
open TheoLib.Anthropology
open TheoLib.Christology

namespace TheoLib.Tests.OriginalSin

/-! ## Shared integrated positive model -/

inductive SourceSubject where
  | adam | eve | abel | unfallenOrExempt | extraWitness

inductive TargetPerson where
  | father | son | spirit | adam | eve | abel

inductive TargetNature where
  | divine | human

def hasTargetNature : TargetPerson → TargetNature → Prop
  | .father, .divine => True
  | .father, .human => False
  | .son, .divine => True
  | .son, .human => True
  | .spirit, .divine => True
  | .spirit, .human => False
  | .adam, .divine => False
  | .adam, .human => True
  | .eve, .divine => False
  | .eve, .human => True
  | .abel, .divine => False
  | .abel, .human => True

def isDivineNat : TargetNature → Prop
  | .divine => True
  | .human => False

def isHumanNat : TargetNature → Prop
  | .human => True
  | .divine => False

def ont : Ontology where
  Person := TargetPerson
  Nature := TargetNature
  hasNature := hasTargetNature
  isDivineNature := isDivineNat
  isHumanNature := isHumanNat

def trinityCtx : TrinityContext ont where
  father := .father
  son := .son
  spirit := .spirit
  divineNature := .divine

def christCtx : ChristologyContext ont where
  christ := .son
  divineNature := .divine
  humanNature := .human

def incModel : IncarnationModel ont where
  isCompleteHumanNature := fun n => n = .human
  isSinless := fun p =>
    match p with
    | .father | .son | .spirit => True
    | .adam | .eve | .abel => False

def incBibCtx : TheoLib.Scripture.Incarnation.IncarnationBiblicalContext where
  Subject := TargetPerson
  wordIsDivine := fun p => p = .son
  becameFlesh := fun p => p = .son
  assumedServantHumanity := fun p => p = .son
  fullDeityDwellsBodily := fun p => p = .son
  sharesRealFleshAndBlood := fun p => p = .son
  temptedWithoutSin := fun p => p = .son
  incarnate := .son

theorem incPremises : TheoLib.Scripture.Incarnation.IncarnationPremises incBibCtx where
  john1114WordBecameFlesh := ⟨rfl, rfl⟩
  phil2511EmptiedAssumedHumanity := ⟨rfl, rfl⟩
  col29FullDeityBodily := rfl
  heb21417RealFleshAndBlood := rfl
  heb415TemptedWithoutSin := rfl

theorem incBridge : IncarnationBridge incBibCtx incModel trinityCtx christCtx where
  wordDivineToDivineNature := fun _ => ⟨True.intro, True.intro⟩
  fullDeityToIdentityWithSon := fun _ => rfl
  fleshAndServantToHumanNature := fun _ _ => ⟨True.intro, True.intro⟩
  realFleshToCompleteHumanity := fun _ => rfl
  temptedWithoutSinToSinless := fun _ => True.intro

theorem distinctUnconfused : DistinctUnconfusedNatures ont christCtx :=
  ⟨fun h => TargetNature.noConfusion h, fun h => h, fun h => h⟩

def postFallScopePred : TargetPerson → Prop
  | .father | .spirit => False
  | .son | .adam | .eve | .abel => True

def exemptPred : TargetPerson → Prop
  | .son => True
  | .father | .spirit | .adam | .eve | .abel => False

def origRightPred : TargetPerson → Prop
  | .adam | .eve | .abel => False
  | .father | .son | .spirit => False

def srcPostFall : SourceSubject → Prop
  | .adam | .eve | .abel | .extraWitness => True
  | .unfallenOrExempt => False

def srcCtx : OriginalSinContext where
  Subject := SourceSubject
  historicalFallEnteredSinAndDeath := True
  inPostFallHumanScope := srcPostFall
  corruptedOrInclinedToSin := srcPostFall
  needsDivineGrace := srcPostFall
  underSin := srcPostFall

def sinModel : OriginalSinModel ont where
  historicalFallOccurred := True
  sinAndDeathEnteredHumanHistory := True
  inPostFallScope := postFallScopePred
  isExemptFromPostFallSinScope := exemptPred
  hasOriginalRighteousness := origRightPred
  corruptedOrInclinedToSin := fun p =>
    match p with
    | .adam | .eve | .abel => True
    | .father | .son | .spirit => False
  underSin := fun p =>
    match p with
    | .adam | .eve | .abel => True
    | .father | .son | .spirit => False
  needsDivineGrace := fun p =>
    match p with
    | .adam | .eve | .abel => True
    | .father | .son | .spirit => False

def encode : TargetPerson → SourceSubject
  | .adam => .adam
  | .eve => .eve
  | .abel => .abel
  | .father | .son | .spirit => .unfallenOrExempt

def rep : OriginalSinRepresentation srcCtx sinModel where
  represents := fun p s => s = encode p

theorem posReflection : ∀ p : ont.Person,
    ont.HasHumanNature p → sinModel.inPostFallScope p → ¬ sinModel.isExemptFromPostFallSinScope p →
      ∃ s : srcCtx.Subject, srcCtx.inPostFallHumanScope s ∧ rep.represents p s
  | .father, hH, _, _ => match hH with
    | ⟨.human, h, _⟩ => False.elim h
    | ⟨.divine, _, h⟩ => False.elim h
  | .spirit, hH, _, _ => match hH with
    | ⟨.human, h, _⟩ => False.elim h
    | ⟨.divine, _, h⟩ => False.elim h
  | .son, _, _, hNE => False.elim (hNE True.intro)
  | .adam, _, _, _ => ⟨.adam, True.intro, rfl⟩
  | .eve, _, _, _ => ⟨.eve, True.intro, rfl⟩
  | .abel, _, _, _ => ⟨.abel, True.intro, rfl⟩

theorem posFallBridge : srcCtx.historicalFallEnteredSinAndDeath →
    sinModel.historicalFallOccurred ∧ sinModel.sinAndDeathEnteredHumanHistory :=
  fun _ => ⟨True.intro, True.intro⟩

theorem posCorruptionPres : ∀ p s, rep.represents p s →
    srcCtx.corruptedOrInclinedToSin s → sinModel.corruptedOrInclinedToSin p
  | .adam, _, _, _ => True.intro
  | .eve, _, _, _ => True.intro
  | .abel, _, _, _ => True.intro
  | .father, _, hR, hC => by cases hR; exact hC
  | .son, _, hR, hC => by cases hR; exact hC
  | .spirit, _, hR, hC => by cases hR; exact hC

theorem posRightLossBridge : ∀ p, ont.HasHumanNature p → sinModel.inPostFallScope p →
    ¬ sinModel.isExemptFromPostFallSinScope p → sinModel.corruptedOrInclinedToSin p →
      ¬ sinModel.hasOriginalRighteousness p
  | .adam, _, _, _, _ => fun h => h
  | .eve, _, _, _, _ => fun h => h
  | .abel, _, _, _, _ => fun h => h
  | .father, _, hP, _, _ => False.elim hP
  | .spirit, _, hP, _, _ => False.elim hP
  | .son, _, _, hNE, _ => False.elim (hNE True.intro)

theorem posUnderSinPres : ∀ p s, rep.represents p s →
    srcCtx.underSin s → sinModel.underSin p
  | .adam, _, _, _ => True.intro
  | .eve, _, _, _ => True.intro
  | .abel, _, _, _ => True.intro
  | .father, _, hR, hU => by cases hR; exact hU
  | .son, _, hR, hU => by cases hR; exact hU
  | .spirit, _, hR, hU => by cases hR; exact hU

theorem posGracePres : ∀ p s, rep.represents p s →
    srcCtx.needsDivineGrace s → sinModel.needsDivineGrace p
  | .adam, _, _, _ => True.intro
  | .eve, _, _, _ => True.intro
  | .abel, _, _, _ => True.intro
  | .father, _, hR, hG => by cases hR; exact hG
  | .son, _, hR, hG => by cases hR; exact hG
  | .spirit, _, hR, hG => by cases hR; exact hG

/-! ## 1. Provenance, pairwise distinctness of all 5 Claims, and R1 -/

theorem claims_pairwise_distinct :
    Claim.genesis3FallAndDeath ≠ Claim.romans3923AllUnderSin ∧
    Claim.genesis3FallAndDeath ≠ Claim.romans51219FallAndUniversality ∧
    Claim.genesis3FallAndDeath ≠ Claim.ephesians213CorruptedAndNeedsGrace ∧
    Claim.genesis3FallAndDeath ≠ Claim.firstJohn1810UnderSinNeedsGrace ∧
    Claim.romans3923AllUnderSin ≠ Claim.romans51219FallAndUniversality ∧
    Claim.romans3923AllUnderSin ≠ Claim.ephesians213CorruptedAndNeedsGrace ∧
    Claim.romans3923AllUnderSin ≠ Claim.firstJohn1810UnderSinNeedsGrace ∧
    Claim.romans51219FallAndUniversality ≠ Claim.ephesians213CorruptedAndNeedsGrace ∧
    Claim.romans51219FallAndUniversality ≠ Claim.firstJohn1810UnderSinNeedsGrace ∧
    Claim.ephesians213CorruptedAndNeedsGrace ≠ Claim.firstJohn1810UnderSinNeedsGrace :=
  ⟨fun h => Claim.noConfusion h, fun h => Claim.noConfusion h, fun h => Claim.noConfusion h, fun h => Claim.noConfusion h,
   fun h => Claim.noConfusion h, fun h => Claim.noConfusion h, fun h => Claim.noConfusion h,
   fun h => Claim.noConfusion h, fun h => Claim.noConfusion h,
   fun h => Claim.noConfusion h⟩

theorem all_claims_affirmed (c : Claim) : (scripture srcCtx).affirmed c :=
  True.intro

theorem src_premise : (c : Claim) → BiblicalOriginalSinPremise srcCtx c
  | .genesis3FallAndDeath => ⟨True.intro⟩
  | .romans3923AllUnderSin => ⟨fun _ h => h⟩
  | .romans51219FallAndUniversality => ⟨⟨True.intro, fun _ h => h⟩⟩
  | .ephesians213CorruptedAndNeedsGrace => ⟨fun _ h => ⟨h, h⟩⟩
  | .firstJohn1810UnderSinNeedsGrace => ⟨fun _ h => ⟨h, h⟩⟩

theorem r1_all (c : Claim) : (scripture srcCtx).meaning c :=
  biblical_original_sin_holds srcCtx c (src_premise c)

/-! ## 2. Integrated positive model (Ontology + ImagoDeiPostFall + Incarnation + R2–R8c) -/

theorem positive_trinity_distinct : trinityCtx.Distinct :=
  ⟨fun h => TargetPerson.noConfusion h, fun h => TargetPerson.noConfusion h, fun h => TargetPerson.noConfusion h⟩

theorem positive_incarnation : IncarnationConfession ont incModel trinityCtx christCtx :=
  incarnation_confession_of_scripture incBibCtx incModel trinityCtx christCtx
    incPremises incBridge distinctUnconfused

def imagoModelHumanScope : ImagoDeiPostFallModel ont where
  inPostFallScope := fun p => postFallScopePred p ∧ ¬ exemptPred p
  hasOriginalRighteousness := origRightPred
  remainsCreatedWorkOfGod := fun p =>
    match p with
    | .adam | .eve | .abel => True
    | .father | .son | .spirit => False
  bearsBroadImageOfGod := fun p =>
    match p with
    | .adam | .eve | .abel => True
    | .father | .son | .spirit => False

theorem positive_imago_b1_integrated :
    PostFallCreaturehoodWithoutOriginalRighteousness imagoModelHumanScope where
  lacksOriginalRighteousness := fun p _ hP => by
    cases p with
    | father | spirit => exact False.elim hP.1
    | son => exact False.elim (hP.2 True.intro)
    | adam | eve | abel => exact fun h => h
  remainsCreature := fun p _ hP => by
    cases p with
    | father | spirit => exact False.elim hP.1
    | son => exact False.elim (hP.2 True.intro)
    | adam | eve | abel => exact True.intro

theorem positive_imago_b2_integrated :
    PostFallHumanityBearsBroadImagoDei imagoModelHumanScope where
  allPostFallHumansBearBroadImage := fun p _ hP => by
    cases p with
    | father | spirit => exact False.elim hP.1
    | son => exact False.elim (hP.2 True.intro)
    | adam | eve | abel => exact True.intro

theorem r6a_gen3 : HistoricalFallAndSinEntry sinModel :=
  historical_fall_of_genesis3 srcCtx sinModel (src_premise .genesis3FallAndDeath) posFallBridge

theorem r6b_rom5 : HistoricalFallAndSinEntry sinModel :=
  historical_fall_of_romans5 srcCtx sinModel
    (src_premise .romans51219FallAndUniversality) posFallBridge

theorem r7_eph2 : PostFallCorruptionAndGraceNeed sinModel :=
  post_fall_corruption_of_ephesians2 srcCtx sinModel rep
    (src_premise .ephesians213CorruptedAndNeedsGrace)
    posReflection posCorruptionPres posRightLossBridge posGracePres

theorem r8a_1jn1 : PostFallUniversalityOfSin sinModel :=
  post_fall_universality_of_first_john1 srcCtx sinModel rep
    (src_premise .firstJohn1810UnderSinNeedsGrace)
    posReflection posUnderSinPres posGracePres

theorem r8b_rom3 : PostFallUniversalityOfSin sinModel :=
  post_fall_universality_of_romans3_and_grace srcCtx sinModel rep
    (src_premise .romans3923AllUnderSin)
    (src_premise .ephesians213CorruptedAndNeedsGrace)
    posReflection posUnderSinPres posGracePres

theorem r8c_rom5 : PostFallUniversalityOfSin sinModel :=
  post_fall_universality_of_romans5_and_grace srcCtx sinModel rep
    (src_premise .romans51219FallAndUniversality)
    (src_premise .ephesians213CorruptedAndNeedsGrace)
    posReflection posUnderSinPres posGracePres

theorem r2_applied :
    sinModel.historicalFallOccurred ∧ sinModel.sinAndDeathEnteredHumanHistory :=
  historical_fall_entered_sin_and_death sinModel r6a_gen3

theorem r3_adam :
    sinModel.corruptedOrInclinedToSin .adam ∧
      ¬ sinModel.hasOriginalRighteousness .adam ∧
      sinModel.needsDivineGrace .adam :=
  post_fall_human_corrupted_and_needs_grace sinModel r7_eph2 .adam
    ⟨.human, True.intro, True.intro⟩ True.intro (fun h => h)

theorem r4_eve : sinModel.underSin .eve ∧ sinModel.needsDivineGrace .eve :=
  post_fall_human_under_sin_and_needs_grace sinModel r8a_1jn1 .eve
    ⟨.human, True.intro, True.intro⟩ True.intro (fun h => h)

theorem r5_abel :
    (sinModel.historicalFallOccurred ∧ sinModel.sinAndDeathEnteredHumanHistory) ∧
      (sinModel.corruptedOrInclinedToSin .abel ∧ ¬ sinModel.hasOriginalRighteousness .abel) ∧
      sinModel.underSin .abel ∧ sinModel.needsDivineGrace .abel :=
  post_fall_hamartiology_combined sinModel r6b_rom5 r7_eph2 r8c_rom5 .abel
    ⟨.human, True.intro, True.intro⟩ True.intro (fun h => h)

/-! ## 3. Explicit Christological exemption compatibility (`PB-INC5` / `isSinless`) -/

theorem christological_exemption_compatible :
    ont.HasHumanNature christCtx.christ ∧
      incModel.isSinless christCtx.christ ∧
      sinModel.isExemptFromPostFallSinScope christCtx.christ ∧
      ¬ sinModel.underSin christCtx.christ ∧
      ¬ sinModel.corruptedOrInclinedToSin christCtx.christ ∧
      ¬ sinModel.needsDivineGrace christCtx.christ :=
  ⟨⟨.human, True.intro, True.intro⟩,
   True.intro,
   True.intro,
   fun h => h,
   fun h => h,
   fun h => h⟩

theorem joint_b1_b2_incarnation_h1_h2_h3 :
    IncarnationConfession ont incModel trinityCtx christCtx ∧
      PostFallCreaturehoodWithoutOriginalRighteousness imagoModelHumanScope ∧
      PostFallHumanityBearsBroadImagoDei imagoModelHumanScope ∧
      HistoricalFallAndSinEntry sinModel ∧
      PostFallCorruptionAndGraceNeed sinModel ∧
      PostFallUniversalityOfSin sinModel :=
  ⟨positive_incarnation,
   positive_imago_b1_integrated,
   positive_imago_b2_integrated,
   r6a_gen3,
   r7_eph2,
   r8b_rom3⟩

/-! ## 4. Mutual independence of H1, H2, and H3 -/

def modelOnlyH1 : OriginalSinModel ont where
  historicalFallOccurred := True
  sinAndDeathEnteredHumanHistory := True
  inPostFallScope := fun p => p = .adam
  isExemptFromPostFallSinScope := fun _ => False
  hasOriginalRighteousness := fun _ => True
  corruptedOrInclinedToSin := fun _ => False
  underSin := fun _ => False
  needsDivineGrace := fun _ => False

theorem h1_without_h2_h3 :
    HistoricalFallAndSinEntry modelOnlyH1 ∧
      ¬ PostFallCorruptionAndGraceNeed modelOnlyH1 ∧
      ¬ PostFallUniversalityOfSin modelOnlyH1 :=
  ⟨⟨True.intro, True.intro⟩,
   fun h => h.corruptedOrInclined .adam ⟨.human, True.intro, True.intro⟩ rfl (fun x => x),
   fun h => h.allNonExemptPostFallHumansUnderSin .adam ⟨.human, True.intro, True.intro⟩ rfl (fun x => x)⟩

def modelOnlyH2 : OriginalSinModel ont where
  historicalFallOccurred := False
  sinAndDeathEnteredHumanHistory := False
  inPostFallScope := fun p => p = .adam
  isExemptFromPostFallSinScope := fun _ => False
  hasOriginalRighteousness := fun _ => False
  corruptedOrInclinedToSin := fun _ => True
  underSin := fun _ => False
  needsDivineGrace := fun _ => True

theorem h2_without_h1_h3 :
    PostFallCorruptionAndGraceNeed modelOnlyH2 ∧
      ¬ HistoricalFallAndSinEntry modelOnlyH2 ∧
      ¬ PostFallUniversalityOfSin modelOnlyH2 :=
  ⟨⟨fun _ _ _ _ => True.intro, fun _ _ _ _ h => h, fun _ _ _ _ => True.intro⟩,
   fun h => h.fallOccurred,
   fun h => h.allNonExemptPostFallHumansUnderSin .adam ⟨.human, True.intro, True.intro⟩ rfl (fun x => x)⟩

def modelOnlyH3 : OriginalSinModel ont where
  historicalFallOccurred := False
  sinAndDeathEnteredHumanHistory := False
  inPostFallScope := fun p => p = .adam
  isExemptFromPostFallSinScope := fun _ => False
  hasOriginalRighteousness := fun _ => True
  corruptedOrInclinedToSin := fun _ => False
  underSin := fun _ => True
  needsDivineGrace := fun _ => True

theorem h3_without_h1_h2 :
    PostFallUniversalityOfSin modelOnlyH3 ∧
      ¬ HistoricalFallAndSinEntry modelOnlyH3 ∧
      ¬ PostFallCorruptionAndGraceNeed modelOnlyH3 :=
  ⟨⟨fun _ _ _ _ => True.intro, fun _ _ _ _ => True.intro⟩,
   fun h => h.fallOccurred,
   fun h => h.corruptedOrInclined .adam ⟨.human, True.intro, True.intro⟩ rfl (fun x => x)⟩

/-! ## 5. Indispensability of premises, bridges, and joint witness -/

def srcFalseFall : OriginalSinContext where
  Subject := SourceSubject
  historicalFallEnteredSinAndDeath := False
  inPostFallHumanScope := srcPostFall
  corruptedOrInclinedToSin := srcPostFall
  needsDivineGrace := srcPostFall
  underSin := srcPostFall

theorem biblical_fall_premise_indispensable :
    ¬ BiblicalOriginalSinPremise srcFalseFall .genesis3FallAndDeath ∧
      ¬ HistoricalFallAndSinEntry modelOnlyH2 :=
  ⟨fun h => h.holds, fun h => h.fallOccurred⟩

theorem fall_bridge_indispensable :
    ¬ (srcCtx.historicalFallEnteredSinAndDeath →
        modelOnlyH2.historicalFallOccurred ∧ modelOnlyH2.sinAndDeathEnteredHumanHistory) :=
  fun h => (h True.intro).1

def srcFalseUnderSin : OriginalSinContext where
  Subject := SourceSubject
  historicalFallEnteredSinAndDeath := True
  inPostFallHumanScope := srcPostFall
  corruptedOrInclinedToSin := srcPostFall
  needsDivineGrace := srcPostFall
  underSin := fun _ => False

theorem biblical_universality_premise_indispensable :
    ¬ BiblicalOriginalSinPremise srcFalseUnderSin .romans3923AllUnderSin ∧
      ¬ PostFallUniversalityOfSin modelOnlyH1 :=
  ⟨fun h => h.holds .adam True.intro,
   fun h => h.allNonExemptPostFallHumansUnderSin .adam ⟨.human, True.intro, True.intro⟩ rfl (fun x => x)⟩

def emptyRep : OriginalSinRepresentation srcCtx modelOnlyH1 where
  represents := fun _ _ => False

theorem reflection_indispensable :
    ¬ (∀ p : ont.Person, ont.HasHumanNature p → modelOnlyH1.inPostFallScope p →
        ¬ modelOnlyH1.isExemptFromPostFallSinScope p →
          ∃ s : srcCtx.Subject, srcCtx.inPostFallHumanScope s ∧ emptyRep.represents p s) ∧
      ¬ PostFallCorruptionAndGraceNeed modelOnlyH1 :=
  ⟨fun h => match h .adam ⟨.human, True.intro, True.intro⟩ rfl (fun x => x) with
    | ⟨_, _, hR⟩ => hR,
   fun h => h.corruptedOrInclined .adam ⟨.human, True.intro, True.intro⟩ rfl (fun x => x)⟩

theorem corruption_preservation_indispensable :
    ¬ (∀ p s, rep.represents p s → srcCtx.corruptedOrInclinedToSin s →
        modelOnlyH1.corruptedOrInclinedToSin p) :=
  fun h => h .adam .adam rfl True.intro

def modelMissingRightLoss : OriginalSinModel ont where
  historicalFallOccurred := True
  sinAndDeathEnteredHumanHistory := True
  inPostFallScope := fun p => p = .adam
  isExemptFromPostFallSinScope := fun _ => False
  hasOriginalRighteousness := fun _ => True
  corruptedOrInclinedToSin := fun _ => True
  underSin := fun _ => True
  needsDivineGrace := fun _ => True

theorem righteousness_loss_bridge_indispensable :
    ¬ (∀ p, ont.HasHumanNature p → modelMissingRightLoss.inPostFallScope p →
        ¬ modelMissingRightLoss.isExemptFromPostFallSinScope p →
          modelMissingRightLoss.corruptedOrInclinedToSin p →
            ¬ modelMissingRightLoss.hasOriginalRighteousness p) ∧
      ¬ PostFallCorruptionAndGraceNeed modelMissingRightLoss :=
  ⟨fun h => h .adam ⟨.human, True.intro, True.intro⟩ rfl (fun x => x) True.intro True.intro,
   fun h => h.lacksOriginalRighteousness .adam ⟨.human, True.intro, True.intro⟩ rfl (fun x => x) True.intro⟩

theorem under_sin_preservation_indispensable :
    ¬ (∀ p s, rep.represents p s → srcCtx.underSin s → modelOnlyH2.underSin p) :=
  fun h => h .adam .adam rfl True.intro

def modelMissingGrace : OriginalSinModel ont where
  historicalFallOccurred := True
  sinAndDeathEnteredHumanHistory := True
  inPostFallScope := fun p => p = .adam
  isExemptFromPostFallSinScope := fun _ => False
  hasOriginalRighteousness := fun _ => False
  corruptedOrInclinedToSin := fun _ => True
  underSin := fun _ => True
  needsDivineGrace := fun _ => False

theorem grace_need_preservation_indispensable :
    ¬ (∀ p s, rep.represents p s → srcCtx.needsDivineGrace s →
        modelMissingGrace.needsDivineGrace p) ∧
      ¬ PostFallUniversalityOfSin modelMissingGrace :=
  ⟨fun h => h .adam .adam rfl True.intro,
   fun h => h.allNonExemptPostFallHumansNeedGrace .adam ⟨.human, True.intro, True.intro⟩ rfl (fun x => x)⟩

def disjointRep : OriginalSinRepresentation srcCtx modelOnlyH1 where
  represents := fun p s => p = .adam ∧ s = .unfallenOrExempt

theorem joint_witness_indispensable :
    (∃ s : srcCtx.Subject, srcCtx.inPostFallHumanScope s) ∧
      (∃ s : srcCtx.Subject, disjointRep.represents .adam s) ∧
      ¬ (∃ s : srcCtx.Subject, srcCtx.inPostFallHumanScope s ∧ disjointRep.represents .adam s) ∧
      ¬ PostFallUniversalityOfSin modelOnlyH1 :=
  ⟨⟨.adam, True.intro⟩,
   ⟨.unfallenOrExempt, rfl, rfl⟩,
   fun ⟨s, hS, hR⟩ => by
     cases hR.2
     exact hS,
   fun h => h.allNonExemptPostFallHumansUnderSin .adam ⟨.human, True.intro, True.intro⟩ rfl (fun x => x)⟩

/-! ## 6. `HasHumanNature` + `inPostFallScope` + non-exempt insufficient without H2/H3 -/

theorem human_nature_and_scope_insufficient :
    ont.HasHumanNature .adam ∧
      modelOnlyH1.inPostFallScope .adam ∧
      ¬ modelOnlyH1.isExemptFromPostFallSinScope .adam ∧
      ¬ modelOnlyH1.corruptedOrInclinedToSin .adam ∧
      modelOnlyH1.hasOriginalRighteousness .adam ∧
      ¬ modelOnlyH1.underSin .adam ∧
      ¬ modelOnlyH1.needsDivineGrace .adam :=
  ⟨⟨.human, True.intro, True.intro⟩, rfl, fun x => x, fun x => x, True.intro, fun x => x, fun x => x⟩

/-! ## 7. Non-derivation of the four confessional divergences -/

structure ConfessionalDivergenceFlags where
  hasImputedAdamicGuilt : Prop
  concupiscenceIsProperlySin : Prop
  hasTotalMonergisticInability : Prop
  hasPrevenientEnablingGrace : Prop
  infantIsCondemnedBeforeMoralAction : Prop

def flagsBaptistStyle : ConfessionalDivergenceFlags where
  hasImputedAdamicGuilt := False
  concupiscenceIsProperlySin := False
  hasTotalMonergisticInability := False
  hasPrevenientEnablingGrace := False
  infantIsCondemnedBeforeMoralAction := False

def flagsReformedStyle : ConfessionalDivergenceFlags where
  hasImputedAdamicGuilt := True
  concupiscenceIsProperlySin := True
  hasTotalMonergisticInability := True
  hasPrevenientEnablingGrace := False
  infantIsCondemnedBeforeMoralAction := False

def flagsWesleyanStyle : ConfessionalDivergenceFlags where
  hasImputedAdamicGuilt := False
  concupiscenceIsProperlySin := False
  hasTotalMonergisticInability := False
  hasPrevenientEnablingGrace := True
  infantIsCondemnedBeforeMoralAction := False

theorem h1_h2_h3_do_not_derive_divergences :
    HistoricalFallAndSinEntry sinModel ∧
      PostFallCorruptionAndGraceNeed sinModel ∧
      PostFallUniversalityOfSin sinModel ∧
      ¬ flagsBaptistStyle.hasImputedAdamicGuilt ∧
      ¬ flagsBaptistStyle.concupiscenceIsProperlySin ∧
      ¬ flagsBaptistStyle.infantIsCondemnedBeforeMoralAction ∧
      flagsReformedStyle.hasTotalMonergisticInability ∧
      flagsWesleyanStyle.hasPrevenientEnablingGrace :=
  ⟨r6a_gen3, r7_eph2, r8a_1jn1,
   fun x => x, fun x => x, fun x => x,
   True.intro, True.intro⟩

/-! ## 8. Non-unique witnesses and vacuity -/

def multiRep : OriginalSinRepresentation srcCtx sinModel where
  represents := fun p s =>
    match p with
    | .adam => s = .adam ∨ s = .extraWitness
    | .eve => s = .eve
    | .abel => s = .abel
    | .father | .son | .spirit => False

theorem non_unique_witnesses_work :
    multiRep.represents .adam .adam ∧
      multiRep.represents .adam .extraWitness ∧
      SourceSubject.adam ≠ SourceSubject.extraWitness :=
  ⟨Or.inl rfl, Or.inr rfl, fun h => SourceSubject.noConfusion h⟩

def emptyOnt : Ontology where
  Person := PEmpty
  Nature := PEmpty
  hasNature := fun p _ => nomatch p
  isDivineNature := fun n => nomatch n
  isHumanNature := fun n => nomatch n

def emptyModel : OriginalSinModel emptyOnt where
  historicalFallOccurred := False
  sinAndDeathEnteredHumanHistory := False
  inPostFallScope := fun p => nomatch p
  isExemptFromPostFallSinScope := fun p => nomatch p
  hasOriginalRighteousness := fun p => nomatch p
  corruptedOrInclinedToSin := fun p => nomatch p
  underSin := fun p => nomatch p
  needsDivineGrace := fun p => nomatch p

theorem empty_vacuous :
    PostFallCorruptionAndGraceNeed emptyModel ∧ PostFallUniversalityOfSin emptyModel :=
  ⟨⟨(fun p => nomatch p), (fun p => nomatch p), (fun p => nomatch p)⟩,
   ⟨(fun p => nomatch p), (fun p => nomatch p)⟩⟩

def emptyScopeModel : OriginalSinModel ont where
  historicalFallOccurred := False
  sinAndDeathEnteredHumanHistory := False
  inPostFallScope := fun _ => False
  isExemptFromPostFallSinScope := fun _ => False
  hasOriginalRighteousness := fun _ => True
  corruptedOrInclinedToSin := fun _ => False
  underSin := fun _ => False
  needsDivineGrace := fun _ => False

theorem empty_scope_vacuous :
    PostFallCorruptionAndGraceNeed emptyScopeModel ∧ PostFallUniversalityOfSin emptyScopeModel :=
  ⟨⟨fun _ _ hP _ => False.elim hP, fun _ _ hP _ => False.elim hP, fun _ _ hP _ => False.elim hP⟩,
   ⟨fun _ _ hP _ => False.elim hP, fun _ _ hP _ => False.elim hP⟩⟩

/-! ## 9. Independent universes (`Type 1` source, `Type 2` target) -/

def srcCtxU1 : OriginalSinContext.{1} where
  Subject := PUnit.{2}
  historicalFallEnteredSinAndDeath := True
  inPostFallHumanScope := fun _ => True
  corruptedOrInclinedToSin := fun _ => True
  needsDivineGrace := fun _ => True
  underSin := fun _ => True

def ontU2 : Ontology.{2} where
  Person := PUnit.{3}
  Nature := PUnit.{3}
  hasNature := fun _ _ => True
  isDivineNature := fun _ => False
  isHumanNature := fun _ => True

def modelU2 : OriginalSinModel.{2} ontU2 where
  historicalFallOccurred := True
  sinAndDeathEnteredHumanHistory := True
  inPostFallScope := fun _ => True
  isExemptFromPostFallSinScope := fun _ => False
  hasOriginalRighteousness := fun _ => False
  corruptedOrInclinedToSin := fun _ => True
  underSin := fun _ => True
  needsDivineGrace := fun _ => True

def repU12 : OriginalSinRepresentation.{1, 2} srcCtxU1 modelU2 where
  represents := fun _ _ => True

theorem independent_universes :
    HistoricalFallAndSinEntry modelU2 ∧
      PostFallCorruptionAndGraceNeed modelU2 ∧
      PostFallUniversalityOfSin modelU2 :=
  ⟨historical_fall_of_genesis3 srcCtxU1 modelU2 ⟨True.intro⟩ (fun _ => ⟨True.intro, True.intro⟩),
   post_fall_corruption_of_ephesians2 srcCtxU1 modelU2 repU12 ⟨fun _ _ => ⟨True.intro, True.intro⟩⟩
     (fun _ _ _ _ => ⟨PUnit.unit, True.intro, True.intro⟩)
     (fun _ _ _ _ => True.intro)
     (fun _ _ _ _ _ h => h)
     (fun _ _ _ _ => True.intro),
   post_fall_universality_of_first_john1 srcCtxU1 modelU2 repU12 ⟨fun _ _ => ⟨True.intro, True.intro⟩⟩
     (fun _ _ _ _ => ⟨PUnit.unit, True.intro, True.intro⟩)
     (fun _ _ _ _ => True.intro)
     (fun _ _ _ _ => True.intro)⟩

/-! ## 10. Zero-axiom audits (R1–R8c and all controls) -/

/-- info: 'TheoLib.Scripture.OriginalSin.biblical_original_sin_holds' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Scripture.OriginalSin.biblical_original_sin_holds

/-- info: 'TheoLib.Anthropology.historical_fall_entered_sin_and_death' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Anthropology.historical_fall_entered_sin_and_death

/-- info: 'TheoLib.Anthropology.post_fall_human_corrupted_and_needs_grace' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Anthropology.post_fall_human_corrupted_and_needs_grace

/-- info: 'TheoLib.Anthropology.post_fall_human_under_sin_and_needs_grace' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Anthropology.post_fall_human_under_sin_and_needs_grace

/-- info: 'TheoLib.Anthropology.post_fall_hamartiology_combined' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Anthropology.post_fall_hamartiology_combined

/-- info: 'TheoLib.Anthropology.historical_fall_of_genesis3' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Anthropology.historical_fall_of_genesis3

/-- info: 'TheoLib.Anthropology.historical_fall_of_romans5' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Anthropology.historical_fall_of_romans5

/-- info: 'TheoLib.Anthropology.post_fall_corruption_of_ephesians2' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Anthropology.post_fall_corruption_of_ephesians2

/-- info: 'TheoLib.Anthropology.post_fall_universality_of_first_john1' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Anthropology.post_fall_universality_of_first_john1

/-- info: 'TheoLib.Anthropology.post_fall_universality_of_romans3_and_grace' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Anthropology.post_fall_universality_of_romans3_and_grace

/-- info: 'TheoLib.Anthropology.post_fall_universality_of_romans5_and_grace' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Anthropology.post_fall_universality_of_romans5_and_grace

/-- info: 'TheoLib.Tests.OriginalSin.claims_pairwise_distinct' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.claims_pairwise_distinct

/-- info: 'TheoLib.Tests.OriginalSin.all_claims_affirmed' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.all_claims_affirmed

/-- info: 'TheoLib.Tests.OriginalSin.r1_all' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.r1_all

/-- info: 'TheoLib.Tests.OriginalSin.positive_trinity_distinct' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.positive_trinity_distinct

/-- info: 'TheoLib.Tests.OriginalSin.positive_incarnation' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.positive_incarnation

/-- info: 'TheoLib.Tests.OriginalSin.positive_imago_b1_integrated' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.positive_imago_b1_integrated

/-- info: 'TheoLib.Tests.OriginalSin.positive_imago_b2_integrated' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.positive_imago_b2_integrated

/-- info: 'TheoLib.Tests.OriginalSin.r6a_gen3' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.r6a_gen3

/-- info: 'TheoLib.Tests.OriginalSin.r6b_rom5' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.r6b_rom5

/-- info: 'TheoLib.Tests.OriginalSin.r7_eph2' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.r7_eph2

/-- info: 'TheoLib.Tests.OriginalSin.r8a_1jn1' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.r8a_1jn1

/-- info: 'TheoLib.Tests.OriginalSin.r8b_rom3' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.r8b_rom3

/-- info: 'TheoLib.Tests.OriginalSin.r8c_rom5' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.r8c_rom5

/-- info: 'TheoLib.Tests.OriginalSin.r2_applied' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.r2_applied

/-- info: 'TheoLib.Tests.OriginalSin.r3_adam' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.r3_adam

/-- info: 'TheoLib.Tests.OriginalSin.r4_eve' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.r4_eve

/-- info: 'TheoLib.Tests.OriginalSin.r5_abel' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.r5_abel

/-- info: 'TheoLib.Tests.OriginalSin.christological_exemption_compatible' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.christological_exemption_compatible

/-- info: 'TheoLib.Tests.OriginalSin.joint_b1_b2_incarnation_h1_h2_h3' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.joint_b1_b2_incarnation_h1_h2_h3

/-- info: 'TheoLib.Tests.OriginalSin.h1_without_h2_h3' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.h1_without_h2_h3

/-- info: 'TheoLib.Tests.OriginalSin.h2_without_h1_h3' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.h2_without_h1_h3

/-- info: 'TheoLib.Tests.OriginalSin.h3_without_h1_h2' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.h3_without_h1_h2

/-- info: 'TheoLib.Tests.OriginalSin.biblical_fall_premise_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.biblical_fall_premise_indispensable

/-- info: 'TheoLib.Tests.OriginalSin.fall_bridge_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.fall_bridge_indispensable

/-- info: 'TheoLib.Tests.OriginalSin.biblical_universality_premise_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.biblical_universality_premise_indispensable

/-- info: 'TheoLib.Tests.OriginalSin.reflection_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.reflection_indispensable

/-- info: 'TheoLib.Tests.OriginalSin.corruption_preservation_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.corruption_preservation_indispensable

/-- info: 'TheoLib.Tests.OriginalSin.righteousness_loss_bridge_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.righteousness_loss_bridge_indispensable

/-- info: 'TheoLib.Tests.OriginalSin.under_sin_preservation_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.under_sin_preservation_indispensable

/-- info: 'TheoLib.Tests.OriginalSin.grace_need_preservation_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.grace_need_preservation_indispensable

/-- info: 'TheoLib.Tests.OriginalSin.joint_witness_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.joint_witness_indispensable

/-- info: 'TheoLib.Tests.OriginalSin.human_nature_and_scope_insufficient' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.human_nature_and_scope_insufficient

/-- info: 'TheoLib.Tests.OriginalSin.h1_h2_h3_do_not_derive_divergences' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.h1_h2_h3_do_not_derive_divergences

/-- info: 'TheoLib.Tests.OriginalSin.non_unique_witnesses_work' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.non_unique_witnesses_work

/-- info: 'TheoLib.Tests.OriginalSin.empty_vacuous' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.empty_vacuous

/-- info: 'TheoLib.Tests.OriginalSin.empty_scope_vacuous' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.empty_scope_vacuous

/-- info: 'TheoLib.Tests.OriginalSin.independent_universes' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.OriginalSin.independent_universes

end TheoLib.Tests.OriginalSin
