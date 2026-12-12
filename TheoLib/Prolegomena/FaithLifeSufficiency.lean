import TheoLib.Prolegomena.Sufficiency

/-!
# Shared material sufficiency for Christian faith and life

The domain, necessity and scriptural grounding are supplied explicitly.
The law does not classify real teachings, certify interpretations or prescribe
every individual circumstance. See docs/specs/suficiencia-fe-vida/spec.md.
-/

namespace TheoLib.Prolegomena

universe u

/-- A supplied material-sufficiency premise for an explicit teaching domain.
Its necessity predicate is not identified with salvific necessity. -/
structure FaithLifeContentSufficiency (Teaching : Type u)
    (necessaryForFaithLife supported : Teaching → Prop) : Prop where
  supportsNecessary : ∀ t, necessaryForFaithLife t → supported t

/-- Apply sufficiency to an explicit judgment of necessity for faith and life. -/
theorem supported_of_necessary_for_faith_life (Teaching : Type u)
    (necessaryForFaithLife supported : Teaching → Prop)
    (hSufficiency : FaithLifeContentSufficiency Teaching necessaryForFaithLife supported)
    (t : Teaching) (hNecessary : necessaryForFaithLife t) : supported t :=
  hSufficiency.supportsNecessary t hNecessary

/-- Refute necessity using proof of no grounding, not a missing search result. -/
theorem not_necessary_for_faith_life_of_unsupported (Teaching : Type u)
    (necessaryForFaithLife supported : Teaching → Prop)
    (hSufficiency : FaithLifeContentSufficiency Teaching necessaryForFaithLife supported)
    (t : Teaching) (hUnsupported : ¬ supported t) : ¬ necessaryForFaithLife t :=
  fun hNecessary => hUnsupported (hSufficiency.supportsNecessary t hNecessary)

/-- Transport grounding through an explicit inclusion, preserving necessity. -/
theorem faith_life_sufficiency_of_grounding_inclusion (Teaching : Type u)
    (necessaryForFaithLife specific shared : Teaching → Prop)
    (hSufficiency : FaithLifeContentSufficiency Teaching necessaryForFaithLife specific)
    (hInclusion : ∀ t, specific t → shared t) :
    FaithLifeContentSufficiency Teaching necessaryForFaithLife shared where
  supportsNecessary t hn := hInclusion t (hSufficiency.supportsNecessary t hn)

/-- Recover S1 on the same candidates only with domain and grounding inclusions. -/
theorem salvation_sufficiency_of_faith_life_sufficiency
    (C : SalvationTeachingContext.{u})
    (necessaryForFaithLife faithLifeGrounding salvationGrounding : C.Teaching → Prop)
    (hSufficiency : FaithLifeContentSufficiency C.Teaching
      necessaryForFaithLife faithLifeGrounding)
    (hDomain : ∀ t, C.necessaryForSalvation t → necessaryForFaithLife t)
    (hGrounding : ∀ t, faithLifeGrounding t → salvationGrounding t) :
    SalvationContentSufficiency C salvationGrounding where
  supportsNecessary t hn :=
    hGrounding t (hSufficiency.supportsNecessary t (hDomain t hn))

end TheoLib.Prolegomena
