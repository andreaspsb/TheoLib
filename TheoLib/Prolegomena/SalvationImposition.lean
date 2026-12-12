import TheoLib.Prolegomena.Sufficiency

/-!
# Shared minimal limit on human salvation requirements

Classification, normative prohibition and actual practice are supplied separately.
The meaning of the classified domain is documented in
docs/specs/limites-imposicao-compartilhados/spec.md; names do not certify that
a particular predicate correctly classifies real religious requirements.
-/

namespace TheoLib.Prolegomena

universe u

/-- A supplied prohibition restricted to an explicitly classified domain.
This law neither classifies candidates nor certifies their lack of grounding. -/
structure HumanSalvationImpositionLimit (C : SalvationTeachingContext.{u})
    (merelyHuman forbidsAsNecessary : C.Teaching → Prop) : Prop where
  forbidsHuman : ∀ t, merelyHuman t → forbidsAsNecessary t

/-- Apply the supplied law to an explicit classification judgment. -/
theorem forbidden_as_necessary_of_human_requirement (C : SalvationTeachingContext.{u})
    (merelyHuman forbidsAsNecessary : C.Teaching → Prop)
    (hLimit : HumanSalvationImpositionLimit C merelyHuman forbidsAsNecessary)
    (t : C.Teaching) (hHuman : merelyHuman t) : forbidsAsNecessary t :=
  hLimit.forbidsHuman t hHuman

/-- Actual non-imposition additionally requires conformity to the prohibition. -/
theorem not_imposed_as_necessary_of_human_requirement (C : SalvationTeachingContext.{u})
    (merelyHuman forbidsAsNecessary : C.Teaching → Prop)
    (hLimit : HumanSalvationImpositionLimit C merelyHuman forbidsAsNecessary)
    (imposesAsNecessary : C.Teaching → Prop)
    (hConforms : ∀ t, forbidsAsNecessary t → ¬ imposesAsNecessary t)
    (t : C.Teaching) (hHuman : merelyHuman t) : ¬ imposesAsNecessary t :=
  hConforms t (hLimit.forbidsHuman t hHuman)

/-- Restrict the classified domain through inclusion; do not enlarge it. -/
theorem human_imposition_limit_of_class_inclusion (C : SalvationTeachingContext.{u})
    (source target forbidsAsNecessary : C.Teaching → Prop)
    (hLimit : HumanSalvationImpositionLimit C source forbidsAsNecessary)
    (hInclusion : ∀ t, target t → source t) :
    HumanSalvationImpositionLimit C target forbidsAsNecessary where
  forbidsHuman t ht := hLimit.forbidsHuman t (hInclusion t ht)

end TheoLib.Prolegomena
