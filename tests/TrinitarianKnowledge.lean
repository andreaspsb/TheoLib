import TheoLib.TheologyProper.TrinitarianKnowledge

/-! Synthetic models audit logical dependencies, not errors in the real Scriptures. -/

set_option autoImplicit false

open TheoLib.Scripture.TrinitarianKnowledge
open TheoLib.TheologyProper

namespace TheoLib.Tests.TrinitarianKnowledge

inductive Person where
  | father | son | spirit | outsider
inductive Nature where
  | divine | human | extra | unowned
inductive Fact where
  | first | second | falsehood
inductive Content where
  | first | second | falsehood

def ontology : Ontology where
  Person := Person
  Nature := Nature
  hasNature p n := match n with
    | .divine => p ≠ .outsider
    | .human => p = .son
    | .extra => False
    | .unowned => False
  isDivineNature n := match n with
    | .divine => True
    | .human => False
    | .extra => True
    | .unowned => True
  isHumanNature n := match n with
    | .divine => False
    | .human => True
    | .extra => False
    | .unowned => False

def trinity : TrinityContext ontology := ⟨.father, .son, .spirit, .divine⟩

theorem distinct : trinity.Distinct :=
  ⟨(by intro h; cases h), (by intro h; cases h), by intro h; cases h⟩

theorem shared : trinity.ShareDivineNature :=
  ⟨True.intro, (by intro h; cases h), (by intro h; cases h), by intro h; cases h⟩

theorem exhaustive : trinity.Exhaustive := by
  intro p ⟨n, hn, hd⟩
  cases n with
  | divine => cases p with
    | father => exact Or.inl rfl
    | son => exact Or.inr (Or.inl rfl)
    | spirit => exact Or.inr (Or.inr rfl)
    | outsider => exact False.elim (hn rfl)
  | human => exact False.elim hd
  | extra => exact False.elim hn
  | unowned => exact False.elim hn

theorem canonical : CanonicalPossessedDivineNature trinity := by
  intro _ n hn hd
  cases n with
  | divine => rfl
  | human => exact False.elim hd
  | extra => exact False.elim hn
  | unowned => exact False.elim hn

def holds : Fact → Prop
  | .first => True
  | .second => True
  | .falsehood => False

def meaning : Content → Prop
  | .first => True
  | .second => True
  | .falsehood => False

def encode : Content → Fact
  | .first => .first
  | .second => .second
  | .falsehood => .falsehood

def source : PersonalKnowledgeContext where
  Fact := Fact
  holds := holds
  knownByFather := holds
  knownBySon := holds
  knownBySpirit := holds

theorem premises : PersonalKnowledgePremises source :=
  ⟨fun _ h => h, fun _ h => h, fun _ h => h⟩

theorem claims_distinct : Claim.fatherFirstJohn320 ≠ .sonJohn2117 ∧
    Claim.fatherFirstJohn320 ≠ .spiritFirstCor21011 ∧
    Claim.sonJohn2117 ≠ .spiritFirstCor21011 :=
  ⟨(by intro h; cases h), (by intro h; cases h), by intro h; cases h⟩

theorem attributed : ∀ c, (scripture source).affirmed c := fun _ => True.intro

theorem father_meaning : (scripture source).meaning .fatherFirstJohn320 :=
  personal_knowledge_claim_holds source premises .fatherFirstJohn320

theorem son_meaning : (scripture source).meaning .sonJohn2117 :=
  personal_knowledge_claim_holds source premises .sonJohn2117

theorem spirit_meaning : (scripture source).meaning .spiritFirstCor21011 :=
  personal_knowledge_claim_holds source premises .spiritFirstCor21011

def target : KnowledgeModel ontology where
  Content := Content
  meaning := meaning
  knows p n c := match n with
    | .divine => match p with
      | .father => meaning c
      | .son => meaning c
      | .spirit => meaning c
      | .outsider => False
    | .human => False
    | .extra => False
    | .unowned => False

def representation : PersonalKnowledgeRepresentation source target :=
  ⟨fun c f => f = encode c⟩

theorem represented : ∀ c, target.meaning c →
    ∃ f, source.holds f ∧ representation.represents c f := by
  intro c hc
  refine ⟨encode c, ?_, rfl⟩
  cases c <;> exact hc

theorem father_transport : ∀ c f, representation.represents c f →
    source.knownByFather f → target.knows trinity.father trinity.divineNature c := by
  intro c f hl hk
  cases hl
  cases c <;> exact hk

theorem son_transport : ∀ c f, representation.represents c f →
    source.knownBySon f → target.knows trinity.son trinity.divineNature c := father_transport

theorem spirit_transport : ∀ c f, representation.represents c f →
    source.knownBySpirit f → target.knows trinity.spirit trinity.divineNature c := father_transport

theorem father_coverage : ∀ c, target.meaning c →
    target.knows trinity.father trinity.divineNature c :=
  father_knows_of_biblical_premise source target representation trinity
    father_meaning represented father_transport

theorem son_coverage : ∀ c, target.meaning c →
    target.knows trinity.son trinity.divineNature c :=
  son_knows_of_biblical_premise source target representation trinity
    son_meaning represented son_transport

theorem spirit_coverage : ∀ c, target.meaning c →
    target.knows trinity.spirit trinity.divineNature c :=
  spirit_knows_of_biblical_premise source target representation trinity
    spirit_meaning represented spirit_transport

theorem structural_coverage : DivineKnowledgeCoverage target :=
  divine_knowledge_coverage_of_named_coverage target trinity
    father_coverage son_coverage spirit_coverage exhaustive canonical

theorem integrated_coverage : DivineKnowledgeCoverage target :=
  divine_knowledge_coverage_of_trinitarian_scripture source target representation trinity
    premises represented father_transport son_transport spirit_transport exhaustive canonical

theorem substantive : trinity.Distinct ∧ trinity.ShareDivineNature ∧
    Fact.first ≠ .second ∧ Content.first ≠ .second ∧
    target.knows .father .divine .first ∧ target.knows .son .divine .second ∧
    target.knows .spirit .divine .first :=
  ⟨distinct, shared, (by intro h; cases h), (by intro h; cases h),
    father_coverage .first True.intro, son_coverage .second True.intro,
    spirit_coverage .first True.intro⟩

theorem old_api_compatible : target.knows .father .divine .first ∧
    ¬ target.meaning .falsehood :=
  ⟨known_of_true_of_divine_nature target integrated_coverage .father .divine
    (by intro h; cases h) True.intro .first True.intro,
    not_true_of_not_known_of_divine_nature target integrated_coverage .son .divine
      (by intro h; cases h) True.intro .falsehood (fun h => h)⟩

def removedSource (excluded : Person) : PersonalKnowledgeContext := { source with
  knownByFather := fun f => holds f ∧ Person.father ≠ excluded
  knownBySon := fun f => holds f ∧ Person.son ≠ excluded
  knownBySpirit := fun f => holds f ∧ Person.spirit ≠ excluded }

def removedTarget (excluded : Person) : KnowledgeModel ontology := { target with
  knows := fun p n c => target.knows p n c ∧ p ≠ excluded }

def removedRepresentation (excluded : Person) :
    PersonalKnowledgeRepresentation (removedSource excluded) (removedTarget excluded) :=
  ⟨fun c f => f = encode c⟩

theorem removed_represented (excluded : Person) : ∀ c, (removedTarget excluded).meaning c →
    ∃ f, (removedSource excluded).holds f ∧ (removedRepresentation excluded).represents c f :=
  represented

theorem removed_father_transport (excluded : Person) : ∀ c f,
    (removedRepresentation excluded).represents c f → (removedSource excluded).knownByFather f →
    (removedTarget excluded).knows .father .divine c :=
  fun c f hl hk => ⟨father_transport c f hl hk.1, hk.2⟩

theorem removed_son_transport (excluded : Person) : ∀ c f,
    (removedRepresentation excluded).represents c f → (removedSource excluded).knownBySon f →
    (removedTarget excluded).knows .son .divine c :=
  fun c f hl hk => ⟨son_transport c f hl hk.1, hk.2⟩

theorem removed_spirit_transport (excluded : Person) : ∀ c f,
    (removedRepresentation excluded).represents c f → (removedSource excluded).knownBySpirit f →
    (removedTarget excluded).knows .spirit .divine c :=
  fun c f hl hk => ⟨spirit_transport c f hl hk.1, hk.2⟩

theorem removed_law_fails (excluded : Person) (hNamed : excluded ≠ .outsider) :
    ¬ DivineKnowledgeCoverage (removedTarget excluded) :=
  fun h => (h.covers excluded .divine hNamed True.intro .first True.intro).2 rfl

def targetOnlyRepresentation (excluded : Person) :
    PersonalKnowledgeRepresentation source (removedTarget excluded) := ⟨fun c f => f = encode c⟩

theorem target_only_represented (excluded : Person) : ∀ c, (removedTarget excluded).meaning c →
    ∃ f, source.holds f ∧ (targetOnlyRepresentation excluded).represents c f := represented

theorem preserved_father_transport (excluded : Person) (hne : Person.father ≠ excluded) :
    ∀ c f, (targetOnlyRepresentation excluded).represents c f → source.knownByFather f →
      (removedTarget excluded).knows .father .divine c :=
  fun c f hl hk => ⟨father_transport c f hl hk, hne⟩

theorem preserved_son_transport (excluded : Person) (hne : Person.son ≠ excluded) :
    ∀ c f, (targetOnlyRepresentation excluded).represents c f → source.knownBySon f →
      (removedTarget excluded).knows .son .divine c :=
  fun c f hl hk => ⟨son_transport c f hl hk, hne⟩

theorem preserved_spirit_transport (excluded : Person) (hne : Person.spirit ≠ excluded) :
    ∀ c f, (targetOnlyRepresentation excluded).represents c f → source.knownBySpirit f →
      (removedTarget excluded).knows .spirit .divine c :=
  fun c f hl hk => ⟨spirit_transport c f hl hk, hne⟩

-- Only the father's source premise is missing; all three transports still hold.
theorem missing_father_premise :
    (scripture (removedSource .father)).meaning .sonJohn2117 ∧
    (scripture (removedSource .father)).meaning .spiritFirstCor21011 ∧
    ¬ (scripture (removedSource .father)).meaning .fatherFirstJohn320 ∧
    ¬ DivineKnowledgeCoverage (removedTarget .father) :=
  ⟨(fun _ hf => ⟨hf, by intro h; cases h⟩),
    (fun _ hf => ⟨hf, by intro h; cases h⟩),
    (fun h => (h .first True.intro).2 rfl),
    removed_law_fails .father (by intro h; cases h)⟩

theorem missing_father_transport :
    ¬ (∀ c f, (targetOnlyRepresentation .father).represents c f → source.knownByFather f →
      (removedTarget .father).knows .father .divine c) ∧
    ¬ DivineKnowledgeCoverage (removedTarget .father) :=
  ⟨(fun h => (h .first .first rfl True.intro).2 rfl),
    removed_law_fails .father (by intro h; cases h)⟩

-- Only the son's source premise is missing; all three transports still hold.
theorem missing_son_premise :
    (scripture (removedSource .son)).meaning .fatherFirstJohn320 ∧
    (scripture (removedSource .son)).meaning .spiritFirstCor21011 ∧
    ¬ (scripture (removedSource .son)).meaning .sonJohn2117 ∧
    ¬ DivineKnowledgeCoverage (removedTarget .son) :=
  ⟨(fun _ hf => ⟨hf, by intro h; cases h⟩),
    (fun _ hf => ⟨hf, by intro h; cases h⟩),
    (fun h => (h .first True.intro).2 rfl),
    removed_law_fails .son (by intro h; cases h)⟩

theorem missing_son_transport :
    ¬ (∀ c f, (targetOnlyRepresentation .son).represents c f → source.knownBySon f →
      (removedTarget .son).knows .son .divine c) ∧
    ¬ DivineKnowledgeCoverage (removedTarget .son) :=
  ⟨(fun h => (h .first .first rfl True.intro).2 rfl),
    removed_law_fails .son (by intro h; cases h)⟩

-- Only the spirit's source premise is missing; all three transports still hold.
theorem missing_spirit_premise :
    (scripture (removedSource .spirit)).meaning .fatherFirstJohn320 ∧
    (scripture (removedSource .spirit)).meaning .sonJohn2117 ∧
    ¬ (scripture (removedSource .spirit)).meaning .spiritFirstCor21011 ∧
    ¬ DivineKnowledgeCoverage (removedTarget .spirit) :=
  ⟨(fun _ hf => ⟨hf, by intro h; cases h⟩),
    (fun _ hf => ⟨hf, by intro h; cases h⟩),
    (fun h => (h .first True.intro).2 rfl),
    removed_law_fails .spirit (by intro h; cases h)⟩

theorem missing_spirit_transport :
    ¬ (∀ c f, (targetOnlyRepresentation .spirit).represents c f → source.knownBySpirit f →
      (removedTarget .spirit).knows .spirit .divine c) ∧
    ¬ DivineKnowledgeCoverage (removedTarget .spirit) :=
  ⟨(fun h => (h .first .first rfl True.intro).2 rfl),
    removed_law_fails .spirit (by intro h; cases h)⟩

theorem attribution_not_premises : (∀ c, (scripture (removedSource .father)).affirmed c) ∧
    ¬ PersonalKnowledgePremises (removedSource .father) :=
  ⟨fun _ => True.intro, fun h => (h.fatherFirstJohn320 .first True.intro).2 rfl⟩

def unknownTarget : KnowledgeModel ontology := { target with knows := fun _ _ _ => False }
def missingRepresentation : PersonalKnowledgeRepresentation source unknownTarget :=
  ⟨fun _ _ => False⟩

theorem missing_representation_transports :
    (∀ c f, missingRepresentation.represents c f → source.knownByFather f →
      unknownTarget.knows .father .divine c) ∧
    (∀ c f, missingRepresentation.represents c f → source.knownBySon f →
      unknownTarget.knows .son .divine c) ∧
    (∀ c f, missingRepresentation.represents c f → source.knownBySpirit f →
      unknownTarget.knows .spirit .divine c) :=
  ⟨(fun _ _ hl _ => False.elim hl), (fun _ _ hl _ => False.elim hl),
    fun _ _ hl _ => False.elim hl⟩

theorem representation_indispensable :
    ¬ (∀ c, unknownTarget.meaning c → ∃ f, source.holds f ∧ missingRepresentation.represents c f) ∧
    ¬ DivineKnowledgeCoverage unknownTarget := by
  refine ⟨?_, fun h => h.covers .father .divine (by intro heq; cases heq)
    True.intro .first True.intro⟩
  intro h
  obtain ⟨_, _, hl⟩ := h .first True.intro
  exact hl

def wrongRepresentation : PersonalKnowledgeRepresentation source unknownTarget where
  represents c _ := match c with
    | .first => False
    | .second => True
    | .falsehood => False

theorem same_witness_required : source.knownByFather .first ∧
    wrongRepresentation.represents .second .first ∧
    ¬ wrongRepresentation.represents .first .first ∧
    ¬ unknownTarget.knows .father .divine .first ∧
    ¬ (∃ f, source.holds f ∧ wrongRepresentation.represents .first f) :=
  ⟨True.intro, True.intro, (fun h => h), (fun h => h), fun ⟨_, _, hl⟩ => hl⟩

theorem ontology_not_knowledge : trinity.Distinct ∧ trinity.ShareDivineNature ∧
    trinity.Exhaustive ∧ CanonicalPossessedDivineNature trinity ∧
    ¬ DivineKnowledgeCoverage unknownTarget :=
  ⟨distinct, shared, exhaustive, canonical, fun h =>
    h.covers .father .divine (by intro heq; cases heq) True.intro .first True.intro⟩

def extraPersonOntology : Ontology := { ontology with hasNature := fun p n => match n with
  | .divine => True
  | .human => p = .son
  | .extra => False
  | .unowned => False }
def extraPersonTrinity : TrinityContext extraPersonOntology := ⟨.father, .son, .spirit, .divine⟩
def extraPersonTarget : KnowledgeModel extraPersonOntology where
  Content := Content
  meaning := meaning
  knows := target.knows

theorem extra_person_fidelity : extraPersonTrinity.Distinct ∧
    extraPersonTrinity.ShareDivineNature :=
  ⟨distinct, True.intro, True.intro, True.intro, True.intro⟩

theorem extra_person_canonical : CanonicalPossessedDivineNature extraPersonTrinity := by
  intro _ n hn hd
  cases n with
  | divine => rfl
  | human => exact False.elim hd
  | extra => exact False.elim hn
  | unowned => exact False.elim hn

theorem extra_person_named_coverage :
    (∀ c, extraPersonTarget.meaning c → extraPersonTarget.knows .father .divine c) ∧
    (∀ c, extraPersonTarget.meaning c → extraPersonTarget.knows .son .divine c) ∧
    (∀ c, extraPersonTarget.meaning c → extraPersonTarget.knows .spirit .divine c) :=
  ⟨father_coverage, son_coverage, spirit_coverage⟩

theorem exhaustive_indispensable : ¬ extraPersonTrinity.Exhaustive ∧
    ¬ DivineKnowledgeCoverage extraPersonTarget := by
  constructor
  · intro h
    rcases h .outsider ⟨.divine, True.intro, True.intro⟩ with hf | hs | hsp
    · cases hf
    · cases hs
    · cases hsp
  · exact fun h => h.covers .outsider .divine True.intro True.intro .first True.intro

def extraNatureOntology : Ontology := { ontology with hasNature := fun p n => match n with
  | .divine => p ≠ .outsider
  | .human => p = .son
  | .extra => p = .father
  | .unowned => False }
def extraNatureTrinity : TrinityContext extraNatureOntology := ⟨.father, .son, .spirit, .divine⟩
def extraNatureTarget : KnowledgeModel extraNatureOntology where
  Content := Content
  meaning := meaning
  knows := target.knows

theorem extra_nature_fidelity : extraNatureTrinity.Distinct ∧
    extraNatureTrinity.ShareDivineNature := ⟨distinct, shared⟩

theorem extra_nature_exhaustive : extraNatureTrinity.Exhaustive := by
  intro p ⟨n, hn, hd⟩
  cases n with
  | divine => exact exhaustive p ⟨.divine, hn, hd⟩
  | human => exact False.elim hd
  | extra => cases hn; exact Or.inl rfl
  | unowned => exact False.elim hn

theorem extra_nature_named_coverage :
    (∀ c, extraNatureTarget.meaning c → extraNatureTarget.knows .father .divine c) ∧
    (∀ c, extraNatureTarget.meaning c → extraNatureTarget.knows .son .divine c) ∧
    (∀ c, extraNatureTarget.meaning c → extraNatureTarget.knows .spirit .divine c) :=
  ⟨father_coverage, son_coverage, spirit_coverage⟩

theorem canonical_indispensable : ¬ CanonicalPossessedDivineNature extraNatureTrinity ∧
    ¬ DivineKnowledgeCoverage extraNatureTarget :=
  ⟨(fun h => by cases h .father .extra rfl True.intro),
    fun h => h.covers .father .extra rfl True.intro .first True.intro⟩

theorem unowned_not_global_uniqueness : DivineKnowledgeCoverage target ∧
    CanonicalPossessedDivineNature trinity ∧ ontology.isDivineNature .unowned ∧
    (¬ ∃ p, ontology.hasNature p .unowned) ∧
    ¬ (∀ n, ontology.isDivineNature n → n = trinity.divineNature) :=
  ⟨integrated_coverage, canonical, True.intro, (fun ⟨_, h⟩ => h),
    fun h => by cases h .unowned True.intro⟩

theorem human_separate : Nature.human ≠ .divine ∧
    ontology.hasNature .son .human ∧ ontology.isHumanNature .human ∧
    target.knows .son .divine .first ∧ ¬ target.knows .son .human .first :=
  ⟨(by intro h; cases h), rfl, True.intro, son_coverage .first True.intro, fun h => h⟩

theorem canonical_excludes_other_possessed (p : Person) (n : Nature)
    (hHas : ontology.hasNature p n) (hDifferent : n ≠ trinity.divineNature) :
    ¬ ontology.isDivineNature n := fun hDiv => hDifferent (canonical p n hHas hDiv)

def overlapOntology : Ontology := { ontology with isHumanNature := fun _ => True }
def overlapTrinity : TrinityContext overlapOntology := ⟨.father, .son, .spirit, .divine⟩
def overlapTarget : KnowledgeModel overlapOntology where
  Content := Content
  meaning := meaning
  knows := target.knows

theorem overlap_fidelity : overlapTrinity.Distinct ∧ overlapTrinity.ShareDivineNature :=
  ⟨distinct, shared⟩

theorem overlap_canonical : CanonicalPossessedDivineNature overlapTrinity := canonical

theorem overlap_coverage : DivineKnowledgeCoverage overlapTarget :=
  divine_knowledge_coverage_of_named_coverage overlapTarget overlapTrinity
    father_coverage son_coverage spirit_coverage exhaustive overlap_canonical

theorem overlap_not_disjoint : overlapOntology.isDivineNature .divine ∧
    overlapOntology.isHumanNature .divine ∧ overlapTarget.knows .son .divine .first :=
  ⟨True.intro, True.intro, known_of_true_of_divine_nature overlapTarget overlap_coverage
    .son .divine (by intro h; cases h) True.intro .first True.intro⟩

def extraKnowledge : KnowledgeModel ontology := { target with knows := fun p n c => match p with
  | .father => match n with
    | .divine => True
    | .human => False
    | .extra => False
    | .unowned => False
  | .son => target.knows .son n c
  | .spirit => target.knows .spirit n c
  | .outsider => False }

theorem extra_knowledge_coverage : DivineKnowledgeCoverage extraKnowledge :=
  divine_knowledge_coverage_of_named_coverage extraKnowledge trinity
    (fun _ _ => True.intro) son_coverage spirit_coverage exhaustive canonical

theorem distinct_records_without_factivity : trinity.Distinct ∧
    DivineKnowledgeCoverage extraKnowledge ∧ extraKnowledge.knows .father .divine .falsehood ∧
    ¬ extraKnowledge.knows .son .divine .falsehood ∧
    ¬ (∀ p n c, extraKnowledge.knows p n c → extraKnowledge.meaning c) :=
  ⟨distinct, extra_knowledge_coverage, True.intro, (fun h => h),
    fun h => h .father .divine .falsehood True.intro⟩

def wills (_ : Person) (_ : Nature) (_ : Content) : Prop := False
def causes (_ : Person) (_ : Nature) (_ : Content) : Prop := False
def decrees (_ : Person) (_ : Nature) (_ : Content) : Prop := False

theorem knowledge_not_will : ¬ (∀ p n c, target.knows p n c → wills p n c) :=
  fun h => h .father .divine .first (father_coverage .first True.intro)
theorem knowledge_not_cause : ¬ (∀ p n c, target.knows p n c → causes p n c) :=
  fun h => h .father .divine .first (father_coverage .first True.intro)
theorem knowledge_not_decree : ¬ (∀ p n c, target.knows p n c → decrees p n c) :=
  fun h => h .father .divine .first (father_coverage .first True.intro)

def noDivineOntology : Ontology := { ontology with isDivineNature := fun _ => False }
def noDivineTrinity : TrinityContext noDivineOntology := ⟨.father, .son, .spirit, .divine⟩
def noDivineTarget : KnowledgeModel noDivineOntology where
  Content := Content
  meaning := meaning
  knows := target.knows

theorem no_divine_exhaustive : noDivineTrinity.Exhaustive :=
  fun _ ⟨_, _, hd⟩ => False.elim hd

theorem no_divine_canonical : CanonicalPossessedDivineNature noDivineTrinity :=
  fun _ _ _ hd => False.elim hd

theorem no_divine_coverage : DivineKnowledgeCoverage noDivineTarget :=
  divine_knowledge_coverage_of_named_coverage noDivineTarget noDivineTrinity
    father_coverage son_coverage spirit_coverage no_divine_exhaustive no_divine_canonical

theorem no_divine_not_authenticity :
    (¬ ∃ p, noDivineOntology.IsDivinePerson p) ∧ ¬ noDivineTrinity.ShareDivineNature :=
  ⟨(fun ⟨_, _, _, hd⟩ => hd), fun h => h.1⟩

def emptyTarget : KnowledgeModel ontology where
  Content := Empty
  meaning c := nomatch c
  knows _ _ c := nomatch c

theorem empty_coverage : DivineKnowledgeCoverage emptyTarget :=
  divine_knowledge_coverage_of_named_coverage emptyTarget trinity
    (fun c => nomatch c) (fun c => nomatch c) (fun c => nomatch c) exhaustive canonical

theorem empty_no_content : ¬ Nonempty emptyTarget.Content := fun ⟨c⟩ => nomatch c

def largeSource : PersonalKnowledgeContext.{1} where
  Fact := Type
  holds _ := True
  knownByFather _ := True
  knownBySon _ := True
  knownBySpirit _ := True

def largeTarget : KnowledgeModel.{0, 2} ontology where
  Content := Type 1
  meaning _ := True
  knows _ _ _ := True

def largeRepresentation : PersonalKnowledgeRepresentation largeSource largeTarget :=
  ⟨fun _ _ => True⟩

theorem independent_universes : DivineKnowledgeCoverage largeTarget :=
  divine_knowledge_coverage_of_trinitarian_scripture largeSource largeTarget
    largeRepresentation trinity
    ⟨(fun _ _ => True.intro), (fun _ _ => True.intro), fun _ _ => True.intro⟩
    (fun _ _ => ⟨Unit, True.intro, True.intro⟩)
    (fun _ _ _ _ => True.intro) (fun _ _ _ _ => True.intro) (fun _ _ _ _ => True.intro)
    exhaustive canonical

end TheoLib.Tests.TrinitarianKnowledge

/-- info: 'TheoLib.Scripture.TrinitarianKnowledge.personal_knowledge_claim_holds' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Scripture.TrinitarianKnowledge.personal_knowledge_claim_holds

/-- info: 'TheoLib.TheologyProper.father_knows_of_biblical_premise' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.TheologyProper.father_knows_of_biblical_premise

/-- info: 'TheoLib.TheologyProper.son_knows_of_biblical_premise' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.TheologyProper.son_knows_of_biblical_premise

/-- info: 'TheoLib.TheologyProper.spirit_knows_of_biblical_premise' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.TheologyProper.spirit_knows_of_biblical_premise

/-- info: 'TheoLib.TheologyProper.divine_knowledge_coverage_of_named_coverage' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.TheologyProper.divine_knowledge_coverage_of_named_coverage

/-- info: 'TheoLib.TheologyProper.divine_knowledge_coverage_of_trinitarian_scripture' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.TheologyProper.divine_knowledge_coverage_of_trinitarian_scripture

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.distinct' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.distinct

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.shared' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.shared

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.exhaustive' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.exhaustive

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.canonical' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.canonical

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.premises' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.premises

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.claims_distinct' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.claims_distinct

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.attributed' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.attributed

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.father_meaning' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.father_meaning

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.son_meaning' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.son_meaning

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.spirit_meaning' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.spirit_meaning

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.represented' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.represented

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.father_transport' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.father_transport

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.son_transport' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.son_transport

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.spirit_transport' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.spirit_transport

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.father_coverage' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.father_coverage

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.son_coverage' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.son_coverage

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.spirit_coverage' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.spirit_coverage

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.structural_coverage' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.structural_coverage

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.integrated_coverage' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.integrated_coverage

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.substantive' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.substantive

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.old_api_compatible' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.old_api_compatible

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.removed_represented' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.removed_represented

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.removed_father_transport' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.removed_father_transport

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.removed_son_transport' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.removed_son_transport

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.removed_spirit_transport' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.removed_spirit_transport

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.removed_law_fails' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.removed_law_fails

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.target_only_represented' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.target_only_represented

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.preserved_father_transport' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.preserved_father_transport

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.preserved_son_transport' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.preserved_son_transport

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.preserved_spirit_transport' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.preserved_spirit_transport

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.missing_father_premise' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.missing_father_premise

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.missing_father_transport' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.missing_father_transport

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.missing_son_premise' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.missing_son_premise

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.missing_son_transport' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.missing_son_transport

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.missing_spirit_premise' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.missing_spirit_premise

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.missing_spirit_transport' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.missing_spirit_transport

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.attribution_not_premises' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.attribution_not_premises

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.missing_representation_transports' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.missing_representation_transports

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.representation_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.representation_indispensable

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.same_witness_required' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.same_witness_required

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.ontology_not_knowledge' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.ontology_not_knowledge

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.extra_person_fidelity' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.extra_person_fidelity

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.extra_person_canonical' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.extra_person_canonical

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.extra_person_named_coverage' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.extra_person_named_coverage

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.exhaustive_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.exhaustive_indispensable

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.extra_nature_fidelity' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.extra_nature_fidelity

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.extra_nature_exhaustive' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.extra_nature_exhaustive

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.extra_nature_named_coverage' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.extra_nature_named_coverage

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.canonical_indispensable' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.canonical_indispensable

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.unowned_not_global_uniqueness' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.unowned_not_global_uniqueness

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.human_separate' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.human_separate

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.canonical_excludes_other_possessed' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.canonical_excludes_other_possessed

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.overlap_fidelity' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.overlap_fidelity

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.overlap_canonical' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.overlap_canonical

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.overlap_coverage' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.overlap_coverage

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.overlap_not_disjoint' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.overlap_not_disjoint

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.extra_knowledge_coverage' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.extra_knowledge_coverage

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.distinct_records_without_factivity' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.distinct_records_without_factivity

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.knowledge_not_will' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.knowledge_not_will

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.knowledge_not_cause' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.knowledge_not_cause

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.knowledge_not_decree' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.knowledge_not_decree

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.no_divine_exhaustive' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.no_divine_exhaustive

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.no_divine_canonical' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.no_divine_canonical

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.no_divine_coverage' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.no_divine_coverage

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.no_divine_not_authenticity' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.no_divine_not_authenticity

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.empty_coverage' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.empty_coverage

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.empty_no_content' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.empty_no_content

/-- info: 'TheoLib.Tests.TrinitarianKnowledge.independent_universes' does not depend on any axioms -/
#guard_msgs in
#print axioms TheoLib.Tests.TrinitarianKnowledge.independent_universes
