import TheoLib.Profiles.ChurchAndLocalAssembly

set_option autoImplicit false
namespace TheoLib.Profiles.Bfm2000
universe a
variable {W : Ontology.{a}} {f : ChurchFacts W} {v : ChurchJudgments W} {x y : W.Person}

structure CongregationalBond (f : ChurchFacts W) (v : ChurchJudgments W) : Prop where
  redeemed : ∀ p, f.reborn p → v.inBody p
  baptized : ∀ p, v.localMember p → f.immersedAsBeliever p
  covenant : ∀ p, v.localMember p → f.covenanted p
  order : v.acknowledged → f.autonomy ∧ f.ordinances ∧ f.mission ∧ f.gospel

theorem guest_in_the_body (a : CongregationalBond f v) (birth : f.reborn x)
    (guest : ¬ f.covenanted x) : v.inBody x ∧ ¬ v.localMember x :=
  ⟨a.redeemed x birth,fun m => guest (a.covenant _ m)⟩

end TheoLib.Profiles.Bfm2000
