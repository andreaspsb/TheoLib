import TheoLib.Core

/-!
# Named context controls

These finite models test designation, distinction and exhaustivity. They do not
establish a complete doctrine of monotheism, Trinity or hypostatic union.
-/

namespace TheoLib.Tests.ContextModels

inductive Person where
  | alpha
  | beta
  | gamma
  | delta

inductive Nature where
  | divine
  | human

def three : Ontology where
  Person := Person
  Nature := Nature
  hasNature p n :=
    match n with
    | .divine =>
      match p with
      | .alpha => True
      | .beta => True
      | .gamma => True
      | .delta => False
    | .human =>
      match p with
      | .alpha => False
      | .beta => True
      | .gamma => False
      | .delta => False
  isDivineNature
    | .divine => True
    | .human => False
  isHumanNature
    | .divine => False
    | .human => True

def names : TrinityContext three where
  father := .alpha
  son := .beta
  spirit := .gamma
  divineNature := .divine

theorem names_distinct : names.Distinct := by
  refine ⟨?_, ?_, ?_⟩ <;> intro h <;> cases h

theorem names_share_divine_nature : names.ShareDivineNature :=
  ⟨True.intro, True.intro, True.intro, True.intro⟩

theorem fourth_not_divine : ¬ three.IsDivinePerson .delta := by
  intro h
  cases h with
  | intro n hn =>
    cases n with
    | divine => exact hn.1
    | human => exact hn.1

theorem names_exhaustive : names.Exhaustive := by
  intro p hp
  cases p with
  | alpha => exact Or.inl rfl
  | beta => exact Or.inr (Or.inl rfl)
  | gamma => exact Or.inr (Or.inr rfl)
  | delta => exact False.elim (fourth_not_divine hp)

/-- Count the divine predicate, not the entire four-person domain. -/
theorem three_exact_witnesses :
    ∃ a b c : three.Person, (a ≠ b ∧ a ≠ c ∧ b ≠ c) ∧
      ∀ p, three.IsDivinePerson p ↔ p = a ∨ p = b ∨ p = c :=
  names.exactly_three_divine_persons
    names_distinct names_share_divine_nature names_exhaustive

def collapsed : TrinityContext three := { names with son := .alpha }

theorem coincident_names_not_distinct :
    collapsed.father = collapsed.son ∧ ¬ collapsed.Distinct := by
  exact ⟨rfl, fun h => h.1 rfl⟩

def four : Ontology := { three with hasNature := fun _ _ => True }

def fourNames : TrinityContext four where
  father := .alpha
  son := .beta
  spirit := .gamma
  divineNature := .divine

theorem fourth_prevents_exhaustivity :
    fourNames.Distinct ∧ fourNames.ShareDivineNature ∧
      four.IsDivinePerson .delta ∧ ¬ fourNames.Exhaustive := by
  refine ⟨names_distinct, ⟨True.intro, True.intro, True.intro, True.intro⟩,
    ⟨.divine, True.intro, True.intro⟩, ?_⟩
  intro h
  have hp := h .delta ⟨.divine, True.intro, True.intro⟩
  cases hp with
  | inl heq => cases heq
  | inr hp =>
    cases hp with
    | inl heq => cases heq
    | inr heq => cases heq

def noneDivine : Ontology := { three with hasNature := fun _ _ => False }

def vacuousNames : TrinityContext noneDivine where
  father := .alpha
  son := .beta
  spirit := .gamma
  divineNature := .divine

/-- Exhaustivity alone does not assert that any designated person is divine. -/
theorem exhaustivity_without_divine_witnesses :
    vacuousNames.Distinct ∧ vacuousNames.Exhaustive ∧
      ¬ vacuousNames.ShareDivineNature := by
  refine ⟨names_distinct, ?_, ?_⟩
  · intro _ hp
    exact hp.elim (fun _ hn => False.elim hn.1)
  · intro h
    exact h.2.1

def christology : ChristologyContext three where
  christ := .beta
  divineNature := .divine
  humanNature := .human

theorem christ_has_two_distinct_natures :
    christology.HasDivineAndHumanNatures ∧
      christology.divineNature ≠ christology.humanNature := by
  refine ⟨⟨True.intro, True.intro, True.intro, True.intro⟩, ?_⟩
  intro h
  cases h

theorem son_human_by_identification : three.HasHumanNature names.son :=
  christology.son_has_human_nature names christ_has_two_distinct_natures.1 rfl

def unlinked : TrinityContext three :=
  { names with father := .beta, son := .alpha }

/-- A Christological context does not automatically identify its person with a Son. -/
theorem contexts_need_identity_premise :
    unlinked.Distinct ∧ unlinked.ShareDivineNature ∧ unlinked.Exhaustive ∧
      christology.HasDivineAndHumanNatures ∧ christology.christ ≠ unlinked.son ∧
      ¬ three.HasHumanNature unlinked.son := by
  refine ⟨?_, ⟨True.intro, True.intro, True.intro, True.intro⟩, ?_,
    christ_has_two_distinct_natures.1, ?_, ?_⟩
  · refine ⟨?_, ?_, ?_⟩ <;> intro h <;> cases h
  · intro p hp
    cases p with
    | alpha => exact Or.inr (Or.inl rfl)
    | beta => exact Or.inl rfl
    | gamma => exact Or.inr (Or.inr rfl)
    | delta => exact False.elim (fourth_not_divine hp)
  · intro h
    cases h
  · intro h
    cases h with
    | intro n hn =>
      cases n with
      | divine => exact hn.2
      | human => exact hn.1

def coincidentNatures : ChristologyContext three :=
  { christology with humanNature := .divine }

theorem nature_names_may_coincide :
    coincidentNatures.divineNature = coincidentNatures.humanNature ∧
      ¬ coincidentNatures.HasDivineAndHumanNatures :=
  ⟨rfl, fun h => h.2.1⟩

/-! Audit the general results and each model control. -/

/-- info: 'TheoLib.TrinityContext.divine_person_iff_named' does not depend on any axioms -/
#guard_msgs in
#print axioms TrinityContext.divine_person_iff_named

/-- info: 'TheoLib.TrinityContext.exactly_three_divine_persons' does not depend on any axioms -/
#guard_msgs in
#print axioms TrinityContext.exactly_three_divine_persons

/-- info: 'TheoLib.ChristologyContext.son_has_human_nature' does not depend on any axioms -/
#guard_msgs in
#print axioms ChristologyContext.son_has_human_nature

/-- info: 'TheoLib.Tests.ContextModels.names_distinct' does not depend on any axioms -/
#guard_msgs in
#print axioms names_distinct

/-- info: 'TheoLib.Tests.ContextModels.names_share_divine_nature' does not depend on any axioms -/
#guard_msgs in
#print axioms names_share_divine_nature

/-- info: 'TheoLib.Tests.ContextModels.fourth_not_divine' does not depend on any axioms -/
#guard_msgs in
#print axioms fourth_not_divine

/-- info: 'TheoLib.Tests.ContextModels.names_exhaustive' does not depend on any axioms -/
#guard_msgs in
#print axioms names_exhaustive

/-- info: 'TheoLib.Tests.ContextModels.three_exact_witnesses' does not depend on any axioms -/
#guard_msgs in
#print axioms three_exact_witnesses

/-- info: 'TheoLib.Tests.ContextModels.coincident_names_not_distinct' does not depend on any axioms -/
#guard_msgs in
#print axioms coincident_names_not_distinct

/-- info: 'TheoLib.Tests.ContextModels.fourth_prevents_exhaustivity' does not depend on any axioms -/
#guard_msgs in
#print axioms fourth_prevents_exhaustivity

/-- info: 'TheoLib.Tests.ContextModels.exhaustivity_without_divine_witnesses' does not depend on any axioms -/
#guard_msgs in
#print axioms exhaustivity_without_divine_witnesses

/-- info: 'TheoLib.Tests.ContextModels.christ_has_two_distinct_natures' does not depend on any axioms -/
#guard_msgs in
#print axioms christ_has_two_distinct_natures

/-- info: 'TheoLib.Tests.ContextModels.son_human_by_identification' does not depend on any axioms -/
#guard_msgs in
#print axioms son_human_by_identification

/-- info: 'TheoLib.Tests.ContextModels.contexts_need_identity_premise' does not depend on any axioms -/
#guard_msgs in
#print axioms contexts_need_identity_premise

/-- info: 'TheoLib.Tests.ContextModels.nature_names_may_coincide' does not depend on any axioms -/
#guard_msgs in
#print axioms nature_names_may_coincide

end TheoLib.Tests.ContextModels
