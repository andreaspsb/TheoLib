import TheoLib.Core.Scripture

set_option autoImplicit false

namespace TheoLib.Scripture.Perseverance

universe u

inductive Claim where
  | hebrewsThree -- Heb 3:1–6,12–15
  | peter -- 1 Pet 1:3–9
  | corinthians -- 1 Cor 10:1–13
  | confession -- 1 John 1:5–10
  | advocate -- 1 John 2:1–2
  | peterReturns -- Luke 22:31–34,54–62
  | restore -- Gal 6:1–2
  | sheep -- John 10:24–30
  | vine -- John 15:1–10
  | soil -- Luke 8:11–15
  | hebrewsSix -- Heb 6:4–12
  | galatians -- Gal 5:1–6

structure PerseveranceBiblicalContext (Subject : Type u) where
  christ : Subject
  reading : Claim → Subject → Prop

variable {Subject : Type u} (B : PerseveranceBiblicalContext Subject)

def scripture : ScriptureModel.{0} where
  Claim := Claim
  affirmed _ := True
  meaning a := B.reading a B.christ

def PerseverancePremises : Prop := ∀ a, (scripture B).meaning a

theorem perseverance_claim_holds (h : PerseverancePremises B) (a : Claim) :
    B.reading a B.christ := h a

structure CommonReadings : Prop where
  hebrewsThree : (scripture B).meaning .hebrewsThree
  peter : (scripture B).meaning .peter
  corinthians : (scripture B).meaning .corinthians
  confession : (scripture B).meaning .confession
  advocate : (scripture B).meaning .advocate

end TheoLib.Scripture.Perseverance
