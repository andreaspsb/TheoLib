import TheoLib
import TheoLib.Legacy

/-!
Legacy material is explicitly opt-in and can coexist with the new vocabulary.
Its declarations remain historical; these checks do not endorse their semantics.
-/

#check TheoLib.Ontology
#check TheoLib.ScriptureModel
#check TheoLib.Prolegomena.DivineAffirmationModel
#check TheoLib.Prolegomena.ScriptureNormativeAuthority
#check TheoLib.Profiles.BaptismContext
#check TheoLib.Profiles.Anglican.SalvationImposition
#check TheoLib.Profiles.MethodistArticles.SalvationImposition
#check TheoLib.Profiles.Eub.SalvationImposition
#check TheoLib.Profiles.Anglican.SalvationSufficiency
#check TheoLib.Profiles.MethodistArticles.SalvationSufficiency
#check TheoLib.Profiles.Westminster.ScriptureClarity
#check TheoLib.Legacy.God
#check TheoLib.Legacy.Person
#check TheoLib.Legacy.Time
#check TheoLib.Legacy.ScriptureAffirms
#check TheoLib.Legacy.TheologicallyTrue
#check TheoLib.Legacy.scripture_affirmed_is_true
#check TheoLib.Legacy.all_persons_distinct
#check TheoLib.Legacy.HumanNature
#check TheoLib.Legacy.HypostaticUnion
#check TheoLib.Legacy.ForensicStatus

/-- error: Unknown identifier `TheoLib.Person` -/
#guard_msgs in
#check TheoLib.Person

/-- error: Unknown identifier `TheoLib.god_cannot_lie` -/
#guard_msgs in
#check TheoLib.god_cannot_lie
