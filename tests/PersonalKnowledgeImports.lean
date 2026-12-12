import TheoLib.Scripture.TrinitarianKnowledge

/-! Check the intended import boundary without theological premises. -/

#check TheoLib.Scripture.TrinitarianKnowledge.PersonalKnowledgeContext
#check TheoLib.Scripture.TrinitarianKnowledge.Claim
#check TheoLib.Scripture.TrinitarianKnowledge.scripture
#check TheoLib.Scripture.TrinitarianKnowledge.PersonalKnowledgePremises
#check TheoLib.Scripture.TrinitarianKnowledge.personal_knowledge_claim_holds

/-- error: Unknown identifier `TheoLib.TheologyProper.CanonicalPossessedDivineNature` -/
#guard_msgs in
#check TheoLib.TheologyProper.CanonicalPossessedDivineNature

/-- error: Unknown identifier `TheoLib.TheologyProper.DivineKnowledgeCoverage` -/
#guard_msgs in
#check TheoLib.TheologyProper.DivineKnowledgeCoverage

/-- error: Unknown identifier `TheoLib.TrinityContext` -/
#guard_msgs in
#check TheoLib.TrinityContext

/-- error: Unknown identifier `TheoLib.Prolegomena.DivineAffirmationModel` -/
#guard_msgs in
#check TheoLib.Prolegomena.DivineAffirmationModel

/-- error: Unknown identifier `TheoLib.Profiles.BaptismContext` -/
#guard_msgs in
#check TheoLib.Profiles.BaptismContext

/-- error: Unknown identifier `TheoLib.Legacy.Person` -/
#guard_msgs in
#check TheoLib.Legacy.Person
