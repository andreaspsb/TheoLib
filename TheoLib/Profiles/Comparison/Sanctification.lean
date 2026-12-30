import TheoLib.Profiles.Westminster.Sanctification
import TheoLib.Profiles.Wesleyan.Sanctification

set_option autoImplicit false

namespace TheoLib.Profiles

universe v u w

namespace Comparison

open TheoLib.Soteriology TheoLib.Christology Westminster Wesleyan

variable {O : Ontology.{v}} {M : HolinessModel O} {p : O.Person}

structure SharedCase {TM : TemporalModel.{v, w} O} (C : ChristologyContext O)
    (J : JustificationModel TM) (S : SanctificationModel O) (t : TM.Moment)
    (H : HolinessModel O) (x : O.Person) : Prop where
  confession : SanctificationConfession C J S t x
  regenerate : H.regenerate x
  reformed : WestminsterXIII H x
  methodist : ArticleXI H x

theorem remnant_at_perfect_love (r : WestminsterXIII M p) (m : ArticleXI M p) :
    ∃ s, M.admissible p s ∧ Entire M p s ∧ M.maySinLater p s ∧ ∀ i, M.remnant p s i := by
  obtain ⟨s, a, e, risk⟩ := m
  exact ⟨s, a, e, risk, (r s a).1⟩

theorem conflict_under_exclusion (r : WestminsterXIII M p) (m : ArticleXI M p)
    (h : Exclusion M p) : False := by
  obtain ⟨s, a, e, _, remnants⟩ := remnant_at_perfect_love r m
  exact h s a e.1 M.part (remnants M.part)

theorem distinct_from_current (r : Incomplete M p (M.current p)) (m : ArticleXI M p)
    (h : Exclusion M p) : ∃ s, M.admissible p s ∧ Entire M p s ∧ s ≠ M.current p := by
  obtain ⟨s, a, e, _⟩ := m
  refine ⟨s, a, e, ?_⟩
  intro eq
  subst s
  exact h _ a e.1 M.part (r.1 M.part)

end Comparison

end TheoLib.Profiles
