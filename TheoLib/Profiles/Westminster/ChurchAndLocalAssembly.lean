import TheoLib.Profiles.ChurchAndLocalAssembly

set_option autoImplicit false
namespace TheoLib.Profiles.Westminster
universe a
variable {W : Ontology.{a}} {f : ChurchFacts W} {v : ChurchJudgments W} {x y : W.Person}

structure Communion (f : ChurchFacts W) (v : ChurchJudgments W) : Prop where
  elect : ∀ p, v.inBody p ↔ f.united p
  visible : ∀ p, f.professes p ∨ (f.child p ∧ f.believingParent p) → v.visible p
  care : ∀ p q, f.professes p → f.professes q → f.canShare p → f.inNeed q → v.shares p q
  worship : v.acknowledged → f.publicWorship

def Purer (f d : ChurchFacts W) :=
  (d.gospel → f.gospel) ∧ (d.welcomed → f.welcomed) ∧ (d.rightUse → f.rightUse) ∧
  (d.publicWorship → f.publicWorship) ∧
  ((f.gospel ∧ ¬ d.gospel) ∨ (f.welcomed ∧ ¬ d.welcomed) ∨
    (f.rightUse ∧ ¬ d.rightUse) ∨ (f.publicWorship ∧ ¬ d.publicWorship))

theorem beyond_local (a : Communion f v) (p : f.professes x) (q : f.professes y)
    (can : f.canShare x) (need : f.inNeed y) (other : ¬ v.localMember y) :
    v.shares x y ∧ ¬ v.localMember y := ⟨a.care _ _ p q can need,other⟩

theorem degeneration {extreme : Prop} (rule : extreme → ¬ v.acknowledged)
    (lost : extreme) : ¬ v.acknowledged := rule lost

end TheoLib.Profiles.Westminster
