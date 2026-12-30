import TheoLib.Profiles.Comparison.Sanctification

set_option autoImplicit false

namespace TheoLib.Tests.SanctificationComparison

open TheoLib.Profiles TheoLib.Profiles.Westminster TheoLib.Profiles.Wesleyan
open TheoLib.Profiles.Comparison

open TheoLib.Christology TheoLib.Soteriology

def world : Ontology.{0} where
  Person := Bool
  Nature := Bool
  hasNature p n := n = false ∨ p = true
  isDivineNature n := n = true
  isHumanNature n := n = false

def christ : ChristologyContext world := ⟨true, true, false⟩
def time : TemporalModel.{0, 0} world := ⟨Bool, fun _ _ => True⟩

def accepted : JustificationModel time :=
  ⟨fun p => p = false, fun p x => p = false ∧ x = true,
    fun p x t => p = false ∧ x = true ∧ t = false, fun p x => p = false ∧ x = true,
    fun _ => False, fun p => p = false⟩

def life : SanctificationModel world :=
  ⟨fun p => p = false, fun p => p = false, fun p => p = false,
    fun p x => p = false ∧ x = true, fun p x => p = false ∧ x = true, fun _ => False⟩

theorem confession : SanctificationConfession christ accepted life false false :=
  ⟨⟨rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl, rfl⟩, ⟨rfl, rfl⟩, fun h => h, rfl⟩,
    rfl, rfl, rfl, fun h => h, fun h => h⟩

-- false is present, true is attainable. Both parts are inhabited.
def scenario (remaining : Bool → Prop) : HolinessModel.{0, 0, 0} world where
  State := Bool
  Part := Bool
  part := false
  regenerate p := p = false
  current _ := false
  admissible _ _ := True
  present _ := trivial
  remnant _ s _ := remaining s
  struggle _ s := remaining s
  lovesGodFully _ s := s = true
  lovesNeighborFully _ s := s = true
  righteous _ s := s = true
  holy _ s := s = true
  freeFromDominion _ s := s = true
  maySinLater _ _ := True
  infirmity _ s := s = true
  ignorance _ s := s = true
  mistake _ s := s = true

abbrev shared := scenario (fun _ => True)
abbrev restricted := scenario (fun s => s = false)

theorem attainable (r : Bool → Prop) : ArticleXI (scenario r) false :=
  ⟨true, trivial, ⟨⟨rfl, rfl⟩, rfl, rfl, rfl⟩, trivial⟩

theorem coexistence : SharedCase christ accepted life false shared false :=
  ⟨confession, rfl, fun _ _ => ⟨fun _ => trivial, trivial⟩, attainable _⟩

theorem two_parts : shared.admissible false true ∧ Entire shared false true ∧
    shared.remnant false true false ∧ shared.remnant false true true ∧
    (false : shared.Part) ≠ true ∧ shared.maySinLater false true ∧
    shared.infirmity false true ∧ shared.ignorance false true ∧ shared.mistake false true ∧
    ¬ PerfectLove shared false (shared.current false) :=
  ⟨trivial, ⟨⟨rfl, rfl⟩, rfl, rfl, rfl⟩, trivial, trivial, Bool.false_ne_true,
    trivial, rfl, rfl, rfl, fun h => Bool.false_ne_true h.1⟩

theorem conflict : ¬ Exclusion shared false :=
  conflict_under_exclusion coexistence.reformed coexistence.methodist

-- Exclusion and Westminster alone, with no state of full love.
def partialLife : HolinessModel world :=
  { shared with lovesGodFully := fun _ _ => False }

theorem westminster_alone : partialLife.regenerate false ∧ WestminsterXIII partialLife false ∧
    Exclusion partialLife false ∧ ¬ ArticleXI partialLife false :=
  ⟨rfl, fun _ _ => ⟨fun _ => trivial, trivial⟩, fun _ _ love => False.elim love.1,
    fun h => Exists.elim h (fun _ a => a.2.1.1.1)⟩

theorem exclusion : Exclusion restricted false := by
  intro s _ love _ rem
  exact Bool.false_ne_true (Eq.trans (Eq.symm rem) love.1)

theorem methodist_alone : restricted.regenerate false ∧ ArticleXI restricted false ∧
    Exclusion restricted false ∧ ¬ WestminsterXIII restricted false :=
  ⟨rfl, attainable _, exclusion, fun r => conflict_under_exclusion r (attainable _) exclusion⟩

theorem current_only :
    SanctificationConfession christ accepted life false false ∧ restricted.regenerate false ∧
    Incomplete restricted false (restricted.current false) ∧ ArticleXI restricted false ∧
    Exclusion restricted false ∧
    ∃ s, restricted.admissible false s ∧ Entire restricted false s ∧ s ≠ restricted.current false := by
  have now : Incomplete restricted false (restricted.current false) := ⟨fun _ => rfl, rfl⟩
  exact ⟨confession, rfl, now, attainable _, exclusion,
    distinct_from_current now (attainable _) exclusion⟩

theorem risk_without_remnant : restricted.admissible false true ∧
    restricted.maySinLater false true ∧ ∀ i, ¬ restricted.remnant false true i :=
  ⟨trivial, trivial, fun _ h => Bool.false_ne_true (Eq.symm h)⟩

#print axioms TheoLib.Scripture.Sanctification.sanctification_claim_holds
#print axioms sanctification_of_justification
#print axioms justification_and_renewal_of_atonement
#print axioms service_of_living_faith
#print axioms remnant_at_perfect_love
#print axioms conflict_under_exclusion
#print axioms distinct_from_current

#print axioms confession
#print axioms attainable
#print axioms coexistence
#print axioms two_parts
#print axioms conflict
#print axioms westminster_alone
#print axioms exclusion
#print axioms methodist_alone
#print axioms current_only
#print axioms risk_without_remnant
