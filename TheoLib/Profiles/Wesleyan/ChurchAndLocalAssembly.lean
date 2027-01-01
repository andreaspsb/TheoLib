import TheoLib.Profiles.ChurchAndLocalAssembly

set_option autoImplicit false
namespace TheoLib.Profiles.Wesleyan
universe a
variable {W : Ontology.{a}} {f : ChurchFacts W} {v : ChurchJudgments W} {x y : W.Person}

structure MethodistArticles (f : ChurchFacts W) (v : ChurchJudgments W) : Prop where
  church : v.acknowledged → f.gospel ∧ f.ordinances ∧ f.rightUse
  intelligible : ∀ p, v.orderly → f.professes p → f.understands p
  retainInfants : v.acknowledged → f.baptizedChildren

structure EubFellowship (f : ChurchFacts W) (v : ChurchJudgments W) : Prop where
  lord : ∀ p, f.united p → v.inBody p
  preaching : v.acknowledged → f.validCall ∧ f.gospel ∧ f.rightUse
  ends : v.acknowledged → f.publicWorship ∧ f.edification ∧ f.mission
  fruit : ∀ p y, f.united p → f.canShare p → f.inNeed y → v.shares p y

theorem two_sources (m : MethodistArticles f v) (e : EubFellowship f v)
    (g : v.acknowledged) (p : f.united x) (able : f.canShare x) (need : f.inNeed y) :
    f.ordinances ∧ f.validCall ∧ f.edification ∧ v.shares x y :=
  ⟨(m.church g).2.1,(e.preaching g).1,(e.ends g).2.1,e.fruit _ _ p able need⟩

end TheoLib.Profiles.Wesleyan
