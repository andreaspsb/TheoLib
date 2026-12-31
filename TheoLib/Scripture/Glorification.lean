import TheoLib.Core.Scripture

set_option autoImplicit false

namespace TheoLib.Scripture.Glorification

universe u

inductive Claim where
  | calling -- 2 Thess 2:13–15
  | spirit -- Rom 8:11–25,29–30
  | firstfruits -- 1 Cor 15:12–23
  | change -- 1 Cor 15:35–44,49–58
  | likeness -- Phil 3:20–21
  | gathering -- 1 Thess 4:13–18
  | hope -- 1 John 3:1–3
  | judgment -- John 5:24–29

structure GlorificationBiblicalContext (Subject : Type u) where
  christ : Subject
  reading : Claim → Subject → Prop

variable {Subject : Type u} (B : GlorificationBiblicalContext Subject)

def scripture : ScriptureModel.{0} where
  Claim := Claim
  affirmed _ := True
  meaning c := B.reading c B.christ

def GlorificationPremises : Prop :=
  ∀ c, (scripture B).meaning c

theorem glorification_claim_holds (h : GlorificationPremises B) (c : Claim) :
    B.reading c B.christ := h c

/-- The two pastoral and judgment controls have separate premises. -/
def CoreReadings : Prop :=
  ∀ c, c ≠ Claim.hope → c ≠ Claim.judgment → (scripture B).meaning c

end TheoLib.Scripture.Glorification
