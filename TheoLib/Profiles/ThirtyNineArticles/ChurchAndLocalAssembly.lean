import TheoLib.Profiles.ChurchAndLocalAssembly

set_option autoImplicit false
namespace TheoLib.Profiles.ThirtyNineArticles
universe a
variable {W : Ontology.{a}} {f : ChurchFacts W} {v : ChurchJudgments W} {x y : W.Person}

structure Visible (f : ChurchFacts W) (v : ChurchJudgments W) : Prop where
  marks : v.acknowledged → f.gospel ∧ f.ordinances ∧ f.rightUse
  call : ∀ p, v.office p → f.recognizedMinister p
  language : ∀ p, v.orderly → f.professes p → f.understands p
  commission : ∀ p, f.recognizedMinister p → f.rightUse → v.effective p
  customs : v.orderly → f.edification

theorem received_despite_unworthiness (p : Visible f v) (church : v.acknowledged)
    (office : v.office x) (fault : f.wicked x) :
    f.wicked x ∧ v.effective x ∧ f.recognizedMinister x :=
  ⟨fault,p.commission _ (p.call _ office) (p.marks church).2.2,p.call _ office⟩

theorem intelligible_order (p : Visible f v) (good : v.orderly) (faith : f.professes x) :
    f.understands x ∧ f.edification := ⟨p.language _ good faith,p.customs good⟩

end TheoLib.Profiles.ThirtyNineArticles
