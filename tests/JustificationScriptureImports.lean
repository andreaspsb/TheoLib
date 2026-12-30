import TheoLib.Scripture.Justification

open TheoLib.Scripture.Justification

#check justification_claim_holds

def simple : JustificationBiblicalContext Bool :=
  ⟨true, fun x => x = true, fun x => x = true, fun x => x = true⟩

theorem simple_reading : (scripture simple).meaning .gal21521Faith :=
  justification_claim_holds simple ⟨rfl, rfl, rfl⟩ .gal21521Faith

#print axioms simple_reading

/-- error: Unknown identifier `TheoLib.Christology.ResurrectionModel` -/
#guard_msgs in
#check TheoLib.Christology.ResurrectionModel

/-- error: Unknown identifier `TheoLib.Soteriology.AtonementModel` -/
#guard_msgs in
#check TheoLib.Soteriology.AtonementModel

/-- error: Unknown identifier `TheoLib.Legacy.Person` -/
#guard_msgs in
#check TheoLib.Legacy.Person

/-- error: Unknown identifier `TheoLib.Examples.Ephesians289.SalvationContext` -/
#guard_msgs in
#check TheoLib.Examples.Ephesians289.SalvationContext


/-- error: Unknown identifier `TheoLib.Soteriology.JustificationModel` -/
#guard_msgs in
#check TheoLib.Soteriology.JustificationModel
