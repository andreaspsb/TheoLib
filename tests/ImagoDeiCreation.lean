import TheoLib.Anthropology.BiblicalImagoDeiCreation

/-!
Synthetic constructive models auditing all hypotheses, boundaries and
non-implications for Candidate A (creation in the image of God).
Inadequate models test logical necessity, not theological error.
-/

set_option autoImplicit false

open TheoLib
open TheoLib.Scripture.ImagoDeiCreation
open TheoLib.Anthropology

namespace TheoLib.Tests.ImagoDeiCreation

/-! ## Shared positive model -/

inductive SourceSubject where
  | adam | eve | animal | extraWitness

inductive TargetPerson where
  | adam | eve | divine | unscoped

inductive TargetNature where
  | human | divine

def hasTargetNature : TargetPerson → TargetNature → Prop
  | .adam, .human => True
  | .adam, .divine => False
  | .eve, .human => True
  | .eve, .divine => False
  | .divine, .human => False
  | .divine, .divine => True
  | .unscoped, .human => True
  | .unscoped, .divine => False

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

def srcHuman : SourceSubject → Prop
  | .adam => True
  | .eve => True
  | .animal => False
  | .extraWitness => True

def srcImage : SourceSubject → Prop
  | .adam => True
  | .eve => True
  | .animal => False
  | .extraWitness => True

def source : ImagoDeiCreationContext where
  Subject := SourceSubject
  isCreatedHuman := srcHuman
  bearsCreatedImageOfGod := srcImage

def inScope : TargetPerson → Prop
  | .adam => True
  | .eve => True
  | .divine => False
  | .unscoped => False

def targetImage : TargetPerson → Prop
  | .adam => True
  | .eve => True
  | .divine => False
  | .unscoped => False

def model : ImagoDeiCreationModel ont where
  inCreationalScope := inScope
  bearsCreatedImageOfGod := targetImage

def encode : TargetPerson → SourceSubject
  | .adam => .adam
  | .eve => .eve
  | .divine => .animal
  | .unscoped => .animal

def rep : ImagoDeiCreationRepresentation source model where
  represents := fun p s => s = encode p

/-! ## 1. Provenance and R1 -/

theorem provenance_affirmed :
    (scripture source).affirmed .createdInImageGenesis12628 :=
  True.intro

theorem source_premise : BiblicalImagoDeiCreation source .createdInImageGenesis12628 :=
  ⟨fun _ h => h⟩

theorem r1_exposed : (scripture source).meaning .createdInImageGenesis12628 :=
  biblical_imago_dei_creation_holds source .createdInImageGenesis12628 source_premise

/-! ## 2. Non-empty positive model (two distinct humans, divine non-human, unscoped) -/

theorem positive_reflection :
    ∀ p : ont.Person, ont.HasHumanNature p → model.inCreationalScope p →
      ∃ s : source.Subject, source.isCreatedHuman s ∧ rep.represents p s := by
  intro p _ hCreated
  cases p
  · exact ⟨.adam, True.intro, rfl⟩
  · exact ⟨.eve, True.intro, rfl⟩
  · cases hCreated
  · cases hCreated

theorem positive_preservation :
    ∀ p : ont.Person, ∀ s : source.Subject,
      rep.represents p s → source.bearsCreatedImageOfGod s → model.bearsCreatedImageOfGod p := by
  intro p s hRep hImg
  cases p <;> cases hRep <;> exact hImg

theorem r3_adam : model.bearsCreatedImageOfGod .adam :=
  created_human_bears_imago_dei_of_biblical_premise
    source .createdInImageGenesis12628 model rep r1_exposed
    positive_reflection positive_preservation
    .adam ⟨.human, True.intro, True.intro⟩ True.intro

theorem r3_eve : model.bearsCreatedImageOfGod .eve :=
  created_human_bears_imago_dei_of_biblical_premise
    source .createdInImageGenesis12628 model rep r1_exposed
    positive_reflection positive_preservation
    .eve ⟨.human, True.intro, True.intro⟩ True.intro

theorem r4_law : CreatedHumanityBearsImagoDei model :=
  created_humanity_bears_imago_dei_of_biblical_premise
    source .createdInImageGenesis12628 model rep source_premise
    positive_reflection positive_preservation

theorem r2_adam : model.bearsCreatedImageOfGod .adam :=
  created_human_bears_imago_dei model r4_law
    .adam ⟨.human, True.intro, True.intro⟩ True.intro

theorem positive_distinctness :
    TargetPerson.adam ≠ TargetPerson.eve ∧
    ont.HasHumanNature .adam ∧ ont.HasHumanNature .eve ∧
    ont.IsDivinePerson .divine ∧ ¬ ont.HasHumanNature .divine ∧
    ont.HasHumanNature .unscoped ∧ ¬ model.inCreationalScope .unscoped := by
  refine ⟨(by intro h; cases h),
    ⟨.human, True.intro, True.intro⟩,
    ⟨.human, True.intro, True.intro⟩,
    ⟨.divine, True.intro, True.intro⟩,
    ?_,
    ⟨.human, True.intro, True.intro⟩,
    fun h => h⟩
  intro ⟨n, hn, hh⟩
  cases n
  · exact hn
  · exact hh

/-! ## 3. Biblical premise is indispensable -/

def noImageSource : ImagoDeiCreationContext where
  Subject := SourceSubject
  isCreatedHuman := srcHuman
  bearsCreatedImageOfGod := fun _ => False

def noImageModel : ImagoDeiCreationModel ont where
  inCreationalScope := inScope
  bearsCreatedImageOfGod := fun _ => False

def noImageRep : ImagoDeiCreationRepresentation noImageSource noImageModel where
  represents := fun p s => s = encode p

theorem noImage_reflection :
    ∀ p : ont.Person, ont.HasHumanNature p → noImageModel.inCreationalScope p →
      ∃ s : noImageSource.Subject, noImageSource.isCreatedHuman s ∧ noImageRep.represents p s :=
  positive_reflection

theorem noImage_preservation :
    ∀ p : ont.Person, ∀ s : noImageSource.Subject,
      noImageRep.represents p s → noImageSource.bearsCreatedImageOfGod s →
        noImageModel.bearsCreatedImageOfGod p :=
  fun _ _ _ h => h

theorem attributed_without_premise :
    (scripture noImageSource).affirmed .createdInImageGenesis12628 ∧
    ¬ BiblicalImagoDeiCreation noImageSource .createdInImageGenesis12628 ∧
    ¬ CreatedHumanityBearsImagoDei noImageModel :=
  ⟨True.intro,
   fun h => h.holds .adam True.intro,
   fun h => h.allCreatedHumansBearImage .adam ⟨.human, True.intro, True.intro⟩ True.intro⟩

/-! ## 4. Reflection is indispensable -/

def brokenRep : ImagoDeiCreationRepresentation source noImageModel where
  represents := fun _ _ => False

theorem reflection_indispensable :
    BiblicalImagoDeiCreation source .createdInImageGenesis12628 ∧
    (∀ p : ont.Person, ∀ s : source.Subject,
      brokenRep.represents p s → source.bearsCreatedImageOfGod s →
        noImageModel.bearsCreatedImageOfGod p) ∧
    ¬ (∀ p : ont.Person, ont.HasHumanNature p → noImageModel.inCreationalScope p →
      ∃ s : source.Subject, source.isCreatedHuman s ∧ brokenRep.represents p s) ∧
    ¬ CreatedHumanityBearsImagoDei noImageModel :=
  ⟨source_premise,
   fun _ _ h _ => h,
   fun h => by
     obtain ⟨_, _, hr⟩ := h .adam ⟨.human, True.intro, True.intro⟩ True.intro
     exact hr,
   fun h => h.allCreatedHumansBearImage .adam ⟨.human, True.intro, True.intro⟩ True.intro⟩

/-! ## 5. Image preservation is indispensable -/

def dropPreservationRep : ImagoDeiCreationRepresentation source noImageModel where
  represents := fun p s => s = encode p

theorem preservation_indispensable :
    BiblicalImagoDeiCreation source .createdInImageGenesis12628 ∧
    (∀ p : ont.Person, ont.HasHumanNature p → noImageModel.inCreationalScope p →
      ∃ s : source.Subject, source.isCreatedHuman s ∧ dropPreservationRep.represents p s) ∧
    ¬ (∀ p : ont.Person, ∀ s : source.Subject,
      dropPreservationRep.represents p s → source.bearsCreatedImageOfGod s →
        noImageModel.bearsCreatedImageOfGod p) ∧
    ¬ CreatedHumanityBearsImagoDei noImageModel :=
  ⟨source_premise,
   positive_reflection,
   fun h => h .adam .adam rfl True.intro,
   fun h => h.allCreatedHumansBearImage .adam ⟨.human, True.intro, True.intro⟩ True.intro⟩

/-! ## 6. Joint witness is indispensable -/

def splitRep : ImagoDeiCreationRepresentation source noImageModel where
  represents := fun p s => p = .adam ∧ s = .animal

theorem joint_witness_indispensable :
    (∃ s : source.Subject, source.isCreatedHuman s) ∧
    (∃ s : source.Subject, splitRep.represents .adam s) ∧
    ¬ (∃ s : source.Subject, source.isCreatedHuman s ∧ splitRep.represents .adam s) ∧
    ¬ CreatedHumanityBearsImagoDei noImageModel :=
  ⟨⟨.adam, True.intro⟩,
   ⟨.animal, ⟨rfl, rfl⟩⟩,
   fun ⟨s, hsHuman, _, hsAnimal⟩ => by
     cases hsAnimal
     exact hsHuman,
   fun h => h.allCreatedHumansBearImage .adam ⟨.human, True.intro, True.intro⟩ True.intro⟩

/-! ## 7. HasHumanNature alone does not imply image-bearing -/

theorem human_nature_alone_insufficient :
    ont.HasHumanNature .adam ∧ model.inCreationalScope .adam ∧
    ¬ noImageModel.bearsCreatedImageOfGod .adam ∧
    ont.HasHumanNature .unscoped ∧ ¬ model.bearsCreatedImageOfGod .unscoped :=
  ⟨⟨.human, True.intro, True.intro⟩,
   True.intro,
   fun h => h,
   ⟨.human, True.intro, True.intro⟩,
   fun h => h⟩

/-! ## 8. Christological / divine distinction -/

theorem divine_distinction :
    CreatedHumanityBearsImagoDei model ∧
    ont.IsDivinePerson .divine ∧ ¬ model.bearsCreatedImageOfGod .divine ∧
    model.bearsCreatedImageOfGod .adam ∧ ¬ ont.IsDivinePerson .adam := by
  refine ⟨r4_law, ⟨.divine, True.intro, True.intro⟩, fun h => h, r2_adam, ?_⟩
  intro ⟨n, hn, hd⟩
  cases n
  · exact hd
  · exact hn

/-! ## 9. Separation from Candidates B (post-Fall righteousness) and C (dignity/ethics) -/

def auxHasOriginalRighteousnessPostFall : TargetPerson → Prop := fun _ => False
def auxHasEthicalDignityNorm : TargetPerson → Prop := fun _ => False

theorem separated_from_b_and_c :
    CreatedHumanityBearsImagoDei model ∧
    model.bearsCreatedImageOfGod .adam ∧
    ¬ auxHasOriginalRighteousnessPostFall .adam ∧
    ¬ auxHasEthicalDignityNorm .adam :=
  ⟨r4_law, r2_adam, fun h => h, fun h => h⟩

/-! ## 10. Correspondence without global uniqueness (multiple witnesses) -/

def multiRep : ImagoDeiCreationRepresentation source model where
  represents := fun p s =>
    (p = .adam ∧ (s = .adam ∨ s = .extraWitness)) ∨
    (p = .eve ∧ s = .eve)

theorem multi_reflection :
    ∀ p : ont.Person, ont.HasHumanNature p → model.inCreationalScope p →
      ∃ s : source.Subject, source.isCreatedHuman s ∧ multiRep.represents p s := by
  intro p _ hCreated
  cases p
  · exact ⟨.adam, True.intro, Or.inl ⟨rfl, Or.inl rfl⟩⟩
  · exact ⟨.eve, True.intro, Or.inr ⟨rfl, rfl⟩⟩
  · cases hCreated
  · cases hCreated

theorem multi_preservation :
    ∀ p : ont.Person, ∀ s : source.Subject,
      multiRep.represents p s → source.bearsCreatedImageOfGod s → model.bearsCreatedImageOfGod p := by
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
    multiRep.represents .adam .adam ∧
    multiRep.represents .adam .extraWitness ∧
    SourceSubject.adam ≠ SourceSubject.extraWitness ∧
    CreatedHumanityBearsImagoDei model :=
  ⟨Or.inl ⟨rfl, Or.inl rfl⟩,
   Or.inl ⟨rfl, Or.inr rfl⟩,
   (by intro h; cases h),
   created_humanity_bears_imago_dei_of_biblical_premise
     source .createdInImageGenesis12628 model multiRep source_premise
     multi_reflection multi_preservation⟩

/-! ## 11. Vacuity (empty domain / empty creational scope) -/

def emptyOnt : Ontology.{0} where
  Person := PEmpty
  Nature := PEmpty
  hasNature := fun p _ => p.elim
  isDivineNature := fun n => n.elim
  isHumanNature := fun n => n.elim

def emptyModel : ImagoDeiCreationModel emptyOnt where
  inCreationalScope := fun p => p.elim
  bearsCreatedImageOfGod := fun p => p.elim

theorem empty_vacuous_and_no_existence :
    CreatedHumanityBearsImagoDei emptyModel ∧ ¬ (∃ _ : emptyOnt.Person, True) :=
  ⟨⟨fun p => p.elim⟩, fun ⟨p, _⟩ => p.elim⟩

def emptyScopeModel : ImagoDeiCreationModel ont where
  inCreationalScope := fun _ => False
  bearsCreatedImageOfGod := fun _ => False

theorem empty_scope_vacuous :
    CreatedHumanityBearsImagoDei emptyScopeModel ∧
    ¬ (∃ p : ont.Person, emptyScopeModel.inCreationalScope p) :=
  ⟨⟨fun _ _ h => h⟩, fun ⟨_, h⟩ => h⟩

/-! ## 12. Independent universes (`Type 1` source, `Type 2` target) -/

def srcU1 : ImagoDeiCreationContext.{1} where
  Subject := ULift.{1} SourceSubject
  isCreatedHuman := fun s => srcHuman s.down
  bearsCreatedImageOfGod := fun s => srcImage s.down

def ontU2 : Ontology.{2} where
  Person := ULift.{2} TargetPerson
  Nature := ULift.{2} TargetNature
  hasNature := fun p n => hasTargetNature p.down n.down
  isDivineNature := fun n => isDivineNat n.down
  isHumanNature := fun n => isHumanNat n.down

def modelU2 : ImagoDeiCreationModel.{2} ontU2 where
  inCreationalScope := fun p => inScope p.down
  bearsCreatedImageOfGod := fun p => targetImage p.down

def repU12 : ImagoDeiCreationRepresentation.{1, 2} srcU1 modelU2 where
  represents := fun p s => s.down = encode p.down

theorem independent_universes : CreatedHumanityBearsImagoDei.{2} modelU2 :=
  created_humanity_bears_imago_dei_of_biblical_premise.{1, 2}
    srcU1 .createdInImageGenesis12628 modelU2 repU12
    ⟨fun _ h => h⟩
    (fun p _ hCreated => by
      cases p with
      | up pd =>
        cases pd with
        | adam => exact ⟨ULift.up .adam, True.intro, rfl⟩
        | eve => exact ⟨ULift.up .eve, True.intro, rfl⟩
        | divine => cases hCreated
        | unscoped => cases hCreated)
    (fun p s hRep hImg => by
      cases p with
      | up pd =>
        cases pd with
        | adam => exact True.intro
        | eve => exact True.intro
        | divine =>
          cases s with
          | up sd =>
            change sd = encode .divine at hRep
            cases hRep
            exact hImg
        | unscoped =>
          cases s with
          | up sd =>
            change sd = encode .unscoped at hRep
            cases hRep
            exact hImg)

/-! ## Axiom audits (zero axioms required) -/

/-- info: 'TheoLib.Scripture.ImagoDeiCreation.biblical_imago_dei_creation_holds' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Scripture.ImagoDeiCreation.biblical_imago_dei_creation_holds

/-- info: 'TheoLib.Anthropology.created_human_bears_imago_dei' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Anthropology.created_human_bears_imago_dei

/-- info: 'TheoLib.Anthropology.created_human_bears_imago_dei_of_biblical_premise' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Anthropology.created_human_bears_imago_dei_of_biblical_premise

/-- info: 'TheoLib.Anthropology.created_humanity_bears_imago_dei_of_biblical_premise' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Anthropology.created_humanity_bears_imago_dei_of_biblical_premise

/-- info: 'TheoLib.Tests.ImagoDeiCreation.provenance_affirmed' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiCreation.provenance_affirmed

/-- info: 'TheoLib.Tests.ImagoDeiCreation.r1_exposed' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiCreation.r1_exposed

/-- info: 'TheoLib.Tests.ImagoDeiCreation.r2_adam' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiCreation.r2_adam

/-- info: 'TheoLib.Tests.ImagoDeiCreation.r3_adam' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiCreation.r3_adam

/-- info: 'TheoLib.Tests.ImagoDeiCreation.r3_eve' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiCreation.r3_eve

/-- info: 'TheoLib.Tests.ImagoDeiCreation.r4_law' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiCreation.r4_law

/-- info: 'TheoLib.Tests.ImagoDeiCreation.positive_distinctness' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiCreation.positive_distinctness

/-- info: 'TheoLib.Tests.ImagoDeiCreation.attributed_without_premise' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiCreation.attributed_without_premise

/-- info: 'TheoLib.Tests.ImagoDeiCreation.reflection_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiCreation.reflection_indispensable

/-- info: 'TheoLib.Tests.ImagoDeiCreation.preservation_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiCreation.preservation_indispensable

/-- info: 'TheoLib.Tests.ImagoDeiCreation.joint_witness_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiCreation.joint_witness_indispensable

/-- info: 'TheoLib.Tests.ImagoDeiCreation.human_nature_alone_insufficient' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiCreation.human_nature_alone_insufficient

/-- info: 'TheoLib.Tests.ImagoDeiCreation.divine_distinction' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiCreation.divine_distinction

/-- info: 'TheoLib.Tests.ImagoDeiCreation.separated_from_b_and_c' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiCreation.separated_from_b_and_c

/-- info: 'TheoLib.Tests.ImagoDeiCreation.non_unique_witnesses_work' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiCreation.non_unique_witnesses_work

/-- info: 'TheoLib.Tests.ImagoDeiCreation.empty_vacuous_and_no_existence' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiCreation.empty_vacuous_and_no_existence

/-- info: 'TheoLib.Tests.ImagoDeiCreation.empty_scope_vacuous' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiCreation.empty_scope_vacuous

/-- info: 'TheoLib.Tests.ImagoDeiCreation.independent_universes' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiCreation.independent_universes

end TheoLib.Tests.ImagoDeiCreation
