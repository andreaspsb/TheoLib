/-!
# Shared minimal sufficiency of Scripture for salvation

The approved S1 interpretation supplies a sufficiency premise for a documented
teaching domain and scriptural-grounding predicate. No real teaching catalogue,
truthfulness, imposition norm or reception of salvation is supplied globally.
See docs/specs/suficiencia-compartilhada/spec.md.
-/

namespace TheoLib.Prolegomena

universe u

/-- Candidate meanings and necessity judgments, without implicit relations. -/
structure SalvationTeachingContext where
  Teaching : Type u
  meaning : Teaching → Prop
  necessaryForSalvation : Teaching → Prop

/-- A supplied material-sufficiency premise, independent of imposition norms.
The quantified domain is the supplied candidates, not a certified complete catalogue
of all actual teachings necessary for salvation. -/
structure SalvationContentSufficiency (C : SalvationTeachingContext.{u})
    (supported : C.Teaching → Prop) : Prop where
  supportsNecessary : ∀ t, C.necessaryForSalvation t → supported t

/-- Apply sufficiency to a supplied necessity judgment. -/
theorem supported_of_necessary_for_salvation (C : SalvationTeachingContext.{u})
    (supported : C.Teaching → Prop)
    (hSufficiency : SalvationContentSufficiency C supported) (t : C.Teaching)
    (hNecessary : C.necessaryForSalvation t) : supported t :=
  hSufficiency.supportsNecessary t hNecessary

/-- Refute necessity using an explicit proof of no grounding, not missing records. -/
theorem not_necessary_for_salvation_of_unsupported (C : SalvationTeachingContext.{u})
    (supported : C.Teaching → Prop)
    (hSufficiency : SalvationContentSufficiency C supported) (t : C.Teaching)
    (hUnsupported : ¬ supported t) : ¬ C.necessaryForSalvation t :=
  fun hNecessary => hUnsupported (hSufficiency.supportsNecessary t hNecessary)

/-- Transport a supplied law through explicit inclusion of grounding predicates.
The converse inclusion and equivalence are not assumed or proved. -/
theorem salvation_sufficiency_of_grounding_inclusion (C : SalvationTeachingContext.{u})
    (specific shared : C.Teaching → Prop)
    (hSufficiency : SalvationContentSufficiency C specific)
    (hInclusion : ∀ t, specific t → shared t) :
    SalvationContentSufficiency C shared where
  supportsNecessary t hNecessary := hInclusion t (hSufficiency.supportsNecessary t hNecessary)

end TheoLib.Prolegomena
