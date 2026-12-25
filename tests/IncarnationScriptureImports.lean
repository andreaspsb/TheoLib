import TheoLib.Scripture.Incarnation

/-! Check the intended import boundary for `TheoLib.Scripture.Incarnation`. -/

#check TheoLib.Scripture.Incarnation.IncarnationBiblicalContext
#check TheoLib.Scripture.Incarnation.Claim
#check TheoLib.Scripture.Incarnation.scripture
#check TheoLib.Scripture.Incarnation.IncarnationPremises
#check TheoLib.Scripture.Incarnation.incarnation_claim_holds

/-- error: Unknown identifier `TheoLib.Ontology` -/
#guard_msgs in
#check TheoLib.Ontology

/-- error: Unknown identifier `TheoLib.ChristologyContext` -/
#guard_msgs in
#check TheoLib.ChristologyContext

/-- error: Unknown identifier `TheoLib.Christology.IncarnationConfession` -/
#guard_msgs in
#check TheoLib.Christology.IncarnationConfession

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
