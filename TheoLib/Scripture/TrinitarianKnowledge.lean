import TheoLib.Core.Scripture
import TheoLib.Core.Knowledge

/-!
# Personal biblical knowledge premises

These meanings include the approved personal and systematic readings of
1 John 3:20, John 21:17 and 1 Corinthians 2:10-11. See
docs/teologia-propria/consolidacao-atribuicao-trinitaria-conhecimento.md.
Mark 13:32 remains a documented limit, without an encoded harmonization.
-/

namespace TheoLib.Scripture.TrinitarianKnowledge

universe u

/-- Candidate facts and separately supplied personal knowledge relations. -/
structure PersonalKnowledgeContext where
  Fact : Type u
  holds : Fact → Prop
  knownByFather : Fact → Prop
  knownBySon : Fact → Prop
  knownBySpirit : Fact → Prop

/-- Identifiers of selected personal readings, not the complete passages. -/
inductive Claim where
  | fatherFirstJohn320
  | sonJohn2117
  | spiritFirstCor21011

/-- Approved attribution does not establish the truth of an interpreted meaning. -/
def scripture (C : PersonalKnowledgeContext.{u}) : ScriptureModel where
  Claim := Claim
  meaning
    | .fatherFirstJohn320 => ∀ f, C.holds f → C.knownByFather f
    | .sonJohn2117 => ∀ f, C.holds f → C.knownBySon f
    | .spiritFirstCor21011 => ∀ f, C.holds f → C.knownBySpirit f
  affirmed _ := True

/-- Named assumptions, with distinct personal and biblical provenance. -/
structure PersonalKnowledgePremises (C : PersonalKnowledgeContext.{u}) : Prop where
  fatherFirstJohn320 : (scripture C).meaning .fatherFirstJohn320
  sonJohn2117 : (scripture C).meaning .sonJohn2117
  spiritFirstCor21011 : (scripture C).meaning .spiritFirstCor21011

/-- Expose the corresponding assumption, without certifying its exegesis. -/
theorem personal_knowledge_claim_holds (C : PersonalKnowledgeContext.{u})
    (hPremises : PersonalKnowledgePremises C) (claim : Claim) :
    (scripture C).meaning claim := by
  cases claim with
  | fatherFirstJohn320 => exact hPremises.fatherFirstJohn320
  | sonJohn2117 => exact hPremises.sonJohn2117
  | spiritFirstCor21011 => exact hPremises.spiritFirstCor21011

end TheoLib.Scripture.TrinitarianKnowledge
