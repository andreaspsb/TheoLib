import TheoLib.Scripture.Sanctification

open TheoLib.Scripture.Sanctification

def simple : SanctificationBiblicalContext Bool :=
  ⟨true, (fun x => x = true),
    (fun x => x = true),
    (fun x => x = true),
    (fun x => x = true),
    (fun x => x = true),
    (fun x => x = true)⟩

theorem simple_reading (c : Claim) : (scripture simple).meaning c :=
  sanctification_claim_holds simple ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩ c

/-- error: Unknown identifier `TheoLib.Legacy.Person` -/
#guard_msgs in
#check TheoLib.Legacy.Person

/-- error: Unknown identifier `TheoLib.Examples.Ephesians289.SalvationContext` -/
#guard_msgs in
#check TheoLib.Examples.Ephesians289.SalvationContext

/-- error: Unknown identifier `TheoLib.Soteriology.JustificationModel` -/
#guard_msgs in
#check TheoLib.Soteriology.JustificationModel

/-- error: Unknown identifier `TheoLib.Christology.ResurrectionModel` -/
#guard_msgs in
#check TheoLib.Christology.ResurrectionModel
#print axioms simple_reading
