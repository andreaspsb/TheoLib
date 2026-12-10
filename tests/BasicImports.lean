import TheoLib.Basic

/-! The convenience entry exposes the core without opting into legacy axioms. -/

#check TheoLib.Ontology
#check TheoLib.TemporalModel
#check TheoLib.ScriptureModel
#check TheoLib.TrinityContext
#check TheoLib.ChristologyContext
#check TheoLib.Prolegomena.DivineAffirmationModel
#check TheoLib.Prolegomena.scriptural_claim_holds
#check TheoLib.Profiles.BaptismContext
#check TheoLib.Profiles.Comparison.admissibility_differs

/-- error: Unknown identifier `TheoLib.Person` -/
#guard_msgs in
#check TheoLib.Person

/-- error: Unknown identifier `TheoLib.Legacy.Person` -/
#guard_msgs in
#check TheoLib.Legacy.Person
