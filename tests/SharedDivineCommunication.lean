import TheoLib.Prolegomena.DivineCommunication
import TheoLib.Prolegomena.Clarity

open TheoLib.Prolegomena

namespace TheoLib.Tests.SharedDivineCommunication

universe u v

theorem witness_contract (C : SalvationTeachingContext.{u}) (S : ScriptureModel.{v})
    (D : DivineAffirmationModel S) (L : ScripturalTeachingLink C S)
    (h : SalvationDivineCommunication C S D L) (t : C.Teaching)
    (hn : C.necessaryForSalvation t) :
    ∃ c, S.affirmed c ∧ L.expresses c t ∧ D.affirms c :=
  divine_communication_witness_of_necessary C S D L h t hn



/-! Synthetic models distinguish attribution, represented teaching and truth. -/

inductive Teaching where
  | alpha | beta | extra
inductive Claim where
  | alpha | beta | duplicate | extra

def content : SalvationTeachingContext where
  Teaching := Teaching
  meaning _ := False
  necessaryForSalvation
    | .alpha | .beta => True
    | .extra => False

def scripture : ScriptureModel where
  Claim := Claim
  meaning _ := False
  affirmed _ := True

def divine : DivineAffirmationModel scripture where
  affirms
    | .alpha | .beta => True
    | .duplicate | .extra => False

def teachingOf : Claim → Teaching
  | .alpha | .duplicate => .alpha
  | .beta => .beta
  | .extra => .extra

def link : ScripturalTeachingLink content scripture where
  expresses c t := teachingOf c = t

theorem communication : SalvationDivineCommunication content scripture divine link where
  communicatesNecessary t hn := by
    cases t with
    | alpha => exact ⟨.alpha, True.intro, rfl, True.intro⟩
    | beta => exact ⟨.beta, True.intro, rfl, True.intro⟩
    | extra => exact False.elim hn

theorem alpha_witness : ∃ c, scripture.affirmed c ∧ link.expresses c .alpha ∧ divine.affirms c :=
  divine_communication_witness_of_necessary content scripture divine link
    communication .alpha True.intro

theorem beta_witness : ∃ c, scripture.affirmed c ∧ link.expresses c .beta ∧ divine.affirms c :=
  divine_communication_witness_of_necessary content scripture divine link
    communication .beta True.intro

theorem no_single_claim_for_both :
    ¬ (∃ c, link.expresses c .alpha ∧ link.expresses c .beta) := by
  intro ⟨c, ha, hb⟩
  cases c with
  | alpha => cases hb
  | beta => cases ha
  | duplicate => cases hb
  | extra => cases ha

theorem not_all_representations_divine :
    scripture.affirmed .duplicate ∧ link.expresses .duplicate .alpha ∧
    ¬ divine.affirms .duplicate ∧ DivinelyCommunicated scripture divine link .alpha :=
  ⟨True.intro, rfl, (fun h => h), alpha_witness⟩

def allDivine : DivineAffirmationModel scripture where
  affirms _ := True

theorem multiple_valid_witnesses :
    SalvationDivineCommunication content scripture allDivine link ∧
    (∃ c d, c ≠ d ∧
      (scripture.affirmed c ∧ link.expresses c .alpha ∧ allDivine.affirms c) ∧
      (scripture.affirmed d ∧ link.expresses d .alpha ∧ allDivine.affirms d)) := by
  refine ⟨salvation_divine_communication_of_sufficiency_and_attribution content
    scripture allDivine link ?_ ⟨fun _ _ => True.intro⟩, ?_⟩
  · exact salvation_sufficiency_of_divine_communication content scripture divine link communication
  · exact ⟨.alpha, .duplicate, (by intro h; cases h),
      ⟨True.intro, rfl, True.intro⟩, ⟨True.intro, rfl, True.intro⟩⟩

theorem communication_not_universal_attribution :
    SalvationDivineCommunication content scripture divine link ∧
    ¬ ScripturalAffirmationsAreDivine scripture divine :=
  ⟨communication, fun h => h.toDivine .extra True.intro⟩

theorem communication_not_truth :
    SalvationDivineCommunication content scripture divine link ∧ ¬ content.meaning .alpha :=
  ⟨communication, fun h => h⟩

theorem sufficiency_from_communication :
    SalvationContentSufficiency content (ScripturallyExpressed scripture link) :=
  salvation_sufficiency_of_divine_communication content scripture divine link communication

theorem existing_sufficiency_api : ScripturallyExpressed scripture link .alpha :=
  supported_of_necessary_for_salvation content (ScripturallyExpressed scripture link)
    sufficiency_from_communication .alpha True.intro

/-! Constant one-element models isolate each required premise. -/
def single (necessary value : Prop) : SalvationTeachingContext where
  Teaching := Unit
  meaning _ := value
  necessaryForSalvation _ := necessary

def singleScripture (attribution value : Prop) : ScriptureModel where
  Claim := Unit
  meaning _ := value
  affirmed _ := attribution

def singleDivine (S : ScriptureModel) (attribution : Prop) : DivineAffirmationModel S where
  affirms _ := attribution

def singleLink (C : SalvationTeachingContext) (S : ScriptureModel) (expression : Prop) :
    ScripturalTeachingLink C S where
  expresses _ _ := expression

def required := single True False

theorem missing_scriptural_attribution :
    ¬ SalvationDivineCommunication required (singleScripture False False)
      (singleDivine _ True) (singleLink _ _ True) := by
  intro h
  obtain ⟨_, hs, _, _⟩ := h.communicatesNecessary () True.intro
  exact hs

theorem missing_link :
    ¬ SalvationDivineCommunication required (singleScripture True False)
      (singleDivine _ True) (singleLink _ _ False) := by
  intro h
  obtain ⟨_, _, hl, _⟩ := h.communicatesNecessary () True.intro
  exact hl

theorem missing_divine_attribution :
    ¬ SalvationDivineCommunication required (singleScripture True False)
      (singleDivine _ False) (singleLink _ _ True) := by
  intro h
  obtain ⟨_, _, _, hd⟩ := h.communicatesNecessary () True.intro
  exact hd

def splitScripture : ScriptureModel where
  Claim := Bool
  meaning _ := False
  affirmed c := c = false

def splitDivine : DivineAffirmationModel splitScripture where
  affirms c := c = true

def splitLink := singleLink required splitScripture True

theorem separate_witnesses_exist :
    ScripturallyExpressed splitScripture splitLink () ∧
    (∃ c, splitLink.expresses c () ∧ splitDivine.affirms c) :=
  ⟨⟨false, rfl, True.intro⟩, ⟨true, True.intro, rfl⟩⟩

theorem separate_witnesses_do_not_combine :
    ¬ SalvationDivineCommunication required splitScripture splitDivine splitLink := by
  intro h
  obtain ⟨c, hs, _, hd⟩ := h.communicatesNecessary () True.intro
  cases c with
  | false => cases hd
  | true => cases hs

theorem sufficiency_without_divine_attribution :
    SalvationContentSufficiency required
      (ScripturallyExpressed (singleScripture True False) (singleLink _ _ True)) ∧
    ¬ SalvationDivineCommunication required (singleScripture True False)
      (singleDivine _ False) (singleLink _ _ True) :=
  ⟨⟨fun _ _ => ⟨(), True.intro, True.intro⟩⟩, missing_divine_attribution⟩

theorem unrelated_grounding_does_not_supply_link :
    SalvationContentSufficiency required (fun _ => True) ∧
    ¬ SalvationDivineCommunication required (singleScripture True False)
      (singleDivine _ True) (singleLink _ _ False) :=
  ⟨⟨fun _ _ => True.intro⟩, missing_link⟩

theorem bridge_from_sufficiency_and_attribution :
    SalvationDivineCommunication required (singleScripture True False)
      (singleDivine _ True) (singleLink _ _ True) :=
  salvation_divine_communication_of_sufficiency_and_attribution required
    (singleScripture True False) (singleDivine _ True) (singleLink _ _ True)
    ⟨fun _ _ => ⟨(), True.intro, True.intro⟩⟩ ⟨fun _ _ => True.intro⟩

theorem truthfulness_is_separate :
    SalvationDivineCommunication required (singleScripture True False)
      (singleDivine _ True) (singleLink _ _ True) ∧
    (∀ c t, (singleLink required (singleScripture True False) True).expresses c t →
      (singleScripture True False).meaning c → required.meaning t) ∧
    ¬ DivineTruthfulness (singleScripture True False) (singleDivine _ True) ∧
    ¬ required.meaning () :=
  ⟨bridge_from_sufficiency_and_attribution, (fun _ _ _ h => h),
    (fun h => h.sound () True.intro), fun h => h⟩

def trueScripture := singleScripture True True

theorem trueCommunication (C : SalvationTeachingContext) :
    SalvationDivineCommunication C trueScripture (singleDivine _ True)
      (singleLink _ _ True) where
  communicatesNecessary _ _ := ⟨(), True.intro, True.intro, True.intro⟩

theorem meaning_transport_is_separate :
    SalvationDivineCommunication required trueScripture (singleDivine _ True)
      (singleLink _ _ True) ∧
    DivineTruthfulness trueScripture (singleDivine _ True) ∧
    ¬ (∀ c t, (singleLink required trueScripture True).expresses c t →
      trueScripture.meaning c → required.meaning t) ∧ ¬ required.meaning () :=
  ⟨trueCommunication required, ⟨fun _ _ => True.intro⟩,
    (fun h => h () () True.intro True.intro), fun h => h⟩

theorem conditional_teaching_meaning : (single True True).meaning () :=
  necessary_teaching_holds_of_divine_truthfulness (single True True) trueScripture
    (singleDivine _ True) (singleLink _ _ True) (trueCommunication _)
    ⟨fun _ _ => True.intro⟩ (fun _ _ _ h => h) () True.intro

/-! Vacuity does not manufacture teachings or claim identifiers. -/
def noClaims : ScriptureModel where
  Claim := Empty
  meaning c := nomatch c
  affirmed c := nomatch c

def noNecessity := single False False

theorem no_necessity_vacuity :
    SalvationDivineCommunication noNecessity noClaims (singleDivine _ False)
      (singleLink _ _ False) ∧
    ¬ (∃ t, noNecessity.necessaryForSalvation t) ∧
    ¬ (∃ t, DivinelyCommunicated noClaims (singleDivine _ False)
      (singleLink noNecessity _ False) t) := by
  refine ⟨⟨fun _ hn => False.elim hn⟩, (fun ⟨_, hn⟩ => hn), ?_⟩
  intro ⟨_, c, _, _, _⟩
  exact nomatch c

def noTeachings : SalvationTeachingContext where
  Teaching := Empty
  meaning t := nomatch t
  necessaryForSalvation t := nomatch t

theorem empty_teaching_domain :
    SalvationDivineCommunication noTeachings noClaims (singleDivine _ False)
      (singleLink _ _ False) ∧ ¬ Nonempty noTeachings.Teaching :=
  ⟨⟨fun t => nomatch t⟩, fun ⟨t⟩ => nomatch t⟩

theorem claims_cannot_be_missing :
    ¬ SalvationDivineCommunication required noClaims (singleDivine _ False)
      (singleLink _ _ False) := by
  intro h
  obtain ⟨c, _, _, _⟩ := h.communicatesNecessary () True.intro
  exact nomatch c

def noReception : ScriptureReceptionContext content where
  Reader := Empty
  Situation := Unit
  attainable _ _ := False
  appropriateMeansAt _ _ _ := False
  illuminatedAt _ _ := False
  sufficientlyUnderstandsAt _ _ _ := False
  actuallyUnderstands _ _ := False

theorem communication_not_reception :
    SalvationDivineCommunication content scripture divine link ∧
    ¬ ScriptureClarity content noReception ∧
    ¬ (∃ r t, noReception.actuallyUnderstands r t) := by
  refine ⟨communication, ?_, fun ⟨r, _, _⟩ => nomatch r⟩
  intro h
  obtain ⟨r, _⟩ := h.understandingPossible .alpha True.intro
  exact nomatch r

theorem independent_universes (C : SalvationTeachingContext.{u})
    (S : ScriptureModel.{v}) (D : DivineAffirmationModel S)
    (L : ScripturalTeachingLink C S) (h : SalvationDivineCommunication C S D L) :
    SalvationContentSufficiency C (ScripturallyExpressed S L) :=
  salvation_sufficiency_of_divine_communication C S D L h

end TheoLib.Tests.SharedDivineCommunication

/-! The direct module must not import profiles, examples or legacy declarations. -/
/-- error: Unknown identifier `TheoLib.Profiles.Westminster.TextualUse` -/
#guard_msgs in
#check TheoLib.Profiles.Westminster.TextualUse
/-- error: Unknown identifier `TheoLib.Examples.Ephesians425.CommunitySpeechContext` -/
#guard_msgs in
#check TheoLib.Examples.Ephesians425.CommunitySpeechContext

/-- info: 'TheoLib.Prolegomena.divine_communication_witness_of_necessary' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Prolegomena.divine_communication_witness_of_necessary

/-- info: 'TheoLib.Prolegomena.salvation_sufficiency_of_divine_communication' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Prolegomena.salvation_sufficiency_of_divine_communication

/-- info: 'TheoLib.Prolegomena.salvation_divine_communication_of_sufficiency_and_attribution' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Prolegomena.salvation_divine_communication_of_sufficiency_and_attribution

/-- info: 'TheoLib.Prolegomena.necessary_teaching_holds_of_divine_truthfulness' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Prolegomena.necessary_teaching_holds_of_divine_truthfulness

/-- info: 'TheoLib.Tests.SharedDivineCommunication.witness_contract' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedDivineCommunication.witness_contract

/-- info: 'TheoLib.Tests.SharedDivineCommunication.communication' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedDivineCommunication.communication

/-- info: 'TheoLib.Tests.SharedDivineCommunication.alpha_witness' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedDivineCommunication.alpha_witness

/-- info: 'TheoLib.Tests.SharedDivineCommunication.beta_witness' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedDivineCommunication.beta_witness

/-- info: 'TheoLib.Tests.SharedDivineCommunication.no_single_claim_for_both' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedDivineCommunication.no_single_claim_for_both

/-- info: 'TheoLib.Tests.SharedDivineCommunication.not_all_representations_divine' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedDivineCommunication.not_all_representations_divine

/-- info: 'TheoLib.Tests.SharedDivineCommunication.multiple_valid_witnesses' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedDivineCommunication.multiple_valid_witnesses

/-- info: 'TheoLib.Tests.SharedDivineCommunication.communication_not_universal_attribution' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedDivineCommunication.communication_not_universal_attribution

/-- info: 'TheoLib.Tests.SharedDivineCommunication.communication_not_truth' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedDivineCommunication.communication_not_truth

/-- info: 'TheoLib.Tests.SharedDivineCommunication.sufficiency_from_communication' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedDivineCommunication.sufficiency_from_communication

/-- info: 'TheoLib.Tests.SharedDivineCommunication.existing_sufficiency_api' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedDivineCommunication.existing_sufficiency_api

/-- info: 'TheoLib.Tests.SharedDivineCommunication.missing_scriptural_attribution' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedDivineCommunication.missing_scriptural_attribution

/-- info: 'TheoLib.Tests.SharedDivineCommunication.missing_link' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedDivineCommunication.missing_link

/-- info: 'TheoLib.Tests.SharedDivineCommunication.missing_divine_attribution' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedDivineCommunication.missing_divine_attribution

/-- info: 'TheoLib.Tests.SharedDivineCommunication.separate_witnesses_exist' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedDivineCommunication.separate_witnesses_exist

/-- info: 'TheoLib.Tests.SharedDivineCommunication.separate_witnesses_do_not_combine' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedDivineCommunication.separate_witnesses_do_not_combine

/-- info: 'TheoLib.Tests.SharedDivineCommunication.sufficiency_without_divine_attribution' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedDivineCommunication.sufficiency_without_divine_attribution

/-- info: 'TheoLib.Tests.SharedDivineCommunication.unrelated_grounding_does_not_supply_link' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedDivineCommunication.unrelated_grounding_does_not_supply_link

/-- info: 'TheoLib.Tests.SharedDivineCommunication.bridge_from_sufficiency_and_attribution' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedDivineCommunication.bridge_from_sufficiency_and_attribution

/-- info: 'TheoLib.Tests.SharedDivineCommunication.truthfulness_is_separate' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedDivineCommunication.truthfulness_is_separate

/-- info: 'TheoLib.Tests.SharedDivineCommunication.trueCommunication' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedDivineCommunication.trueCommunication

/-- info: 'TheoLib.Tests.SharedDivineCommunication.meaning_transport_is_separate' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedDivineCommunication.meaning_transport_is_separate

/-- info: 'TheoLib.Tests.SharedDivineCommunication.conditional_teaching_meaning' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedDivineCommunication.conditional_teaching_meaning

/-- info: 'TheoLib.Tests.SharedDivineCommunication.no_necessity_vacuity' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedDivineCommunication.no_necessity_vacuity

/-- info: 'TheoLib.Tests.SharedDivineCommunication.empty_teaching_domain' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedDivineCommunication.empty_teaching_domain

/-- info: 'TheoLib.Tests.SharedDivineCommunication.claims_cannot_be_missing' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedDivineCommunication.claims_cannot_be_missing

/-- info: 'TheoLib.Tests.SharedDivineCommunication.communication_not_reception' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedDivineCommunication.communication_not_reception

/-- info: 'TheoLib.Tests.SharedDivineCommunication.independent_universes' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedDivineCommunication.independent_universes
