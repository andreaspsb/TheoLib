import TheoLib.Profiles

/-! Synthetic units and policies, not classifications of real books or church practice. -/

open TheoLib.Profiles TheoLib.Profiles.Canon

namespace TheoLib.Tests.CanonUses

inductive Text where
  | canonical | selected | unrelated | part

def apocryphal (t : Text) : Prop := t = .selected
def otherBooks (t : Text) : Prop := t = .selected ∨ t = .part
def ordinary (_ : Text) : Prop := True

def policy (reading outsideCanonical outsideAuthority outsideReading : Prop) : TextualStatus Text where
  recognizedCanonical
    | .canonical => True
    | .unrelated => outsideCanonical
    | .selected | .part => False
  doctrinalAuthority
    | .unrelated => outsideAuthority
    | .canonical | .selected | .part => False
  edifyingReadingPermitted
    | .selected => reading
    | .part => True
    | .unrelated => outsideReading
    | .canonical => False

def allowed : TextualStatus Text := policy True False False False
def denied : TextualStatus Text := policy False False False False

theorem westminster (r c a e : Prop) :
    Westminster.TextualUse Text apocryphal (policy r c a e) ordinary where
  noncanonical t ht := by
    change t = .selected at ht
    cases ht
    exact fun h => h
  noDoctrinalAuthority t ht := by
    change t = .selected at ht
    cases ht
    exact fun h => h
  readingBound _ _ _ := True.intro

theorem anglican (c a e : Prop) :
    Anglican.TextualUse Text otherBooks (policy True c a e) where
  noncanonical t ht := by
    rcases ht with ht | ht
    · cases ht; exact fun h => h
    · cases ht; exact fun h => h
  noDoctrinalAuthority t ht := by
    rcases ht with ht | ht
    · cases ht; exact fun h => h
    · cases ht; exact fun h => h
  edifyingReading t ht := by
    rcases ht with ht | ht
    · cases ht; exact True.intro
    · cases ht; exact True.intro

theorem inhabited_categories : Text.selected ≠ .canonical ∧
    apocryphal .selected ∧ otherBooks .selected :=
  ⟨(by intro h; cases h), rfl, Or.inl rfl⟩

theorem westminster_exclusions :
    ¬ allowed.recognizedCanonical .selected ∧ ¬ allowed.doctrinalAuthority .selected :=
  Westminster.noncanonical_and_without_doctrinal_authority Text apocryphal allowed ordinary
    (westminster True False False False) .selected rfl

theorem reading_bound_applied : ordinary .selected :=
  Westminster.reading_requires_ordinary_permission Text apocryphal allowed ordinary
    (westminster True False False False) .selected rfl True.intro

theorem anglican_status : ¬ allowed.recognizedCanonical .selected ∧
    ¬ allowed.doctrinalAuthority .selected ∧ allowed.edifyingReadingPermitted .selected :=
  Anglican.other_book_status Text otherBooks allowed (anglican False False False)
    .selected (Or.inl rfl)

theorem comparison :
    (¬ denied.recognizedCanonical .selected ∧ ¬ denied.doctrinalAuthority .selected) ∧
    (¬ allowed.recognizedCanonical .selected ∧ ¬ allowed.doctrinalAuthority .selected ∧
      allowed.edifyingReadingPermitted .selected) :=
  Comparison.exclusions_and_anglican_reading Text apocryphal otherBooks denied allowed ordinary
    (westminster False False False False) (anglican False False False)
    .selected rfl (Or.inl rfl)

theorem compatible_reading :
    Westminster.TextualUse Text apocryphal allowed ordinary ∧
    Anglican.TextualUse Text otherBooks allowed ∧
    allowed.edifyingReadingPermitted .selected :=
  ⟨westminster True False False False, anglican False False False, True.intro⟩

theorem westminster_reading_underdetermined :
    Westminster.TextualUse Text apocryphal allowed ordinary ∧
    Westminster.TextualUse Text apocryphal denied ordinary ∧
    allowed.edifyingReadingPermitted .selected ∧
    ¬ denied.edifyingReadingPermitted .selected :=
  ⟨westminster True False False False, westminster False False False False,
    True.intro, fun h => h⟩

theorem ordinary_does_not_authorize :
    Westminster.TextualUse Text apocryphal denied ordinary ∧ ordinary .selected ∧
    ¬ denied.edifyingReadingPermitted .selected :=
  ⟨westminster False False False False, True.intro, fun h => h⟩

theorem reading_does_not_confer_status : allowed.edifyingReadingPermitted .selected ∧
    ¬ allowed.recognizedCanonical .selected ∧ ¬ allowed.doctrinalAuthority .selected :=
  ⟨anglican_status.2.2, anglican_status.1, anglican_status.2.1⟩

def noOrdinary (_ : Text) : Prop := False

theorem restricted_profile : Westminster.TextualUse Text apocryphal denied noOrdinary where
  noncanonical := (westminster False False False False).noncanonical
  noDoctrinalAuthority := (westminster False False False False).noDoctrinalAuthority
  readingBound t ht hr := by
    change t = .selected at ht
    cases ht
    exact hr

theorem reading_refuted_with_extra_premise : ¬ denied.edifyingReadingPermitted .selected :=
  Westminster.reading_not_permitted_of_no_ordinary_permission Text apocryphal denied noOrdinary
    restricted_profile .selected rfl (fun h => h)

theorem canonical_data_outside_recorte : allowed.recognizedCanonical .canonical ∧
    ¬ allowed.doctrinalAuthority .canonical ∧ ¬ allowed.edifyingReadingPermitted .canonical ∧
    ¬ apocryphal .canonical ∧ ¬ otherBooks .canonical := by
  refine ⟨True.intro, (fun h => h), (fun h => h), ?_, ?_⟩
  · intro h; cases h
  · intro h
    rcases h with h | h <;> cases h

theorem outside_judgments_are_parameters (c a e : Prop) :
    Westminster.TextualUse Text apocryphal (policy True c a e) ordinary ∧
    Anglican.TextualUse Text otherBooks (policy True c a e) ∧
    (policy True c a e).recognizedCanonical .unrelated = c ∧
    (policy True c a e).doctrinalAuthority .unrelated = a ∧
    (policy True c a e).edifyingReadingPermitted .unrelated = e :=
  ⟨westminster True c a e, anglican c a e, rfl, rfl, rfl⟩

def conflictingCanonical : TextualStatus Text :=
  { allowed with recognizedCanonical := fun _ => True }

theorem canonical_conflict_refutes_profiles :
    ¬ Westminster.TextualUse Text apocryphal conflictingCanonical ordinary ∧
    ¬ Anglican.TextualUse Text otherBooks conflictingCanonical :=
  ⟨(fun h => h.noncanonical .selected rfl True.intro),
    fun h => h.noncanonical .selected (Or.inl rfl) True.intro⟩

def conflictingAuthority : TextualStatus Text :=
  { allowed with doctrinalAuthority := fun _ => True }

theorem authority_conflict_refutes_profiles :
    ¬ Westminster.TextualUse Text apocryphal conflictingAuthority ordinary ∧
    ¬ Anglican.TextualUse Text otherBooks conflictingAuthority :=
  ⟨(fun h => h.noDoctrinalAuthority .selected rfl True.intro),
    fun h => h.noDoctrinalAuthority .selected (Or.inl rfl) True.intro⟩

theorem anglican_reading_required_by_profile : ¬ Anglican.TextualUse Text otherBooks denied :=
  fun h => h.edifyingReading .selected (Or.inl rfl)

theorem categories_not_equivalent : otherBooks .part ∧ ¬ apocryphal .part :=
  ⟨Or.inr rfl, by intro h; cases h⟩

theorem categories_not_exhaustive : ¬ apocryphal .unrelated ∧ ¬ otherBooks .unrelated := by
  constructor
  · intro h; cases h
  · intro h
    rcases h with h | h <;> cases h

theorem noncanonical_not_automatically_classified :
    ¬ allowed.recognizedCanonical .unrelated ∧ ¬ apocryphal .unrelated ∧
    ¬ otherBooks .unrelated :=
  ⟨(fun h => h), categories_not_exhaustive.1, categories_not_exhaustive.2⟩

def label (_ : Text) : String := "same label"

theorem book_part_and_title_separate : Text.canonical ≠ .part ∧
    label .canonical = label .part ∧ allowed.recognizedCanonical .canonical ∧
    ¬ allowed.recognizedCanonical .part :=
  ⟨(by intro h; cases h), rfl, True.intro, fun h => h⟩

def emptyCategory (_ : Text) : Prop := False

theorem empty_westminster : Westminster.TextualUse Text emptyCategory denied noOrdinary where
  noncanonical _ ht := False.elim ht
  noDoctrinalAuthority _ ht := False.elim ht
  readingBound _ ht _ := False.elim ht

theorem empty_anglican : Anglican.TextualUse Text emptyCategory denied where
  noncanonical _ ht := False.elim ht
  noDoctrinalAuthority _ ht := False.elim ht
  edifyingReading _ ht := False.elim ht

theorem vacuity_identified : Westminster.TextualUse Text emptyCategory denied noOrdinary ∧
    Anglican.TextualUse Text emptyCategory denied ∧ ¬ (∃ t, emptyCategory t) :=
  ⟨empty_westminster, empty_anglican, fun ⟨_, h⟩ => h⟩

def reads (_ : Text) : Prop := False
def understands (_ : Text) : Prop := False
def endorses (_ : Text) : Prop := False

theorem permission_not_practice : allowed.edifyingReadingPermitted .selected ∧
    ¬ reads .selected ∧ ¬ understands .selected ∧ ¬ endorses .selected :=
  ⟨True.intro, (fun h => h), (fun h => h), fun h => h⟩

universe u

theorem comparison_in_generic_universe (T : Type u)
    (apoc other : T → Prop) (W A : TextualStatus T) (human : T → Prop)
    (hw : Westminster.TextualUse T apoc W human) (ha : Anglican.TextualUse T other A)
    (t : T) (hp : apoc t) (ho : other t) :
    (¬ W.recognizedCanonical t ∧ ¬ W.doctrinalAuthority t) ∧
    (¬ A.recognizedCanonical t ∧ ¬ A.doctrinalAuthority t ∧ A.edifyingReadingPermitted t) :=
  Comparison.exclusions_and_anglican_reading T apoc other W A human hw ha t hp ho

end TheoLib.Tests.CanonUses

/-- info: 'TheoLib.Profiles.Westminster.noncanonical_and_without_doctrinal_authority' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Profiles.Westminster.noncanonical_and_without_doctrinal_authority

/-- info: 'TheoLib.Profiles.Westminster.reading_requires_ordinary_permission' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Profiles.Westminster.reading_requires_ordinary_permission

/-- info: 'TheoLib.Profiles.Westminster.reading_not_permitted_of_no_ordinary_permission' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Profiles.Westminster.reading_not_permitted_of_no_ordinary_permission

/-- info: 'TheoLib.Profiles.Anglican.other_book_status' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Profiles.Anglican.other_book_status

/-- info: 'TheoLib.Profiles.Comparison.exclusions_and_anglican_reading' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Profiles.Comparison.exclusions_and_anglican_reading

/-- info: 'TheoLib.Tests.CanonUses.westminster' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CanonUses.westminster

/-- info: 'TheoLib.Tests.CanonUses.anglican' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CanonUses.anglican

/-- info: 'TheoLib.Tests.CanonUses.inhabited_categories' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CanonUses.inhabited_categories

/-- info: 'TheoLib.Tests.CanonUses.westminster_exclusions' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CanonUses.westminster_exclusions

/-- info: 'TheoLib.Tests.CanonUses.reading_bound_applied' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CanonUses.reading_bound_applied

/-- info: 'TheoLib.Tests.CanonUses.anglican_status' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CanonUses.anglican_status

/-- info: 'TheoLib.Tests.CanonUses.comparison' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CanonUses.comparison

/-- info: 'TheoLib.Tests.CanonUses.compatible_reading' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CanonUses.compatible_reading

/-- info: 'TheoLib.Tests.CanonUses.westminster_reading_underdetermined' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CanonUses.westminster_reading_underdetermined

/-- info: 'TheoLib.Tests.CanonUses.ordinary_does_not_authorize' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CanonUses.ordinary_does_not_authorize

/-- info: 'TheoLib.Tests.CanonUses.reading_does_not_confer_status' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CanonUses.reading_does_not_confer_status

/-- info: 'TheoLib.Tests.CanonUses.restricted_profile' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CanonUses.restricted_profile

/-- info: 'TheoLib.Tests.CanonUses.reading_refuted_with_extra_premise' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CanonUses.reading_refuted_with_extra_premise

/-- info: 'TheoLib.Tests.CanonUses.canonical_data_outside_recorte' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CanonUses.canonical_data_outside_recorte

/-- info: 'TheoLib.Tests.CanonUses.outside_judgments_are_parameters' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CanonUses.outside_judgments_are_parameters

/-- info: 'TheoLib.Tests.CanonUses.canonical_conflict_refutes_profiles' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CanonUses.canonical_conflict_refutes_profiles

/-- info: 'TheoLib.Tests.CanonUses.authority_conflict_refutes_profiles' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CanonUses.authority_conflict_refutes_profiles

/-- info: 'TheoLib.Tests.CanonUses.anglican_reading_required_by_profile' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CanonUses.anglican_reading_required_by_profile

/-- info: 'TheoLib.Tests.CanonUses.categories_not_equivalent' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CanonUses.categories_not_equivalent

/-- info: 'TheoLib.Tests.CanonUses.categories_not_exhaustive' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CanonUses.categories_not_exhaustive

/-- info: 'TheoLib.Tests.CanonUses.noncanonical_not_automatically_classified' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CanonUses.noncanonical_not_automatically_classified

/-- info: 'TheoLib.Tests.CanonUses.book_part_and_title_separate' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CanonUses.book_part_and_title_separate

/-- info: 'TheoLib.Tests.CanonUses.empty_westminster' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CanonUses.empty_westminster

/-- info: 'TheoLib.Tests.CanonUses.empty_anglican' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CanonUses.empty_anglican

/-- info: 'TheoLib.Tests.CanonUses.vacuity_identified' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CanonUses.vacuity_identified

/-- info: 'TheoLib.Tests.CanonUses.permission_not_practice' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CanonUses.permission_not_practice

/-- info: 'TheoLib.Tests.CanonUses.comparison_in_generic_universe' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.CanonUses.comparison_in_generic_universe
