import TheoLib.Prolegomena.DivineCommunication

/-!
# Shared minimal truth of communicated salvation teaching

Restricted truthfulness supplies a true claim witness, not semantic fidelity or
universal truthfulness B. Availability of communication remains a separate premise.
See docs/specs/verdade-ensino-salvacao-compartilhada/spec.md.
-/

namespace TheoLib.Prolegomena

universe u v

/-- All attribution, interpretation and truth judgments concern the same claim. -/
def TruthfullyDivinelyCommunicated {C : SalvationTeachingContext.{u}}
    (S : ScriptureModel.{v}) (D : DivineAffirmationModel S)
    (L : ScripturalTeachingLink C S) (t : C.Teaching) : Prop :=
  ∃ c, S.affirmed c ∧ L.expresses c t ∧ D.affirms c ∧ S.meaning c

/-- A supplied restricted law; communication and fidelity are not fields of it. -/
structure SalvationCommunicationTruthfulness (C : SalvationTeachingContext.{u})
    (S : ScriptureModel.{v}) (D : DivineAffirmationModel S)
    (L : ScripturalTeachingLink C S) : Prop where
  soundNecessary : ∀ t, C.necessaryForSalvation t →
    DivinelyCommunicated S D L t → TruthfullyDivinelyCommunicated S D L t

/-- Forget only the truth component of the supplied witness. -/
theorem divine_communication_of_truthful_communication
    (C : SalvationTeachingContext.{u}) (S : ScriptureModel.{v})
    (D : DivineAffirmationModel S) (L : ScripturalTeachingLink C S)
    (t : C.Teaching) (h : TruthfullyDivinelyCommunicated S D L t) :
    DivinelyCommunicated S D L t := by
  obtain ⟨c, hs, hl, hd, _⟩ := h
  exact ⟨c, hs, hl, hd⟩

/-- Expose a true witness after receiving necessity and communication separately. -/
theorem truthful_communication_witness_of_necessary
    (C : SalvationTeachingContext.{u}) (S : ScriptureModel.{v})
    (D : DivineAffirmationModel S) (L : ScripturalTeachingLink C S)
    (hTruth : SalvationCommunicationTruthfulness C S D L) (t : C.Teaching)
    (hNecessary : C.necessaryForSalvation t)
    (hCommunicated : DivinelyCommunicated S D L t) :
    ∃ c, S.affirmed c ∧ L.expresses c t ∧ D.affirms c ∧ S.meaning c :=
  hTruth.soundNecessary t hNecessary hCommunicated

/-- Universal B is sufficient for the restricted law, without CD or fidelity. -/
theorem salvation_communication_truthfulness_of_divine_truthfulness
    (C : SalvationTeachingContext.{u}) (S : ScriptureModel.{v})
    (D : DivineAffirmationModel S) (L : ScripturalTeachingLink C S)
    (hTruthfulness : DivineTruthfulness S D) :
    SalvationCommunicationTruthfulness C S D L where
  soundNecessary _ _ hCommunicated := by
    obtain ⟨c, hs, hl, hd⟩ := hCommunicated
    exact ⟨c, hs, hl, hd, hTruthfulness.sound c hd⟩

/-- The teaching meaning follows only after explicit semantic transport. -/
theorem necessary_teaching_holds_of_salvation_communication_truthfulness
    (C : SalvationTeachingContext.{u}) (S : ScriptureModel.{v})
    (D : DivineAffirmationModel S) (L : ScripturalTeachingLink C S)
    (hCommunication : SalvationDivineCommunication C S D L)
    (hTruth : SalvationCommunicationTruthfulness C S D L)
    (hMeaning : ∀ c t, L.expresses c t → S.meaning c → C.meaning t)
    (t : C.Teaching) (hNecessary : C.necessaryForSalvation t) : C.meaning t := by
  obtain ⟨c, _, hl, _, hm⟩ :=
    hTruth.soundNecessary t hNecessary (hCommunication.communicatesNecessary t hNecessary)
  exact hMeaning c t hl hm

end TheoLib.Prolegomena
