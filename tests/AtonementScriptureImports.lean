import TheoLib.Scripture.Atonement

open TheoLib.Scripture.Atonement

#check atonement_claim_holds

def simple : AtonementBiblicalContext Bool :=
  ⟨true, fun x => x = true, fun x => x = true, fun x => x = true⟩

theorem simple_reading : (scripture simple).meaning .firstCor153ForOurSins :=
  atonement_claim_holds simple ⟨rfl, rfl, rfl⟩ .firstCor153ForOurSins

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
