import TheoLib.TheologyProper.TrinitarianKnowledge

/-! Check the intended import boundary without theological premises. -/

#check TheoLib.TheologyProper.PersonalKnowledgeRepresentation
#check TheoLib.TheologyProper.CanonicalPossessedDivineNature
#check TheoLib.TheologyProper.father_knows_of_biblical_premise
#check TheoLib.TheologyProper.son_knows_of_biblical_premise
#check TheoLib.TheologyProper.spirit_knows_of_biblical_premise
#check TheoLib.TheologyProper.divine_knowledge_coverage_of_named_coverage
#check TheoLib.TheologyProper.divine_knowledge_coverage_of_trinitarian_scripture

/-- error: Unknown identifier `TheoLib.Prolegomena.DivineAffirmationModel` -/
#guard_msgs in
#check TheoLib.Prolegomena.DivineAffirmationModel

/-- error: Unknown identifier `TheoLib.Profiles.BaptismContext` -/
#guard_msgs in
#check TheoLib.Profiles.BaptismContext

/-- error: Unknown identifier `TheoLib.Examples.Ephesians289.SalvationContext` -/
#guard_msgs in
#check TheoLib.Examples.Ephesians289.SalvationContext

/-- error: Unknown identifier `TheoLib.Legacy.Person` -/
#guard_msgs in
#check TheoLib.Legacy.Person
