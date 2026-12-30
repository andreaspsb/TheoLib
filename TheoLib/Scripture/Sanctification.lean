import TheoLib.Core.Scripture

set_option autoImplicit false

namespace TheoLib.Scripture.Sanctification

universe u

structure SanctificationBiblicalContext (Subject : Type u) where
  christ : Subject
  titus : Subject → Prop
  romansSix : Subject → Prop
  romansEight : Subject → Prop
  galatians : Subject → Prop
  james : Subject → Prop
  ephesians : Subject → Prop

inductive Claim where
  | titus -- Titus 3:3–8
  | romansSix -- Romans 6:1–14,19–22
  | romansEight -- Romans 8:9–14
  | galatians -- Galatians 5:6,13–25
  | james -- James 2:1,14–26
  | ephesians -- Ephesians 2:8–10

variable {Subject : Type u} (B : SanctificationBiblicalContext Subject)

def scripture : ScriptureModel.{0} where
  Claim := Claim
  affirmed := fun _ => True
  meaning claim := match claim with
    | .titus => B.titus B.christ
    | .romansSix => B.romansSix B.christ
    | .romansEight => B.romansEight B.christ
    | .galatians => B.galatians B.christ
    | .james => B.james B.christ
    | .ephesians => B.ephesians B.christ

structure SanctificationPremises : Prop where
  titus : (scripture B).meaning .titus
  romansSix : (scripture B).meaning .romansSix
  romansEight : (scripture B).meaning .romansEight
  galatians : (scripture B).meaning .galatians
  james : (scripture B).meaning .james
  ephesians : (scripture B).meaning .ephesians

theorem sanctification_claim_holds (h : SanctificationPremises B) (claim : Claim) :
    (scripture B).meaning claim := by
  cases claim with
  | titus => exact h.titus
  | romansSix => exact h.romansSix
  | romansEight => exact h.romansEight
  | galatians => exact h.galatians
  | james => exact h.james
  | ephesians => exact h.ephesians

end TheoLib.Scripture.Sanctification
