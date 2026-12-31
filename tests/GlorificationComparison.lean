import TheoLib.Profiles.Comparison.Glorification

set_option autoImplicit false

namespace TheoLib.Tests.GlorificationComparison

open TheoLib TheoLib.Soteriology

inductive Person where
  | son | sleeper | living

abbrev world : Ontology.{0} :=
  ⟨Person, Bool, fun _ _ => True, fun n => n = true, fun n => n = false⟩

abbrev time : TemporalModel.{0,0} world := ⟨Nat, fun _ _ => True⟩

def faithful (x : Person) := x = .sleeper ∨ x = .living

open TheoLib.Profiles TheoLib.Profiles.Wesleyan TheoLib.Profiles.Westminster
open TheoLib.Profiles.Comparison

def holiness (actual : Bool) : HolinessModel.{0,0,0} world where
  State := Bool
  Part := Bool
  part := true
  regenerate := faithful
  current _ := actual
  admissible _ _ := True
  present _ := trivial
  remnant _ _ _ := False
  struggle _ _ := False
  lovesGodFully _ s := s = true
  lovesNeighborFully _ s := s = true
  righteous _ s := s = true
  holy _ s := s = true
  freeFromDominion _ s := s = true
  maySinLater _ _ := True
  infirmity _ _ := True
  ignorance _ _ := True
  mistake _ _ := True

def history (actual : Bool) : PersonalHistory (holiness actual) time where
  duringLife x s t := faithful x ∧ s = actual ∧ t = 2
  valid _ _ _ _ := trivial
  deceased x t := x = .sleeper ∧ t = 3
  perfectSoul x t := x = .sleeper ∧ t = 3
  awaitsBody x t := x = .sleeper ∧ t = 3
  soulInGlory x t := x = .sleeper ∧ t = 3

theorem love_present : LoveNow (TM := time) (holiness true) .sleeper 2 (history true) :=
  ⟨⟨.inl rfl, rfl, rfl⟩, ⟨⟨rfl, rfl⟩, rfl, rfl, rfl⟩, trivial⟩

theorem interim : Awaiting (TM := time) (holiness true) .sleeper 3 (history true) :=
  ⟨⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩

noncomputable def G : GlorificationModel time where
  coming c t := c = .son ∧ t = 4
  firstfruits c t := c = .son ∧ t = 1
  called x c := faithful x ∧ c = .son
  belongs x c t := faithful x ∧ c = .son ∧ t = 4
  promised x c t := faithful x ∧ c = .son ∧ t = 4
  before x _ := Person.rec (motive := fun _ => AtComing) .dead .dead .alive x
  raised x t := x = .sleeper ∧ t = 4
  toLife x t := x = .sleeper ∧ t = 4
  toJudgment _ _ := False
  changedAlive x t := x = .living ∧ t = 4
  incorruptible x t := faithful x ∧ t = 4
  conformed x c t := faithful x ∧ c = .son ∧ t = 4
  sharesGlory x c t := faithful x ∧ c = .son ∧ t = 4
  foreverWith x c t := faithful x ∧ c = .son ∧ t = 4
  hopesForLikeness x c := faithful x ∧ c = .son
  seeksPurity := faithful

theorem attainable_only : (holiness false).regenerate .sleeper ∧
    ArticleXI (holiness false) .sleeper ∧
    ¬ PerfectLove (holiness false) .sleeper ((holiness false).current .sleeper) ∧
    (true : Bool) ≠ (holiness false).current .sleeper :=
  ⟨.inl rfl, ⟨true, trivial, ⟨⟨rfl, rfl⟩, rfl, rfl, rfl⟩, trivial⟩,
    (fun h => by cases h.1), (fun h => by cases h)⟩

theorem remnant_of_mortality : ¬ G.incorruptible .sleeper 2 :=
  fun h => Nat.ne_of_lt (Nat.lt_succ_of_lt (Nat.lt_succ_self 2)) h.2

theorem love_test : ArticleXI (holiness true) .sleeper ∧
    ¬ GlorifiedBody G .sleeper .son 2 ∧
    ¬ (PerfectLove (holiness true) .sleeper true → GlorifiedBody G .sleeper .son 2) :=
  ⟨possibility_of_actual (TM := time) (holiness true) .sleeper 2 love_present, fun b => remnant_of_mortality b.1,
    love_implication_conflict love_present remnant_of_mortality⟩

theorem waiting : WaitingExcludes (holiness true) G .sleeper .son 3 (history true) :=
  fun _ b => Nat.ne_of_lt (Nat.lt_succ_self 3) b.1.2

theorem soul_test : (history true).soulInGlory .sleeper 3 ∧ ¬ GlorifiedBody G .sleeper .son 3 ∧
    ¬ ((history true).perfectSoul .sleeper 3 → GlorifiedBody G .sleeper .son 3) :=
  ⟨interim.2.2.1, soul_and_waiting interim waiting, soul_implication_conflict interim waiting⟩

-- Remove just the interpretive link between waiting and bodily incompleteness.
noncomputable def early : GlorificationModel time :=
  { G with
    incorruptible := fun x t => G.incorruptible x t ∨ (x = .sleeper ∧ t = 3)
    conformed := fun x c t => G.conformed x c t ∨ (x = .sleeper ∧ c = .son ∧ t = 3) }

theorem waiting_without_exclusion : Awaiting (TM := time) (holiness true) .sleeper 3 (history true) ∧
    GlorifiedBody early .sleeper .son 3 ∧
    ¬ WaitingExcludes (holiness true) early .sleeper .son 3 (history true) ∧
    LastDay early .sleeper .son 4 := by
  have b : GlorifiedBody early .sleeper .son 3 := ⟨.inr ⟨rfl, rfl⟩, .inr ⟨rfl, rfl, rfl⟩⟩
  exact ⟨interim, b, fun h => h interim.2.2.2 b,
    ⟨⟨⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩, .inl ⟨.inl rfl, rfl⟩, .inl ⟨.inl rfl, rfl, rfl⟩⟩⟩

theorem accepting_love_implication :
    let g : GlorificationModel time := { G with
      incorruptible := fun p t => G.incorruptible p t ∨ (p = .sleeper ∧ t = 2)
      conformed := fun p c t => G.conformed p c t ∨ (p = .sleeper ∧ c = .son ∧ t = 2) }
    LoveNow (TM := time) (holiness true) .sleeper 2 (history true) ∧
    (PerfectLove (holiness true) .sleeper true → GlorifiedBody g .sleeper .son 2) ∧
    WaitingExcludes (holiness true) g .sleeper .son 3 (history true) := by
  refine ⟨love_present, fun _ => ⟨.inr ⟨rfl, rfl⟩, .inr ⟨rfl, rfl, rfl⟩⟩, ?_⟩
  intro _ b
  exact b.1.elim (fun e => Nat.ne_of_lt (Nat.lt_succ_self 3) e.2) (fun e => Nat.ne_of_lt (Nat.lt_succ_self 2) e.2.symm)

theorem still_living : G.before .living 4 = .alive ∧ ¬ (history true).deceased .living 3 ∧
    ¬ G.raised .living 4 ∧ LastDay G .living .son 4 :=
  ⟨rfl, (fun e => by cases e.1), (fun e => by cases e.1),
    ⟨rfl, rfl⟩, ⟨.inr rfl, rfl⟩, ⟨.inr rfl, rfl, rfl⟩⟩

-- Audits
#print axioms Wesleyan.possibility_of_actual
#print axioms Comparison.soul_and_waiting
#print axioms Comparison.love_implication_conflict
#print axioms Comparison.soul_implication_conflict
#print axioms Comparison.bodily_fulfillment
#print axioms love_present
#print axioms interim
#print axioms attainable_only
#print axioms remnant_of_mortality
#print axioms love_test
#print axioms waiting
#print axioms soul_test
#print axioms waiting_without_exclusion
#print axioms accepting_love_implication
#print axioms still_living

end TheoLib.Tests.GlorificationComparison
