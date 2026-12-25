import TheoLib.Profiles.Comparison.CommunicatioIdiomatum

/-! Check the intended import boundary for the *communicatio idiomatum* modules. -/

#check TheoLib.Profiles.PropertyModel
#check TheoLib.Profiles.PreservesEssentialProperties
#check TheoLib.Profiles.GenusIdiomaticum
#check TheoLib.Profiles.SharedPredicationCore
#check TheoLib.Profiles.son_attributed_of_essential_nature_property
#check TheoLib.Profiles.essential_properties_not_confused
#check TheoLib.Profiles.FormulaOfConcord.EpitomeVIIIProfile
#check TheoLib.Profiles.FormulaOfConcord.lutheran_majestic_communicated_without_essential_confusion
#check TheoLib.Profiles.Westminster.WestminsterVIII7Profile
#check TheoLib.Profiles.Westminster.reformed_majestic_attributed_to_son_not_communicated_to_human
#check TheoLib.Profiles.Comparison.lutheran_and_reformed_profiles_incompatible_on_majestic_property

/-- error: Unknown identifier `TheoLib.TheologyProper.DivineKnowledgeCoverage` -/
#guard_msgs in
#check TheoLib.TheologyProper.DivineKnowledgeCoverage

/-- error: Unknown identifier `TheoLib.Prolegomena.DivineAffirmationModel` -/
#guard_msgs in
#check TheoLib.Prolegomena.DivineAffirmationModel

/-- error: Unknown identifier `TheoLib.Examples.Ephesians289.SalvationContext` -/
#guard_msgs in
#check TheoLib.Examples.Ephesians289.SalvationContext

/-- error: Unknown identifier `TheoLib.Legacy.Person` -/
#guard_msgs in
#check TheoLib.Legacy.Person

/-- error: Unknown identifier `TheoLib.Profiles.BaptismContext` -/
#guard_msgs in
#check TheoLib.Profiles.BaptismContext

/-- error: Unknown identifier `TheoLib.Profiles.CanonContext` -/
#guard_msgs in
#check TheoLib.Profiles.CanonContext
