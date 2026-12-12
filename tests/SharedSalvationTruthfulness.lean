import TheoLib.Prolegomena.SalvationTruthfulness
import TheoLib.Prolegomena.Clarity

open TheoLib.Prolegomena

set_option autoImplicit false

namespace TheoLib.Tests.SharedSalvationTruthfulness

universe u v

theorem witness_contract (C : SalvationTeachingContext.{u}) (S : ScriptureModel.{v})
    (D : DivineAffirmationModel S) (L : ScripturalTeachingLink C S)
    (h : SalvationCommunicationTruthfulness C S D L) (t : C.Teaching)
    (hn : C.necessaryForSalvation t) (hc : DivinelyCommunicated S D L t) :
    ∃ c, S.affirmed c ∧ L.expresses c t ∧ D.affirms c ∧ S.meaning c :=
  truthful_communication_witness_of_necessary C S D L h t hn hc

/-! Synthetic claims: truth is not supplied by attribution or an interpretive link. -/
inductive Claim where
  | bad | good | alsoGood | extra

def content : SalvationTeachingContext where
  Teaching := Bool
  meaning t := t = false
  necessaryForSalvation t := t = false

def scripture : ScriptureModel where
  Claim := Claim
  meaning
    | .good | .alsoGood => True
    | .bad | .extra => False
  affirmed _ := True

def divine : DivineAffirmationModel scripture where
  affirms _ := True

def target : Claim → Bool
  | .bad | .good | .alsoGood => false
  | .extra => true

def link : ScripturalTeachingLink content scripture where
  expresses c t := target c = t

theorem communication : SalvationDivineCommunication content scripture divine link where
  communicatesNecessary t hn := by
    cases t with
    | false => exact ⟨.bad, True.intro, rfl, True.intro⟩
    | true => cases hn

theorem restricted_truth : SalvationCommunicationTruthfulness content scripture divine link where
  soundNecessary t hn _ := by
    cases t with
    | false => exact ⟨.good, True.intro, rfl, True.intro, True.intro⟩
    | true => cases hn

theorem faithful_meanings :
    ∀ c t, link.expresses c t → scripture.meaning c → content.meaning t := by
  intro c t hl hm
  cases c with
  | bad => exact False.elim hm
  | good => exact hl.symm
  | alsoGood => exact hl.symm
  | extra => exact False.elim hm

theorem necessary_teaching_holds : content.meaning false :=
  necessary_teaching_holds_of_salvation_communication_truthfulness content scripture divine link
    communication restricted_truth faithful_meanings false rfl

theorem initial_witness_may_be_false :
    (scripture.affirmed .bad ∧ link.expresses .bad false ∧ divine.affirms .bad) ∧
    ¬ scripture.meaning .bad ∧ TruthfullyDivinelyCommunicated scripture divine link false :=
  ⟨⟨True.intro, rfl, True.intro⟩, (fun h => h),
    truthful_communication_witness_of_necessary content scripture divine link
      restricted_truth false rfl ⟨.bad, True.intro, rfl, True.intro⟩⟩

theorem truthful_witness_supplies_communication : DivinelyCommunicated scripture divine link false :=
  divine_communication_of_truthful_communication content scripture divine link false
    ⟨.good, True.intro, rfl, True.intro, True.intro⟩

theorem valid_witnesses_need_not_be_unique :
    ∃ c d, c ≠ d ∧
      (scripture.affirmed c ∧ link.expresses c false ∧ divine.affirms c ∧ scripture.meaning c) ∧
      (scripture.affirmed d ∧ link.expresses d false ∧ divine.affirms d ∧ scripture.meaning d) :=
  ⟨.good, .alsoGood, (by intro h; cases h),
    ⟨True.intro, rfl, True.intro, True.intro⟩,
    ⟨True.intro, rfl, True.intro, True.intro⟩⟩

theorem restricted_not_universal_truth :
    SalvationDivineCommunication content scripture divine link ∧
    SalvationCommunicationTruthfulness content scripture divine link ∧
    ¬ DivineTruthfulness scripture divine ∧ ¬ ScriptureTruthfulness scripture :=
  ⟨communication, restricted_truth, (fun h => h.sound .extra True.intro),
    fun h => h.sound .extra True.intro⟩

theorem nonnecessary_communication_may_lack_truth :
    ¬ content.necessaryForSalvation true ∧ DivinelyCommunicated scripture divine link true ∧
    ¬ TruthfullyDivinelyCommunicated scripture divine link true := by
  refine ⟨(by intro h; cases h), ⟨.extra, True.intro, rfl, True.intro⟩, ?_⟩
  intro ⟨c, _, hl, _, hm⟩
  cases c with
  | bad => cases hl
  | good => cases hl
  | alsoGood => cases hl
  | extra => exact hm

/-! Uniform models remove one condition or premise at a time. -/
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
    ¬ TruthfullyDivinelyCommunicated (singleScripture False True)
      (singleDivine _ True) (singleLink required _ True) () :=
  fun ⟨_, hs, _, _, _⟩ => hs

theorem missing_link :
    ¬ TruthfullyDivinelyCommunicated (singleScripture True True)
      (singleDivine _ True) (singleLink required _ False) () :=
  fun ⟨_, _, hl, _, _⟩ => hl

theorem missing_divine_attribution :
    ¬ TruthfullyDivinelyCommunicated (singleScripture True True)
      (singleDivine _ False) (singleLink required _ True) () :=
  fun ⟨_, _, _, hd, _⟩ => hd

theorem missing_truth :
    ¬ TruthfullyDivinelyCommunicated (singleScripture True False)
      (singleDivine _ True) (singleLink required _ True) () :=
  fun ⟨_, _, _, _, hm⟩ => hm

def splitScripture : ScriptureModel where
  Claim := Bool
  meaning c := c = true
  affirmed c := c = false

def splitDivine := singleDivine splitScripture True

def splitLink := singleLink required splitScripture True

theorem separate_conditions_exist :
    DivinelyCommunicated splitScripture splitDivine splitLink () ∧
    (∃ c, splitLink.expresses c () ∧ splitDivine.affirms c ∧ splitScripture.meaning c) :=
  ⟨⟨false, rfl, True.intro, True.intro⟩, ⟨true, True.intro, True.intro, rfl⟩⟩

theorem separate_conditions_do_not_combine :
    ¬ TruthfullyDivinelyCommunicated splitScripture splitDivine splitLink () := by
  intro ⟨c, hs, _, _, hm⟩
  cases c with
  | false => cases hm
  | true => cases hs

theorem uniform_communication (C : SalvationTeachingContext) (value : Prop) :
    SalvationDivineCommunication C (singleScripture True value)
      (singleDivine _ True) (singleLink _ _ True) where
  communicatesNecessary _ _ := ⟨(), True.intro, True.intro, True.intro⟩

theorem truthfulness_is_indispensable :
    SalvationDivineCommunication required (singleScripture True False)
      (singleDivine _ True) (singleLink _ _ True) ∧
    (∀ c t, (singleLink required (singleScripture True False) True).expresses c t →
      (singleScripture True False).meaning c → required.meaning t) ∧
    ¬ SalvationCommunicationTruthfulness required (singleScripture True False)
      (singleDivine _ True) (singleLink _ _ True) ∧ ¬ required.meaning () := by
  refine ⟨uniform_communication required False, (fun _ _ _ h => h), ?_, fun h => h⟩
  intro h
  exact missing_truth (h.soundNecessary () True.intro ⟨(), True.intro, True.intro, True.intro⟩)

theorem truth_from_B (C : SalvationTeachingContext) :
    SalvationCommunicationTruthfulness C (singleScripture True True)
      (singleDivine _ True) (singleLink _ _ True) :=
  salvation_communication_truthfulness_of_divine_truthfulness C (singleScripture True True)
    (singleDivine _ True) (singleLink _ _ True) ⟨fun _ _ => True.intro⟩

theorem fidelity_is_indispensable :
    SalvationDivineCommunication required (singleScripture True True)
      (singleDivine _ True) (singleLink _ _ True) ∧
    SalvationCommunicationTruthfulness required (singleScripture True True)
      (singleDivine _ True) (singleLink _ _ True) ∧
    ¬ (∀ c t, (singleLink required (singleScripture True True) True).expresses c t →
      (singleScripture True True).meaning c → required.meaning t) ∧ ¬ required.meaning () :=
  ⟨uniform_communication required True, truth_from_B required,
    (fun h => h () () True.intro True.intro), fun h => h⟩

theorem semantic_transport_cannot_be_reversed :
    (single True True).meaning () ∧ ¬ (singleScripture True False).meaning () ∧
    (∀ c t, (singleLink (single True True) (singleScripture True False) True).expresses c t →
      (singleScripture True False).meaning c → (single True True).meaning t) ∧
    ¬ ((single True True).meaning () → (singleScripture True False).meaning ()) :=
  ⟨True.intro, (fun h => h), (fun _ _ _ h => False.elim h), fun h => h True.intro⟩

/-! The restricted law can be vacuous; it does not manufacture availability. -/
def noClaims : ScriptureModel where
  Claim := Empty
  meaning c := nomatch c
  affirmed c := nomatch c

theorem restricted_law_without_availability :
    SalvationCommunicationTruthfulness required noClaims
      (singleDivine _ False) (singleLink _ _ False) ∧
    ¬ SalvationDivineCommunication required noClaims
      (singleDivine _ False) (singleLink _ _ False) ∧
    ¬ SalvationContentSufficiency required
      (ScripturallyExpressed noClaims (singleLink _ _ False)) := by
  refine ⟨⟨fun _ _ ⟨c, _, _, _⟩ => nomatch c⟩, ?_, ?_⟩
  · intro h
    obtain ⟨c, _, _, _⟩ := h.communicatesNecessary () True.intro
    exact nomatch c
  · intro h
    obtain ⟨c, _, _⟩ := h.supportsNecessary () True.intro
    exact nomatch c

def noNecessity := single False False

theorem no_necessity_vacuity :
    SalvationCommunicationTruthfulness noNecessity noClaims
      (singleDivine _ False) (singleLink _ _ False) ∧
    ¬ (∃ t, noNecessity.necessaryForSalvation t) ∧
    ¬ (∃ t, TruthfullyDivinelyCommunicated noClaims (singleDivine _ False)
      (singleLink noNecessity _ False) t) := by
  refine ⟨⟨fun _ hn _ => False.elim hn⟩, (fun ⟨_, hn⟩ => hn), ?_⟩
  intro ⟨_, c, _, _, _, _⟩
  exact nomatch c

def noTeachings : SalvationTeachingContext where
  Teaching := Empty
  meaning t := nomatch t
  necessaryForSalvation t := nomatch t

theorem empty_teaching_domain :
    SalvationCommunicationTruthfulness noTeachings noClaims
      (singleDivine _ False) (singleLink _ _ False) ∧ ¬ Nonempty noTeachings.Teaching :=
  ⟨⟨fun t => nomatch t⟩, fun ⟨t⟩ => nomatch t⟩

def noReception : ScriptureReceptionContext content where
  Reader := Empty
  Situation := Unit
  attainable _ _ := False
  appropriateMeansAt _ _ _ := False
  illuminatedAt _ _ := False
  sufficientlyUnderstandsAt _ _ _ := False
  actuallyUnderstands _ _ := False

theorem truth_does_not_supply_reception :
    SalvationDivineCommunication content scripture divine link ∧
    SalvationCommunicationTruthfulness content scripture divine link ∧ content.meaning false ∧
    ¬ ScriptureClarity content noReception ∧
    ¬ (∃ r t, noReception.actuallyUnderstands r t) := by
  refine ⟨communication, restricted_truth, necessary_teaching_holds, ?_,
    fun ⟨r, _, _⟩ => nomatch r⟩
  intro h
  obtain ⟨r, _⟩ := h.understandingPossible false rfl
  exact nomatch r

theorem independent_universes (C : SalvationTeachingContext.{u}) (S : ScriptureModel.{v})
    (D : DivineAffirmationModel S) (L : ScripturalTeachingLink C S)
    (t : C.Teaching) (h : TruthfullyDivinelyCommunicated S D L t) :
    DivinelyCommunicated S D L t :=
  divine_communication_of_truthful_communication C S D L t h

end TheoLib.Tests.SharedSalvationTruthfulness

/-- error: Unknown identifier `TheoLib.Profiles.Westminster.TextualUse` -/
#guard_msgs in
#check TheoLib.Profiles.Westminster.TextualUse
/-- error: Unknown identifier `TheoLib.Examples.Ephesians425.CommunitySpeechContext` -/
#guard_msgs in
#check TheoLib.Examples.Ephesians425.CommunitySpeechContext

/-- info: 'TheoLib.Prolegomena.divine_communication_of_truthful_communication' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Prolegomena.divine_communication_of_truthful_communication

/-- info: 'TheoLib.Prolegomena.truthful_communication_witness_of_necessary' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Prolegomena.truthful_communication_witness_of_necessary

/-- info: 'TheoLib.Prolegomena.salvation_communication_truthfulness_of_divine_truthfulness' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Prolegomena.salvation_communication_truthfulness_of_divine_truthfulness

/-- info: 'TheoLib.Prolegomena.necessary_teaching_holds_of_salvation_communication_truthfulness' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Prolegomena.necessary_teaching_holds_of_salvation_communication_truthfulness

/-- info: 'TheoLib.Tests.SharedSalvationTruthfulness.witness_contract' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationTruthfulness.witness_contract

/-- info: 'TheoLib.Tests.SharedSalvationTruthfulness.communication' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationTruthfulness.communication

/-- info: 'TheoLib.Tests.SharedSalvationTruthfulness.restricted_truth' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationTruthfulness.restricted_truth

/-- info: 'TheoLib.Tests.SharedSalvationTruthfulness.faithful_meanings' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationTruthfulness.faithful_meanings

/-- info: 'TheoLib.Tests.SharedSalvationTruthfulness.necessary_teaching_holds' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationTruthfulness.necessary_teaching_holds

/-- info: 'TheoLib.Tests.SharedSalvationTruthfulness.initial_witness_may_be_false' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationTruthfulness.initial_witness_may_be_false

/-- info: 'TheoLib.Tests.SharedSalvationTruthfulness.truthful_witness_supplies_communication' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationTruthfulness.truthful_witness_supplies_communication

/-- info: 'TheoLib.Tests.SharedSalvationTruthfulness.valid_witnesses_need_not_be_unique' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationTruthfulness.valid_witnesses_need_not_be_unique

/-- info: 'TheoLib.Tests.SharedSalvationTruthfulness.restricted_not_universal_truth' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationTruthfulness.restricted_not_universal_truth

/-- info: 'TheoLib.Tests.SharedSalvationTruthfulness.nonnecessary_communication_may_lack_truth' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationTruthfulness.nonnecessary_communication_may_lack_truth

/-- info: 'TheoLib.Tests.SharedSalvationTruthfulness.missing_scriptural_attribution' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationTruthfulness.missing_scriptural_attribution

/-- info: 'TheoLib.Tests.SharedSalvationTruthfulness.missing_link' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationTruthfulness.missing_link

/-- info: 'TheoLib.Tests.SharedSalvationTruthfulness.missing_divine_attribution' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationTruthfulness.missing_divine_attribution

/-- info: 'TheoLib.Tests.SharedSalvationTruthfulness.missing_truth' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationTruthfulness.missing_truth

/-- info: 'TheoLib.Tests.SharedSalvationTruthfulness.separate_conditions_exist' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationTruthfulness.separate_conditions_exist

/-- info: 'TheoLib.Tests.SharedSalvationTruthfulness.separate_conditions_do_not_combine' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationTruthfulness.separate_conditions_do_not_combine

/-- info: 'TheoLib.Tests.SharedSalvationTruthfulness.uniform_communication' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationTruthfulness.uniform_communication

/-- info: 'TheoLib.Tests.SharedSalvationTruthfulness.truthfulness_is_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationTruthfulness.truthfulness_is_indispensable

/-- info: 'TheoLib.Tests.SharedSalvationTruthfulness.truth_from_B' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationTruthfulness.truth_from_B

/-- info: 'TheoLib.Tests.SharedSalvationTruthfulness.fidelity_is_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationTruthfulness.fidelity_is_indispensable

/-- info: 'TheoLib.Tests.SharedSalvationTruthfulness.semantic_transport_cannot_be_reversed' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationTruthfulness.semantic_transport_cannot_be_reversed

/-- info: 'TheoLib.Tests.SharedSalvationTruthfulness.restricted_law_without_availability' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationTruthfulness.restricted_law_without_availability

/-- info: 'TheoLib.Tests.SharedSalvationTruthfulness.no_necessity_vacuity' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationTruthfulness.no_necessity_vacuity

/-- info: 'TheoLib.Tests.SharedSalvationTruthfulness.empty_teaching_domain' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationTruthfulness.empty_teaching_domain

/-- info: 'TheoLib.Tests.SharedSalvationTruthfulness.truth_does_not_supply_reception' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationTruthfulness.truth_does_not_supply_reception

/-- info: 'TheoLib.Tests.SharedSalvationTruthfulness.independent_universes' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.SharedSalvationTruthfulness.independent_universes
