import TheoLib.Basic

/-! The convenience entry exposes the core without opting into legacy axioms. -/

#check TheoLib.Ontology
#check TheoLib.TemporalModel
#check TheoLib.ScriptureModel
#check TheoLib.TrinityContext
#check TheoLib.ChristologyContext
#check TheoLib.Prolegomena.DivineAffirmationModel
#check TheoLib.Prolegomena.scriptural_claim_holds
#check TheoLib.Prolegomena.ScriptureNormativeAuthority
#check TheoLib.Prolegomena.endorsed_of_scriptural_expression_of_conformity
#check TheoLib.Profiles.BaptismContext
#check TheoLib.Profiles.Comparison.admissibility_differs
#check TheoLib.Profiles.Salvation.SalvationImpositionLimit
#check TheoLib.Profiles.Anglican.SalvationImposition
#check TheoLib.Profiles.MethodistArticles.SalvationImposition
#check TheoLib.Profiles.Eub.SalvationImposition
#check TheoLib.Profiles.Anglican.SalvationSufficiency
#check TheoLib.Profiles.MethodistArticles.SalvationSufficiency
#check TheoLib.Profiles.Westminster.ScriptureClarity

/-- error: Unknown identifier `TheoLib.Person` -/
#guard_msgs in
#check TheoLib.Person

/-- error: Unknown identifier `TheoLib.Legacy.Person` -/
#guard_msgs in
#check TheoLib.Legacy.Person

/-- error: Unknown identifier `TheoLib.Examples.Ephesians425.CommunitySpeechContext` -/
#guard_msgs in
#check TheoLib.Examples.Ephesians425.CommunitySpeechContext

#check TheoLib.Prolegomena.SalvationTeachingContext
#check TheoLib.Prolegomena.SalvationContentSufficiency
#check TheoLib.Prolegomena.supported_of_necessary_for_salvation
#check TheoLib.Prolegomena.not_necessary_for_salvation_of_unsupported
#check TheoLib.Prolegomena.salvation_sufficiency_of_grounding_inclusion

#check TheoLib.Prolegomena.ScriptureReceptionContext
#check TheoLib.Prolegomena.CanReceiveSufficientUnderstanding
#check TheoLib.Prolegomena.ScriptureClarity
#check TheoLib.Prolegomena.possible_understanding_of_necessary
#check TheoLib.Prolegomena.reception_witness_of_necessary
#check TheoLib.Profiles.Comparison.westminsterReceptionContext
#check TheoLib.Profiles.Comparison.shared_clarity_of_westminster
