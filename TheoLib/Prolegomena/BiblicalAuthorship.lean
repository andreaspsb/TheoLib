import TheoLib.Scripture.Inspiration
import TheoLib.Prolegomena.Scripture

/-! Human witnesses and an explicit biblical route to the existing premise A. -/
namespace TheoLib.Prolegomena

open TheoLib.Scripture.Inspiration

universe u v w x

/-- Correspondence alone supplies neither mediation nor target attribution. -/
structure ScripturalAuthorshipRepresentation {O : Ontology.{u}}
    (C : ScripturalAuthorshipContext.{u, v, w} O) (S : ScriptureModel.{x}) where
  represents : S.Claim → C.Text → C.Content → Prop

/-- Exhibit the same human contributor and communicator for a represented claim. -/
theorem human_mediation_of_scriptural_claim {O : Ontology.{u}}
    (C : ScripturalAuthorshipContext.{u, v, w} O) (S : ScriptureModel.{x})
    (R : ScripturalAuthorshipRepresentation C S)
    (hInspiration : BiblicalScriptureInspiration C) (hMediation : InspiredHumanMediation C)
    (hRepresentation : ∀ c, S.affirmed c →
      ∃ text content, C.isScripture text ∧ C.asserts text content ∧ R.represents c text content)
    (c : S.Claim) (hc : S.affirmed c) :
    ∃ text content person,
      C.isScripture text ∧ C.asserts text content ∧ R.represents c text content ∧
      O.HasHumanNature person ∧ C.contributed person text ∧
      C.communicatesThrough person text content := by
  obtain ⟨text, content, hScripture, hAsserted, hLink⟩ := hRepresentation c hc
  have hInspired := biblical_scripture_inspiration_holds C hInspiration text hScripture
  obtain ⟨person, hHuman, hContributed, hCommunicates⟩ :=
    hMediation.mediates text hScripture hInspired content hAsserted
  exact ⟨text, content, person, hScripture, hAsserted, hLink,
    hHuman, hContributed, hCommunicates⟩

/-- Transport attribution using the same witnesses and their equivalent meanings. -/
theorem scriptural_claim_is_divine_of_biblical_inspiration {O : Ontology.{u}}
    (C : ScripturalAuthorshipContext.{u, v, w} O) (S : ScriptureModel.{x})
    (D : DivineAffirmationModel S) (R : ScripturalAuthorshipRepresentation C S)
    (hInspiration : BiblicalScriptureInspiration C) (hMediation : InspiredHumanMediation C)
    (hRepresentation : ∀ c, S.affirmed c →
      ∃ text content, C.isScripture text ∧ C.asserts text content ∧ R.represents c text content)
    (hMeaning : ∀ c text content, R.represents c text content →
      (C.meaning content ↔ S.meaning c))
    (hTransport : ∀ c text content person, R.represents c text content →
      (C.meaning content ↔ S.meaning c) → O.HasHumanNature person →
      C.contributed person text → C.communicatesThrough person text content → D.affirms c)
    (c : S.Claim) (hc : S.affirmed c) : D.affirms c := by
  obtain ⟨text, content, person, _, _, hLink, hHuman, hContributed, hCommunicates⟩ :=
    human_mediation_of_scriptural_claim C S R hInspiration hMediation hRepresentation c hc
  exact hTransport c text content person hLink (hMeaning c text content hLink)
    hHuman hContributed hCommunicates

/-- Produce A without assuming it or the independent truthfulness premise B. -/
theorem scriptural_affirmations_are_divine_of_biblical_inspiration {O : Ontology.{u}}
    (C : ScripturalAuthorshipContext.{u, v, w} O) (S : ScriptureModel.{x})
    (D : DivineAffirmationModel S) (R : ScripturalAuthorshipRepresentation C S)
    (hInspiration : BiblicalScriptureInspiration C) (hMediation : InspiredHumanMediation C)
    (hRepresentation : ∀ c, S.affirmed c →
      ∃ text content, C.isScripture text ∧ C.asserts text content ∧ R.represents c text content)
    (hMeaning : ∀ c text content, R.represents c text content →
      (C.meaning content ↔ S.meaning c))
    (hTransport : ∀ c text content person, R.represents c text content →
      (C.meaning content ↔ S.meaning c) → O.HasHumanNature person →
      C.contributed person text → C.communicatesThrough person text content → D.affirms c) :
    ScripturalAffirmationsAreDivine S D where
  toDivine c hc := scriptural_claim_is_divine_of_biblical_inspiration C S D R
    hInspiration hMediation hRepresentation hMeaning hTransport c hc

end TheoLib.Prolegomena
