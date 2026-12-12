import TheoLib.Examples.Ephesians289

open TheoLib
open TheoLib.Prolegomena
open TheoLib.Examples.Ephesians289

set_option autoImplicit false

namespace TheoLib.Tests.Ephesians289

universe u

def model (scope salvation grace faith ground works : Prop) : SalvationContext where
  Person := Unit
  inScope _ := scope
  saved _ := salvation
  receivedByGrace _ := grace
  receivedThroughFaith _ := faith
  worksAsGroundOfSalvation _ := ground
  performsGoodWorks _ := works

def positive (works : Prop) := model True True True True False works

def bothNecessary : Teaching → Prop
  | .graceThroughFaith | .notWorksAsGround => True
  | .unlinkedControl => False

def noNecessary (_ : Teaching) : Prop := False

def divine (C : SalvationContext) (attribution : Prop) : DivineAffirmationModel (scripture C) where
  affirms _ := attribution

theorem positive_formula (works : Prop) : GraceFaithNotWorks (positive works) :=
  fun _ _ _ => ⟨True.intro, True.intro, fun h => h⟩

theorem sufficiency (C : SalvationContext) :
    SalvationContentSufficiency (teachingContext C bothNecessary)
      (ScripturallyExpressed (scripture C) (teachingLink C bothNecessary)) where
  supportsNecessary t hn := by
    cases t with
    | graceThroughFaith => exact ⟨.graceFaithNotWorks, True.intro, True.intro⟩
    | notWorksAsGround => exact ⟨.graceFaithNotWorks, True.intro, True.intro⟩
    | unlinkedControl => exact False.elim hn

theorem communication (C : SalvationContext) :
    SalvationDivineCommunication (teachingContext C bothNecessary) (scripture C)
      (divine C True) (teachingLink C bothNecessary) where
  communicatesNecessary t hn := by
    cases t with
    | graceThroughFaith => exact ⟨.graceFaithNotWorks, True.intro, True.intro, True.intro⟩
    | notWorksAsGround => exact ⟨.graceFaithNotWorks, True.intro, True.intro, True.intro⟩
    | unlinkedControl => exact False.elim hn

theorem restricted_truth (works : Prop) :
    SalvationCommunicationTruthfulness (teachingContext (positive works) bothNecessary)
      (scripture (positive works)) (divine (positive works) True)
      (teachingLink (positive works) bothNecessary) where
  soundNecessary _ _ hc := by
    obtain ⟨c, hs, hl, hd⟩ := hc
    exact ⟨c, hs, hl, hd, positive_formula works⟩

theorem substantive_case :
    (positive True).inScope () ∧ (positive True).saved () ∧
    bothNecessary .graceThroughFaith ∧ bothNecessary .notWorksAsGround :=
  ⟨True.intro, True.intro, True.intro, True.intro⟩

theorem integrated_grounding :
    ScripturallyExpressed (scripture (positive True))
      (teachingLink (positive True) bothNecessary) .graceThroughFaith :=
  grounding_of_necessary_teaching (positive True) bothNecessary (sufficiency _)
    .graceThroughFaith True.intro

theorem integrated_communication :
    ∃ c, (scripture (positive True)).affirmed c ∧
      (teachingLink (positive True) bothNecessary).expresses c .notWorksAsGround ∧
      (divine (positive True) True).affirms c :=
  communication_of_necessary_teaching (positive True) bothNecessary (divine _ True)
    (communication _) .notWorksAsGround True.intro

theorem integrated_true_witness :
    ∃ c, (scripture (positive True)).affirmed c ∧
      (teachingLink (positive True) bothNecessary).expresses c .graceThroughFaith ∧
      (divine (positive True) True).affirms c ∧ (scripture (positive True)).meaning c :=
  truthful_witness_of_necessary_teaching (positive True) bothNecessary (divine _ True)
    (communication _) (restricted_truth True) .graceThroughFaith True.intro

theorem integrated_grace_faith : GraceThroughFaith (positive True) :=
  meaning_of_necessary_teaching (positive True) bothNecessary (divine _ True)
    (communication _) (restricted_truth True)
    (interpretation_preserves_meaning _ _) .graceThroughFaith True.intro

theorem integrated_not_works : NotWorksAsGround (positive True) :=
  meaning_of_necessary_teaching (positive True) bothNecessary (divine _ True)
    (communication _) (restricted_truth True)
    (interpretation_preserves_meaning _ _) .notWorksAsGround True.intro

theorem person_receives_by_grace_and_faith :
    (positive True).receivedByGrace () ∧ (positive True).receivedThroughFaith () :=
  integrated_grace_faith () True.intro True.intro

theorem person_has_no_works_as_ground : ¬ (positive True).worksAsGroundOfSalvation () :=
  integrated_not_works () True.intro True.intro

theorem unlinked_has_no_grounding (C : SalvationContext) (necessary : Teaching → Prop) :
    ¬ ScripturallyExpressed (scripture C) (teachingLink C necessary) .unlinkedControl :=
  fun ⟨_, _, hl⟩ => hl

theorem equal_meaning_does_not_create_provenance :
    ((teachingContext (positive True) bothNecessary).meaning .graceThroughFaith ↔
      (teachingContext (positive True) bothNecessary).meaning .unlinkedControl) ∧
    ¬ ScripturallyExpressed (scripture (positive True))
      (teachingLink (positive True) bothNecessary) .unlinkedControl :=
  ⟨Iff.rfl, unlinked_has_no_grounding _ _⟩

theorem unlinked_necessity_excluded_only_under_sufficiency
    (C : SalvationContext) (necessary : Teaching → Prop)
    (h : SalvationContentSufficiency (teachingContext C necessary)
      (ScripturallyExpressed (scripture C) (teachingLink C necessary))) :
    ¬ necessary .unlinkedControl :=
  not_necessary_for_salvation_of_unsupported (teachingContext C necessary) _ h
    .unlinkedControl (unlinked_has_no_grounding C necessary)

theorem necessity_is_supplied :
    (teachingContext (positive True) bothNecessary).necessaryForSalvation .graceThroughFaith ∧
    ¬ (teachingContext (positive True) noNecessary).necessaryForSalvation .graceThroughFaith :=
  ⟨True.intro, fun h => h⟩

theorem sufficiency_without_divine_attribution :
    SalvationContentSufficiency (teachingContext (positive True) bothNecessary)
      (ScripturallyExpressed (scripture (positive True))
        (teachingLink (positive True) bothNecessary)) ∧
    ¬ SalvationDivineCommunication (teachingContext (positive True) bothNecessary)
      (scripture (positive True)) (divine (positive True) False)
      (teachingLink (positive True) bothNecessary) := by
  refine ⟨sufficiency _, ?_⟩
  intro h
  obtain ⟨_, _, _, hd⟩ := h.communicatesNecessary .graceThroughFaith True.intro
  exact hd

def falseContext := model True True False True False True

theorem false_context_not_grace_faith : ¬ GraceThroughFaith falseContext :=
  fun h => (h () True.intro True.intro).1

theorem communication_without_truth :
    SalvationDivineCommunication (teachingContext falseContext bothNecessary)
      (scripture falseContext) (divine falseContext True)
      (teachingLink falseContext bothNecessary) ∧
    ¬ SalvationCommunicationTruthfulness (teachingContext falseContext bothNecessary)
      (scripture falseContext) (divine falseContext True)
      (teachingLink falseContext bothNecessary) ∧ ¬ GraceThroughFaith falseContext := by
  refine ⟨communication _, ?_, false_context_not_grace_faith⟩
  intro h
  obtain ⟨_, _, _, _, hm⟩ := h.soundNecessary .graceThroughFaith True.intro
    ⟨.graceFaithNotWorks, True.intro, True.intro, True.intro⟩
  exact (hm () True.intro True.intro).1

theorem opposite_meaning_not_preserved :
    ¬ ((scripture (positive True)).meaning .graceFaithNotWorks →
      ¬ GraceThroughFaith (positive True)) :=
  fun h => h (positive_formula True) integrated_grace_faith

theorem saved_can_perform_good_works :
    GraceFaithNotWorks (positive True) ∧ (positive True).saved () ∧
    (positive True).performsGoodWorks () ∧ ¬ (positive True).worksAsGroundOfSalvation () :=
  ⟨positive_formula True, True.intro, True.intro, fun h => h⟩

theorem selected_formula_does_not_force_good_works :
    GraceFaithNotWorks (positive False) ∧ (positive False).saved () ∧
    ¬ (positive False).performsGoodWorks () :=
  ⟨positive_formula False, True.intro, fun h => h⟩

def mixed : SalvationContext where
  Person := Bool
  inScope _ := True
  saved p := p = false
  receivedByGrace _ := True
  receivedThroughFaith _ := True
  worksAsGroundOfSalvation _ := False
  performsGoodWorks _ := True

theorem faith_does_not_automatically_supply_salvation :
    GraceFaithNotWorks mixed ∧ mixed.saved false ∧ mixed.receivedThroughFaith true ∧
    ¬ mixed.saved true ∧ ¬ (∀ p, mixed.saved p) :=
  ⟨(fun _ _ _ => ⟨True.intro, True.intro, fun h => h⟩), rfl, True.intro,
    (by intro h; cases h), fun h => Bool.noConfusion (h true)⟩

def outside := model False True False False True True

theorem outside_scope_not_automatically_covered :
    GraceFaithNotWorks outside ∧ outside.saved () ∧ ¬ outside.inScope () ∧
    ¬ outside.receivedByGrace () ∧ outside.worksAsGroundOfSalvation () :=
  ⟨(fun _ hp _ => False.elim hp), True.intro, (fun h => h), (fun h => h), True.intro⟩

def noSaved := model True False False False True False

theorem no_saved_vacuity : GraceFaithNotWorks noSaved ∧ ¬ (∃ p, noSaved.saved p) :=
  ⟨(fun _ _ hs => False.elim hs), fun ⟨_, hs⟩ => hs⟩

def emptyContext : SalvationContext where
  Person := Empty
  inScope p := nomatch p
  saved p := nomatch p
  receivedByGrace p := nomatch p
  receivedThroughFaith p := nomatch p
  worksAsGroundOfSalvation p := nomatch p
  performsGoodWorks p := nomatch p

theorem empty_person_domain :
    GraceFaithNotWorks emptyContext ∧ ¬ Nonempty emptyContext.Person :=
  ⟨(fun p => nomatch p), fun ⟨p⟩ => nomatch p⟩

theorem no_necessity_does_not_prove_meaning :
    SalvationDivineCommunication (teachingContext falseContext noNecessary)
      (scripture falseContext) (divine falseContext True)
      (teachingLink falseContext noNecessary) ∧
    SalvationCommunicationTruthfulness (teachingContext falseContext noNecessary)
      (scripture falseContext) (divine falseContext True)
      (teachingLink falseContext noNecessary) ∧ ¬ GraceFaithNotWorks falseContext :=
  ⟨⟨fun _ hn => False.elim hn⟩, ⟨fun _ hn _ => False.elim hn⟩,
    fun h => (h () True.intro True.intro).1⟩

theorem independent_universe (C : SalvationContext.{u}) (necessary : Teaching → Prop)
    (h : GraceFaithNotWorks C) :
    (teachingContext C necessary).meaning .notWorksAsGround :=
  interpretation_preserves_meaning C necessary .graceFaithNotWorks .notWorksAsGround True.intro h

end TheoLib.Tests.Ephesians289


/-- info: 'TheoLib.Examples.Ephesians289.interpretation_preserves_meaning' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Examples.Ephesians289.interpretation_preserves_meaning

/-- info: 'TheoLib.Examples.Ephesians289.grounding_of_necessary_teaching' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Examples.Ephesians289.grounding_of_necessary_teaching

/-- info: 'TheoLib.Examples.Ephesians289.communication_of_necessary_teaching' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Examples.Ephesians289.communication_of_necessary_teaching

/-- info: 'TheoLib.Examples.Ephesians289.truthful_witness_of_necessary_teaching' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Examples.Ephesians289.truthful_witness_of_necessary_teaching

/-- info: 'TheoLib.Examples.Ephesians289.meaning_of_necessary_teaching' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Examples.Ephesians289.meaning_of_necessary_teaching

/-- info: 'TheoLib.Tests.Ephesians289.positive_formula' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians289.positive_formula

/-- info: 'TheoLib.Tests.Ephesians289.sufficiency' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians289.sufficiency

/-- info: 'TheoLib.Tests.Ephesians289.communication' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians289.communication

/-- info: 'TheoLib.Tests.Ephesians289.restricted_truth' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians289.restricted_truth

/-- info: 'TheoLib.Tests.Ephesians289.substantive_case' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians289.substantive_case

/-- info: 'TheoLib.Tests.Ephesians289.integrated_grounding' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians289.integrated_grounding

/-- info: 'TheoLib.Tests.Ephesians289.integrated_communication' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians289.integrated_communication

/-- info: 'TheoLib.Tests.Ephesians289.integrated_true_witness' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians289.integrated_true_witness

/-- info: 'TheoLib.Tests.Ephesians289.integrated_grace_faith' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians289.integrated_grace_faith

/-- info: 'TheoLib.Tests.Ephesians289.integrated_not_works' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians289.integrated_not_works

/-- info: 'TheoLib.Tests.Ephesians289.person_receives_by_grace_and_faith' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians289.person_receives_by_grace_and_faith

/-- info: 'TheoLib.Tests.Ephesians289.person_has_no_works_as_ground' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians289.person_has_no_works_as_ground

/-- info: 'TheoLib.Tests.Ephesians289.unlinked_has_no_grounding' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians289.unlinked_has_no_grounding

/-- info: 'TheoLib.Tests.Ephesians289.equal_meaning_does_not_create_provenance' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians289.equal_meaning_does_not_create_provenance

/-- info: 'TheoLib.Tests.Ephesians289.unlinked_necessity_excluded_only_under_sufficiency' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians289.unlinked_necessity_excluded_only_under_sufficiency

/-- info: 'TheoLib.Tests.Ephesians289.necessity_is_supplied' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians289.necessity_is_supplied

/-- info: 'TheoLib.Tests.Ephesians289.sufficiency_without_divine_attribution' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians289.sufficiency_without_divine_attribution

/-- info: 'TheoLib.Tests.Ephesians289.false_context_not_grace_faith' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians289.false_context_not_grace_faith

/-- info: 'TheoLib.Tests.Ephesians289.communication_without_truth' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians289.communication_without_truth

/-- info: 'TheoLib.Tests.Ephesians289.opposite_meaning_not_preserved' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians289.opposite_meaning_not_preserved

/-- info: 'TheoLib.Tests.Ephesians289.saved_can_perform_good_works' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians289.saved_can_perform_good_works

/-- info: 'TheoLib.Tests.Ephesians289.selected_formula_does_not_force_good_works' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians289.selected_formula_does_not_force_good_works

/-- info: 'TheoLib.Tests.Ephesians289.faith_does_not_automatically_supply_salvation' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians289.faith_does_not_automatically_supply_salvation

/-- info: 'TheoLib.Tests.Ephesians289.outside_scope_not_automatically_covered' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians289.outside_scope_not_automatically_covered

/-- info: 'TheoLib.Tests.Ephesians289.no_saved_vacuity' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians289.no_saved_vacuity

/-- info: 'TheoLib.Tests.Ephesians289.empty_person_domain' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians289.empty_person_domain

/-- info: 'TheoLib.Tests.Ephesians289.no_necessity_does_not_prove_meaning' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians289.no_necessity_does_not_prove_meaning

/-- info: 'TheoLib.Tests.Ephesians289.independent_universe' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.Ephesians289.independent_universe
