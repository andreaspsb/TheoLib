import TheoLib.Core.Ontology
import TheoLib.Core.Scripture

/-!
# Scripture inspiration and an explicit human mediation premise

The formal biblical premise is the approved reading of 2 Timothy 3:16.
The systematic mediation premise is separate; the other three approved
readings retain their documentary roles. No authors are selected globally.
See docs/prolegomenos/consolidacao-atribuicao-divina-ampla.md.
-/
namespace TheoLib.Scripture.Inspiration

universe u v w

/-- Supplied text, content, authorship and communication judgments. -/
structure ScripturalAuthorshipContext (O : Ontology.{u}) where
  Text : Type v
  Content : Type w
  isScripture : Text → Prop
  inspired : Text → Prop
  asserts : Text → Content → Prop
  meaning : Content → Prop
  contributed : O.Person → Text → Prop
  communicatesThrough : O.Person → Text → Content → Prop

inductive Claim where
  | scriptureInspiredSecondTim316

/-- Record attribution of the interpreted claim without proving its meaning. -/
def scripture {O : Ontology.{u}} (C : ScripturalAuthorshipContext.{u, v, w} O) :
    ScriptureModel where
  Claim := Claim
  meaning _ := ∀ text, C.isScripture text → C.inspired text
  affirmed _ := True

/-- The selected biblical interpretation is supplied explicitly. -/
structure BiblicalScriptureInspiration {O : Ontology.{u}}
    (C : ScripturalAuthorshipContext.{u, v, w} O) : Prop where
  secondTim316 : (scripture C).meaning .scriptureInspiredSecondTim316

/-- A systematic interpretive premise, not a definition of inspiration. -/
structure InspiredHumanMediation {O : Ontology.{u}}
    (C : ScripturalAuthorshipContext.{u, v, w} O) : Prop where
  mediates : ∀ text, C.isScripture text → C.inspired text →
    ∀ content, C.asserts text content →
      ∃ person, O.HasHumanNature person ∧ C.contributed person text ∧
        C.communicatesThrough person text content

/-- Expose the biblical premise without deriving the mediation premise from it. -/
theorem biblical_scripture_inspiration_holds {O : Ontology.{u}}
    (C : ScripturalAuthorshipContext.{u, v, w} O)
    (hInspiration : BiblicalScriptureInspiration C) :
    (scripture C).meaning .scriptureInspiredSecondTim316 :=
  hInspiration.secondTim316

end TheoLib.Scripture.Inspiration
