/-!
# Interpreted scriptural claims

The supplied model separates claim identifiers, formal meanings and attribution
to Scripture. No truthfulness law or textual interpretation is supplied globally.
-/

namespace TheoLib

universe u

/-- A model of interpreted claims, independent of the ontology vocabulary.
Source references and interpretive justification require documentary review. -/
structure ScriptureModel where
  Claim : Type u
  meaning : Claim → Prop
  affirmed : Claim → Prop

/-- An explicit premise that every attributed claim's supplied meaning holds.
This is not automatically assumed or derived from the authority formulation C1. -/
structure ScriptureTruthfulness (S : ScriptureModel) : Prop where
  sound : ∀ c, S.affirmed c → S.meaning c

/-- Apply the supplied truthfulness premise to an attributed claim.
This does not prove inspiration, truthfulness or fidelity of the interpretation. -/
theorem affirmed_claim_holds (S : ScriptureModel)
    (h : ScriptureTruthfulness S) (c : S.Claim)
    (hc : S.affirmed c) : S.meaning c :=
  h.sound c hc

end TheoLib
