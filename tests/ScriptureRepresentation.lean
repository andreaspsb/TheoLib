import TheoLib.Prolegomena.ScriptureRepresentation

/-! Synthetic claims test representation premises, not errors in the real Bible. -/

open TheoLib.Prolegomena

set_option autoImplicit false

namespace TheoLib.Tests.ScriptureRepresentation

inductive SourceClaim where
  | first | second

inductive TargetClaim where
  | first | second | missing

def source : ScriptureModel where
  Claim := SourceClaim
  meaning _ := True
  affirmed _ := True

def target : ScriptureModel where
  Claim := TargetClaim
  meaning
    | .first | .second => True
    | .missing => False
  affirmed
    | .first | .second => True
    | .missing => False

def link (t : target.Claim) (s : source.Claim) : Prop :=
  match t with
  | .first => match s with
    | .first => True
    | .second => False
  | .second => match s with
    | .first => False
    | .second => True
  | .missing => False

theorem source_truth : ScriptureTruthfulness source := ⟨fun _ _ => True.intro⟩

theorem coverage : ∀ t, target.affirmed t → ∃ s, source.affirmed s ∧ link t s := by
  intro t ht
  cases t with
  | first => exact ⟨.first, True.intro, True.intro⟩
  | second => exact ⟨.second, True.intro, True.intro⟩
  | missing => exact False.elim ht

theorem meaning_transport : ∀ t s, target.affirmed t → source.affirmed s → link t s →
    source.meaning s → target.meaning t := by
  intro t _ ht _ _ _
  cases t with
  | first | second => exact True.intro
  | missing => exact False.elim ht

theorem pointwise : target.meaning .first :=
  represented_scriptural_claim_holds source target link source_truth meaning_transport
    .first .first True.intro True.intro True.intro

theorem target_truth : ScriptureTruthfulness target :=
  scripture_truthfulness_of_representation source target link source_truth coverage meaning_transport

theorem substantive :
    SourceClaim.first ≠ .second ∧ TargetClaim.first ≠ .second ∧
    source.affirmed .first ∧ target.affirmed .second ∧ target.meaning .second :=
  ⟨(by intro h; cases h), (by intro h; cases h), True.intro, True.intro,
    affirmed_claim_holds target target_truth .second True.intro⟩

def partialTarget : ScriptureModel := { target with affirmed := fun _ => True }

theorem partial_meaning_transport : ∀ t s, partialTarget.affirmed t → source.affirmed s →
    link t s → source.meaning s → partialTarget.meaning t := by
  intro t _ _ _ hl _
  cases t with
  | first | second => exact True.intro
  | missing => exact False.elim hl

theorem pointwise_not_global :
    partialTarget.meaning .first ∧ ¬ ScriptureTruthfulness partialTarget :=
  ⟨represented_scriptural_claim_holds source partialTarget link source_truth
      partial_meaning_transport .first .first True.intro True.intro True.intro,
    fun h => h.sound .missing True.intro⟩

def trueSingle : ScriptureModel where
  Claim := Unit
  meaning _ := True
  affirmed _ := True

def falseSingle : ScriptureModel where
  Claim := Unit
  meaning _ := False
  affirmed _ := True

def noLink (_ : falseSingle.Claim) (_ : source.Claim) : Prop := False

theorem no_link_semantics : ∀ t s, falseSingle.affirmed t → source.affirmed s →
    noLink t s → source.meaning s → falseSingle.meaning t :=
  fun _ _ _ _ hl _ => False.elim hl

theorem coverage_indispensable :
    ScriptureTruthfulness source ∧
    (∀ t s, falseSingle.affirmed t → source.affirmed s → noLink t s →
      source.meaning s → falseSingle.meaning t) ∧
    ¬ (∀ t, falseSingle.affirmed t → ∃ s, source.affirmed s ∧ noLink t s) ∧
    ¬ ScriptureTruthfulness falseSingle :=
  ⟨source_truth, no_link_semantics,
    (fun h => by obtain ⟨_, _, hl⟩ := h () True.intro; exact hl),
    fun h => h.sound () True.intro⟩

def allLink (_ : falseSingle.Claim) (_ : source.Claim) : Prop := True

theorem false_target_coverage : ∀ t, falseSingle.affirmed t →
    ∃ s, source.affirmed s ∧ allLink t s :=
  fun _ _ => ⟨.first, True.intro, True.intro⟩

theorem meaning_indispensable :
    ScriptureTruthfulness source ∧
    (∀ t, falseSingle.affirmed t → ∃ s, source.affirmed s ∧ allLink t s) ∧
    ¬ (∀ t s, falseSingle.affirmed t → source.affirmed s → allLink t s →
      source.meaning s → falseSingle.meaning t) ∧
    ¬ ScriptureTruthfulness falseSingle :=
  ⟨source_truth, false_target_coverage,
    (fun h => h () .first True.intro True.intro True.intro True.intro),
    fun h => h.sound () True.intro⟩

theorem wrong_direction_not_enough :
    ScriptureTruthfulness source ∧
    (∀ t, falseSingle.affirmed t → ∃ s, source.affirmed s ∧ allLink t s) ∧
    (∀ t s, falseSingle.affirmed t → source.affirmed s → allLink t s →
      falseSingle.meaning t → source.meaning s) ∧
    ¬ ScriptureTruthfulness falseSingle :=
  ⟨source_truth, false_target_coverage, (fun _ _ _ _ _ _ => True.intro),
    fun h => h.sound () True.intro⟩

theorem source_truth_indispensable :
    (∀ t, falseSingle.affirmed t →
      ∃ s, falseSingle.affirmed s ∧ (True : Prop)) ∧
    (∀ t s, falseSingle.affirmed t → falseSingle.affirmed s → (True : Prop) →
      falseSingle.meaning s → falseSingle.meaning t) ∧
    ¬ ScriptureTruthfulness falseSingle :=
  ⟨(fun _ _ => ⟨(), True.intro, True.intro⟩), (fun _ _ _ _ _ h => h),
    fun h => h.sound () True.intro⟩

inductive ReportClaim where
  | report | quoted

def reported : ScriptureModel where
  Claim := ReportClaim
  meaning
    | .report => True
    | .quoted => False
  affirmed
    | .report => True
    | .quoted => False

def quotationLink (_ : falseSingle.Claim) (s : reported.Claim) : Prop :=
  match s with
  | .report => False
  | .quoted => True

theorem report_truth : ScriptureTruthfulness reported where
  sound c hc := by
    cases c with
    | report => exact True.intro
    | quoted => exact False.elim hc

theorem reporting_not_endorsement :
    ScriptureTruthfulness reported ∧ quotationLink () .quoted ∧
    ¬ reported.affirmed .quoted ∧
    ¬ (∃ s, reported.affirmed s ∧ quotationLink () s) ∧
    ¬ ScriptureTruthfulness falseSingle := by
  refine ⟨report_truth, True.intro, (fun h => h), ?_, fun h => h.sound () True.intro⟩
  intro ⟨s, hs, hl⟩
  cases s with
  | report => exact hl
  | quoted => exact hs

def unrelated (_ : trueSingle.Claim) (_ : source.Claim) : Prop := False

theorem same_meaning_not_provenance :
    (trueSingle.meaning () ↔ source.meaning .first) ∧
    ¬ unrelated () .first ∧
    ¬ (∃ s : source.Claim, source.affirmed s ∧ unrelated () s) :=
  ⟨⟨(fun h => h), fun h => h⟩, (fun h => h), fun ⟨_, _, h⟩ => h⟩

def manyLink (_ : target.Claim) (_ : source.Claim) : Prop := True

theorem many_coverage : ∀ t, target.affirmed t →
    ∃ s, source.affirmed s ∧ manyLink t s :=
  fun _ _ => ⟨.first, True.intro, True.intro⟩

theorem many_meaning : ∀ t s, target.affirmed t → source.affirmed s → manyLink t s →
    source.meaning s → target.meaning t := by
  intro t _ ht _ _ _
  cases t with
  | first | second => exact True.intro
  | missing => exact False.elim ht

theorem multiple_correspondences :
    ScriptureTruthfulness target ∧ SourceClaim.first ≠ .second ∧
    manyLink .first .first ∧ manyLink .first .second ∧ manyLink .second .first :=
  ⟨scripture_truthfulness_of_representation source target manyLink source_truth
      many_coverage many_meaning,
    (by intro h; cases h), True.intro, True.intro, True.intro⟩

def mixedSource : ScriptureModel where
  Claim := SourceClaim
  meaning
    | .first => True
    | .second => False
  affirmed _ := True

def firstOnly (_ : trueSingle.Claim) (s : mixedSource.Claim) : Prop :=
  match s with
  | .first => True
  | .second => False

theorem transport_not_reversible :
    ScriptureTruthfulness trueSingle ∧
    (∀ t, trueSingle.affirmed t → ∃ s, mixedSource.affirmed s ∧ firstOnly t s) ∧
    (∀ t s, trueSingle.affirmed t → mixedSource.affirmed s → firstOnly t s →
      mixedSource.meaning s → trueSingle.meaning t) ∧
    ¬ ScriptureTruthfulness mixedSource :=
  ⟨⟨fun _ _ => True.intro⟩, (fun _ _ => ⟨.first, True.intro, True.intro⟩),
    (fun _ _ _ _ _ _ => True.intro), fun h => h.sound .second True.intro⟩

def emptyTarget : ScriptureModel where
  Claim := Empty
  meaning t := nomatch t
  affirmed t := nomatch t

theorem empty_domain : ScriptureTruthfulness emptyTarget ∧ ¬ (∃ _ : emptyTarget.Claim, True) :=
  ⟨scripture_truthfulness_of_representation source emptyTarget (fun _ _ => False)
      source_truth (fun t => nomatch t) (fun t => nomatch t),
    fun ⟨t, _⟩ => nomatch t⟩

def quietTarget : ScriptureModel := { falseSingle with affirmed := fun _ => False }

theorem no_assertions_vacuity : ScriptureTruthfulness quietTarget ∧ ¬ quietTarget.meaning () :=
  ⟨scripture_truthfulness_of_representation source quietTarget (fun _ _ => False)
      source_truth (fun _ ht => False.elim ht) (fun _ _ ht => False.elim ht),
    fun h => h⟩

universe u v

theorem independent_universes (S : ScriptureModel.{u}) (T : ScriptureModel.{v})
    (R : T.Claim → S.Claim → Prop) (hS : ScriptureTruthfulness S)
    (hC : ∀ t, T.affirmed t → ∃ s, S.affirmed s ∧ R t s)
    (hM : ∀ t s, T.affirmed t → S.affirmed s → R t s → S.meaning s → T.meaning t) :
    ScriptureTruthfulness T :=
  scripture_truthfulness_of_representation S T R hS hC hM

/-- error: Unknown identifier `TheoLib.Prolegomena.ScriptureNormativeAuthority` -/
#guard_msgs in
#check TheoLib.Prolegomena.ScriptureNormativeAuthority
/-- error: Unknown identifier `TheoLib.Profiles.Bfm2000.ScriptureVeracity` -/
#guard_msgs in
#check TheoLib.Profiles.Bfm2000.ScriptureVeracity
/-- error: Unknown identifier `TheoLib.Profiles.Ag2015.OriginalScriptureContext` -/
#guard_msgs in
#check TheoLib.Profiles.Ag2015.OriginalScriptureContext
/-- error: Unknown identifier `TheoLib.Examples.Ephesians289.SalvationContext` -/
#guard_msgs in
#check TheoLib.Examples.Ephesians289.SalvationContext
/-- error: Unknown identifier `TheoLib.Legacy.God` -/
#guard_msgs in
#check TheoLib.Legacy.God

end TheoLib.Tests.ScriptureRepresentation

/-- info: 'TheoLib.Prolegomena.represented_scriptural_claim_holds' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Prolegomena.represented_scriptural_claim_holds

/-- info: 'TheoLib.Prolegomena.scripture_truthfulness_of_representation' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Prolegomena.scripture_truthfulness_of_representation

/-- info: 'TheoLib.Tests.ScriptureRepresentation.source_truth' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureRepresentation.source_truth

/-- info: 'TheoLib.Tests.ScriptureRepresentation.coverage' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureRepresentation.coverage

/-- info: 'TheoLib.Tests.ScriptureRepresentation.meaning_transport' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureRepresentation.meaning_transport

/-- info: 'TheoLib.Tests.ScriptureRepresentation.pointwise' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureRepresentation.pointwise

/-- info: 'TheoLib.Tests.ScriptureRepresentation.target_truth' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureRepresentation.target_truth

/-- info: 'TheoLib.Tests.ScriptureRepresentation.substantive' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureRepresentation.substantive

/-- info: 'TheoLib.Tests.ScriptureRepresentation.partial_meaning_transport' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureRepresentation.partial_meaning_transport

/-- info: 'TheoLib.Tests.ScriptureRepresentation.pointwise_not_global' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureRepresentation.pointwise_not_global

/-- info: 'TheoLib.Tests.ScriptureRepresentation.no_link_semantics' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureRepresentation.no_link_semantics

/-- info: 'TheoLib.Tests.ScriptureRepresentation.coverage_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureRepresentation.coverage_indispensable

/-- info: 'TheoLib.Tests.ScriptureRepresentation.false_target_coverage' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureRepresentation.false_target_coverage

/-- info: 'TheoLib.Tests.ScriptureRepresentation.meaning_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureRepresentation.meaning_indispensable

/-- info: 'TheoLib.Tests.ScriptureRepresentation.wrong_direction_not_enough' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureRepresentation.wrong_direction_not_enough

/-- info: 'TheoLib.Tests.ScriptureRepresentation.source_truth_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureRepresentation.source_truth_indispensable

/-- info: 'TheoLib.Tests.ScriptureRepresentation.report_truth' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureRepresentation.report_truth

/-- info: 'TheoLib.Tests.ScriptureRepresentation.reporting_not_endorsement' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureRepresentation.reporting_not_endorsement

/-- info: 'TheoLib.Tests.ScriptureRepresentation.same_meaning_not_provenance' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureRepresentation.same_meaning_not_provenance

/-- info: 'TheoLib.Tests.ScriptureRepresentation.many_coverage' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureRepresentation.many_coverage

/-- info: 'TheoLib.Tests.ScriptureRepresentation.many_meaning' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureRepresentation.many_meaning

/-- info: 'TheoLib.Tests.ScriptureRepresentation.multiple_correspondences' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureRepresentation.multiple_correspondences

/-- info: 'TheoLib.Tests.ScriptureRepresentation.transport_not_reversible' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureRepresentation.transport_not_reversible

/-- info: 'TheoLib.Tests.ScriptureRepresentation.empty_domain' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureRepresentation.empty_domain

/-- info: 'TheoLib.Tests.ScriptureRepresentation.no_assertions_vacuity' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureRepresentation.no_assertions_vacuity

/-- info: 'TheoLib.Tests.ScriptureRepresentation.independent_universes' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.ScriptureRepresentation.independent_universes
