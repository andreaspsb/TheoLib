import TheoLib.Prolegomena.SalvationImposition
import TheoLib.Profiles.Salvation

/-!
# Explicit bridge from broad profile limits to the shared restricted law

The grounding judgment is supplied, not inferred from the name of a predicate
or from missing records. Articles and EUB grounding retain their distinct routes.
-/

namespace TheoLib.Profiles.Comparison

universe u

/-- A broad law covers classified requirements only with explicit lack of grounding. -/
theorem human_imposition_limit_of_unsupported (C : Prolegomena.SalvationTeachingContext.{u})
    (supported : C.Teaching → Prop) (N : Salvation.SalvationImpositionNorm C)
    (merelyHuman : C.Teaching → Prop)
    (hBroad : Salvation.SalvationImpositionLimit C supported N)
    (hNoGrounding : ∀ t, merelyHuman t → ¬ supported t) :
    Prolegomena.HumanSalvationImpositionLimit C merelyHuman N.forbidsAsNecessary where
  forbidsHuman t ht := hBroad.forbidsUnsupported t (hNoGrounding t ht)

end TheoLib.Profiles.Comparison
