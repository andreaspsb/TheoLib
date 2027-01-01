import TheoLib.Profiles.ChurchAndLocalAssembly

set_option autoImplicit false
namespace TheoLib.Profiles.AssembliesOfGod
universe a
variable {W : Ontology.{a}} {f : ChurchFacts W} {v : ChurchJudgments W} {x y : W.Person}

structure Mission (f : ChurchFacts W) (v : ChurchJudgments W) : Prop where
  body : ∀ p, f.reborn p → v.inBody p
  purpose : v.acknowledged → f.publicWorship ∧ f.edification ∧ f.mission ∧ f.mercy

def Threshold (f : ChurchFacts W) := 20 ≤ f.voters

structure Council (f : ChurchFacts W) (v : ChurchJudgments W) : Prop where
  process : v.affiliated → f.requested ∧ f.certificate
  requirements : v.affiliated → f.acceptsFaith ∧ f.localStandard ∧ Threshold f

theorem too_few (rule : Council f v) (low : f.voters < 20) : ¬ v.affiliated :=
  fun a => Nat.not_le_of_gt low (rule.requirements a).2.2

theorem no_certificate (rule : Council f v) (missing : ¬ f.certificate) : ¬ v.affiliated :=
  fun a => missing (rule.process a).2

end TheoLib.Profiles.AssembliesOfGod
