import TheoLib.Profiles.Augsburg.Perseverance
import TheoLib.Profiles.Westminster.Perseverance
import TheoLib.Profiles.Anglican.Perseverance
import TheoLib.Profiles.Bfm2000.Perseverance
import TheoLib.Profiles.Wesleyan.Perseverance
import TheoLib.Profiles.AssembliesOfGod.Perseverance

set_option autoImplicit false

namespace TheoLib.Profiles.Comparison

open TheoLib.Soteriology
open TheoLib.Scripture.Perseverance

universe v w u

variable {O : Ontology.{v}} {TM : TemporalModel.{v,w} O} {P : PerseveranceModel TM}
    {L : Course P} {s q : Recipient} {b k : Benefit} {x : O.Person}

theorem ongoing_conflict (protect : Preserved L s b x) (loss : Loss L q k x)
    (subject : L.initial q x → L.initial s x)
    (benefit : ∀ h, P.allowed h → ∀ t, L.relevant x t → L.holds b h x t → L.holds k h x t) :
    False := by
  obtain ⟨i, _, h, a, t, r, gone⟩ := loss
  exact gone (benefit h a t r (protect (subject i) h a t r))

theorem terminal_conflict (protect : Secured L s b x) (loss : FinalLoss L q k x)
    (subject : L.initial q x → L.initial s x)
    (benefit : ∀ h, P.allowed h → L.holds b h x (L.last x) → L.holds k h x (L.last x)) :
    False := by
  obtain ⟨i, _, h, a, gone⟩ := loss
  exact gone (benefit h a (protect (subject i) h a))

theorem conflict_across_ranges {Q : PerseveranceModel TM} {N : Course Q}
    (protect : Secured L s b x) (loss : FinalLoss N q k x)
    (subject : N.initial q x → L.initial s x)
    (cover : ∀ j, Q.allowed j → ∃ h, P.allowed h ∧
      (L.holds b h x (L.last x) → N.holds k j x (N.last x))) : False := by
  obtain ⟨i, _, j, a, gone⟩ := loss
  obtain ⟨h, ok, transfer⟩ := cover j a
  exact gone (transfer (protect (subject i) h ok))

theorem recovery_is_loss {lt : TM.Moment → TM.Moment → Prop}
    (h : Recovery L s b x lt) : Loss L s b x := by
  obtain ⟨i, g, j, ok, t, _, _, _, valid, _, gone, _⟩ := h
  exact ⟨i, g, j, ok, t, valid, gone⟩

theorem guaranteed_actual {f : P.History → Prop} (a : Guaranteed P f) : f P.actual :=
  a _ P.realized

theorem possible_not_guaranteed {f : P.History → Prop}
    (loss : Possible P (fun h => ¬ f h)) : ¬ Guaranteed P f := by
  obtain ⟨h, valid, gone⟩ := loss
  exact fun secured => gone (secured h valid)

variable {B : PerseveranceBiblicalContext O.Person}

/-- Only the supplied identification transfers the warning to the justified. -/
theorem warning_application {claim : Claim} (text : B.reading claim B.christ)
    (same : B.christ = L.christ) (i : L.initial .justified x)
    (identify : L.initial .justified x → L.initial s x)
    (interpret : B.reading claim L.christ → L.initial s x → Loss L s b x) :
    Loss L s b x := interpret (same ▸ text) (identify i)

theorem renewal_conflict {h : P.History} {t r : TM.Moment}
    (text : B.reading .hebrewsSix B.christ)
    (impossible : B.reading .hebrewsSix B.christ → L.initial .participant x →
      P.sins h x t → ¬ P.repents h x t r)
    (id : L.initial .participant x) (sin : P.sins h x t) (back : P.repents h x t r) : False :=
  impossible text id sin back

theorem law_and_grace {h : P.History} {t : TM.Moment} {law : O.Person → Prop}
    (text : B.reading .galatians B.christ)
    (rule : B.reading .galatians B.christ → law x → ¬ L.holds .grace h x t)
    (seeks : law x) : ¬ L.holds .grace h x t := rule text seeks

end TheoLib.Profiles.Comparison
