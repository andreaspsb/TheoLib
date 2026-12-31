import TheoLib.Core.Scripture

set_option autoImplicit false

namespace TheoLib.Scripture.RegenerationIndwelling

universe u

inductive Claim where
  | johnThree -- John 3:1–10
  | titus -- Titus 3:3–8
  | romansNine -- Romans 8:9–11
  | body -- 1 Corinthians 6:12–20
  | resist -- Romans 8:12–17
  | walk -- Galatians 5:16–25
  | ezekiel -- Ezekiel 36:22–28
  | temple -- 1 Corinthians 3:1–3,16–17
  | adoption -- Galatians 4:4–7
  | comforter -- John 14:15–18,25–26
  | communion -- 1 John 4:11–16
  | deposit -- 2 Timothy 1:13–14
  | promise -- Galatians 3:1–5,13–14
  | seal -- Ephesians 1:13–14
  | glorified -- John 7:37–39
  | samaria -- Acts 8:12–24
  | cornelius -- Acts 10:44–48
  | ephesus -- Acts 19:1–7
  | oneBody -- 1 Corinthians 12:4–13

/-- The passage selects its own designators. John 3 need not name the
Son as an argument to the statement about being born of the Spirit. -/
structure RegenerationIndwellingBiblicalContext (Subject : Type u) where
  father : Subject
  christ : Subject
  spirit : Subject
  fromSpirit : Claim → Subject → Prop
  inChrist : Claim → Subject → Subject → Prop
  sent : Claim → Subject → Subject → Subject → Prop

variable {Subject : Type u} (B : RegenerationIndwellingBiblicalContext Subject)

def scripture : ScriptureModel.{0} where
  Claim := Claim
  affirmed _ := True
  meaning c := match c with
    | .johnThree => B.fromSpirit .johnThree B.spirit
    | .titus => B.sent .titus B.father B.christ B.spirit
    | .romansNine => B.inChrist .romansNine B.christ B.spirit
    | .body => B.inChrist .body B.christ B.spirit
    | .resist => B.fromSpirit .resist B.spirit
    | .walk => B.fromSpirit .walk B.spirit
    | .ezekiel => B.fromSpirit .ezekiel B.spirit
    | .temple => B.fromSpirit .temple B.spirit
    | .adoption => B.sent .adoption B.father B.christ B.spirit
    | .comforter => B.sent .comforter B.father B.christ B.spirit
    | .communion => B.inChrist .communion B.christ B.spirit
    | .deposit => B.fromSpirit .deposit B.spirit
    | .promise => B.inChrist .promise B.christ B.spirit
    | .seal => B.inChrist .seal B.christ B.spirit
    | .glorified => B.inChrist .glorified B.christ B.spirit
    | .samaria => B.inChrist .samaria B.christ B.spirit
    | .cornelius => B.inChrist .cornelius B.christ B.spirit
    | .ephesus => B.inChrist .ephesus B.christ B.spirit
    | .oneBody => B.inChrist .oneBody B.christ B.spirit

abbrev Reads (c : Claim) := (scripture B).meaning c

def RegenerationIndwellingPremises : Prop := ∀ c, Reads B c

theorem regeneration_indwelling_claim_holds (h : RegenerationIndwellingPremises B) (c : Claim) :
    (scripture B).meaning c := h c

structure BirthReadings : Prop where
  origin : Reads B .johnThree
  washing : Reads B .titus

structure PresenceReadings : Prop where
  belonging : Reads B .romansNine
  personal : Reads B .body
  sending : Reads B .adoption
  combat : Reads B .resist
  obedience : Reads B .walk

end TheoLib.Scripture.RegenerationIndwelling
