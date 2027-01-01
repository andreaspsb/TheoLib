import TheoLib.Profiles.Comparison.ChurchAndLocalAssembly

set_option autoImplicit false
namespace TheoLib.Tests.EcclesialComparison
open TheoLib TheoLib.Profiles TheoLib.Profiles.Comparison

-- 0: child, 1: serving believer, 2: believer visiting from elsewhere,
-- 3: unworthy but called minister, 4: evangelizing visitor's unbelieving friend.
abbrev people : Ontology.{0} where
  Person := Nat
  Nature := Bool
  hasNature _ n := n = true
  isDivineNature n := n = false
  isHumanNature n := n = true

def professing (x : Nat) := x = 1 ∨ x = 2 ∨ x = 3
def saints (x : Nat) := x = 1 ∨ x = 2

theorem cancelOffset (a b n : Nat) (eq : a + n = b + n) : a = b := by
  induction n with
  | zero => exact eq
  | succ k ih => exact ih (Nat.succ.inj eq)

def facts (n : Nat) : ChurchFacts people where
  professes := professing
  believingParent x := x = 0
  child x := x = 0
  united := saints
  reborn := saints
  immersedAsBeliever := professing
  covenanted x := x = 1 ∨ x = 3
  recognizedMinister x := x = 3
  wicked x := x = 3
  understands := professing
  inNeed x := x = 2
  canShare x := x = 1
  activeVoter x := ∃ i : Fin n, i.val + 10 = x
  voters := n
  votersCounted := ⟨fun i => i.val + 10,fun i => ⟨i,rfl⟩,fun i j e => by
      cases i with
      | mk a ha =>
        cases j with
        | mk b hb =>
          have eq : a = b := cancelOffset a b 10 e
          subst b
          rfl,
    fun _ h => h⟩
  gospel := True
  welcomed := True
  ordinances := True
  rightUse := True
  baptizedChildren := True
  publicWorship := True
  tableToday := False
  wordToday := True
  validCall := True
  rites := 1
  autonomy := True
  mission := True
  mercy := True
  edification := True
  requested := True
  certificate := False
  localStandard := True
  acceptsFaith := True

def judgment : ChurchJudgments people where
  visible p := professing p ∨ (p = 0 ∧ p = 0)
  localMember p := p = 1 ∨ p = 3
  office p := p = 3
  shares x y := x = 1 ∧ y = 2
  acknowledged := True
  orderly := True
  affiliated := False
  effective p := p = 3
  inBody := saints

def parish (n : Nat) : Survey people :=
  ⟨facts n,judgment,True,True,True,fun p => p = 1 ∨ p = 2 ∨ p = 4,
   fun p => p = 1 ∨ p = 3⟩

theorem together (n : Nat) : SixReadings (parish n).observations (parish n).assessment where
  lutheran := ⟨fun f => f,fun f => ⟨f,f⟩,fun _ f _ => f,fun _ _ _ a b => ⟨a,b⟩⟩
  presbyterian := ⟨fun _ => Iff.rfl,fun _ f => f,fun _ _ _ _ a b => ⟨a,b⟩,fun f => f⟩
  anglican := ⟨fun f => ⟨f,f,f⟩,fun _ a => a,fun _ _ a => a,fun _ a _ => a,fun f => f⟩
  baptist := ⟨fun _ f => f,fun _ a => a.elim Or.inl (fun h => .inr (.inr h)),fun _ f => f,
    fun y => ⟨y,y,y,y⟩⟩
  articles := ⟨fun y => ⟨y,y,y⟩,fun _ _ a => a,fun y => y⟩
  eub := ⟨fun _ f => f,fun y => ⟨y,y,y⟩,fun y => ⟨y,y,y⟩,fun _ _ _ a b => ⟨a,b⟩⟩
  pentecostal := ⟨fun _ h => h,fun y => ⟨y,y,y,y⟩⟩
  administrative := ⟨fun a => a.elim,fun a => a.elim⟩

theorem allSix : SixReadings (facts 20) judgment := together 20

theorem populated :
    (parish 20).gathering ∧ (parish 20).teaches ∧ (parish 20).prayers ∧
    (parish 20).tookPart 1 ∧ (parish 20).tookPart 2 ∧ judgment.shares 1 2 ∧
    judgment.inBody 1 ∧ (facts 20).mercy := by
  have z := common_case (W := people) (x := 1) (p := 2) allSix trivial (.inl rfl)
    rfl rfl (.inr (.inl rfl)) (.inl rfl) trivial
  exact ⟨trivial,trivial,trivial,.inl rfl,.inr (.inl rfl),z.2.2.2.2.2.2.2.2.2.1,z.2.2.2.2.2.2.2.1,
    z.2.2.2.2.2.2.2.2.2.2⟩

theorem varieties_and_faults :
    (facts 20).rites ≠ ({ facts 20 with rites := 2 } : ChurchFacts people).rites ∧
    (facts 20).wicked 3 ∧ judgment.effective 3 ∧ judgment.acknowledged ∧
    ¬ (facts 20).tableToday ∧ (facts 20).ordinances := by
  have l := Augsburg.despite_fault allSix.lutheran trivial (x := (3 : people.Person)) rfl rfl
  have a := ThirtyNineArticles.received_despite_unworthiness allSix.anglican trivial (x := (3 : people.Person)) rfl rfl
  exact ⟨Nat.ne_of_lt (Nat.lt_succ_self 1),l.1,a.2.1,trivial,(fun f => f),trivial⟩

theorem rites_need_not_match :
    let second : ChurchFacts people := { facts 20 with rites := 2 }
    ∃ sameFaith : Prop, sameFaith ∧ (facts 20).rites ≠ second.rites := by
  intro second
  refine ⟨(facts 20).gospel ∧ second.gospel ∧ (facts 20).rightUse ∧ second.rightUse,?_⟩
  exact Augsburg.unity_across_rites allSix.lutheran (show Augsburg.Congregation second judgment from
    ⟨fun a => a,fun y => ⟨y,y⟩,fun _ a _ => a,fun _ _ _ a b => ⟨a,b⟩⟩)
    trivial trivial (fun p q s w => ⟨p,q,s,w⟩) (Nat.ne_of_lt (Nat.lt_succ_self 1))

theorem visiting_and_sharing :
    (parish 20).tookPart 2 ∧ judgment.inBody 2 ∧
    (judgment.shares 1 2 ∧ ¬ judgment.localMember 2) ∧
    (parish 20).tookPart 4 ∧ ¬ judgment.inBody 4 ∧
    judgment.localMember 3 ∧ ¬ (parish 20).tookPart 3 := by
  have v := Bfm2000.guest_in_the_body allSix.baptist (x := (2 : Nat)) (.inr rfl)
    (fun h => h.elim (fun e => (Nat.ne_of_lt (Nat.le_refl 2 : 1 < 2)) e.symm) (Nat.ne_of_lt (Nat.le_refl 3 : 2 < 3)))
  exact ⟨.inr (.inl rfl),v.1,Westminster.beyond_local allSix.presbyterian
    (.inl rfl) (.inr (.inl rfl)) rfl rfl v.2,.inr (.inr rfl),
    (fun h => h.elim (fun e => (Nat.ne_of_lt (Nat.le_succ_of_le (Nat.le_succ_of_le (Nat.le_refl 2)) : 1 < 4)) e.symm) (fun e => (Nat.ne_of_lt (Nat.le_succ_of_le (Nat.le_refl 3) : 2 < 4)) e.symm)),.inr rfl,
    fun h => h.elim (fun e => Nat.ne_of_lt (Nat.le_succ 2 : 1 < 3) e.symm) (fun b => b.elim (fun e => Nat.ne_of_lt (Nat.lt_succ_self 2) e.symm) (Nat.ne_of_lt (Nat.lt_succ_self 3)))⟩

def infantCase : BaptismContext people := ⟨professing,fun p => p = 0,fun p => p = 0,saints⟩
def westOK (p : Nat) := professing p ∨ (p = 0 ∧ p = 0)

theorem child_and_parent :
    westOK 0 ∧ ¬ saints 0 ∧ judgment.visible 0 ∧ ¬ judgment.localMember 0 :=
  earlier_policy_at_same_child (W := people) (x := 0) infantCase westOK saints
    ⟨fun _ f => .inl f,fun _ a b => .inr ⟨a,b⟩⟩ ⟨fun _ p => p⟩
    rfl rfl (fun f => f.elim (Nat.ne_of_lt (Nat.le_refl 1 : 0 < 1)) (Nat.ne_of_lt (Nat.le_succ_of_le (Nat.le_refl 1) : 0 < 2)))
    (fun a => a) (fun a => a) allSix.presbyterian allSix.baptist
    (by intro r; apply False.elim; exact r.elim (fun e => Nat.ne_of_lt (Nat.lt_succ_self 0) e) (fun d => d.elim (fun e => Nat.ne_of_lt (Nat.le_succ 1 : 0 < 2) e) (fun e => Nat.ne_of_lt (Nat.le_succ_of_le (Nat.le_succ 1) : 0 < 3) e)))

theorem only_with_transfer :
    ¬ (∀ p, judgment.visible p → judgment.localMember p) :=
  forced_equivalence_conflicts allSix.presbyterian allSix.baptist
    (x := (0 : people.Person)) rfl rfl (fun r => r.elim (Nat.ne_of_lt (Nat.le_refl 1 : 0 < 1)) (fun d => d.elim (Nat.ne_of_lt (Nat.le_succ_of_le (Nat.le_refl 1) : 0 < 2)) (Nat.ne_of_lt (Nat.le_succ_of_le (Nat.le_succ_of_le (Nat.le_refl 1)) : 0 < 3))))

theorem modified_bonds (baptized pledge parent : Prop) :
    let q : ChurchFacts people := { facts 20 with
      believingParent := fun _ => parent
      immersedAsBeliever := fun _ => baptized
      covenanted := fun _ => pledge }
    let j : ChurchJudgments people := { judgment with
      visible := fun p => professing p ∨ (p = 0 ∧ parent)
      localMember := fun _ => baptized ∧ pledge }
    Westminster.Communion q j ∧ Bfm2000.CongregationalBond q j ∧
    (j.visible 0 ↔ parent) ∧ (j.localMember 0 ↔ baptized ∧ pledge) :=
  ⟨⟨fun _ => Iff.rfl,fun _ a => a,fun _ _ _ _ a b => ⟨a,b⟩,fun s => s⟩,
   ⟨fun _ h => h,fun _ e => e.1,fun _ e => e.2,fun t => ⟨t,t,t,t⟩⟩,
   ⟨fun f => f.elim (fun a => False.elim (a.elim (Nat.ne_of_lt (Nat.le_refl 1 : 0 < 1)) (fun d => d.elim (Nat.ne_of_lt (Nat.le_succ_of_le (Nat.le_refl 1) : 0 < 2)) (Nat.ne_of_lt (Nat.le_succ_of_le (Nat.le_succ_of_le (Nat.le_refl 1)) : 0 < 3))))) And.right,
     fun e => .inr ⟨rfl,e⟩⟩,Iff.rfl⟩

def failed : ChurchFacts people := { facts 20 with ordinances := False }
def mixed : ChurchJudgments people := { judgment with acknowledged := False }

theorem same_worship :
    SameDay (facts 20) failed ∧ (facts 20).ordinances ∧ ¬ mixed.acknowledged ∧
    ¬ (failed.gospel ∧ failed.ordinances ∧ failed.rightUse) ∧
    ¬ (failed.autonomy ∧ failed.ordinances ∧ failed.mission ∧ failed.gospel) :=
  practice_apart_from_day ⟨rfl,rfl⟩ allSix trivial
    (show Augsburg.Congregation failed mixed from
      ⟨False.elim,False.elim,fun _ h _ => h,fun _ _ _ a b => ⟨a,b⟩⟩) (fun e => e)

theorem lesser_purity :
    let f : ChurchFacts people := { facts 20 with welcomed := False }
    Westminster.Purer (facts 20) f ∧ Westminster.Communion f judgment ∧
    judgment.acknowledged ∧
    ¬ (Westminster.Purer (facts 20) f → ¬ judgment.acknowledged) :=
  ⟨⟨id,False.elim,id,id,.inr (.inl ⟨trivial,id⟩)⟩,⟨fun _ => Iff.rfl,fun _ z => z,fun _ _ _ _ a b => ⟨a,b⟩,id⟩,trivial,fun h =>
    h ⟨id,False.elim,id,id,.inr (.inl ⟨trivial,id⟩)⟩ trivial⟩

theorem loss_of_preaching :
    let f : ChurchFacts people := { facts 20 with gospel := False }
    ¬ ThirtyNineArticles.Visible f judgment ∧ (facts 20).gospel :=
  ⟨(fun a => insufficient_teaching a id trivial),trivial⟩

theorem no_authority :
    let q : ChurchJudgments people := { judgment with office := fun _ => False }
    let d : ChurchFacts people := { facts 20 with recognizedMinister := fun _ => False }
    ThirtyNineArticles.Visible d q ∧ q.acknowledged ∧ ¬ q.office 1 ∧ q.shares 1 2 :=
  ⟨⟨fun y => ⟨y,y,y⟩,fun _ a => a,fun _ _ a => a,fun _ a _ => a.elim,fun y => y⟩,
    trivial,fun a => a,rfl,rfl⟩

theorem service_without_office :
    (facts 20).ordinances ∧ (facts 20).validCall ∧ (facts 20).edification ∧ judgment.shares 1 2 :=
  Wesleyan.two_sources allSix.articles allSix.eub trivial (.inl rfl) rfl rfl

theorem numbers :
    ¬ judgment.affiliated ∧ AssembliesOfGod.Threshold (facts 20) ∧ ¬ judgment.affiliated ∧
    judgment.inBody 1 ∧ (∀ p q, judgment.shares p q ↔ judgment.shares p q) :=
  threshold_alone (W := people) (x := 1) (show AssembliesOfGod.Council (facts 19) judgment from (together 19).administrative) allSix.administrative
    rfl rfl id (fun _ _ => Iff.rfl) (.inl rfl) id

theorem certificate_case :
    let withCert : ChurchFacts people := { facts 20 with certificate := True }
    let recognized : ChurchJudgments people := { judgment with affiliated := True }
    AssembliesOfGod.Council withCert recognized ∧ recognized.affiliated ∧
    ¬ AssembliesOfGod.Threshold (facts 19) ∧ recognized.inBody 1 :=
  ⟨⟨fun _ => ⟨trivial,trivial⟩,fun _ => ⟨trivial,trivial,Nat.le_refl 20⟩⟩,
    trivial, Nat.not_succ_le_self 19,.inl rfl⟩

theorem service_to_another :
    (facts 20).immersedAsBeliever 1 ∧ (facts 20).covenanted 1 ∧
    ¬ judgment.office 1 ∧ judgment.shares 1 2 ∧
    (facts 20).baptizedChildren ∧ (facts 20).canShare 1 ∧
    ¬ judgment.localMember 2 :=
  ⟨allSix.baptist.baptized _ (.inl rfl),allSix.baptist.covenant _ (.inl rfl),
    (Nat.ne_of_lt (Nat.le_succ_of_le (Nat.le_refl 2) : 1 < 3)),populated.2.2.2.2.2.1,allSix.articles.retainInfants trivial,
    rfl,visiting_and_sharing.2.2.1.2⟩

theorem no_common_criterion :
    let d : ChurchFacts people := { facts 20 with validCall := False }
    Wesleyan.MethodistArticles d judgment ∧ ¬ Wesleyan.EubFellowship d judgment ∧
    ¬ (judgment.shares 1 2 → d.validCall) :=
  ⟨⟨fun h => ⟨h,h,h⟩,fun _ _ a => a,id⟩,fun f => (f.preaching trivial).1,
    fun e => e populated.2.2.2.2.2.1⟩

theorem ministry_in_comprehensible_language :
    ((facts 20).understands 1 ∧ (facts 20).edification) ∧
    ¬ judgment.office 1 ∧ judgment.shares 1 2 :=
  ⟨ThirtyNineArticles.intelligible_order allSix.anglican trivial (x := (1 : people.Person)) (.inl rfl),
    (Nat.ne_of_lt (Nat.le_succ_of_le (Nat.le_refl 2) : 1 < 3)),rfl,rfl⟩

theorem office_requires_call :
    let d : ChurchFacts people := { facts 20 with recognizedMinister := fun _ => False }
    ¬ ThirtyNineArticles.Visible d judgment :=
  fun a => missing_call (x := (3 : people.Person)) a (fun e => e) rfl

theorem language_matters :
    let d : ChurchFacts people := { facts 20 with understands := fun _ => False }
    ¬ ThirtyNineArticles.Visible d judgment ∧ ¬ Wesleyan.MethodistArticles d judgment ∧
    d.gospel ∧ d.ordinances ∧ d.rightUse :=
  ⟨(fun a => a.language (1 : people.Person) trivial (.inl rfl)),
    (fun a => a.intelligible (1 : people.Person) trivial (.inl rfl)),trivial,trivial,trivial⟩

theorem practice_gap :
    ¬ Wesleyan.MethodistArticles failed judgment ∧ ¬ ThirtyNineArticles.Visible failed judgment ∧
    ¬ Bfm2000.CongregationalBond failed judgment ∧
    Westminster.Communion failed judgment ∧ AssembliesOfGod.Mission failed judgment ∧
    ¬ failed.tableToday ∧ failed.wordToday :=
  ⟨(fun a => (a.church trivial).2.1),(fun a => (a.marks trivial).2.1),
    (fun a => (a.order trivial).2.1),⟨fun _ => Iff.rfl,fun _ a => a,fun _ _ _ _ a b => ⟨a,b⟩,id⟩,
    ⟨fun _ a => a,fun y => ⟨y,y,y,y⟩⟩,id,trivial⟩

theorem still_visible_without_affiliation :
    let lower := parish 19
    let upper := parish 20
    lower.tookPart 2 ∧ upper.tookPart 2 ∧ lower.gathering ∧ upper.gathering ∧
    lower.assessment.shares 1 2 ∧ upper.assessment.shares 1 2 ∧
    ¬ lower.assessment.affiliated ∧ ¬ upper.assessment.affiliated ∧
    lower.observations.child 0 ∧ ¬ lower.assessment.localMember 0 :=
  ⟨.inr (.inl rfl),.inr (.inl rfl),trivial,trivial,⟨rfl,rfl⟩,⟨rfl,rfl⟩,
    numbers.1,numbers.2.2.1,rfl,child_and_parent.2.2.2⟩

theorem silence (q : Prop) :
    Consistent .undecided q ∧ Consistent .undecided (¬ q) :=
  silence_is_open q

theorem partial_failure :
    ¬ ThirtyNineArticles.Visible failed judgment ∧
    ¬ Bfm2000.CongregationalBond failed judgment ∧
    failed.wordToday ∧ ¬ failed.tableToday :=
  ⟨practice_gap.2.1,practice_gap.2.2.1,trivial,id⟩

theorem daily_or_recurring :
    (facts 20).ordinances ∧ ¬ (facts 20).tableToday ∧
    (let other : ChurchFacts people := { facts 20 with tableToday := True }
     SixReadings other judgment ∧ other.tableToday) :=
  ⟨trivial,id,⟨⟨fun f => f,fun f => ⟨f,f⟩,fun _ f _ => f,fun _ _ _ a b => ⟨a,b⟩⟩,
    ⟨fun _ => Iff.rfl,fun _ f => f,fun _ _ _ _ a b => ⟨a,b⟩,fun f => f⟩,
    ⟨fun f => ⟨f,f,f⟩,fun _ a => a,fun _ _ a => a,fun _ a _ => a,fun f => f⟩,
    ⟨fun _ f => f,fun _ a => a.elim Or.inl (fun h => .inr (.inr h)),fun _ f => f,
    fun y => ⟨y,y,y,y⟩⟩,
    ⟨fun y => ⟨y,y,y⟩,fun _ _ a => a,fun y => y⟩,
    ⟨fun _ f => f,fun y => ⟨y,y,y⟩,fun y => ⟨y,y,y⟩,fun _ _ _ a b => ⟨a,b⟩⟩,
    ⟨fun _ h => h,fun y => ⟨y,y,y,y⟩⟩,
    ⟨fun a => a.elim,fun a => a.elim⟩⟩,trivial⟩

-- Audit
end TheoLib.Tests.EcclesialComparison

#print axioms TheoLib.Profiles.AssembliesOfGod.too_few
#print axioms TheoLib.Profiles.AssembliesOfGod.no_certificate
#print axioms TheoLib.Profiles.Augsburg.despite_fault
#print axioms TheoLib.Profiles.Augsburg.unity_across_rites
#print axioms TheoLib.Profiles.Bfm2000.guest_in_the_body
#print axioms TheoLib.Profiles.silence_is_open
#print axioms TheoLib.Profiles.Comparison.common_case
#print axioms TheoLib.Profiles.Comparison.different_scope
#print axioms TheoLib.Profiles.Comparison.forced_equivalence_conflicts
#print axioms TheoLib.Profiles.Comparison.earlier_policy_at_same_child
#print axioms TheoLib.Profiles.Comparison.practice_apart_from_day
#print axioms TheoLib.Profiles.Comparison.insufficient_teaching
#print axioms TheoLib.Profiles.Comparison.missing_call
#print axioms TheoLib.Profiles.Comparison.threshold_alone
#print axioms TheoLib.Profiles.ThirtyNineArticles.received_despite_unworthiness
#print axioms TheoLib.Profiles.ThirtyNineArticles.intelligible_order
#print axioms TheoLib.Profiles.Wesleyan.two_sources
#print axioms TheoLib.Profiles.Westminster.beyond_local
#print axioms TheoLib.Profiles.Westminster.degeneration
#print axioms TheoLib.Tests.EcclesialComparison.cancelOffset
#print axioms TheoLib.Tests.EcclesialComparison.together
#print axioms TheoLib.Tests.EcclesialComparison.allSix
#print axioms TheoLib.Tests.EcclesialComparison.populated
#print axioms TheoLib.Tests.EcclesialComparison.varieties_and_faults
#print axioms TheoLib.Tests.EcclesialComparison.rites_need_not_match
#print axioms TheoLib.Tests.EcclesialComparison.visiting_and_sharing
#print axioms TheoLib.Tests.EcclesialComparison.child_and_parent
#print axioms TheoLib.Tests.EcclesialComparison.only_with_transfer
#print axioms TheoLib.Tests.EcclesialComparison.modified_bonds
#print axioms TheoLib.Tests.EcclesialComparison.same_worship
#print axioms TheoLib.Tests.EcclesialComparison.lesser_purity
#print axioms TheoLib.Tests.EcclesialComparison.loss_of_preaching
#print axioms TheoLib.Tests.EcclesialComparison.no_authority
#print axioms TheoLib.Tests.EcclesialComparison.service_without_office
#print axioms TheoLib.Tests.EcclesialComparison.numbers
#print axioms TheoLib.Tests.EcclesialComparison.certificate_case
#print axioms TheoLib.Tests.EcclesialComparison.service_to_another
#print axioms TheoLib.Tests.EcclesialComparison.no_common_criterion
#print axioms TheoLib.Tests.EcclesialComparison.ministry_in_comprehensible_language
#print axioms TheoLib.Tests.EcclesialComparison.office_requires_call
#print axioms TheoLib.Tests.EcclesialComparison.language_matters
#print axioms TheoLib.Tests.EcclesialComparison.practice_gap
#print axioms TheoLib.Tests.EcclesialComparison.still_visible_without_affiliation
#print axioms TheoLib.Tests.EcclesialComparison.silence
#print axioms TheoLib.Tests.EcclesialComparison.partial_failure
#print axioms TheoLib.Tests.EcclesialComparison.daily_or_recurring
