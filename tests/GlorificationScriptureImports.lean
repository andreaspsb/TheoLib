import TheoLib.Scripture.Glorification

open TheoLib.Scripture.Glorification

def sample : GlorificationBiblicalContext Bool := ⟨true, fun _ x => x = true⟩

theorem sample_meaning (a : Claim) : (scripture sample).meaning a :=
  glorification_claim_holds sample (fun _ => rfl) a

#print axioms sample_meaning

/-- error: Unknown identifier `TheoLib.Legacy.Person` -/
#guard_msgs in
#check TheoLib.Legacy.Person

/-- error: Unknown identifier `TheoLib.Examples.Ephesians289.SalvationContext` -/
#guard_msgs in
#check TheoLib.Examples.Ephesians289.SalvationContext

/-- error: Unknown identifier `TheoLib.Soteriology.SanctificationModel` -/
#guard_msgs in
#check TheoLib.Soteriology.SanctificationModel

/-- error: Unknown identifier `TheoLib.Christology.ResurrectionModel` -/
#guard_msgs in
#check TheoLib.Christology.ResurrectionModel
