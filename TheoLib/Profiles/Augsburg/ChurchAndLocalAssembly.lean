import TheoLib.Profiles.ChurchAndLocalAssembly

set_option autoImplicit false
namespace TheoLib.Profiles.Augsburg
universe a
variable {W : Ontology.{a}} {f : ChurchFacts W} {v : ChurchJudgments W} {x y : W.Person}

structure Congregation (f : ChurchFacts W) (v : ChurchJudgments W) : Prop where
  teaching : v.acknowledged → f.gospel
  sacraments : v.acknowledged → f.ordinances ∧ f.rightUse
  ministry : ∀ p, f.recognizedMinister p → f.rightUse → v.effective p
  obedience : ∀ p q, f.united p → f.canShare p → f.inNeed q → v.shares p q

theorem despite_fault (a : Congregation f v) (id : v.acknowledged)
    (sent : f.recognizedMinister x) (bad : f.wicked x) : f.wicked x ∧ v.effective x :=
  ⟨bad,a.ministry x sent (a.sacraments id).2⟩

theorem unity_across_rites {d : ChurchFacts W} {j : ChurchJudgments W} {united : Prop}
    (a : Congregation f v) (b : Congregation d j) (left : v.acknowledged) (right : j.acknowledged)
    (agree : f.gospel → d.gospel → f.rightUse → d.rightUse → united)
    (different : f.rites ≠ d.rites) : united ∧ f.rites ≠ d.rites :=
  ⟨agree (a.teaching left) (b.teaching right) (a.sacraments left).2 (b.sacraments right).2,different⟩

end TheoLib.Profiles.Augsburg
