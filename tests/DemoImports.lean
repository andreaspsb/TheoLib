import Main

/-! The executable's examples are checked proofs over an artificial model. -/

/-- info: 'TheoLib.Demo.distinct_people' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Demo.distinct_people

/-- info: 'TheoLib.Demo.authorship' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Demo.authorship

/-- info: 'TheoLib.Demo.divine_truthfulness' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Demo.divine_truthfulness

/-- info: 'TheoLib.Demo.truthfulness' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Demo.truthfulness

/-- info: 'TheoLib.Demo.affirmed_distinction' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Demo.affirmed_distinction

/-- error: Unknown identifier `TheoLib.Legacy.Person` -/
#guard_msgs in
#check TheoLib.Legacy.Person
