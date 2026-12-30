import TheoLib.Anthropology.ImagoDeiPostFallEthics
import TheoLib.Anthropology.BiblicalImagoDeiPostFall

/-!
Synthetic constructive models auditing Candidate B (Option 1: independent B1 and B2).
Inadequate models test logical necessity, not theological error.
-/

set_option autoImplicit false

open TheoLib
open TheoLib.Scripture.ImagoDeiPostFall
open TheoLib.Anthropology

namespace TheoLib.Tests.ImagoDeiPostFall

/-! ## Shared positive model -/

inductive SourceSubject where
  | cain | seth | creature | extraWitness

inductive TargetPerson where
  | cain | seth | divine | unfallen

inductive TargetNature where
  | human | divine

def hasTargetNature : TargetPerson → TargetNature → Prop
  | .cain, .human => True
  | .cain, .divine => False
  | .seth, .human => True
  | .seth, .divine => False
  | .divine, .human => False
  | .divine, .divine => True
  | .unfallen, .human => True
  | .unfallen, .divine => False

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

def srcPostFall : SourceSubject → Prop
  | .cain => True
  | .seth => True
  | .creature => False
  | .extraWitness => True

def srcBroadImage : SourceSubject → Prop
  | .cain => True
  | .seth => True
  | .creature => False
  | .extraWitness => True

def source : ImagoDeiPostFallContext where
  Subject := SourceSubject
  isPostFallHuman := srcPostFall
  bearsBroadImageOfGod := srcBroadImage

def inScope : TargetPerson → Prop
  | .cain => True
  | .seth => True
  | .divine => False
  | .unfallen => False

def origRight : TargetPerson → Prop
  | .cain => False
  | .seth => False
  | .divine => False
  | .unfallen => True

def staysCreature : TargetPerson → Prop
  | .cain => True
  | .seth => True
  | .divine => False
  | .unfallen => True

def broadImg : TargetPerson → Prop
  | .cain => True
  | .seth => True
  | .divine => False
  | .unfallen => True

def model : ImagoDeiPostFallModel ont where
  inPostFallScope := inScope
  hasOriginalRighteousness := origRight
  remainsCreatedWorkOfGod := staysCreature
  bearsBroadImageOfGod := broadImg

def encode : TargetPerson → SourceSubject
  | .cain => .cain
  | .seth => .seth
  | .divine => .creature
  | .unfallen => .creature

def rep : ImagoDeiPostFallRepresentation source model where
  represents := fun p s => s = encode p

/-! ## 1. Provenance, distinct identifiers and R1 -/

theorem identifiers_distinct :
    Claim.postFallImageGenesis96 ≠ Claim.postFallLikenessJames39 := by
  intro h
  cases h

theorem provenance_affirmed (q : Claim) : (scripture source).affirmed q :=
  True.intro

theorem source_premise (q : Claim) : BiblicalImagoDeiPostFall source q :=
  ⟨fun _ h => h⟩

theorem r1_exposed (q : Claim) : (scripture source).meaning q :=
  biblical_imago_dei_post_fall_holds source q (source_premise q)

/-! ## 2. Non-empty positive model and R2-R6 -/

theorem positive_b1 : PostFallCreaturehoodWithoutOriginalRighteousness model where
  lacksOriginalRighteousness := by
    intro p _ hPostFall
    cases p
    · exact fun h => h
    · exact fun h => h
    · cases hPostFall
    · cases hPostFall
  remainsCreature := by
    intro p _ hPostFall
    cases p
    · exact True.intro
    · exact True.intro
    · cases hPostFall
    · cases hPostFall

theorem positive_reflection :
    ∀ p : ont.Person, ont.HasHumanNature p → model.inPostFallScope p →
      ∃ s : source.Subject, source.isPostFallHuman s ∧ rep.represents p s := by
  intro p _ hPostFall
  cases p
  · exact ⟨.cain, True.intro, rfl⟩
  · exact ⟨.seth, True.intro, rfl⟩
  · cases hPostFall
  · cases hPostFall

theorem positive_preservation :
    ∀ p : ont.Person, ∀ s : source.Subject,
      rep.represents p s → source.bearsBroadImageOfGod s → model.bearsBroadImageOfGod p := by
  intro p s hRep hImg
  cases p
  · cases hRep
    exact hImg
  · cases hRep
    exact hImg
  · cases hRep
    exact hImg
  · exact True.intro

theorem r6_from_genesis96 : PostFallHumanityBearsBroadImagoDei model :=
  post_fall_humanity_bears_broad_imago_dei_of_biblical_premise
    source .postFallImageGenesis96 model rep (source_premise .postFallImageGenesis96)
    positive_reflection positive_preservation

theorem r6_from_james39 : PostFallHumanityBearsBroadImagoDei model :=
  post_fall_humanity_bears_broad_imago_dei_of_biblical_premise
    source .postFallLikenessJames39 model rep (source_premise .postFallLikenessJames39)
    positive_reflection positive_preservation

theorem r2_cain : ¬ model.hasOriginalRighteousness .cain ∧ model.remainsCreatedWorkOfGod .cain :=
  post_fall_human_remains_creature_without_original_righteousness
    model positive_b1 .cain ⟨.human, True.intro, True.intro⟩ True.intro

theorem r3_seth : model.bearsBroadImageOfGod .seth :=
  post_fall_human_bears_broad_imago_dei
    model r6_from_james39 .seth ⟨.human, True.intro, True.intro⟩ True.intro

theorem r4_cain :
    model.bearsBroadImageOfGod .cain ∧ model.remainsCreatedWorkOfGod .cain ∧
    ¬ model.hasOriginalRighteousness .cain :=
  post_fall_human_bears_broad_image_without_original_righteousness
    model positive_b1 r6_from_genesis96 .cain ⟨.human, True.intro, True.intro⟩ True.intro

theorem r5_seth : model.bearsBroadImageOfGod .seth :=
  post_fall_human_bears_broad_imago_dei_of_biblical_premise
    source .postFallImageGenesis96 model rep (r1_exposed .postFallImageGenesis96)
    positive_reflection positive_preservation
    .seth ⟨.human, True.intro, True.intro⟩ True.intro

theorem positive_distinctness :
    TargetPerson.cain ≠ TargetPerson.seth ∧
    ont.IsDivinePerson .divine ∧ ¬ ont.HasHumanNature .divine ∧
    ont.HasHumanNature .unfallen ∧ ¬ model.inPostFallScope .unfallen ∧
    model.hasOriginalRighteousness .unfallen := by
  refine ⟨(by intro h; cases h),
    ⟨.divine, True.intro, True.intro⟩,
    ?_,
    ⟨.human, True.intro, True.intro⟩,
    (fun h => h),
    True.intro⟩
  intro ⟨n, hn, hh⟩
  cases n
  · exact hn
  · exact hh

/-! ## 3. Mutual independence of B1 and B2 -/

-- Model where B1 holds and B2 fails (preserves strict Lutheran SD I §11 terminology).
def b1OnlyModel : ImagoDeiPostFallModel ont where
  inPostFallScope := inScope
  hasOriginalRighteousness := fun _ => False
  remainsCreatedWorkOfGod := staysCreature
  bearsBroadImageOfGod := fun _ => False

theorem b1_holds_without_b2 :
    PostFallCreaturehoodWithoutOriginalRighteousness b1OnlyModel ∧
    ¬ PostFallHumanityBearsBroadImagoDei b1OnlyModel :=
  ⟨⟨fun _ _ _ h => h, positive_b1.remainsCreature⟩,
   fun h => h.allPostFallHumansBearBroadImage .cain ⟨.human, True.intro, True.intro⟩ True.intro⟩

-- Models where B2 holds and B1 fails (both ways: original righteousness kept, or creaturehood false).
def b2WithRighteousnessModel : ImagoDeiPostFallModel ont where
  inPostFallScope := inScope
  hasOriginalRighteousness := fun _ => True
  remainsCreatedWorkOfGod := staysCreature
  bearsBroadImageOfGod := broadImg

theorem b2_holds_without_b1_righteousness :
    PostFallHumanityBearsBroadImagoDei b2WithRighteousnessModel ∧
    ¬ PostFallCreaturehoodWithoutOriginalRighteousness b2WithRighteousnessModel :=
  ⟨⟨r6_from_genesis96.allPostFallHumansBearBroadImage⟩,
   fun h => h.lacksOriginalRighteousness .cain ⟨.human, True.intro, True.intro⟩ True.intro True.intro⟩

def b2WithoutCreatureModel : ImagoDeiPostFallModel ont where
  inPostFallScope := inScope
  hasOriginalRighteousness := fun _ => False
  remainsCreatedWorkOfGod := fun _ => False
  bearsBroadImageOfGod := broadImg

theorem b2_holds_without_b1_creature :
    PostFallHumanityBearsBroadImagoDei b2WithoutCreatureModel ∧
    ¬ PostFallCreaturehoodWithoutOriginalRighteousness b2WithoutCreatureModel :=
  ⟨⟨r6_from_james39.allPostFallHumansBearBroadImage⟩,
   fun h => h.remainsCreature .cain ⟨.human, True.intro, True.intro⟩ True.intro⟩

/-! ## 4. Indispensability of premise, reflection, preservation and joint witness -/

def noBroadSource : ImagoDeiPostFallContext where
  Subject := SourceSubject
  isPostFallHuman := srcPostFall
  bearsBroadImageOfGod := fun _ => False

def noBroadRep : ImagoDeiPostFallRepresentation noBroadSource b1OnlyModel where
  represents := fun p s => s = encode p

theorem premise_indispensable (q : Claim) :
    (scripture noBroadSource).affirmed q ∧
    (∀ p : ont.Person, ont.HasHumanNature p → b1OnlyModel.inPostFallScope p →
      ∃ s : noBroadSource.Subject, noBroadSource.isPostFallHuman s ∧ noBroadRep.represents p s) ∧
    (∀ p : ont.Person, ∀ s : noBroadSource.Subject,
      noBroadRep.represents p s → noBroadSource.bearsBroadImageOfGod s →
        b1OnlyModel.bearsBroadImageOfGod p) ∧
    ¬ BiblicalImagoDeiPostFall noBroadSource q ∧
    ¬ PostFallHumanityBearsBroadImagoDei b1OnlyModel :=
  ⟨True.intro,
   positive_reflection,
   fun _ _ _ h => h,
   fun h => h.holds .cain True.intro,
   fun h => h.allPostFallHumansBearBroadImage .cain ⟨.human, True.intro, True.intro⟩ True.intro⟩

def brokenRep : ImagoDeiPostFallRepresentation source b1OnlyModel where
  represents := fun _ _ => False

theorem reflection_indispensable :
    BiblicalImagoDeiPostFall source .postFallImageGenesis96 ∧
    (∀ p : ont.Person, ∀ s : source.Subject,
      brokenRep.represents p s → source.bearsBroadImageOfGod s →
        b1OnlyModel.bearsBroadImageOfGod p) ∧
    ¬ (∀ p : ont.Person, ont.HasHumanNature p → b1OnlyModel.inPostFallScope p →
      ∃ s : source.Subject, source.isPostFallHuman s ∧ brokenRep.represents p s) ∧
    ¬ PostFallHumanityBearsBroadImagoDei b1OnlyModel :=
  ⟨source_premise .postFallImageGenesis96,
   fun _ _ h _ => h,
   fun h => by
     obtain ⟨_, _, hr⟩ := h .cain ⟨.human, True.intro, True.intro⟩ True.intro
     exact hr,
   fun h => h.allPostFallHumansBearBroadImage .cain ⟨.human, True.intro, True.intro⟩ True.intro⟩

def dropPreservationRep : ImagoDeiPostFallRepresentation source b1OnlyModel where
  represents := fun p s => s = encode p

theorem preservation_indispensable :
    BiblicalImagoDeiPostFall source .postFallLikenessJames39 ∧
    (∀ p : ont.Person, ont.HasHumanNature p → b1OnlyModel.inPostFallScope p →
      ∃ s : source.Subject, source.isPostFallHuman s ∧ dropPreservationRep.represents p s) ∧
    ¬ (∀ p : ont.Person, ∀ s : source.Subject,
      dropPreservationRep.represents p s → source.bearsBroadImageOfGod s →
        b1OnlyModel.bearsBroadImageOfGod p) ∧
    ¬ PostFallHumanityBearsBroadImagoDei b1OnlyModel :=
  ⟨source_premise .postFallLikenessJames39,
   positive_reflection,
   fun h => h .cain .cain rfl True.intro,
   fun h => h.allPostFallHumansBearBroadImage .cain ⟨.human, True.intro, True.intro⟩ True.intro⟩

def splitRep : ImagoDeiPostFallRepresentation source b1OnlyModel where
  represents := fun p s => p = .cain ∧ s = .creature

theorem joint_witness_indispensable :
    (∃ s : source.Subject, source.isPostFallHuman s) ∧
    (∃ s : source.Subject, splitRep.represents .cain s) ∧
    ¬ (∃ s : source.Subject, source.isPostFallHuman s ∧ splitRep.represents .cain s) ∧
    ¬ PostFallHumanityBearsBroadImagoDei b1OnlyModel :=
  ⟨⟨.cain, True.intro⟩,
   ⟨.creature, ⟨rfl, rfl⟩⟩,
   fun ⟨_, hsPost, _, hsCreature⟩ => by
     cases hsCreature
     exact hsPost,
   fun h => h.allPostFallHumansBearBroadImage .cain ⟨.human, True.intro, True.intro⟩ True.intro⟩

/-! ## 5. Human nature + post-Fall scope alone is insufficient -/

def bareFailModel : ImagoDeiPostFallModel ont where
  inPostFallScope := inScope
  hasOriginalRighteousness := fun _ => True
  remainsCreatedWorkOfGod := fun _ => False
  bearsBroadImageOfGod := fun _ => False

theorem human_nature_and_scope_insufficient :
    ont.HasHumanNature .cain ∧ bareFailModel.inPostFallScope .cain ∧
    bareFailModel.hasOriginalRighteousness .cain ∧
    ¬ bareFailModel.remainsCreatedWorkOfGod .cain ∧
    ¬ bareFailModel.bearsBroadImageOfGod .cain :=
  ⟨⟨.human, True.intro, True.intro⟩, True.intro, True.intro, fun h => h, fun h => h⟩

/-! ## 6. Separation from original righteousness, divinity and Candidate C -/

def auxCandidateCDignityNorm : TargetPerson → Prop := fun _ => False

theorem separated_from_righteousness_divinity_and_c :
    PostFallHumanityBearsBroadImagoDei model ∧
    model.bearsBroadImageOfGod .cain ∧
    ¬ model.hasOriginalRighteousness .cain ∧
    ¬ ont.IsDivinePerson .cain ∧
    ¬ auxCandidateCDignityNorm .cain := by
  refine ⟨r6_from_genesis96, r4_cain.1, r4_cain.2.2, ?_, fun h => h⟩
  intro ⟨n, hn, hd⟩
  cases n
  · exact hd
  · exact hn

/-! ## 7. Non-unique witnesses -/

def multiRep : ImagoDeiPostFallRepresentation source model where
  represents := fun p s =>
    (p = .cain ∧ (s = .cain ∨ s = .extraWitness)) ∨
    (p = .seth ∧ s = .seth)

theorem multi_reflection :
    ∀ p : ont.Person, ont.HasHumanNature p → model.inPostFallScope p →
      ∃ s : source.Subject, source.isPostFallHuman s ∧ multiRep.represents p s := by
  intro p _ hPostFall
  cases p
  · exact ⟨.cain, True.intro, Or.inl ⟨rfl, Or.inl rfl⟩⟩
  · exact ⟨.seth, True.intro, Or.inr ⟨rfl, rfl⟩⟩
  · cases hPostFall
  · cases hPostFall

theorem multi_preservation :
    ∀ p : ont.Person, ∀ s : source.Subject,
      multiRep.represents p s → source.bearsBroadImageOfGod s → model.bearsBroadImageOfGod p := by
  intro p s hRep hImg
  cases hRep with
  | inl h =>
    cases h.1
    cases h.2 with
    | inl hs =>
      cases hs
      exact True.intro
    | inr hs =>
      cases hs
      exact True.intro
  | inr h =>
    cases h.1
    cases h.2
    exact True.intro

theorem non_unique_witnesses_work :
    multiRep.represents .cain .cain ∧
    multiRep.represents .cain .extraWitness ∧
    SourceSubject.cain ≠ SourceSubject.extraWitness ∧
    PostFallHumanityBearsBroadImagoDei model :=
  ⟨Or.inl ⟨rfl, Or.inl rfl⟩,
   Or.inl ⟨rfl, Or.inr rfl⟩,
   (by intro h; cases h),
   post_fall_humanity_bears_broad_imago_dei_of_biblical_premise
     source .postFallImageGenesis96 model multiRep (source_premise .postFallImageGenesis96)
     multi_reflection multi_preservation⟩

/-! ## 8. Vacuity -/

def emptyOnt : Ontology.{0} where
  Person := PEmpty
  Nature := PEmpty
  hasNature := fun p _ => p.elim
  isDivineNature := fun n => n.elim
  isHumanNature := fun n => n.elim

def emptyModel : ImagoDeiPostFallModel emptyOnt where
  inPostFallScope := fun p => p.elim
  hasOriginalRighteousness := fun p => p.elim
  remainsCreatedWorkOfGod := fun p => p.elim
  bearsBroadImageOfGod := fun p => p.elim

theorem empty_vacuous :
    PostFallCreaturehoodWithoutOriginalRighteousness emptyModel ∧
    PostFallHumanityBearsBroadImagoDei emptyModel ∧
    ¬ (∃ _ : emptyOnt.Person, True) :=
  ⟨⟨fun p => p.elim, fun p => p.elim⟩, ⟨fun p => p.elim⟩, fun ⟨p, _⟩ => p.elim⟩

def emptyScopeModel : ImagoDeiPostFallModel ont where
  inPostFallScope := fun _ => False
  hasOriginalRighteousness := fun _ => False
  remainsCreatedWorkOfGod := fun _ => False
  bearsBroadImageOfGod := fun _ => False

theorem empty_scope_vacuous :
    PostFallCreaturehoodWithoutOriginalRighteousness emptyScopeModel ∧
    PostFallHumanityBearsBroadImagoDei emptyScopeModel ∧
    ¬ (∃ p : ont.Person, emptyScopeModel.inPostFallScope p) :=
  ⟨⟨fun _ _ h => h.elim, fun _ _ h => h.elim⟩, ⟨fun _ _ h => h.elim⟩, fun ⟨_, h⟩ => h⟩

/-! ## 9. Independent universes (`Type 1` source, `Type 2` target) -/

def srcU1 : ImagoDeiPostFallContext.{1} where
  Subject := ULift.{1} SourceSubject
  isPostFallHuman := fun s => srcPostFall s.down
  bearsBroadImageOfGod := fun s => srcBroadImage s.down

def ontU2 : Ontology.{2} where
  Person := ULift.{2} TargetPerson
  Nature := ULift.{2} TargetNature
  hasNature := fun p n => hasTargetNature p.down n.down
  isDivineNature := fun n => isDivineNat n.down
  isHumanNature := fun n => isHumanNat n.down

def modelU2 : ImagoDeiPostFallModel.{2} ontU2 where
  inPostFallScope := fun p => inScope p.down
  hasOriginalRighteousness := fun p => origRight p.down
  remainsCreatedWorkOfGod := fun p => staysCreature p.down
  bearsBroadImageOfGod := fun p => broadImg p.down

def repU12 : ImagoDeiPostFallRepresentation.{1, 2} srcU1 modelU2 where
  represents := fun p s => s.down = encode p.down

theorem independent_universes : PostFallHumanityBearsBroadImagoDei.{2} modelU2 :=
  post_fall_humanity_bears_broad_imago_dei_of_biblical_premise.{1, 2}
    srcU1 .postFallLikenessJames39 modelU2 repU12
    ⟨fun _ h => h⟩
    (fun p _ hPostFall => by
      cases p with
      | up pd =>
        cases pd with
        | cain => exact ⟨ULift.up .cain, True.intro, rfl⟩
        | seth => exact ⟨ULift.up .seth, True.intro, rfl⟩
        | divine => cases hPostFall
        | unfallen => cases hPostFall)
    (fun p s hRep hImg => by
      cases p with
      | up pd =>
        cases pd with
        | cain => exact True.intro
        | seth => exact True.intro
        | divine =>
          cases s with
          | up sd =>
            change sd = encode .divine at hRep
            cases hRep
            exact hImg
        | unfallen => exact True.intro)

/-! ## Axiom audits (zero axioms required) -/

/-- info: 'TheoLib.Scripture.ImagoDeiPostFall.biblical_imago_dei_post_fall_holds' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Scripture.ImagoDeiPostFall.biblical_imago_dei_post_fall_holds

/-- info: 'TheoLib.Anthropology.post_fall_human_remains_creature_without_original_righteousness' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Anthropology.post_fall_human_remains_creature_without_original_righteousness

/-- info: 'TheoLib.Anthropology.post_fall_human_bears_broad_imago_dei' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Anthropology.post_fall_human_bears_broad_imago_dei

/-- info: 'TheoLib.Anthropology.post_fall_human_bears_broad_image_without_original_righteousness' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Anthropology.post_fall_human_bears_broad_image_without_original_righteousness

/-- info: 'TheoLib.Anthropology.post_fall_human_bears_broad_imago_dei_of_biblical_premise' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Anthropology.post_fall_human_bears_broad_imago_dei_of_biblical_premise

/-- info: 'TheoLib.Anthropology.post_fall_humanity_bears_broad_imago_dei_of_biblical_premise' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Anthropology.post_fall_humanity_bears_broad_imago_dei_of_biblical_premise

/-- info: 'TheoLib.Tests.ImagoDeiPostFall.identifiers_distinct' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiPostFall.identifiers_distinct

/-- info: 'TheoLib.Tests.ImagoDeiPostFall.provenance_affirmed' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiPostFall.provenance_affirmed

/-- info: 'TheoLib.Tests.ImagoDeiPostFall.r1_exposed' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiPostFall.r1_exposed

/-- info: 'TheoLib.Tests.ImagoDeiPostFall.r2_cain' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiPostFall.r2_cain

/-- info: 'TheoLib.Tests.ImagoDeiPostFall.r3_seth' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiPostFall.r3_seth

/-- info: 'TheoLib.Tests.ImagoDeiPostFall.r4_cain' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiPostFall.r4_cain

/-- info: 'TheoLib.Tests.ImagoDeiPostFall.r5_seth' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiPostFall.r5_seth

/-- info: 'TheoLib.Tests.ImagoDeiPostFall.r6_from_genesis96' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiPostFall.r6_from_genesis96

/-- info: 'TheoLib.Tests.ImagoDeiPostFall.r6_from_james39' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiPostFall.r6_from_james39

/-- info: 'TheoLib.Tests.ImagoDeiPostFall.positive_distinctness' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiPostFall.positive_distinctness

/-- info: 'TheoLib.Tests.ImagoDeiPostFall.b1_holds_without_b2' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiPostFall.b1_holds_without_b2

/-- info: 'TheoLib.Tests.ImagoDeiPostFall.b2_holds_without_b1_righteousness' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiPostFall.b2_holds_without_b1_righteousness

/-- info: 'TheoLib.Tests.ImagoDeiPostFall.b2_holds_without_b1_creature' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiPostFall.b2_holds_without_b1_creature

/-- info: 'TheoLib.Tests.ImagoDeiPostFall.premise_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiPostFall.premise_indispensable

/-- info: 'TheoLib.Tests.ImagoDeiPostFall.reflection_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiPostFall.reflection_indispensable

/-- info: 'TheoLib.Tests.ImagoDeiPostFall.preservation_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiPostFall.preservation_indispensable

/-- info: 'TheoLib.Tests.ImagoDeiPostFall.joint_witness_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiPostFall.joint_witness_indispensable

/-- info: 'TheoLib.Tests.ImagoDeiPostFall.human_nature_and_scope_insufficient' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiPostFall.human_nature_and_scope_insufficient

/-- info: 'TheoLib.Tests.ImagoDeiPostFall.separated_from_righteousness_divinity_and_c' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiPostFall.separated_from_righteousness_divinity_and_c

/-- info: 'TheoLib.Tests.ImagoDeiPostFall.non_unique_witnesses_work' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiPostFall.non_unique_witnesses_work

/-- info: 'TheoLib.Tests.ImagoDeiPostFall.empty_vacuous' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiPostFall.empty_vacuous

/-- info: 'TheoLib.Tests.ImagoDeiPostFall.empty_scope_vacuous' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiPostFall.empty_scope_vacuous

/-- info: 'TheoLib.Tests.ImagoDeiPostFall.independent_universes' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiPostFall.independent_universes

def ethicalModel : ImagoDeiEthicsModel ont :=
  ⟨model.bearsBroadImageOfGod, model.bearsBroadImageOfGod, model.bearsBroadImageOfGod, model.bearsBroadImageOfGod⟩

theorem ethical_cain :
    ethicalModel.unjustKillingProhibited .cain ∧ ethicalModel.cursingProhibited .cain ∧
    ethicalModel.hasInherentDignity .cain :=
  post_fall_image_ethics (E := ethicalModel) r6_from_genesis96 (fun _ _ _ h => h)
    ⟨fun _ _ h => h⟩ ⟨fun _ _ h => h⟩ ⟨fun _ _ h => h⟩ .cain
    ⟨.human, True.intro, True.intro⟩ True.intro

def partialEthics : ImagoDeiEthicsModel ont :=
  ⟨fun p => p = .seth, fun _ => True, fun _ => True, fun p => p = .seth⟩

theorem nonemptyGap :
    PostFallHumanityBearsBroadImagoDei model ∧ ImagoDeiGroundsInherentDignity partialEthics ∧
    partialEthics.bearsImageOfGod .seth ∧
    model.bearsBroadImageOfGod .cain ∧ ¬ partialEthics.hasInherentDignity .cain ∧
    ¬ BroadImageSupportsEthics model partialEthics :=
  ⟨r6_from_genesis96, ⟨fun _ _ h => h⟩, rfl, True.intro, (fun h => nomatch h),
    fun link => nomatch link .cain ⟨.human, True.intro, True.intro⟩ True.intro True.intro⟩

/-- info: 'TheoLib.Tests.ImagoDeiPostFall.ethical_cain' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiPostFall.ethical_cain

/-- info: 'TheoLib.Tests.ImagoDeiPostFall.nonemptyGap' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiPostFall.nonemptyGap

/-- info: 'TheoLib.Anthropology.post_fall_image_ethics' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Anthropology.post_fall_image_ethics

end TheoLib.Tests.ImagoDeiPostFall
