import TheoLib.Core.Scripture

set_option autoImplicit false

namespace TheoLib.Scripture.ChurchAndLocalAssembly
universe u

inductive ReadingKey where
  | head         -- Eph 1:20–23
  | growth       -- Eph 4:1–16
  | corinth      -- 1 Cor 1:1–3
  | parts        -- 1 Cor 12:21–28
  | jerusalem    -- Acts 2:37–47
  | assemble     -- Heb 10:23–25
  | mutual       -- Rom 12:3–13
  | entrusted    -- 1 Pet 4:8–11
  | poor         -- 1 Cor 11:17–22,33–34
  | gathering    -- 1 Cor 14:12,23–28
  | inside       -- 1 Cor 5:12–13
  | guides       -- Heb 13:7,17,24
  | comfort      -- 1 Thess 5:11–15

structure ChurchText (A : Type u) where
  christ : A
  spirit : A
  attributed : ReadingKey → Prop
  understands : ReadingKey → A → A → Prop

variable {A : Type u} (K : ChurchText A)

def scripture : ScriptureModel.{0} where
  Claim := ReadingKey
  affirmed := K.attributed
  meaning q := K.understands q K.christ K.spirit

def Interpreted (q : ReadingKey) : Prop :=
  (scripture K).affirmed q ∧ (scripture K).meaning q

theorem interpret_at {p s : A} (q : ReadingKey) (r : Interpreted K q)
    (lord : K.christ = p) (agent : K.spirit = s) :
    K.understands q p s := lord ▸ agent ▸ r.2

end TheoLib.Scripture.ChurchAndLocalAssembly
