import TheoLib.Prolegomena.Scripture
import TheoLib.Prolegomena.Sufficiency

/-!
# Shared minimal divine communication of salvation teaching

Witnesses connect teachings to the same scripturally and divinely attributed
claim. Neither truthfulness nor semantic preservation is built into this law.
See docs/specs/comunicacao-divina-compartilhada/spec.md.
-/

namespace TheoLib.Prolegomena

universe u v

/-- A supplied interpretive link, without an implicit law about meanings. -/
structure ScripturalTeachingLink (C : SalvationTeachingContext.{u})
    (S : ScriptureModel.{v}) where
  expresses : S.Claim → C.Teaching → Prop

/-- Grounding by an explicitly linked, scripturally attributed claim. -/
def ScripturallyExpressed {C : SalvationTeachingContext.{u}}
    (S : ScriptureModel.{v}) (L : ScripturalTeachingLink C S)
    (t : C.Teaching) : Prop :=
  ∃ c, S.affirmed c ∧ L.expresses c t

/-- One claim must satisfy all three judgments; meanings need not hold. -/
def DivinelyCommunicated {C : SalvationTeachingContext.{u}}
    (S : ScriptureModel.{v}) (D : DivineAffirmationModel S)
    (L : ScripturalTeachingLink C S) (t : C.Teaching) : Prop :=
  ∃ c, S.affirmed c ∧ L.expresses c t ∧ D.affirms c

/-- An explicit premise for necessary teachings, not universal attribution A. -/
structure SalvationDivineCommunication (C : SalvationTeachingContext.{u})
    (S : ScriptureModel.{v}) (D : DivineAffirmationModel S)
    (L : ScripturalTeachingLink C S) : Prop where
  communicatesNecessary : ∀ t, C.necessaryForSalvation t →
    DivinelyCommunicated S D L t

/-- Expose the single claim witnessing communication of a necessary teaching. -/
theorem divine_communication_witness_of_necessary
    (C : SalvationTeachingContext.{u}) (S : ScriptureModel.{v})
    (D : DivineAffirmationModel S) (L : ScripturalTeachingLink C S)
    (hCommunication : SalvationDivineCommunication C S D L) (t : C.Teaching)
    (hNecessary : C.necessaryForSalvation t) :
    ∃ c, S.affirmed c ∧ L.expresses c t ∧ D.affirms c :=
  hCommunication.communicatesNecessary t hNecessary

/-- Derive sufficiency only for this explicit grounding predicate. -/
theorem salvation_sufficiency_of_divine_communication
    (C : SalvationTeachingContext.{u}) (S : ScriptureModel.{v})
    (D : DivineAffirmationModel S) (L : ScripturalTeachingLink C S)
    (hCommunication : SalvationDivineCommunication C S D L) :
    SalvationContentSufficiency C (ScripturallyExpressed S L) where
  supportsNecessary t hNecessary := by
    obtain ⟨c, hScripture, hLink, _⟩ := hCommunication.communicatesNecessary t hNecessary
    exact ⟨c, hScripture, hLink⟩

/-- Universal attribution is sufficient with witnessed grounding, not required by CD. -/
theorem salvation_divine_communication_of_sufficiency_and_attribution
    (C : SalvationTeachingContext.{u}) (S : ScriptureModel.{v})
    (D : DivineAffirmationModel S) (L : ScripturalTeachingLink C S)
    (hSufficiency : SalvationContentSufficiency C (ScripturallyExpressed S L))
    (hAttribution : ScripturalAffirmationsAreDivine S D) :
    SalvationDivineCommunication C S D L where
  communicatesNecessary t hNecessary := by
    obtain ⟨c, hScripture, hLink⟩ := hSufficiency.supportsNecessary t hNecessary
    exact ⟨c, hScripture, hLink, hAttribution.toDivine c hScripture⟩

/-- A meaning follows only with separate truthfulness B and semantic transport. -/
theorem necessary_teaching_holds_of_divine_truthfulness
    (C : SalvationTeachingContext.{u}) (S : ScriptureModel.{v})
    (D : DivineAffirmationModel S) (L : ScripturalTeachingLink C S)
    (hCommunication : SalvationDivineCommunication C S D L)
    (hTruthfulness : DivineTruthfulness S D)
    (hMeaning : ∀ c t, L.expresses c t → S.meaning c → C.meaning t)
    (t : C.Teaching) (hNecessary : C.necessaryForSalvation t) : C.meaning t := by
  obtain ⟨c, _, hLink, hDivine⟩ := hCommunication.communicatesNecessary t hNecessary
  exact hMeaning c t hLink (hTruthfulness.sound c hDivine)

end TheoLib.Prolegomena
