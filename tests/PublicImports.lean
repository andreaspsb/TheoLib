import TheoLib

/-!
Check the root API and reject implicit imports of the historical implementation.
-/

#check TheoLib.KnowledgeModel
#check TheoLib.TheologyProper.DivineKnowledgeCoverage
#check TheoLib.TheologyProper.known_of_true_of_divine_nature
#check TheoLib.TheologyProper.not_true_of_not_known_of_divine_nature
#check TheoLib.Scripture.DivineKnowledge.BiblicalKnowledgeContext
#check TheoLib.Scripture.DivineKnowledge.Claim
#check TheoLib.Scripture.DivineKnowledge.scripture
#check TheoLib.Scripture.DivineKnowledge.BiblicalKnowledgePremises
#check TheoLib.Scripture.DivineKnowledge.KnowledgeRepresentation
#check TheoLib.Scripture.DivineKnowledge.biblical_knowledge_claim_holds
#check TheoLib.Scripture.DivineKnowledge.selected_content_known_of_first_john
#check TheoLib.Scripture.DivineKnowledge.selected_knowledge_coverage_of_first_john
#check TheoLib.Scripture.TrinitarianKnowledge.PersonalKnowledgeContext
#check TheoLib.Scripture.TrinitarianKnowledge.Claim
#check TheoLib.Scripture.TrinitarianKnowledge.scripture
#check TheoLib.Scripture.TrinitarianKnowledge.PersonalKnowledgePremises
#check TheoLib.Scripture.TrinitarianKnowledge.personal_knowledge_claim_holds
#check TheoLib.TheologyProper.PersonalKnowledgeRepresentation
#check TheoLib.TheologyProper.CanonicalPossessedDivineNature
#check TheoLib.TheologyProper.father_knows_of_biblical_premise
#check TheoLib.TheologyProper.son_knows_of_biblical_premise
#check TheoLib.TheologyProper.spirit_knows_of_biblical_premise
#check TheoLib.TheologyProper.divine_knowledge_coverage_of_named_coverage
#check TheoLib.TheologyProper.divine_knowledge_coverage_of_trinitarian_scripture
#check TheoLib.Ontology
#check TheoLib.TemporalModel
#check TheoLib.StateModel
#check TheoLib.ScriptureModel
#check TheoLib.ScriptureTruthfulness
#check TheoLib.TrinityContext
#check TheoLib.ChristologyContext
#check TheoLib.affirmed_claim_holds
#check TheoLib.Prolegomena.DivineAffirmationModel
#check TheoLib.Prolegomena.ScripturalAffirmationsAreDivine
#check TheoLib.Prolegomena.DivineTruthfulness
#check TheoLib.Prolegomena.scripture_truthfulness_of_divine_affirmations
#check TheoLib.Prolegomena.scriptural_claim_holds
#check TheoLib.Prolegomena.incompatible_scriptural_claims_not_both_affirmed
#check TheoLib.Prolegomena.TeachingContext
#check TheoLib.Prolegomena.TeachingNorm
#check TheoLib.Prolegomena.ScriptureNormativeAuthority
#check TheoLib.Prolegomena.ConformsToTeachingNorm
#check TheoLib.Prolegomena.endorsement_required_of_scriptural_expression
#check TheoLib.Prolegomena.endorsement_forbidden_of_scriptural_denial
#check TheoLib.Prolegomena.endorsed_of_scriptural_expression_of_conformity
#check TheoLib.Prolegomena.not_endorsed_of_scriptural_denial_of_conformity
#check TheoLib.Profiles.BaptismContext
#check TheoLib.Profiles.Westminster.BaptismRecipients
#check TheoLib.Profiles.Bfm2000.BaptismRecipients
#check TheoLib.Profiles.Comparison.admissibility_differs
#check TheoLib.Profiles.Salvation.SalvationTeachingContext
#check TheoLib.Profiles.Salvation.ArticlesGrounding.supported
#check TheoLib.Profiles.Salvation.EubGrounding.supported
#check TheoLib.Profiles.Salvation.SalvationImpositionNorm
#check TheoLib.Profiles.Salvation.SalvationImpositionLimit
#check TheoLib.Profiles.Salvation.ConformsToSalvationImpositionNorm
#check TheoLib.Profiles.Salvation.forbidden_as_necessary_of_no_grounding
#check TheoLib.Profiles.Salvation.not_imposed_as_necessary_of_conformity
#check TheoLib.Profiles.Anglican.SalvationImposition
#check TheoLib.Profiles.MethodistArticles.SalvationImposition
#check TheoLib.Profiles.Eub.SalvationImposition
#check TheoLib.Profiles.Salvation.SalvationContentSufficiency
#check TheoLib.Profiles.Salvation.supported_of_necessary_for_salvation
#check TheoLib.Profiles.Salvation.not_necessary_for_salvation_of_unsupported
#check TheoLib.Profiles.Anglican.SalvationSufficiency
#check TheoLib.Profiles.MethodistArticles.SalvationSufficiency
#check TheoLib.Profiles.Clarity.ClarityContext
#check TheoLib.Profiles.Clarity.CanAttainSufficientUnderstanding
#check TheoLib.Profiles.Westminster.ScriptureClarity
#check TheoLib.Profiles.Westminster.clear_exposition_of_necessary
#check TheoLib.Profiles.Westminster.can_attain_understanding_of_due_means

/-- error: Unknown identifier `TheoLib.God` -/
#guard_msgs in
#check TheoLib.God

/-- error: Unknown identifier `TheoLib.Person` -/
#guard_msgs in
#check TheoLib.Person

/-- error: Unknown identifier `TheoLib.Time` -/
#guard_msgs in
#check TheoLib.Time

/-- error: Unknown identifier `TheoLib.HumanNature` -/
#guard_msgs in
#check TheoLib.HumanNature

/-- error: Unknown identifier `TheoLib.HypostaticUnion` -/
#guard_msgs in
#check TheoLib.HypostaticUnion

/-- error: Unknown identifier `TheoLib.ScriptureAffirms` -/
#guard_msgs in
#check TheoLib.ScriptureAffirms

/-- error: Unknown identifier `TheoLib.TheologicallyTrue` -/
#guard_msgs in
#check TheoLib.TheologicallyTrue

/-- error: Unknown identifier `TheoLib.DivinePerson` -/
#guard_msgs in
#check TheoLib.DivinePerson

/-- error: Unknown identifier `TheoLib.ForensicStatus` -/
#guard_msgs in
#check TheoLib.ForensicStatus

/-- error: Unknown identifier `TheoLib.scripture_affirmed_is_true` -/
#guard_msgs in
#check TheoLib.scripture_affirmed_is_true

/-- error: Unknown identifier `TheoLib.exactly_three_persons` -/
#guard_msgs in
#check TheoLib.exactly_three_persons

/-- error: Unknown identifier `TheoLib.double_imputation` -/
#guard_msgs in
#check TheoLib.double_imputation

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

#check TheoLib.Profiles.Canon.TextualStatus
#check TheoLib.Profiles.Westminster.TextualUse
#check TheoLib.Profiles.Anglican.TextualUse
#check TheoLib.Profiles.Westminster.noncanonical_and_without_doctrinal_authority
#check TheoLib.Profiles.Westminster.reading_requires_ordinary_permission
#check TheoLib.Profiles.Westminster.reading_not_permitted_of_no_ordinary_permission
#check TheoLib.Profiles.Anglican.other_book_status
#check TheoLib.Profiles.Comparison.exclusions_and_anglican_reading

#check TheoLib.Prolegomena.ScripturalTeachingLink
#check TheoLib.Prolegomena.ScripturallyExpressed
#check TheoLib.Prolegomena.DivinelyCommunicated
#check TheoLib.Prolegomena.SalvationDivineCommunication
#check TheoLib.Prolegomena.divine_communication_witness_of_necessary
#check TheoLib.Prolegomena.salvation_sufficiency_of_divine_communication
#check TheoLib.Prolegomena.salvation_divine_communication_of_sufficiency_and_attribution
#check TheoLib.Prolegomena.necessary_teaching_holds_of_divine_truthfulness

#check TheoLib.Prolegomena.TruthfullyDivinelyCommunicated
#check TheoLib.Prolegomena.SalvationCommunicationTruthfulness
#check TheoLib.Prolegomena.divine_communication_of_truthful_communication
#check TheoLib.Prolegomena.truthful_communication_witness_of_necessary
#check TheoLib.Prolegomena.salvation_communication_truthfulness_of_divine_truthfulness
#check TheoLib.Prolegomena.necessary_teaching_holds_of_salvation_communication_truthfulness

/-- error: Unknown identifier `TheoLib.Examples.Ephesians289.SalvationContext` -/
#guard_msgs in
#check TheoLib.Examples.Ephesians289.SalvationContext

-- Shared restricted law and explicit profile bridge.
#check TheoLib.Prolegomena.HumanSalvationImpositionLimit
#check TheoLib.Prolegomena.forbidden_as_necessary_of_human_requirement
#check TheoLib.Prolegomena.not_imposed_as_necessary_of_human_requirement
#check TheoLib.Prolegomena.human_imposition_limit_of_class_inclusion
#check TheoLib.Profiles.Comparison.human_imposition_limit_of_unsupported

-- Material sufficiency for faith/life, with explicit inclusions for S1.
#check TheoLib.Prolegomena.FaithLifeContentSufficiency
#check TheoLib.Prolegomena.supported_of_necessary_for_faith_life
#check TheoLib.Prolegomena.not_necessary_for_faith_life_of_unsupported
#check TheoLib.Prolegomena.faith_life_sufficiency_of_grounding_inclusion
#check TheoLib.Prolegomena.salvation_sufficiency_of_faith_life_sufficiency

-- Partial documentary veracity profiles and conditional representation.
#check TheoLib.Prolegomena.represented_scriptural_claim_holds
#check TheoLib.Prolegomena.scripture_truthfulness_of_representation
#check TheoLib.Profiles.Bfm2000.ScriptureVeracity
#check TheoLib.Profiles.Ag2015.OriginalScriptureContext
#check TheoLib.Profiles.Ag2015.OriginalScriptureVeracity
#check TheoLib.Profiles.Ag2015.original_scripture_truthfulness

-- Separate biblical soundness premise, target law and integrated bridge.
#check TheoLib.Scripture.KnowledgeSoundness.KnowledgeSoundnessContext
#check TheoLib.Scripture.KnowledgeSoundness.Claim
#check TheoLib.Scripture.KnowledgeSoundness.scripture
#check TheoLib.Scripture.KnowledgeSoundness.BiblicalKnowledgeSoundness
#check TheoLib.Scripture.KnowledgeSoundness.biblical_knowledge_soundness_holds
#check TheoLib.TheologyProper.DivineKnowledgeSoundness
#check TheoLib.TheologyProper.known_content_holds_of_divine_nature
#check TheoLib.TheologyProper.known_iff_true_of_divine_nature
#check TheoLib.TheologyProper.KnowledgeSoundnessRepresentation
#check TheoLib.TheologyProper.content_true_of_biblical_knowledge
#check TheoLib.TheologyProper.divine_knowledge_soundness_of_named_soundness
#check TheoLib.TheologyProper.divine_knowledge_soundness_of_scripture
#check TheoLib.TheologyProper.CanonicalPossessedDivineNature

-- The biblical assertion bridge produces the existing premise B.
#check TheoLib.Scripture.DivineTruthfulness.DivineTruthfulnessContext
#check TheoLib.Scripture.DivineTruthfulness.Claim
#check TheoLib.Scripture.DivineTruthfulness.scripture
#check TheoLib.Scripture.DivineTruthfulness.BiblicalDivineTruthfulness
#check TheoLib.Scripture.DivineTruthfulness.biblical_divine_truthfulness_holds
#check TheoLib.Prolegomena.DivineAffirmationRepresentation
#check TheoLib.Prolegomena.divinely_affirmed_content_holds_of_biblical_premise
#check TheoLib.Prolegomena.divine_truthfulness_of_biblical_premise

-- Explicit human mediation and the biblical route to the existing A.
#check TheoLib.Scripture.Inspiration.ScripturalAuthorshipContext
#check TheoLib.Scripture.Inspiration.Claim
#check TheoLib.Scripture.Inspiration.scripture
#check TheoLib.Scripture.Inspiration.BiblicalScriptureInspiration
#check TheoLib.Scripture.Inspiration.InspiredHumanMediation
#check TheoLib.Scripture.Inspiration.biblical_scripture_inspiration_holds
#check TheoLib.Prolegomena.ScripturalAuthorshipRepresentation
#check TheoLib.Prolegomena.human_mediation_of_scriptural_claim
#check TheoLib.Prolegomena.scriptural_claim_is_divine_of_biblical_inspiration
#check TheoLib.Prolegomena.scriptural_affirmations_are_divine_of_biblical_inspiration

-- Anthropology: Imago Dei (Candidates A, B [Option 1], and C [Option 1]).
#check TheoLib.Scripture.ImagoDeiCreation.ImagoDeiCreationContext
#check TheoLib.Scripture.ImagoDeiCreation.Claim
#check TheoLib.Scripture.ImagoDeiCreation.scripture
#check TheoLib.Scripture.ImagoDeiCreation.BiblicalImagoDeiCreation
#check TheoLib.Scripture.ImagoDeiCreation.biblical_imago_dei_creation_holds
#check TheoLib.Anthropology.ImagoDeiCreationModel
#check TheoLib.Anthropology.CreatedHumanityBearsImagoDei
#check TheoLib.Anthropology.created_human_bears_imago_dei
#check TheoLib.Anthropology.ImagoDeiCreationRepresentation
#check TheoLib.Anthropology.created_human_bears_imago_dei_of_biblical_premise
#check TheoLib.Anthropology.created_humanity_bears_imago_dei_of_biblical_premise
#check TheoLib.Scripture.ImagoDeiPostFall.ImagoDeiPostFallContext
#check TheoLib.Scripture.ImagoDeiPostFall.Claim
#check TheoLib.Scripture.ImagoDeiPostFall.scripture
#check TheoLib.Scripture.ImagoDeiPostFall.BiblicalImagoDeiPostFall
#check TheoLib.Scripture.ImagoDeiPostFall.biblical_imago_dei_post_fall_holds
#check TheoLib.Anthropology.ImagoDeiPostFallModel
#check TheoLib.Anthropology.PostFallCreaturehoodWithoutOriginalRighteousness
#check TheoLib.Anthropology.PostFallHumanityBearsBroadImagoDei
#check TheoLib.Anthropology.post_fall_human_remains_creature_without_original_righteousness
#check TheoLib.Anthropology.post_fall_human_bears_broad_imago_dei
#check TheoLib.Anthropology.post_fall_human_bears_broad_image_without_original_righteousness
#check TheoLib.Anthropology.ImagoDeiPostFallRepresentation
#check TheoLib.Anthropology.post_fall_human_bears_broad_imago_dei_of_biblical_premise
#check TheoLib.Anthropology.post_fall_humanity_bears_broad_imago_dei_of_biblical_premise
#check TheoLib.Scripture.ImagoDeiEthics.ImagoDeiEthicsContext
#check TheoLib.Scripture.ImagoDeiEthics.Claim
#check TheoLib.Scripture.ImagoDeiEthics.scripture
#check TheoLib.Scripture.ImagoDeiEthics.BiblicalImagoDeiEthics
#check TheoLib.Scripture.ImagoDeiEthics.biblical_imago_dei_ethics_holds
#check TheoLib.Anthropology.ImagoDeiEthicsModel
#check TheoLib.Anthropology.ImagoDeiGroundsUnjustKillingProhibition
#check TheoLib.Anthropology.ImagoDeiGroundsCursingProhibition
#check TheoLib.Anthropology.ImagoDeiGroundsInherentDignity
#check TheoLib.Anthropology.unjust_killing_prohibited_of_imago_dei
#check TheoLib.Anthropology.cursing_prohibited_of_imago_dei
#check TheoLib.Anthropology.inherent_dignity_of_imago_dei
#check TheoLib.Anthropology.ImagoDeiEthicsRepresentation
#check TheoLib.Anthropology.unjust_killing_prohibition_of_genesis96
#check TheoLib.Anthropology.cursing_prohibition_of_james39

-- Christology: Incarnation (C3), Communicatio Idiomatum profiles, and Resurrection (C4).
#check TheoLib.Scripture.Incarnation.IncarnationBiblicalContext
#check TheoLib.Scripture.Incarnation.Claim
#check TheoLib.Scripture.Incarnation.scripture
#check TheoLib.Scripture.Incarnation.IncarnationPremises
#check TheoLib.Scripture.Incarnation.incarnation_claim_holds
#check TheoLib.Christology.IncarnationModel
#check TheoLib.Christology.SamePersonAsSon
#check TheoLib.Christology.SharesTrinityDivineNature
#check TheoLib.Christology.DistinctUnconfusedNatures
#check TheoLib.Christology.CompleteSinlessHumanity
#check TheoLib.Christology.IncarnationConfession
#check TheoLib.Christology.IncarnationBridge
#check TheoLib.Christology.christ_has_both_natures_of_scripture
#check TheoLib.Christology.christ_complete_sinless_humanity_of_scripture
#check TheoLib.Christology.incarnation_confession_of_scripture
#check TheoLib.Christology.son_is_divine_and_human_of_incarnation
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
#check TheoLib.Scripture.Resurrection.ResurrectionBiblicalContext
#check TheoLib.Scripture.Resurrection.Claim
#check TheoLib.Scripture.Resurrection.scripture
#check TheoLib.Scripture.Resurrection.ResurrectionPremises
#check TheoLib.Scripture.Resurrection.resurrection_claim_holds
#check TheoLib.Christology.ResurrectionModel
#check TheoLib.Christology.ResurrectionConfession
#check TheoLib.Christology.ResurrectionBridge
#check TheoLib.Christology.resurrection_confession_of_scripture
#check TheoLib.Christology.death_and_resurrection_moments_distinct
#check TheoLib.Christology.son_died_and_rose_bodily
#check TheoLib.Christology.son_exists_at_death_and_resurrection
#check TheoLib.Scripture.Ascension.AscensionBiblicalContext
#check TheoLib.Scripture.Ascension.Claim
#check TheoLib.Scripture.Ascension.scripture
#check TheoLib.Scripture.Ascension.AscensionPremises
#check TheoLib.Scripture.Ascension.ascension_claim_holds
#check TheoLib.Christology.AscensionModel
#check TheoLib.Christology.AscensionConfession
#check TheoLib.Christology.AscensionBridge
#check TheoLib.Christology.ascension_confession_of_scripture
#check TheoLib.Christology.resurrection_and_ascension_moments_distinct
#check TheoLib.Christology.son_ascended_and_exalted_bodily
#check TheoLib.Christology.son_exists_at_death_resurrection_and_ascension

-- Anthropology: Original Sin (H1–H3) and five comparative confessional profiles (Option B).
#check TheoLib.Scripture.OriginalSin.OriginalSinContext
#check TheoLib.Scripture.OriginalSin.Claim
#check TheoLib.Scripture.OriginalSin.scripture
#check TheoLib.Scripture.OriginalSin.BiblicalOriginalSinPremise
#check TheoLib.Scripture.OriginalSin.biblical_original_sin_holds
#check TheoLib.Anthropology.OriginalSinModel
#check TheoLib.Anthropology.HistoricalFallAndSinEntry
#check TheoLib.Anthropology.PostFallCorruptionAndGraceNeed
#check TheoLib.Anthropology.PostFallUniversalityOfSin
#check TheoLib.Anthropology.historical_fall_entered_sin_and_death
#check TheoLib.Anthropology.post_fall_human_corrupted_and_needs_grace
#check TheoLib.Anthropology.post_fall_human_under_sin_and_needs_grace
#check TheoLib.Anthropology.post_fall_hamartiology_combined
#check TheoLib.Anthropology.OriginalSinRepresentation
#check TheoLib.Anthropology.historical_fall_of_genesis3
#check TheoLib.Anthropology.historical_fall_of_romans5
#check TheoLib.Anthropology.post_fall_corruption_of_ephesians2
#check TheoLib.Anthropology.post_fall_universality_of_first_john1
#check TheoLib.Anthropology.post_fall_universality_of_romans3_and_grace
#check TheoLib.Anthropology.post_fall_universality_of_romans5_and_grace
#check TheoLib.Profiles.OriginalSinProfileData
#check TheoLib.Profiles.NonExemptPostFallHuman
#check TheoLib.Profiles.SharedOriginalSinCore
#check TheoLib.Profiles.shared_core_applies_to_non_exempt_post_fall_human
#check TheoLib.Profiles.Westminster.WestminsterOriginalSinProfile
#check TheoLib.Profiles.Westminster.westminster_unregenerate_imputed_and_unable
#check TheoLib.Profiles.Westminster.westminster_elect_infant_saved_without_universalism
#check TheoLib.Profiles.Augsburg.AugsburgOriginalSinProfile
#check TheoLib.Profiles.Augsburg.augsburg_unreborn_condemned_yet_retains_civil_righteousness
#check TheoLib.Profiles.ThirtyNineArticles.ArticlesIXToXProfile
#check TheoLib.Profiles.ThirtyNineArticles.anglican_combines_concupiscence_sin_and_prevenient_grace
#check TheoLib.Profiles.Wesleyan.WesleyanOriginalSinProfile
#check TheoLib.Profiles.Wesleyan.wesleyan_prevenient_grace_enables_free_will_for_good
#check TheoLib.Profiles.BFM.BFMOriginalSinProfile
#check TheoLib.Profiles.BFM.bfm_distinguishes_incapable_infant_from_moral_transgressor
#check TheoLib.Profiles.Comparison.westminster_and_wesleyan_incompatible_on_unregenerate_prevenient_grace
#check TheoLib.Profiles.Comparison.augsburg_and_bfm_incompatible_on_unreborn_incapable_infant
#check TheoLib.Profiles.Comparison.anglican_and_bfm_distinguish_desert_from_status
#check TheoLib.Profiles.Comparison.westminster_and_anglican_incompatible_on_unregenerate_prevenient_grace

#check TheoLib.Anthropology.post_fall_image_ethics
#check TheoLib.Christology.ascension_chronology_and_body
