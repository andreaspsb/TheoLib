import TheoLib.Anthropology.BiblicalImagoDeiEthics

/-!
Synthetic constructive models auditing Candidate C (Option 1: independent
C1a, C1b and C2) and distinct meanings for `PB-ID3` and `PB-ID4`.
Inadequate models test logical necessity, not ethical endorsement.
-/

set_option autoImplicit false

open TheoLib
open TheoLib.Scripture.ImagoDeiEthics
open TheoLib.Anthropology

namespace TheoLib.Tests.ImagoDeiEthics

/-! ## Shared positive model -/

inductive SourceSubject where
  | alice | bob | nonImage | extraWitness

inductive TargetPerson where
  | alice | bob | divine | unflaggedHuman

inductive TargetNature where
  | human | divine

def hasTargetNature : TargetPerson → TargetNature → Prop
  | .alice, .human => True
  | .alice, .divine => False
  | .bob, .human => True
  | .bob, .divine => False
  | .divine, .human => False
  | .divine, .divine => True
  | .unflaggedHuman, .human => True
  | .unflaggedHuman, .divine => False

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

def srcImage : SourceSubject → Prop
  | .alice => True
  | .bob => True
  | .nonImage => False
  | .extraWitness => True

def source : ImagoDeiEthicsContext where
  Subject := SourceSubject
  bearsImageOfGod := srcImage
  unjustKillingProhibited := srcImage
  cursingProhibited := srcImage

def tgtImage : TargetPerson → Prop
  | .alice => True
  | .bob => True
  | .divine => False
  | .unflaggedHuman => False

def model : ImagoDeiEthicsModel ont where
  bearsImageOfGod := tgtImage
  unjustKillingProhibited := tgtImage
  cursingProhibited := tgtImage
  hasInherentDignity := tgtImage

def encode : TargetPerson → SourceSubject
  | .alice => .alice
  | .bob => .bob
  | .divine => .nonImage
  | .unflaggedHuman => .nonImage

def rep : ImagoDeiEthicsRepresentation source model where
  represents := fun p s => s = encode p

/-! ## 1. Provenance, distinct identifiers and non-equivalent meanings -/

theorem identifiers_distinct :
    Claim.unjustKillingProhibitedGenesis96 ≠ Claim.cursingProhibitedJames39 := by
  intro h
  cases h

theorem provenance_affirmed (q : Claim) : (scripture source).affirmed q :=
  True.intro

theorem source_premise (q : Claim) : BiblicalImagoDeiEthics source q := by
  cases q
  · exact ⟨fun _ h => h⟩
  · exact ⟨fun _ h => h⟩

theorem r1_gen96 : (scripture source).meaning .unjustKillingProhibitedGenesis96 :=
  biblical_imago_dei_ethics_holds source .unjustKillingProhibitedGenesis96
    (source_premise .unjustKillingProhibitedGenesis96)

theorem r1_jas39 : (scripture source).meaning .cursingProhibitedJames39 :=
  biblical_imago_dei_ethics_holds source .cursingProhibitedJames39
    (source_premise .cursingProhibitedJames39)

def onlyKillingSource : ImagoDeiEthicsContext where
  Subject := SourceSubject
  bearsImageOfGod := srcImage
  unjustKillingProhibited := srcImage
  cursingProhibited := fun _ => False

theorem pb3_without_pb4 :
    BiblicalImagoDeiEthics onlyKillingSource .unjustKillingProhibitedGenesis96 ∧
    ¬ BiblicalImagoDeiEthics onlyKillingSource .cursingProhibitedJames39 :=
  ⟨⟨fun _ h => h⟩, fun h => h.holds .alice True.intro⟩

def onlyCursingSource : ImagoDeiEthicsContext where
  Subject := SourceSubject
  bearsImageOfGod := srcImage
  unjustKillingProhibited := fun _ => False
  cursingProhibited := srcImage

theorem pb4_without_pb3 :
    BiblicalImagoDeiEthics onlyCursingSource .cursingProhibitedJames39 ∧
    ¬ BiblicalImagoDeiEthics onlyCursingSource .unjustKillingProhibitedGenesis96 :=
  ⟨⟨fun _ h => h⟩, fun h => h.holds .alice True.intro⟩

/-! ## 2. Non-empty positive model and R2-R6 -/

theorem positive_reflection :
    ∀ p : ont.Person, ont.HasHumanNature p → model.bearsImageOfGod p →
      ∃ s : source.Subject, source.bearsImageOfGod s ∧ rep.represents p s := by
  intro p _ hImage
  cases p
  · exact ⟨.alice, True.intro, rfl⟩
  · exact ⟨.bob, True.intro, rfl⟩
  · cases hImage
  · cases hImage

theorem positive_preservation :
    ∀ p : ont.Person, ∀ s : source.Subject,
      rep.represents p s → source.unjustKillingProhibited s → model.unjustKillingProhibited p := by
  intro p s hRep hNorm
  cases p <;> cases hRep <;> exact hNorm

theorem positive_cursing_preservation :
    ∀ p : ont.Person, ∀ s : source.Subject,
      rep.represents p s → source.cursingProhibited s → model.cursingProhibited p :=
  positive_preservation

theorem r5_c1a : ImagoDeiGroundsUnjustKillingProhibition model :=
  unjust_killing_prohibition_of_genesis96
    source model rep (source_premise .unjustKillingProhibitedGenesis96)
    positive_reflection positive_preservation

theorem r6_c1b : ImagoDeiGroundsCursingProhibition model :=
  cursing_prohibition_of_james39
    source model rep (source_premise .cursingProhibitedJames39)
    positive_reflection positive_cursing_preservation

theorem positive_c2 : ImagoDeiGroundsInherentDignity model :=
  ⟨fun _ _ h => h⟩

theorem r2_alice : model.unjustKillingProhibited .alice :=
  unjust_killing_prohibited_of_imago_dei
    model r5_c1a .alice ⟨.human, True.intro, True.intro⟩ True.intro

theorem r3_bob : model.cursingProhibited .bob :=
  cursing_prohibited_of_imago_dei
    model r6_c1b .bob ⟨.human, True.intro, True.intro⟩ True.intro

theorem r4_alice : model.hasInherentDignity .alice :=
  inherent_dignity_of_imago_dei
    model positive_c2 .alice ⟨.human, True.intro, True.intro⟩ True.intro

theorem positive_distinctness :
    TargetPerson.alice ≠ TargetPerson.bob ∧
    ont.IsDivinePerson .divine ∧ ¬ ont.HasHumanNature .divine ∧
    ont.HasHumanNature .unflaggedHuman ∧ ¬ model.bearsImageOfGod .unflaggedHuman := by
  refine ⟨(by intro h; cases h),
    ⟨.divine, True.intro, True.intro⟩,
    ?_,
    ⟨.human, True.intro, True.intro⟩,
    (fun h => h)⟩
  intro ⟨n, hn, hh⟩
  cases n
  · exact hn
  · exact hh

/-! ## 3. Mutual independence of C1a, C1b and C2 -/

def onlyC1aModel : ImagoDeiEthicsModel ont where
  bearsImageOfGod := tgtImage
  unjustKillingProhibited := tgtImage
  cursingProhibited := fun _ => False
  hasInherentDignity := fun _ => False

theorem only_c1a_holds :
    ImagoDeiGroundsUnjustKillingProhibition onlyC1aModel ∧
    ¬ ImagoDeiGroundsCursingProhibition onlyC1aModel ∧
    ¬ ImagoDeiGroundsInherentDignity onlyC1aModel :=
  ⟨⟨fun _ _ h => h⟩,
   fun h => h.prohibitsCursing .alice ⟨.human, True.intro, True.intro⟩ True.intro,
   fun h => h.grantsDignity .alice ⟨.human, True.intro, True.intro⟩ True.intro⟩

def onlyC1bModel : ImagoDeiEthicsModel ont where
  bearsImageOfGod := tgtImage
  unjustKillingProhibited := fun _ => False
  cursingProhibited := tgtImage
  hasInherentDignity := fun _ => False

theorem only_c1b_holds :
    ImagoDeiGroundsCursingProhibition onlyC1bModel ∧
    ¬ ImagoDeiGroundsUnjustKillingProhibition onlyC1bModel ∧
    ¬ ImagoDeiGroundsInherentDignity onlyC1bModel :=
  ⟨⟨fun _ _ h => h⟩,
   fun h => h.prohibitsUnjustKilling .alice ⟨.human, True.intro, True.intro⟩ True.intro,
   fun h => h.grantsDignity .alice ⟨.human, True.intro, True.intro⟩ True.intro⟩

def onlyC2Model : ImagoDeiEthicsModel ont where
  bearsImageOfGod := tgtImage
  unjustKillingProhibited := fun _ => False
  cursingProhibited := fun _ => False
  hasInherentDignity := tgtImage

theorem only_c2_holds :
    ImagoDeiGroundsInherentDignity onlyC2Model ∧
    ¬ ImagoDeiGroundsUnjustKillingProhibition onlyC2Model ∧
    ¬ ImagoDeiGroundsCursingProhibition onlyC2Model :=
  ⟨⟨fun _ _ h => h⟩,
   fun h => h.prohibitsUnjustKilling .alice ⟨.human, True.intro, True.intro⟩ True.intro,
   fun h => h.prohibitsCursing .alice ⟨.human, True.intro, True.intro⟩ True.intro⟩

def c1abWithoutC2Model : ImagoDeiEthicsModel ont where
  bearsImageOfGod := tgtImage
  unjustKillingProhibited := tgtImage
  cursingProhibited := tgtImage
  hasInherentDignity := fun _ => False

theorem c1ab_without_c2 :
    ImagoDeiGroundsUnjustKillingProhibition c1abWithoutC2Model ∧
    ImagoDeiGroundsCursingProhibition c1abWithoutC2Model ∧
    ¬ ImagoDeiGroundsInherentDignity c1abWithoutC2Model :=
  ⟨⟨fun _ _ h => h⟩,
   ⟨fun _ _ h => h⟩,
   fun h => h.grantsDignity .alice ⟨.human, True.intro, True.intro⟩ True.intro⟩

/-! ## 4. Ontology alone does not derive ethics -/

def bareEthicsModel : ImagoDeiEthicsModel ont where
  bearsImageOfGod := tgtImage
  unjustKillingProhibited := fun _ => False
  cursingProhibited := fun _ => False
  hasInherentDignity := fun _ => False

theorem ontology_alone_insufficient :
    ont.HasHumanNature .alice ∧ bareEthicsModel.bearsImageOfGod .alice ∧
    ¬ bareEthicsModel.unjustKillingProhibited .alice ∧
    ¬ bareEthicsModel.cursingProhibited .alice ∧
    ¬ bareEthicsModel.hasInherentDignity .alice :=
  ⟨⟨.human, True.intro, True.intro⟩, True.intro, fun h => h, fun h => h, fun h => h⟩

/-! ## 5. Indispensability of premises, reflection, preservation and joint witness -/

def noNormSource : ImagoDeiEthicsContext where
  Subject := SourceSubject
  bearsImageOfGod := srcImage
  unjustKillingProhibited := fun _ => False
  cursingProhibited := fun _ => False

def noNormRep : ImagoDeiEthicsRepresentation noNormSource bareEthicsModel where
  represents := fun p s => s = encode p

theorem premise_indispensable :
    (scripture noNormSource).affirmed .unjustKillingProhibitedGenesis96 ∧
    (scripture noNormSource).affirmed .cursingProhibitedJames39 ∧
    ¬ BiblicalImagoDeiEthics noNormSource .unjustKillingProhibitedGenesis96 ∧
    ¬ BiblicalImagoDeiEthics noNormSource .cursingProhibitedJames39 ∧
    ¬ ImagoDeiGroundsUnjustKillingProhibition bareEthicsModel ∧
    ¬ ImagoDeiGroundsCursingProhibition bareEthicsModel :=
  ⟨True.intro, True.intro,
   fun h => h.holds .alice True.intro,
   fun h => h.holds .alice True.intro,
   fun h => h.prohibitsUnjustKilling .alice ⟨.human, True.intro, True.intro⟩ True.intro,
   fun h => h.prohibitsCursing .alice ⟨.human, True.intro, True.intro⟩ True.intro⟩

def brokenRep : ImagoDeiEthicsRepresentation source bareEthicsModel where
  represents := fun _ _ => False

theorem reflection_indispensable :
    BiblicalImagoDeiEthics source .unjustKillingProhibitedGenesis96 ∧
    ¬ (∀ p : ont.Person, ont.HasHumanNature p → bareEthicsModel.bearsImageOfGod p →
      ∃ s : source.Subject, source.bearsImageOfGod s ∧ brokenRep.represents p s) ∧
    ¬ ImagoDeiGroundsUnjustKillingProhibition bareEthicsModel :=
  ⟨source_premise .unjustKillingProhibitedGenesis96,
   fun h => by
     obtain ⟨_, _, hr⟩ := h .alice ⟨.human, True.intro, True.intro⟩ True.intro
     exact hr,
   fun h => h.prohibitsUnjustKilling .alice ⟨.human, True.intro, True.intro⟩ True.intro⟩

def dropPreservationRep : ImagoDeiEthicsRepresentation source bareEthicsModel where
  represents := fun p s => s = encode p

theorem preservation_indispensable :
    BiblicalImagoDeiEthics source .unjustKillingProhibitedGenesis96 ∧
    BiblicalImagoDeiEthics source .cursingProhibitedJames39 ∧
    ¬ (∀ p : ont.Person, ∀ s : source.Subject,
      dropPreservationRep.represents p s → source.unjustKillingProhibited s →
        bareEthicsModel.unjustKillingProhibited p) ∧
    ¬ (∀ p : ont.Person, ∀ s : source.Subject,
      dropPreservationRep.represents p s → source.cursingProhibited s →
        bareEthicsModel.cursingProhibited p) :=
  ⟨source_premise .unjustKillingProhibitedGenesis96,
   source_premise .cursingProhibitedJames39,
   fun h => h .alice .alice rfl True.intro,
   fun h => h .alice .alice rfl True.intro⟩

def splitRep : ImagoDeiEthicsRepresentation source bareEthicsModel where
  represents := fun p s => p = .alice ∧ s = .nonImage

theorem joint_witness_indispensable :
    (∃ s : source.Subject, source.bearsImageOfGod s) ∧
    (∃ s : source.Subject, splitRep.represents .alice s) ∧
    ¬ (∃ s : source.Subject, source.bearsImageOfGod s ∧ splitRep.represents .alice s) ∧
    ¬ ImagoDeiGroundsUnjustKillingProhibition bareEthicsModel :=
  ⟨⟨.alice, True.intro⟩,
   ⟨.nonImage, ⟨rfl, rfl⟩⟩,
   fun ⟨_, hsImg, _, hsNonImg⟩ => by
     cases hsNonImg
     exact hsImg,
   fun h => h.prohibitsUnjustKilling .alice ⟨.human, True.intro, True.intro⟩ True.intro⟩

/-! ## 6. Divine distinction and excluded scope (capital punishment, atonement scope) -/

def auxEndorsesCapitalPunishment : TargetPerson → Prop := fun _ => False
def auxRequiresAtonementScope : TargetPerson → Prop := fun _ => False

theorem excluded_scope_independent :
    ImagoDeiGroundsUnjustKillingProhibition model ∧
    ImagoDeiGroundsCursingProhibition model ∧
    ImagoDeiGroundsInherentDignity model ∧
    ont.IsDivinePerson .divine ∧
    ¬ model.unjustKillingProhibited .divine ∧
    ¬ auxEndorsesCapitalPunishment .alice ∧
    ¬ auxRequiresAtonementScope .alice :=
  ⟨r5_c1a, r6_c1b, positive_c2,
   ⟨.divine, True.intro, True.intro⟩,
   fun h => h, fun h => h, fun h => h⟩

/-! ## 7. Non-unique witnesses, vacuity and independent universes -/

def multiRep : ImagoDeiEthicsRepresentation source model where
  represents := fun p s =>
    (p = .alice ∧ (s = .alice ∨ s = .extraWitness)) ∨
    (p = .bob ∧ s = .bob)

theorem multi_reflection :
    ∀ p : ont.Person, ont.HasHumanNature p → model.bearsImageOfGod p →
      ∃ s : source.Subject, source.bearsImageOfGod s ∧ multiRep.represents p s := by
  intro p _ hImage
  cases p
  · exact ⟨.alice, True.intro, Or.inl ⟨rfl, Or.inl rfl⟩⟩
  · exact ⟨.bob, True.intro, Or.inr ⟨rfl, rfl⟩⟩
  · cases hImage
  · cases hImage

theorem multi_preservation :
    ∀ p : ont.Person, ∀ s : source.Subject,
      multiRep.represents p s → source.unjustKillingProhibited s → model.unjustKillingProhibited p := by
  intro p s hRep hNorm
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
    multiRep.represents .alice .alice ∧
    multiRep.represents .alice .extraWitness ∧
    SourceSubject.alice ≠ SourceSubject.extraWitness ∧
    ImagoDeiGroundsUnjustKillingProhibition model :=
  ⟨Or.inl ⟨rfl, Or.inl rfl⟩,
   Or.inl ⟨rfl, Or.inr rfl⟩,
   (by intro h; cases h),
   unjust_killing_prohibition_of_genesis96
     source model multiRep (source_premise .unjustKillingProhibitedGenesis96)
     multi_reflection multi_preservation⟩

def emptyOnt : Ontology.{0} where
  Person := PEmpty
  Nature := PEmpty
  hasNature := fun p _ => p.elim
  isDivineNature := fun n => n.elim
  isHumanNature := fun n => n.elim

def emptyModel : ImagoDeiEthicsModel emptyOnt where
  bearsImageOfGod := fun p => p.elim
  unjustKillingProhibited := fun p => p.elim
  cursingProhibited := fun p => p.elim
  hasInherentDignity := fun p => p.elim

theorem empty_vacuous :
    ImagoDeiGroundsUnjustKillingProhibition emptyModel ∧
    ImagoDeiGroundsCursingProhibition emptyModel ∧
    ImagoDeiGroundsInherentDignity emptyModel ∧
    ¬ (∃ _ : emptyOnt.Person, True) :=
  ⟨⟨fun p => p.elim⟩, ⟨fun p => p.elim⟩, ⟨fun p => p.elim⟩, fun ⟨p, _⟩ => p.elim⟩

def noImageModel : ImagoDeiEthicsModel ont where
  bearsImageOfGod := fun _ => False
  unjustKillingProhibited := fun _ => False
  cursingProhibited := fun _ => False
  hasInherentDignity := fun _ => False

theorem empty_image_scope_vacuous :
    ImagoDeiGroundsUnjustKillingProhibition noImageModel ∧
    ImagoDeiGroundsCursingProhibition noImageModel ∧
    ImagoDeiGroundsInherentDignity noImageModel ∧
    ¬ (∃ p : ont.Person, noImageModel.bearsImageOfGod p) :=
  ⟨⟨fun _ _ h => h.elim⟩, ⟨fun _ _ h => h.elim⟩, ⟨fun _ _ h => h.elim⟩, fun ⟨_, h⟩ => h⟩

def srcU1 : ImagoDeiEthicsContext.{1} where
  Subject := ULift.{1} SourceSubject
  bearsImageOfGod := fun s => srcImage s.down
  unjustKillingProhibited := fun s => srcImage s.down
  cursingProhibited := fun s => srcImage s.down

def ontU2 : Ontology.{2} where
  Person := ULift.{2} TargetPerson
  Nature := ULift.{2} TargetNature
  hasNature := fun p n => hasTargetNature p.down n.down
  isDivineNature := fun n => isDivineNat n.down
  isHumanNature := fun n => isHumanNat n.down

def modelU2 : ImagoDeiEthicsModel.{2} ontU2 where
  bearsImageOfGod := fun p => tgtImage p.down
  unjustKillingProhibited := fun p => tgtImage p.down
  cursingProhibited := fun p => tgtImage p.down
  hasInherentDignity := fun p => tgtImage p.down

def repU12 : ImagoDeiEthicsRepresentation.{1, 2} srcU1 modelU2 where
  represents := fun p s => s.down = encode p.down

theorem independent_universes :
    ImagoDeiGroundsUnjustKillingProhibition.{2} modelU2 ∧
    ImagoDeiGroundsCursingProhibition.{2} modelU2 :=
  let hRefl : ∀ p : ontU2.Person, ontU2.HasHumanNature p → modelU2.bearsImageOfGod p →
      ∃ s : srcU1.Subject, srcU1.bearsImageOfGod s ∧ repU12.represents p s :=
    fun p _ hImage => by
      cases p with
      | up pd =>
        cases pd with
        | alice => exact ⟨ULift.up .alice, True.intro, rfl⟩
        | bob => exact ⟨ULift.up .bob, True.intro, rfl⟩
        | divine => cases hImage
        | unflaggedHuman => cases hImage
  let hPres : ∀ p : ontU2.Person, ∀ s : srcU1.Subject,
      repU12.represents p s → srcU1.unjustKillingProhibited s → modelU2.unjustKillingProhibited p :=
    fun p s hRep hNorm => by
      cases p with
      | up pd =>
        cases pd with
        | alice => exact True.intro
        | bob => exact True.intro
        | divine =>
          cases s with
          | up sd =>
            change sd = encode .divine at hRep
            cases hRep
            exact hNorm
        | unflaggedHuman =>
          cases s with
          | up sd =>
            change sd = encode .unflaggedHuman at hRep
            cases hRep
            exact hNorm
  ⟨unjust_killing_prohibition_of_genesis96.{1, 2}
      srcU1 modelU2 repU12 ⟨fun _ h => h⟩ hRefl hPres,
   cursing_prohibition_of_james39.{1, 2}
      srcU1 modelU2 repU12 ⟨fun _ h => h⟩ hRefl hPres⟩

/-! ## Axiom audits (zero axioms required) -/

/-- info: 'TheoLib.Scripture.ImagoDeiEthics.biblical_imago_dei_ethics_holds' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Scripture.ImagoDeiEthics.biblical_imago_dei_ethics_holds

/-- info: 'TheoLib.Anthropology.unjust_killing_prohibited_of_imago_dei' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Anthropology.unjust_killing_prohibited_of_imago_dei

/-- info: 'TheoLib.Anthropology.cursing_prohibited_of_imago_dei' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Anthropology.cursing_prohibited_of_imago_dei

/-- info: 'TheoLib.Anthropology.inherent_dignity_of_imago_dei' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Anthropology.inherent_dignity_of_imago_dei

/-- info: 'TheoLib.Anthropology.unjust_killing_prohibition_of_genesis96' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Anthropology.unjust_killing_prohibition_of_genesis96

/-- info: 'TheoLib.Anthropology.cursing_prohibition_of_james39' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Anthropology.cursing_prohibition_of_james39

/-- info: 'TheoLib.Tests.ImagoDeiEthics.identifiers_distinct' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiEthics.identifiers_distinct

/-- info: 'TheoLib.Tests.ImagoDeiEthics.provenance_affirmed' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiEthics.provenance_affirmed

/-- info: 'TheoLib.Tests.ImagoDeiEthics.r1_gen96' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiEthics.r1_gen96

/-- info: 'TheoLib.Tests.ImagoDeiEthics.r1_jas39' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiEthics.r1_jas39

/-- info: 'TheoLib.Tests.ImagoDeiEthics.pb3_without_pb4' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiEthics.pb3_without_pb4

/-- info: 'TheoLib.Tests.ImagoDeiEthics.pb4_without_pb3' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiEthics.pb4_without_pb3

/-- info: 'TheoLib.Tests.ImagoDeiEthics.r2_alice' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiEthics.r2_alice

/-- info: 'TheoLib.Tests.ImagoDeiEthics.r3_bob' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiEthics.r3_bob

/-- info: 'TheoLib.Tests.ImagoDeiEthics.r4_alice' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiEthics.r4_alice

/-- info: 'TheoLib.Tests.ImagoDeiEthics.r5_c1a' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiEthics.r5_c1a

/-- info: 'TheoLib.Tests.ImagoDeiEthics.r6_c1b' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiEthics.r6_c1b

/-- info: 'TheoLib.Tests.ImagoDeiEthics.positive_distinctness' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiEthics.positive_distinctness

/-- info: 'TheoLib.Tests.ImagoDeiEthics.only_c1a_holds' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiEthics.only_c1a_holds

/-- info: 'TheoLib.Tests.ImagoDeiEthics.only_c1b_holds' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiEthics.only_c1b_holds

/-- info: 'TheoLib.Tests.ImagoDeiEthics.only_c2_holds' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiEthics.only_c2_holds

/-- info: 'TheoLib.Tests.ImagoDeiEthics.c1ab_without_c2' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiEthics.c1ab_without_c2

/-- info: 'TheoLib.Tests.ImagoDeiEthics.ontology_alone_insufficient' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiEthics.ontology_alone_insufficient

/-- info: 'TheoLib.Tests.ImagoDeiEthics.premise_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiEthics.premise_indispensable

/-- info: 'TheoLib.Tests.ImagoDeiEthics.reflection_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiEthics.reflection_indispensable

/-- info: 'TheoLib.Tests.ImagoDeiEthics.preservation_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiEthics.preservation_indispensable

/-- info: 'TheoLib.Tests.ImagoDeiEthics.joint_witness_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiEthics.joint_witness_indispensable

/-- info: 'TheoLib.Tests.ImagoDeiEthics.excluded_scope_independent' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiEthics.excluded_scope_independent

/-- info: 'TheoLib.Tests.ImagoDeiEthics.non_unique_witnesses_work' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiEthics.non_unique_witnesses_work

/-- info: 'TheoLib.Tests.ImagoDeiEthics.empty_vacuous' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiEthics.empty_vacuous

/-- info: 'TheoLib.Tests.ImagoDeiEthics.empty_image_scope_vacuous' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiEthics.empty_image_scope_vacuous

/-- info: 'TheoLib.Tests.ImagoDeiEthics.independent_universes' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ImagoDeiEthics.independent_universes

end TheoLib.Tests.ImagoDeiEthics
