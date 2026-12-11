import TheoLib.Core.Scripture

/-!
# Prolegomena reference pilot

Divine attribution and truthfulness are supplied separately. Authorship is
represented only in the assertive sense described in docs/prolegomenos/piloto-prolegomenos.md.
Sources, scope and theorem records are in docs/prolegomenos/prolegomenos-resultados.md.
These conditional results do not prove inspiration or interpretive fidelity.
-/

namespace TheoLib.Prolegomena

universe u

/-- A supplied judgment attributing interpreted claims to divine affirmation. -/
structure DivineAffirmationModel (S : ScriptureModel.{u}) where
  affirms : S.Claim → Prop

/-- Premise A: scripturally attributed affirmations are attributed to God.
This does not model the entire process of inspiration or textual transmission. -/
structure ScripturalAffirmationsAreDivine (S : ScriptureModel.{u})
    (D : DivineAffirmationModel S) : Prop where
  toDivine : ∀ c, S.affirmed c → D.affirms c

/-- Premise B: each divinely attributed affirmation's supplied meaning holds.
Its scope is this model's claim domain, not a complete theory of divine speech. -/
structure DivineTruthfulness (S : ScriptureModel.{u})
    (D : DivineAffirmationModel S) : Prop where
  sound : ∀ c, D.affirms c → S.meaning c

/-- Compose the explicit attribution and truthfulness premises.
The resulting law is derived, rather than stored in either premise record. -/
theorem scripture_truthfulness_of_divine_affirmations
    (S : ScriptureModel) (D : DivineAffirmationModel S)
    (hAuthorship : ScripturalAffirmationsAreDivine S D)
    (hTruthfulness : DivineTruthfulness S D) : ScriptureTruthfulness S where
  sound c hc := hTruthfulness.sound c (hAuthorship.toDivine c hc)

/-- Derive the meaning of a scripturally attributed claim under both premises. -/
theorem scriptural_claim_holds (S : ScriptureModel) (D : DivineAffirmationModel S)
    (hAuthorship : ScripturalAffirmationsAreDivine S D)
    (hTruthfulness : DivineTruthfulness S D) (c : S.Claim)
    (hc : S.affirmed c) : S.meaning c :=
  affirmed_claim_holds S
    (scripture_truthfulness_of_divine_affirmations S D hAuthorship hTruthfulness) c hc

/-- Incompatible supplied meanings cannot both be scripturally attributed
under the two premises. Incompatibility is itself an explicit hypothesis. -/
theorem incompatible_scriptural_claims_not_both_affirmed
    (S : ScriptureModel) (D : DivineAffirmationModel S)
    (hAuthorship : ScripturalAffirmationsAreDivine S D)
    (hTruthfulness : DivineTruthfulness S D) (c d : S.Claim)
    (hIncompatible : S.meaning c → S.meaning d → False) :
    ¬ (S.affirmed c ∧ S.affirmed d) := by
  intro h
  exact hIncompatible
    (scriptural_claim_holds S D hAuthorship hTruthfulness c h.1)
    (scriptural_claim_holds S D hAuthorship hTruthfulness d h.2)

end TheoLib.Prolegomena
