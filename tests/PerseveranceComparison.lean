import TheoLib.Profiles.Comparison.Perseverance

set_option autoImplicit false

namespace TheoLib.Tests.PerseveranceComparison

open TheoLib TheoLib.Soteriology TheoLib.Profiles TheoLib.Profiles.Comparison
open TheoLib.Scripture.Perseverance

abbrev world : Ontology.{0} :=
  ⟨Bool, Bool, fun _ _ => True, fun x => x = true, fun x => x = false⟩

abbrev time : TemporalModel.{0,0} world := ⟨Nat, fun _ _ => True⟩

-- Observation at 1, fall at 2, restoration at 3, terminal assessment at 4.
-- false is the actual path. true is the additional, non-returning path.
def retained (h : Bool) (t : Nat) : Prop := t ≤ 1 ∨ (h = false ∧ 3 ≤ t)

def output (h : Bool) : GlorificationModel time :=
  ⟨fun c t => c = true ∧ t = 4, fun _ _ => False, fun _ _ => True,
    fun _ _ _ => h = false, fun _ _ _ => False, fun _ _ => .alive,
    fun _ _ => False, fun _ _ => False, fun _ _ => False, fun _ _ => h = false,
    fun _ _ => h = false, fun _ _ _ => h = false, fun _ _ _ => h = false,
    fun _ _ _ => h = false, fun _ _ => True, fun _ => True⟩

def paths (broad : Prop) : PerseveranceModel.{0,0,0} time where
  History := Bool
  actual := false
  allowed h := h = false ∨ broad
  realized := .inl rfl
  outcome := output
  alive _ t := t ≤ 4
  dies _ _ := False
  faith h _ c t := c = true ∧ retained h t
  helped _ _ _ := True
  calledToRemain _ _ _ _ := True
  tempted _ _ t := t = 2
  sins _ _ t := t = 2
  repents h _ t b := t = 2 ∧ b = 3 ∧ h = false
  returnsTo h _ c b := b = 3 ∧ c = true ∧ h = false
  confesses h _ t b := t = 2 ∧ b = 3 ∧ h = false
  forgiven h _ c t b := t = 2 ∧ b = 3 ∧ c = true ∧ h = false
  diesInChrist _ _ _ _ := False

-- Use the primitive recursors so these test fixtures remain axiom-free.
def category (s : Recipient) (x : Bool) : Prop :=
  let protectedGroup := x = true
  Recipient.rec (motive := fun _ => Prop)
    True protectedGroup protectedGroup protectedGroup protectedGroup True protectedGroup
    True True True protectedGroup True True True s

def benefit (b : Benefit) (h : Bool) (x : Bool) (t : Nat) : Prop :=
  let held := x = true ∨ retained h t
  Benefit.rec (motive := fun _ => Prop) True held held held (t ≠ 2)
    ((paths True).faith h x true t) b

def traceOf (broad : Prop) : Course (paths broad) where
  christ := true
  now := 1
  last _ := 4
  relevant _ t := 1 ≤ t ∧ t ≤ 4
  endInRange _ := ⟨Nat.le_of_lt (Nat.lt_succ_of_lt (Nat.lt_succ_of_lt (Nat.lt_succ_self 1))), Nat.le_refl _⟩
  initial := category
  holds := benefit
  common := by
    intro h _ b x
    have k : retained h 1 := .inl (Nat.le_refl _)
    have j : retained false 1 := .inl (Nat.le_refl _)
    cases b <;> first | exact Iff.rfl | exact ⟨fun _ => .inr j, fun _ => .inr k⟩ |
      exact ⟨fun _ => ⟨rfl, j⟩, fun _ => ⟨rfl, k⟩⟩
  faith _ _ _ := Iff.rfl
  grave _ _ t := t = 2
  fatherlyDispleasure _ _ t := t = 2
  resistsSpirit h _ t := h = true ∧ 1 < t
  vigilant _ := True

abbrev narrow := traceOf False
abbrev broad := traceOf True

theorem absent : ∀ h, ¬ retained h 2 :=
  fun _ a => a.elim (Nat.not_succ_le_self 1) (fun b => Nat.not_succ_le_self 2 b.2)

theorem atEnd : retained false 4 := .inr ⟨rfl, Nat.le_succ 3⟩

theorem lost : ¬ retained true 4 :=
  fun a => a.elim (fun l => Nat.not_succ_le_self 1 (Nat.le_trans (Nat.le_succ_of_le (Nat.le_succ 2)) l))
    (fun e => by cases e.1)

theorem recovery {s : Recipient} {q : Prop} (i : (traceOf q).initial s false)
    (b : Benefit) (agree : ∀ h t, benefit b h false t ↔ (false = true ∨ retained h t)) :
    Recovery (traceOf q) s b false Nat.lt :=
  ⟨i, (agree _ _).mpr (.inr (.inl (Nat.le_refl _))), false, .inl rfl, 2, 3,
    Nat.lt_succ_self 1, Nat.lt_succ_self 2, ⟨Nat.le_succ 1, Nat.le_succ_of_le (Nat.le_succ 2)⟩,
    ⟨Nat.le_succ_of_le (Nat.le_succ 1), Nat.le_succ 3⟩,
    (fun h => ((agree _ _).mp h).elim (fun e => by cases e) (absent _)),
    (agree _ _).mpr (.inr (.inr ⟨rfl, Nat.le_refl _⟩)), ⟨rfl, rfl, rfl⟩, ⟨rfl, rfl, rfl⟩⟩

theorem secure_end (s : Recipient) : Secured narrow s .salvation false := by
  intro _ h a
  exact .inr (a.elim (fun e => e.symm ▸ atEnd) False.elim)

theorem terminal_loss (s : Recipient) (i : broad.initial s false) : FinalLoss broad s .salvation false :=
  ⟨i, .inr (.inl (Nat.le_refl _)), true, .inr trivial, fun h => h.elim (by intro a; cases a) lost⟩

theorem ac : Augsburg.ArticleXII narrow false :=
  ⟨trivial, recovery_is_loss (recovery (s := .justified) (q := False) trivial .Spirit (fun _ _ => Iff.rfl)),
   fun _ _ _ _ _ a b => ⟨a.1, a.2.1, b.2.1, a.2.2⟩⟩

theorem west (x : Bool) : Westminster.ChapterXI narrow x ∧ Westminster.ChapterXVII narrow x :=
  ⟨⟨fun _ _ _ _ _ => trivial⟩, ⟨fun i _ _ _ _ => .inl i.1, fun _ _ _ h => h⟩⟩

theorem eng : Anglican.ArticlesXVIandXVII narrow false Nat.lt :=
  ⟨recovery (q := False) (s := .receivedSpirit) trivial .grace (fun _ _ => Iff.rfl), secure_end _⟩

theorem methodist : Wesleyan.GraceAndWatch narrow false Nat.lt :=
  ⟨eng.departureAndReturn, recovery (q := False) (s := .regenerate) trivial .grace (fun _ _ => Iff.rfl),
    fun _ => trivial⟩

theorem bfm : Bfm2000.ArticleV narrow true :=
  ⟨(fun _ _ a => ⟨rfl, a.elim (fun e => e.symm ▸ atEnd) False.elim⟩),
    fun _ _ _ _ _ _ => .inl rfl, fun _ _ _ e h => h e⟩

theorem assembly (z : Prop) : AssembliesOfGod.LivingUnion (traceOf z) false :=
  ⟨trivial, fun _ _ _ _ f => .inr f.2, fun _ _ _ _ _ a b => ⟨a.1, a.2.1, b.2.1, a.2.2⟩⟩

theorem temporary_loss : Loss narrow .onceSaved .salvation false :=
  recovery_is_loss (recovery (s := .onceSaved) (q := False) trivial .salvation (fun _ _ => Iff.rfl))

theorem rejected : AssembliesOfGod.RejectUnconditional narrow false :=
  fun g => ongoing_conflict g temporary_loss (fun a => a) (fun _ _ _ _ a => a)

theorem assembly_case : Loss narrow .onceSaved .salvation false ∧ Secured narrow .onceSaved .salvation false :=
  ⟨(AssembliesOfGod.possible_loss narrow false (assembly False) rejected (fun _ => temporary_loss)).2, secure_end _⟩

theorem no_mandatory_end_loss : ¬ FinalLoss narrow .onceSaved .salvation false :=
  fun h => terminal_conflict assembly_case.2 h (fun a => a) (fun _ _ a => a)

theorem broad_loss : FinalLoss broad .onceSaved .salvation false ∧
    broad.resistsSpirit true false 4 ∧ ¬ (paths True).repents true false 2 3 :=
  ⟨terminal_loss _ trivial, ⟨rfl, Nat.lt_succ_of_lt (Nat.lt_succ_of_lt (Nat.lt_succ_self 1))⟩, fun h => by cases h.2.2⟩

theorem lutheran_limit : Loss narrow .justified .Spirit false ∧
    Preserved narrow .justified .justification false ∧ ¬ FinalLoss narrow .justified .Spirit false :=
  ⟨ac.possibleLoss, (west false).1.retained,
    fun h => terminal_conflict (secure_end .justified) h (fun i => i) (fun _ _ a => a)⟩

theorem same_benefit_conflict : ¬ Preserved narrow .justified .Spirit false :=
  fun a => ongoing_conflict a ac.possibleLoss (fun h => h) (fun _ _ _ _ h => h)

theorem distinct_subjects : Preserved narrow .accepted .grace true ∧
    Loss narrow .receivedSpirit .grace false ∧ ¬ narrow.initial .accepted false :=
  ⟨Westminster.conservation narrow true (west true).2 ⟨rfl,rfl,rfl⟩,
    recovery_is_loss eng.departureAndReturn, fun e => by cases e⟩

theorem same_initial_subject :
    ¬ (narrow.initial .receivedSpirit false → narrow.initial .accepted false) :=
  fun f => ongoing_conflict (Westminster.conservation narrow false (west false).2
    ⟨f trivial, f trivial, f trivial⟩)
    distinct_subjects.2.1 f (fun _ _ _ _ h => h)

theorem methodist_case : narrow.vigilant false ∧ Recovery narrow .regenerate .grace false Nat.lt :=
  Wesleyan.even_after_entire narrow false trivial methodist

theorem temporary_vs_final : Recovery narrow .receivedSpirit .grace false Nat.lt ∧
    Secured narrow .receivedSpirit .grace false ∧ ¬ FinalLoss narrow .receivedSpirit .grace false :=
  ⟨eng.departureAndReturn, fun _ _ a => Or.inr (a.elim (fun e => e.symm ▸ atEnd) False.elim),
    fun g => terminal_conflict (secure_end .receivedSpirit) g (fun i => i) (fun _ _ a => a)⟩

-- Actual history and the terminal benefit are held fixed. Only the allowed range changes.
theorem range_matters : Secured narrow .onceSaved .salvation false ∧
    FinalLoss broad .onceSaved .salvation false ∧
    ¬ (∀ j, (paths True).allowed j → ∃ h, (paths False).allowed h ∧
      (narrow.holds .salvation h false 4 → broad.holds .salvation j false 4)) :=
  ⟨assembly_case.2, broad_loss.1,
    conflict_across_ranges assembly_case.2 broad_loss.1 (fun h => h)⟩

theorem admitted_history : Guaranteed (paths False) (fun h => retained h 4) ∧
    ¬ Guaranteed (paths True) (fun h => retained h 4) ∧ retained (paths True).actual 4 :=
  ⟨fun _ a => a.elim (fun e => e.symm ▸ atEnd) False.elim,
    possible_not_guaranteed (P := paths True) ⟨true, .inr trivial, lost⟩, atEnd⟩

theorem loss_vs_grace (p : Preserved broad .accepted .grace false)
    (identify : broad.initial .onceSaved false → broad.initial .accepted false)
    (equate : ∀ h, (paths True).allowed h → broad.holds .grace h false 4 →
      broad.holds .salvation h false 4) : False :=
  terminal_conflict (end_of_preservation p) broad_loss.1 identify equate

theorem westminster_test (a : Westminster.ChapterXVII broad false)
    (called : Westminster.CalledSaint broad false)
    (equate : ∀ h, (paths True).allowed h → broad.holds .grace h false 4 →
      broad.holds .salvation h false 4) : False :=
  loss_vs_grace (Westminster.conservation broad false a called) (fun _ => called.1) equate

theorem baptist_test (b : Bfm2000.ArticleV broad false)
    (a : broad.initial .accepted false) (s : broad.initial .sanctified false)
    (equate : ∀ h, (paths True).allowed h → broad.holds .grace h false 4 →
      broad.holds .salvation h false 4) : False :=
  loss_vs_grace (fun _ => b.guarded a s) (fun _ => a) equate

theorem different_benefit_final : Secured broad .onceSaved .justification false ∧
    FinalLoss broad .onceSaved .salvation false ∧
    ¬ (∀ h, (paths True).allowed h → broad.holds .justification h false 4 →
      broad.holds .salvation h false 4) :=
  ⟨fun _ _ _ => trivial, broad_loss.1,
    terminal_conflict (s := .onceSaved) (b := .justification) (fun _ _ _ => trivial)
      broad_loss.1 (fun h => h)⟩

theorem different_subject_final : Secured broad .accepted .salvation true ∧
    FinalLoss broad .onceSaved .salvation false ∧ ¬ broad.initial .accepted false :=
  ⟨fun _ _ _ => .inl rfl, broad_loss.1, fun h => by cases h⟩

theorem loss_and_return_wesleyan :
    Loss narrow .regenerate .grace false ∧ ¬ Preserved narrow .regenerate .grace false ∧
    ¬ FinalLoss narrow .regenerate .grace false :=
  ⟨recovery_is_loss methodist.eubIX, fun h =>
    ongoing_conflict h (recovery_is_loss methodist.eubIX) (fun i => i) (fun _ _ _ _ p => p),
    fun h => terminal_conflict (secure_end .regenerate) h (fun i => i) (fun _ _ p => p)⟩

theorem removal_of_subject :
    narrow.initial .receivedSpirit false ∧ ¬ narrow.initial .elect false ∧
    Secured narrow .elect .salvation false ∧ narrow.initial .elect true ∧
    narrow.holds .salvation false true 4 :=
  ⟨trivial, (fun h => by cases h), eng.election, rfl, .inl rfl⟩

theorem substance_of_fall : narrow.grave false true 2 ∧ narrow.fatherlyDispleasure false true 2 ∧
    ¬ narrow.holds .comfort false true 2 ∧ narrow.holds .grace false true 2 ∧
    narrow.holds .comfort false true 3 ∧ (paths False).forgiven false true true 2 3 :=
  ⟨rfl, (west true).2.serious _ _ (.inl rfl) rfl, bfm.harm _ _ (.inl rfl) rfl,
    .inl rfl, (fun h => Nat.ne_of_lt (Nat.lt_succ_self 2) h.symm), rfl, rfl, rfl, rfl⟩

def readingsOf : PerseveranceBiblicalContext Bool := ⟨true, fun _ x => x = true⟩

theorem promise_applied : (paths False).faith (paths False).actual true true 4 :=
  sheep_promise (B := readingsOf) (L := narrow) (x := true) rfl rfl rfl
    (fun _ id _ _ => .inl id)
    (fun _ a _ => ⟨rfl, a.elim (fun e => e.symm ▸ atEnd) False.elim⟩)

theorem insufficient_sheep : broad.initial .justified false ∧ ¬ broad.initial .sheep false ∧
    ¬ Secured broad .justified .salvation false :=
  ⟨trivial, (fun e => by cases e), fun k => terminal_conflict k broad_loss.1 (fun _ => trivial)
    (fun _ _ y => y)⟩

theorem warnings (claim : Claim) (v : claim = .vine ∨ claim = .soil) :
    Loss narrow .justified .grace false := by
  have applies : ∀ s, narrow.initial s false → Loss narrow s .grace false :=
    fun _ i => recovery_is_loss (recovery (q := False) i .grace (fun _ _ => Iff.rfl))
  have warn : Loss narrow .justified .grace false :=
    ⟨trivial, .inr (.inl (Nat.le_refl _)), false, .inl rfl, 2,
      ⟨Nat.le_succ 1, Nat.le_succ_of_le (Nat.le_succ 2)⟩,
      fun h => h.elim (fun e => by cases e) (absent _)⟩
  cases v with
  | inl e =>
    subst claim
    have w := warning_application (L := narrow) (x := false) (B := readingsOf)
      (claim := .vine) (s := .branch) (b := .grace) rfl rfl trivial (fun _ => trivial)
      (fun _ => applies .branch)
    exact ⟨trivial, w.2⟩
  | inr e =>
    subst claim
    have w := warning_application (L := narrow) (x := false) (B := readingsOf)
      (claim := .soil) (s := .hearer) (b := .grace) rfl rfl trivial (fun _ => trivial)
      (fun _ => applies .hearer)
    exact ⟨warn.1, w.2⟩

theorem application_needs_identification :
    let n : Course (paths False) := { narrow with
      initial := fun s x => category s x ∧
        (s = .branch ∨ s = .hearer ∨ s = .participant → x = true) }
    n.initial .justified false ∧ ¬ n.initial .branch false ∧ ¬ n.initial .hearer false ∧
      ¬ n.initial .participant false ∧ n.initial .branch true ∧ n.initial .hearer true ∧
      n.initial .participant true :=
  ⟨⟨trivial, fun h => h.elim (by intro e; cases e)
      (fun z => z.elim (by intro e; cases e) (by intro e; cases e))⟩,
    (fun g => Bool.false_ne_true (g.2 (.inl rfl))),
    (fun g => Bool.false_ne_true (g.2 (.inr (.inl rfl)))),
    (fun g => Bool.false_ne_true (g.2 (.inr (.inr rfl)))),
    ⟨trivial, fun _ => rfl⟩, ⟨trivial, fun _ => rfl⟩, ⟨trivial, fun _ => rfl⟩⟩

theorem not_every_sin :
    ¬ (∀ h t r, (paths False).sins h false t → ¬ (paths False).repents h false t r) :=
  fun rule => renewal_conflict (B := readingsOf) (L := narrow) (x := false)
    (h := false) (t := 2) (r := 3) rfl (fun _ _ => rule false 2 3) trivial rfl ⟨rfl,rfl,rfl⟩

theorem legal_reliance :
    let law := fun x : Bool => x = false
    ¬ narrow.holds .grace false false 2 ∧
    (paths False).sins false true 2 ∧ narrow.holds .grace false true 2 ∧ ¬ law true :=
  ⟨law_and_grace (B := readingsOf) (L := narrow) (x := false) (h := false) (t := 2)
    (law := fun x => x = false) rfl
    (fun _ a b => b.elim (fun e => Bool.false_ne_true (a.symm.trans e)) (absent _)) rfl,
    rfl, .inl rfl, (fun e => by cases e)⟩

-- Both readings of the warning are tested on one actual restoration.
theorem hebrews_boundary :
    let apostasy := fun h : Bool => h = true
    (∀ h t r, apostasy h → (paths True).sins h false t → ¬ (paths True).repents h false t r) ∧
    (paths True).sins false false 2 ∧ (paths True).repents false false 2 3 ∧
    (paths True).sins true false 2 ∧ apostasy true ∧
    ¬ (∀ h t, (paths True).sins h false t → apostasy h) :=
  ⟨(fun _ _ _ h _ a => Bool.false_ne_true (a.2.2.symm.trans h)), rfl, ⟨rfl,rfl,rfl⟩,
    rfl, rfl, fun q => Bool.false_ne_true (q false 2 rfl)⟩

theorem witness_without_election :
    broad.initial .receivedSpirit false ∧ FinalLoss broad .receivedSpirit .grace false ∧
    Secured broad .elect .salvation true ∧ broad.initial .elect true :=
  ⟨trivial, ⟨trivial, .inr (.inl (Nat.le_refl _)), true, .inr trivial,
    fun k => k.elim (fun e => by cases e) lost⟩, fun _ _ _ => .inl rfl, rfl⟩

theorem same_benefit_justified : ¬ Preserved narrow .justified .grace false :=
  fun h => ongoing_conflict h (recovery_is_loss eng.departureAndReturn) (fun _ => trivial)
    (fun _ _ _ _ g => g)

theorem withdrawal_of_benefit_equivalence :
    ¬ (∀ h, (paths False).allowed h → ∀ t, narrow.relevant false t →
      narrow.holds .justification h false t → narrow.holds .Spirit h false t) :=
  ongoing_conflict (west false).1.retained ac.possibleLoss (fun a => a)

theorem baptist_terminal (b : Bfm2000.ArticleV broad false)
    (identify : broad.initial .onceSaved false → broad.initial .trueBeliever false)
    (equate : ∀ h, (paths True).allowed h → broad.holds .faith h false 4 →
      broad.holds .salvation h false 4) : False :=
  terminal_conflict b.trueFaith broad_loss.1 identify equate

theorem no_resolution_from_temporary_faith :
    (paths False).faith false false true 1 ∧ ¬ (paths False).faith false false true 2 ∧
    (paths False).faith false false true 4 ∧ ¬ FinalLoss narrow .hearer .salvation false :=
  ⟨⟨rfl, .inl (Nat.le_refl _)⟩, fun e => absent _ e.2, ⟨rfl, atEnd⟩,
    fun loss => terminal_conflict (secure_end .hearer) loss (fun a => a) (fun _ _ y => y)⟩


-- The endpoints of these local readings refer to named, independently observable facts.
-- At false the sheep promise fails on the broad range. At true the protected
-- person retains grace at 2, and the actual restored sinner repents.
def Consequence : Claim → Prop :=
  Claim.rec (motive := fun _ => Prop) True True True True True True True
    (Secured broad .justified .salvation false)
    (Loss narrow .branch .grace true)
    (Loss narrow .hearer .grace true)
    (¬ (paths False).repents false false 2 3)
    (¬ narrow.holds .grace false true 2)

inductive Disputed : Claim → Prop where
  | sheep : Disputed .sheep
  | vine : Disputed .vine
  | soil : Disputed .soil
  | six : Disputed .hebrewsSix
  | gal : Disputed .galatians

theorem no_application {c : Claim} (d : Disputed c) : ¬ Consequence c := by
  cases d with
  | sheep => exact insufficient_sheep.2.2
  | vine => exact fun l => ongoing_conflict distinct_subjects.1 l (fun _ => rfl) (fun _ _ _ _ b => b)
  | soil => exact fun l => ongoing_conflict distinct_subjects.1 l (fun _ => rfl) (fun _ _ _ _ b => b)
  | six => exact fun f => f ⟨rfl, rfl, rfl⟩
  | gal => exact fun f => f (.inl rfl)

def localText (removed : Claim) : PerseveranceBiblicalContext Bool :=
  ⟨true, fun a x => x = true ∧ a ≠ removed⟩

theorem no_comparison_text {c : Claim} (d : Disputed c) :
    (scripture (localText c)).affirmed c ∧
    (∀ k, k ≠ c → (scripture (localText c)).meaning k) ∧
    ((localText c).reading c true → Consequence c) ∧ ¬ Consequence c :=
  ⟨trivial, fun _ neq => ⟨rfl,neq⟩, fun a => False.elim (a.2 rfl), no_application d⟩

theorem no_comparison_rule {c : Claim} (d : Disputed c) :
    PerseverancePremises readingsOf ∧ ¬ ((readingsOf.reading c true) → Consequence c) :=
  ⟨fun _ => rfl, fun k => no_application d (k rfl)⟩

theorem sheep_without_identification :
    (∀ x, broad.initial .sheep x → Guaranteed (paths True) (fun h => broad.holds .salvation h x 4)) ∧
    broad.initial .justified false ∧ ¬ Secured broad .justified .salvation false :=
  ⟨fun _ g _ _ => .inl g, trivial, insufficient_sheep.2.2⟩

theorem sheep_without_link :
    Guaranteed (paths True) (fun h => broad.holds .salvation h true 4) ∧
    ¬ Guaranteed (paths True) (fun h => (paths True).faith h true true 4) :=
  ⟨fun _ _ => .inl rfl, fun g => lost (g true (.inr trivial)).2⟩

theorem range_of_hebrews :
    narrow.initial .participant false ∧ (paths False).repents false false 2 3 ∧
    ¬ (∀ h t, (paths False).sins h false t → ¬ (paths False).repents h false t 3) :=
  ⟨trivial, ⟨rfl,rfl,rfl⟩, fun f => not_every_sin (fun _ _ _ j k =>
    f _ _ j ⟨k.1, rfl, k.2.2⟩)⟩


-- Hold the same initial person, range, endpoint and outcome fixed; replace only
-- the classification or the interpretation of what has been preserved.
def identified : Course (paths True) := { broad with initial := fun _ _ => True }

theorem loss_identified : FinalLoss identified .onceSaved .salvation false :=
  ⟨trivial, broad_loss.1.2⟩

theorem benefit_transfer :
    ∀ h, (paths True).allowed h → identified.holds .grace h false 4 →
      identified.holds .salvation h false 4 := fun _ _ g => g

theorem full_westminster_conflict :
    identified.initial .onceSaved false ∧ Westminster.CalledSaint identified false ∧
    ¬ Westminster.ChapterXVII identified false :=
  ⟨trivial, ⟨trivial,trivial,trivial⟩, fun w => terminal_conflict
    (end_of_preservation (Westminster.conservation identified false w ⟨trivial,trivial,trivial⟩))
    loss_identified (fun _ => trivial) benefit_transfer⟩

theorem full_baptist_conflict :
    identified.initial .trueBeliever false ∧ identified.initial .onceSaved false ∧
    ¬ Bfm2000.ArticleV identified false :=
  ⟨trivial, trivial, fun b => terminal_conflict b.trueFaith loss_identified (fun _ => trivial)
    (fun _ _ v => .inr v.2)⟩

theorem baptist_second_clause :
    ¬ (identified.initial .accepted false → identified.initial .sanctified false →
      Guaranteed (paths True) (fun h => ∀ t, identified.relevant false t →
        identified.holds .grace h false t)) :=
  fun guard => terminal_conflict (s := .accepted) (b := .grace)
    (fun _ h g => guard trivial trivial h g _ (identified.endInRange false))
    loss_identified (fun _ => trivial) benefit_transfer

theorem same_class_other_benefit :
    Westminster.ChapterXI identified false ∧ FinalLoss identified .onceSaved .salvation false ∧
    identified.initial .justified false ∧
    ¬ (∀ h, (paths True).allowed h → identified.holds .justification h false 4 →
        identified.holds .salvation h false 4) :=
  ⟨⟨fun _ _ _ _ _ => trivial⟩, loss_identified, trivial, terminal_conflict (s := .justified) (b := .justification)
    (L := identified) (fun _ _ _ => trivial) loss_identified (fun _ => trivial)⟩

theorem faith_and_decline : (paths True).faith true false true 1 ∧
    (paths True).sins true false 2 ∧ ¬ (paths True).repents true false 2 3 ∧
    (paths True).allowed true ∧ ¬ broad.holds .salvation true false 4 ∧
    broad.holds .salvation false false 4 :=
  ⟨⟨rfl, .inl (Nat.le_refl _)⟩, rfl, broad_loss.2.2, .inr trivial,
    (fun h => h.elim (fun e => by cases e) lost), .inr atEnd⟩

theorem different_outcomes :
    broad.holds .salvation false false 4 ∧ ¬ broad.holds .salvation true false 4 ∧
    ¬ ((paths True).actual = true) :=
  ⟨faith_and_decline.2.2.2.2.2, faith_and_decline.2.2.2.2.1, Bool.false_ne_true⟩


-- A longer interval of fatherly displeasure with continued possession of grace.
def sustainedTrial : Course (paths False) :=
  { narrow with
    grave := fun _ _ t => t = 2 ∨ t = 3
    fatherlyDispleasure := fun _ _ t => t = 2 ∨ t = 3
    holds := fun b h x t => narrow.holds b h x t ∧ (b = .comfort → t ≠ 3)
    common := by
      intro h valid b x
      have prior := narrow.common h valid b x
      exact ⟨fun k => ⟨prior.mp k.1, k.2⟩, fun k => ⟨prior.mpr k.1, k.2⟩⟩
    faith := by
      intro h x t
      exact ⟨fun h => h.1, fun h => ⟨h, fun e => by cases e⟩⟩ }

theorem prolonged_displeasure :
    Westminster.ChapterXVII sustainedTrial true ∧ Westminster.CalledSaint sustainedTrial true ∧
    (∀ t, t = 2 ∨ t = 3 → sustainedTrial.grave false true t ∧
      sustainedTrial.fatherlyDispleasure false true t ∧
      ¬ sustainedTrial.holds .comfort false true t ∧ sustainedTrial.holds .grace false true t) ∧
    sustainedTrial.holds .comfort false true 4 ∧ (paths False).forgiven false true true 2 3 := by
  have w : Westminster.ChapterXVII sustainedTrial true :=
    ⟨fun _ _ _ _ _ => ⟨.inl rfl, fun e => by cases e⟩, fun _ _ _ g => g⟩
  have called : Westminster.CalledSaint sustainedTrial true := ⟨rfl, rfl, rfl⟩
  refine ⟨w, called, ?_, ⟨(fun e => Nat.ne_of_lt (Nat.lt_succ_of_lt (Nat.lt_succ_self 2)) e.symm),
    fun _ e => Nat.ne_of_lt (Nat.lt_succ_self 3) e.symm⟩, rfl, rfl, rfl, rfl⟩
  intro t k
  refine ⟨k, w.serious _ _ (.inl rfl) k, ?_, ⟨.inl rfl, fun e => by cases e⟩⟩
  intro good
  exact k.elim good.1 (good.2 rfl)

theorem distinct_wesleyan_conditions :
    let l : Course (paths False) := { narrow with
      initial := fun s x => category s x ∧ (s = .entire → x = true) }
    l.initial .regenerate false ∧ l.initial .justified false ∧ ¬ l.initial .entire false ∧
    l.initial .entire true ∧ l.vigilant true :=
  ⟨⟨trivial, fun e => by cases e⟩, ⟨trivial, fun e => by cases e⟩,
    (fun z => Bool.false_ne_true (z.2 rfl)), ⟨trivial, fun _ => rfl⟩, trivial⟩

theorem state_without_faith_link :
    Preserved broad .justified .justification false ∧ broad.initial .justified false ∧
    ¬ ToFaith broad .justification false ∧ ¬ Guaranteed (paths True) (fun h =>
      broad.holds .faith h false 4) :=
  ⟨(fun _ _ _ _ _ => trivial), trivial,
    (fun q => lost (q true (.inr trivial) trivial).2), fun g => lost (g true (.inr trivial)).2⟩

theorem return_in_one_range_not_all :
    Recovery broad .receivedSpirit .grace false Nat.lt ∧ Recovery broad .regenerate .grace false Nat.lt ∧
    FinalLoss broad .regenerate .grace false ∧ ¬ FinalLoss narrow .regenerate .grace false :=
  ⟨recovery (q := True) (s := .receivedSpirit) trivial .grace (fun _ _ => Iff.rfl),
    recovery (q := True) (s := .regenerate) trivial .grace (fun _ _ => Iff.rfl),
    ⟨trivial, .inr (.inl (Nat.le_refl _)), true, .inr trivial,
      fun h => h.elim (fun e => by cases e) lost⟩, loss_and_return_wesleyan.2.2⟩

-- Audits
#print axioms TheoLib.Profiles.Anglican.elected_end
#print axioms TheoLib.Profiles.AssembliesOfGod.possible_loss
#print axioms TheoLib.Profiles.AssembliesOfGod.grace_in_union
#print axioms TheoLib.Profiles.Augsburg.spirit_can_be_lost
#print axioms TheoLib.Profiles.Bfm2000.true_believer_end
#print axioms TheoLib.Profiles.Bfm2000.accepted_end
#print axioms TheoLib.Profiles.Comparison.ongoing_conflict
#print axioms TheoLib.Profiles.Comparison.terminal_conflict
#print axioms TheoLib.Profiles.Comparison.conflict_across_ranges
#print axioms TheoLib.Profiles.Comparison.recovery_is_loss
#print axioms TheoLib.Profiles.Comparison.guaranteed_actual
#print axioms TheoLib.Profiles.Comparison.possible_not_guaranteed
#print axioms TheoLib.Profiles.Comparison.warning_application
#print axioms TheoLib.Profiles.Comparison.renewal_conflict
#print axioms TheoLib.Profiles.Comparison.law_and_grace
#print axioms TheoLib.Profiles.end_of_preservation
#print axioms TheoLib.Profiles.actual_terminal_faith
#print axioms TheoLib.Profiles.faith_by_guarantee
#print axioms TheoLib.Profiles.sheep_promise
#print axioms TheoLib.Profiles.Wesleyan.even_after_entire
#print axioms TheoLib.Profiles.Westminster.conservation
#print axioms TheoLib.Profiles.Westminster.via_call
#print axioms TheoLib.Profiles.Westminster.via_justification
#print axioms absent
#print axioms atEnd
#print axioms lost
#print axioms recovery
#print axioms secure_end
#print axioms terminal_loss
#print axioms ac
#print axioms west
#print axioms eng
#print axioms methodist
#print axioms bfm
#print axioms assembly
#print axioms temporary_loss
#print axioms rejected
#print axioms assembly_case
#print axioms no_mandatory_end_loss
#print axioms broad_loss
#print axioms lutheran_limit
#print axioms same_benefit_conflict
#print axioms distinct_subjects
#print axioms same_initial_subject
#print axioms methodist_case
#print axioms temporary_vs_final
#print axioms range_matters
#print axioms admitted_history
#print axioms loss_vs_grace
#print axioms westminster_test
#print axioms baptist_test
#print axioms different_benefit_final
#print axioms different_subject_final
#print axioms loss_and_return_wesleyan
#print axioms removal_of_subject
#print axioms substance_of_fall
#print axioms promise_applied
#print axioms insufficient_sheep
#print axioms warnings
#print axioms application_needs_identification
#print axioms not_every_sin
#print axioms legal_reliance
#print axioms hebrews_boundary
#print axioms witness_without_election
#print axioms same_benefit_justified
#print axioms withdrawal_of_benefit_equivalence
#print axioms baptist_terminal
#print axioms no_resolution_from_temporary_faith
#print axioms no_application
#print axioms no_comparison_text
#print axioms no_comparison_rule
#print axioms sheep_without_identification
#print axioms sheep_without_link
#print axioms range_of_hebrews
#print axioms loss_identified
#print axioms benefit_transfer
#print axioms full_westminster_conflict
#print axioms full_baptist_conflict
#print axioms baptist_second_clause
#print axioms same_class_other_benefit
#print axioms faith_and_decline
#print axioms different_outcomes
#print axioms prolonged_displeasure
#print axioms distinct_wesleyan_conditions
#print axioms state_without_faith_link
#print axioms return_in_one_range_not_all

end TheoLib.Tests.PerseveranceComparison
