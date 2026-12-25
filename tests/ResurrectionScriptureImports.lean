import TheoLib.Scripture.Resurrection

/-! Check the intended import boundary for `TheoLib.Scripture.Resurrection`. -/

#check TheoLib.Scripture.Resurrection.ResurrectionBiblicalContext
#check TheoLib.Scripture.Resurrection.Claim
#check TheoLib.Scripture.Resurrection.scripture
#check TheoLib.Scripture.Resurrection.ResurrectionPremises
#check TheoLib.Scripture.Resurrection.resurrection_claim_holds

/-- error: Unknown identifier `TheoLib.Ontology` -/
#guard_msgs in
#check TheoLib.Ontology

/-- error: Unknown identifier `TheoLib.TemporalModel` -/
#guard_msgs in
#check TheoLib.TemporalModel

/-- error: Unknown identifier `TheoLib.Christology.ResurrectionConfession` -/
#guard_msgs in
#check TheoLib.Christology.ResurrectionConfession

/-- error: Unknown identifier `TheoLib.TheologyProper.DivineKnowledgeCoverage` -/
#guard_msgs in
#check TheoLib.TheologyProper.DivineKnowledgeCoverage

/-- error: Unknown identifier `TheoLib.Prolegomena.DivineAffirmationModel` -/
#guard_msgs in
#check TheoLib.Prolegomena.DivineAffirmationModel

/-- error: Unknown identifier `TheoLib.Profiles.BaptismContext` -/
#guard_msgs in
#check TheoLib.Profiles.BaptismContext

/-- error: Unknown identifier `TheoLib.Legacy.Person` -/
#guard_msgs in
#check TheoLib.Legacy.Person
