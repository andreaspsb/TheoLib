import TheoLib.Core.Scripture

/-!
# Partial BFM 2000 I veracity profile

The supplied model must represent the documented scriptural domain and meanings.
This record supplies no authenticity certificate or automatic translation clause.
See docs/specs/inerrancia-bfm-ag/spec.md.
-/

namespace TheoLib.Profiles.Bfm2000

universe u

/-- A supplied veracity premise for an identified model, not an instance for all models. -/
structure ScriptureVeracity (S : ScriptureModel.{u}) : Prop where
  truthfulness : ScriptureTruthfulness S

end TheoLib.Profiles.Bfm2000
