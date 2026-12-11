import TheoLib.Profiles.Canon

/-! The neutral vocabulary must not import documentary profiles or theological bridges. -/

#check TheoLib.Profiles.Canon.TextualStatus

/-- error: Unknown identifier `TheoLib.Profiles.Westminster.TextualUse` -/
#guard_msgs in
#check TheoLib.Profiles.Westminster.TextualUse

/-- error: Unknown identifier `TheoLib.Profiles.Anglican.TextualUse` -/
#guard_msgs in
#check TheoLib.Profiles.Anglican.TextualUse

/-- error: Unknown identifier `TheoLib.Profiles.Comparison.exclusions_and_anglican_reading` -/
#guard_msgs in
#check TheoLib.Profiles.Comparison.exclusions_and_anglican_reading

/-- error: Unknown identifier `TheoLib.ScriptureModel` -/
#guard_msgs in
#check TheoLib.ScriptureModel
