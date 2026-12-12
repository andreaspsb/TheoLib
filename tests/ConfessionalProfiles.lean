import TheoLib.Profiles
import TheoLib.Prolegomena.ScriptureRepresentation

/-!
# Partial confessional profile controls

The people and policies are artificial. Local choices of belief are not universal
claims about children. Countermodels delimit the formal records, not the sources.
-/

open TheoLib.Profiles

namespace TheoLib.Tests.ConfessionalProfiles

inductive Person where
  | professor
  | child
  | believerOnly
  | outsider

def ontology : Ontology where
  Person := Person
  Nature := Empty
  hasNature _ _ := False
  isDivineNature _ := False
  isHumanNature _ := False

def facts : BaptismContext ontology where
  professesFaithAndObedience
    | .professor => True
    | .child => False
    | .believerOnly => False
    | .outsider => False
  isInfant
    | .professor => False
    | .child => True
    | .believerOnly => False
    | .outsider => True
  hasBelievingParent
    | .professor => False
    | .child => True
    | .believerOnly => False
    | .outsider => False
  believesInChrist
    | .professor => True
    | .child => False
    | .believerOnly => True
    | .outsider => False

def westminsterPolicy : ontology.Person → Prop
  | .professor => True
  | .child => True
  | .believerOnly => False
  | .outsider => False

def bfmPolicy : ontology.Person → Prop
  | .professor => True
  | .child => False
  | .believerOnly => True
  | .outsider => False

theorem westminster_profile : Westminster.BaptismRecipients facts westminsterPolicy where
  professors p hp := by
    cases p <;> first | exact True.intro | exact False.elim hp
  infantsOfBelievers p hi hp := by
    cases p with
    | professor => exact True.intro
    | child => exact True.intro
    | believerOnly => exact False.elim hi
    | outsider => exact False.elim hp

theorem bfm_profile : Bfm2000.BaptismRecipients facts bfmPolicy where
  requiresBelief p hp := by
    cases p <;> first | exact True.intro | exact False.elim hp

theorem westminster_professor_admitted : westminsterPolicy .professor :=
  Westminster.admissible_of_profession facts westminsterPolicy
    westminster_profile .professor True.intro

theorem westminster_infant_admitted : westminsterPolicy .child :=
  Westminster.admissible_of_infant_and_believing_parent facts westminsterPolicy
    westminster_profile .child True.intro True.intro

theorem bfm_nonbeliever_not_admitted : ¬ bfmPolicy .child :=
  Bfm2000.not_admissible_of_not_believing facts bfmPolicy bfm_profile .child (fun h => h)

theorem positive_recipients :
    (∃ p, westminsterPolicy p) ∧ (∃ p, bfmPolicy p) :=
  ⟨⟨.professor, westminster_professor_admitted⟩, ⟨.professor, True.intro⟩⟩

theorem same_facts_different_policies : westminsterPolicy .child ∧ ¬ bfmPolicy .child :=
  Comparison.admissibility_differs facts westminsterPolicy bfmPolicy
    westminster_profile bfm_profile .child True.intro True.intro (fun h => h)

theorem disagreement_refutes_local_equivalence :
    ¬ (westminsterPolicy .child ↔ bfmPolicy .child) := by
  intro h
  exact same_facts_different_policies.2 (h.mp same_facts_different_policies.1)

/-- Change the child's belief, keeping the remaining facts fixed. -/
def believingChild : BaptismContext ontology :=
  { facts with believesInChrist := fun p =>
      match p with
      | .professor => True
      | .child => True
      | .believerOnly => True
      | .outsider => False }

theorem believing_child_compatible :
    Westminster.BaptismRecipients believingChild westminsterPolicy ∧
      Bfm2000.BaptismRecipients believingChild westminsterPolicy ∧
      believingChild.isInfant .child ∧ believingChild.believesInChrist .child ∧
      westminsterPolicy .child := by
  have hW : Westminster.BaptismRecipients believingChild westminsterPolicy :=
    ⟨westminster_profile.professors, westminster_profile.infantsOfBelievers⟩
  have hB : Bfm2000.BaptismRecipients believingChild westminsterPolicy := by
    constructor
    intro p hp
    cases p <;> first | exact True.intro | exact False.elim hp
  exact ⟨hW, hB, True.intro, True.intro, True.intro⟩

theorem recipient_facts_not_identified :
    facts.hasBelievingParent .child ∧ ¬ facts.believesInChrist .child ∧
      facts.believesInChrist .believerOnly ∧ ¬ facts.professesFaithAndObedience .believerOnly ∧
      facts.isInfant .outsider ∧ ¬ facts.hasBelievingParent .outsider :=
  ⟨True.intro, (fun h => h), True.intro, (fun h => h), True.intro, (fun h => h)⟩

def restrictivePolicy : ontology.Person → Prop
  | .professor => True
  | .child => False
  | .believerOnly => False
  | .outsider => False

/-- This is a limit of the chosen partial record, not a denial attributed to BFM. -/
theorem bfm_faith_not_sufficient_in_partial_record :
    Bfm2000.BaptismRecipients facts restrictivePolicy ∧
      facts.believesInChrist .believerOnly ∧ ¬ restrictivePolicy .believerOnly := by
  have hB : Bfm2000.BaptismRecipients facts restrictivePolicy := by
    constructor
    intro p hp
    cases p <;> first | exact True.intro | exact False.elim hp
  exact ⟨hB, True.intro, fun h => h⟩

def acceptAll (_ : ontology.Person) : Prop := True

/-- This countermodel does not describe a Westminster church's actual policy. -/
theorem westminster_exhaustivity_not_in_partial_record :
    Westminster.BaptismRecipients facts acceptAll ∧ acceptAll .outsider ∧
      ¬ (facts.professesFaithAndObedience .outsider ∨
        (facts.isInfant .outsider ∧ facts.hasBelievingParent .outsider)) := by
  refine ⟨⟨fun _ _ => True.intro, fun _ _ _ => True.intro⟩, True.intro, ?_⟩
  intro h
  cases h with
  | inl hp => exact hp
  | inr hp => exact hp.2

def rejectAll (_ : ontology.Person) : Prop := False

theorem westminster_profile_not_automatic :
    ¬ Westminster.BaptismRecipients facts rejectAll := by
  intro h
  exact h.professors .professor True.intro

theorem bfm_profile_not_automatic : ¬ Bfm2000.BaptismRecipients facts acceptAll := by
  intro h
  exact h.requiresBelief .outsider True.intro

theorem infant_alone_does_not_force_admission :
    facts.isInfant .outsider ∧ ¬ westminsterPolicy .outsider :=
  ⟨True.intro, fun h => h⟩

/-! Audit the conditional results and the model controls. -/

/-- info: 'TheoLib.Profiles.Westminster.admissible_of_profession' does not depend on any axioms -/
#guard_msgs in
#print axioms Westminster.admissible_of_profession

/-- info: 'TheoLib.Profiles.Westminster.admissible_of_infant_and_believing_parent' does not depend on any axioms -/
#guard_msgs in
#print axioms Westminster.admissible_of_infant_and_believing_parent

/-- info: 'TheoLib.Profiles.Bfm2000.not_admissible_of_not_believing' does not depend on any axioms -/
#guard_msgs in
#print axioms Bfm2000.not_admissible_of_not_believing

/-- info: 'TheoLib.Profiles.Comparison.admissibility_differs' does not depend on any axioms -/
#guard_msgs in
#print axioms Comparison.admissibility_differs

/-- info: 'TheoLib.Tests.ConfessionalProfiles.westminster_profile' does not depend on any axioms -/
#guard_msgs in
#print axioms westminster_profile

/-- info: 'TheoLib.Tests.ConfessionalProfiles.bfm_profile' does not depend on any axioms -/
#guard_msgs in
#print axioms bfm_profile

/-- info: 'TheoLib.Tests.ConfessionalProfiles.westminster_professor_admitted' does not depend on any axioms -/
#guard_msgs in
#print axioms westminster_professor_admitted

/-- info: 'TheoLib.Tests.ConfessionalProfiles.westminster_infant_admitted' does not depend on any axioms -/
#guard_msgs in
#print axioms westminster_infant_admitted

/-- info: 'TheoLib.Tests.ConfessionalProfiles.bfm_nonbeliever_not_admitted' does not depend on any axioms -/
#guard_msgs in
#print axioms bfm_nonbeliever_not_admitted

/-- info: 'TheoLib.Tests.ConfessionalProfiles.positive_recipients' does not depend on any axioms -/
#guard_msgs in
#print axioms positive_recipients

/-- info: 'TheoLib.Tests.ConfessionalProfiles.same_facts_different_policies' does not depend on any axioms -/
#guard_msgs in
#print axioms same_facts_different_policies

/-- info: 'TheoLib.Tests.ConfessionalProfiles.disagreement_refutes_local_equivalence' does not depend on any axioms -/
#guard_msgs in
#print axioms disagreement_refutes_local_equivalence

/-- info: 'TheoLib.Tests.ConfessionalProfiles.believing_child_compatible' does not depend on any axioms -/
#guard_msgs in
#print axioms believing_child_compatible

/-- info: 'TheoLib.Tests.ConfessionalProfiles.recipient_facts_not_identified' does not depend on any axioms -/
#guard_msgs in
#print axioms recipient_facts_not_identified

/-- info: 'TheoLib.Tests.ConfessionalProfiles.bfm_faith_not_sufficient_in_partial_record' does not depend on any axioms -/
#guard_msgs in
#print axioms bfm_faith_not_sufficient_in_partial_record

/-- info: 'TheoLib.Tests.ConfessionalProfiles.westminster_exhaustivity_not_in_partial_record' does not depend on any axioms -/
#guard_msgs in
#print axioms westminster_exhaustivity_not_in_partial_record

/-- info: 'TheoLib.Tests.ConfessionalProfiles.westminster_profile_not_automatic' does not depend on any axioms -/
#guard_msgs in
#print axioms westminster_profile_not_automatic

/-- info: 'TheoLib.Tests.ConfessionalProfiles.bfm_profile_not_automatic' does not depend on any axioms -/
#guard_msgs in
#print axioms bfm_profile_not_automatic

/-- info: 'TheoLib.Tests.ConfessionalProfiles.infant_alone_does_not_force_admission' does not depend on any axioms -/
#guard_msgs in
#print axioms infant_alone_does_not_force_admission

end TheoLib.Tests.ConfessionalProfiles


namespace TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity

open TheoLib.Prolegomena

def source : ScriptureModel where
  Claim := Unit
  meaning _ := True
  affirmed _ := True

def faithfulCopy : ScriptureModel where
  Claim := Bool
  meaning _ := True
  affirmed _ := True

def badCopy : ScriptureModel where
  Claim := Unit
  meaning _ := False
  affirmed _ := True

theorem source_truth : ScriptureTruthfulness source := ⟨fun _ _ => True.intro⟩
theorem bfm_profile : Bfm2000.ScriptureVeracity source := ⟨source_truth⟩

theorem bfm_old_api : source.meaning () :=
  affirmed_claim_holds source bfm_profile.truthfulness () True.intro

def corresponds (_ : faithfulCopy.Claim) (_ : source.Claim) : Prop := True

theorem coverage : ∀ t, faithfulCopy.affirmed t → ∃ s, source.affirmed s ∧ corresponds t s :=
  fun _ _ => ⟨(), True.intro, True.intro⟩

theorem meaning_transport : ∀ t s, faithfulCopy.affirmed t → source.affirmed s →
    corresponds t s → source.meaning s → faithfulCopy.meaning t :=
  fun _ _ _ _ _ _ => True.intro

theorem bfm_additional_transport : ScriptureTruthfulness faithfulCopy :=
  scripture_truthfulness_of_representation source faithfulCopy corresponds bfm_profile.truthfulness
    coverage meaning_transport

theorem bfm_not_automatic : ¬ Bfm2000.ScriptureVeracity badCopy :=
  fun h => h.truthfulness.sound () True.intro

theorem bfm_not_arbitrary_destination :
    Bfm2000.ScriptureVeracity source ∧ ¬ ScriptureTruthfulness badCopy :=
  ⟨bfm_profile, fun h => h.sound () True.intro⟩

inductive Text where
  | original | faithful | bad

def context : Ag2015.OriginalScriptureContext where
  Text := Text
  scripture
    | .original => source
    | .faithful => faithfulCopy
    | .bad => badCopy
  isOriginal
    | .original => True
    | .faithful | .bad => False

theorem ag_profile : Ag2015.OriginalScriptureVeracity context where
  originalsTruthful text ho := by
    cases text with
    | original => exact source_truth
    | faithful | bad => exact False.elim ho

theorem selected_original : ScriptureTruthfulness (context.scripture .original) :=
  Ag2015.original_scripture_truthfulness context ag_profile .original True.intro

theorem original_claim : (context.scripture .original).meaning () :=
  affirmed_claim_holds (context.scripture .original) selected_original () True.intro

theorem faithful_destination :
    ScriptureTruthfulness (context.scripture .faithful) ∧ ¬ context.isOriginal .faithful :=
  ⟨scripture_truthfulness_of_representation (context.scripture .original)
      (context.scripture .faithful) corresponds selected_original coverage meaning_transport,
    fun h => h⟩

theorem ag_not_all_texts :
    Ag2015.OriginalScriptureVeracity context ∧ ¬ context.isOriginal .bad ∧
    ¬ ScriptureTruthfulness (context.scripture .bad) :=
  ⟨ag_profile, (fun h => h), fun h => h.sound () True.intro⟩

def allOriginal : Ag2015.OriginalScriptureContext :=
  { context with isOriginal := fun _ => True }

theorem classification_not_veracity :
    allOriginal.isOriginal .bad ∧ ¬ Ag2015.OriginalScriptureVeracity allOriginal :=
  ⟨True.intro, fun h => (h.originalsTruthful .bad True.intro).sound () True.intro⟩

def noOriginal : Ag2015.OriginalScriptureContext :=
  { context with isOriginal := fun _ => False }

theorem no_original_vacuity :
    Ag2015.OriginalScriptureVeracity noOriginal ∧ ¬ (∃ t, noOriginal.isOriginal t) :=
  ⟨⟨fun _ ho => False.elim ho⟩, fun ⟨_, ho⟩ => ho⟩

def emptyContext : Ag2015.OriginalScriptureContext where
  Text := Empty
  scripture text := nomatch text
  isOriginal text := nomatch text

theorem empty_text_vacuity :
    Ag2015.OriginalScriptureVeracity emptyContext ∧ ¬ (∃ _ : emptyContext.Text, True) :=
  ⟨⟨fun text => nomatch text⟩, fun ⟨text, _⟩ => nomatch text⟩

def quiet : ScriptureModel := { badCopy with affirmed := fun _ => False }

theorem no_assertions_bfm_vacuity : Bfm2000.ScriptureVeracity quiet ∧ ¬ quiet.meaning () :=
  ⟨⟨⟨fun _ hc => False.elim hc⟩⟩, fun h => h⟩

universe u v

theorem generic_original (C : Ag2015.OriginalScriptureContext.{u, v})
    (h : Ag2015.OriginalScriptureVeracity C) (text : C.Text) (ho : C.isOriginal text) :
    ScriptureTruthfulness (C.scripture text) :=
  Ag2015.original_scripture_truthfulness C h text ho

end TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity

/-- info: 'TheoLib.Profiles.Ag2015.original_scripture_truthfulness' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Profiles.Ag2015.original_scripture_truthfulness

/-- info: 'TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.source_truth' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.source_truth

/-- info: 'TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.bfm_profile' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.bfm_profile

/-- info: 'TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.bfm_old_api' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.bfm_old_api

/-- info: 'TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.coverage' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.coverage

/-- info: 'TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.meaning_transport' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.meaning_transport

/-- info: 'TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.bfm_additional_transport' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.bfm_additional_transport

/-- info: 'TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.bfm_not_automatic' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.bfm_not_automatic

/-- info: 'TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.bfm_not_arbitrary_destination' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.bfm_not_arbitrary_destination

/-- info: 'TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.ag_profile' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.ag_profile

/-- info: 'TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.selected_original' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.selected_original

/-- info: 'TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.original_claim' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.original_claim

/-- info: 'TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.faithful_destination' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.faithful_destination

/-- info: 'TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.ag_not_all_texts' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.ag_not_all_texts

/-- info: 'TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.classification_not_veracity' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.classification_not_veracity

/-- info: 'TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.no_original_vacuity' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.no_original_vacuity

/-- info: 'TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.empty_text_vacuity' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.empty_text_vacuity

/-- info: 'TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.no_assertions_bfm_vacuity' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.no_assertions_bfm_vacuity

/-- info: 'TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.generic_original' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity.generic_original
