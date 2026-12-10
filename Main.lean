import TheoLib

/-!
# Demonstration of the public core

The artificial claim below concerns distinct elements of a supplied model.
Its attribution and divine-truthfulness premises are constructed separately;
no biblical interpretation or theological doctrine is established by this example.
-/

namespace TheoLib.Demo

inductive ExamplePerson where
  | first
  | second

def ontology : Ontology where
  Person := ExamplePerson
  Nature := Empty
  hasNature _ _ := False
  isDivineNature _ := False
  isHumanNature _ := False

theorem distinct_people :
    (ExamplePerson.first : ontology.Person) ≠ ExamplePerson.second := by
  intro h
  cases h

def scripture : ScriptureModel where
  Claim := Unit
  meaning _ := (ExamplePerson.first : ontology.Person) ≠ ExamplePerson.second
  affirmed _ := True

def divineAffirmations : Prolegomena.DivineAffirmationModel scripture where
  affirms _ := True

theorem authorship :
    Prolegomena.ScripturalAffirmationsAreDivine scripture divineAffirmations where
  toDivine _ _ := True.intro

theorem divine_truthfulness : Prolegomena.DivineTruthfulness scripture divineAffirmations where
  sound _ _ := distinct_people

theorem truthfulness : ScriptureTruthfulness scripture :=
  Prolegomena.scripture_truthfulness_of_divine_affirmations
    scripture divineAffirmations authorship divine_truthfulness

theorem affirmed_distinction : scripture.meaning () :=
  Prolegomena.scriptural_claim_holds
    scripture divineAffirmations authorship divine_truthfulness () True.intro

end TheoLib.Demo

/-- Explain the checked examples and their explicit scope. -/
def main : IO Unit := do
  IO.println "TheoLib — núcleo de modelos explícitos (Lean 4)"
  IO.println "Modelo artificial: duas pessoas distintas."
  IO.println "Afirmação sintética interpretada: essas duas pessoas são distintas."
  IO.println "Premissa A, neste modelo: as afirmações escriturísticas são atribuídas a Deus."
  IO.println "Premissa B, neste modelo: as afirmações divinas têm significado válido."
  IO.println "Resultado condicional: a afirmação atribuída vale sob essas duas premissas."
  IO.println "Os exemplos não constituem provas de doutrinas ou da inspiração bíblica."
