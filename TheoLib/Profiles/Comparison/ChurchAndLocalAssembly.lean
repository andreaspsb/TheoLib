import TheoLib.Profiles.Augsburg.ChurchAndLocalAssembly
import TheoLib.Profiles.Westminster.ChurchAndLocalAssembly
import TheoLib.Profiles.ThirtyNineArticles.ChurchAndLocalAssembly
import TheoLib.Profiles.Bfm2000.ChurchAndLocalAssembly
import TheoLib.Profiles.Wesleyan.ChurchAndLocalAssembly
import TheoLib.Profiles.AssembliesOfGod.ChurchAndLocalAssembly
import TheoLib.Profiles.Comparison.BaptismRecipients

set_option autoImplicit false

namespace TheoLib.Profiles.Comparison

universe u
variable {W : Ontology.{u}} {f d : ChurchFacts W} {v j : ChurchJudgments W} {x : W.Person}

/-- Joint satisfaction of the selected implications on a *single* snapshot.
Both Methodist sources are tracked independently. -/
structure SixReadings (f : ChurchFacts W) (v : ChurchJudgments W) : Prop where
  lutheran : Augsburg.Congregation f v
  presbyterian : Westminster.Communion f v
  anglican : ThirtyNineArticles.Visible f v
  baptist : Bfm2000.CongregationalBond f v
  articles : Wesleyan.MethodistArticles f v
  eub : Wesleyan.EubFellowship f v
  pentecostal : AssembliesOfGod.Mission f v
  administrative : AssembliesOfGod.Council f v

theorem common_case (a : SixReadings f v) (yes : v.acknowledged)
    (newLife : f.reborn x) (can : f.canShare x)
    {p : W.Person} (need : f.inNeed p) (prof : f.professes p) (profession : f.professes x)
    (worship : v.orderly) :
    f.gospel ∧ f.rightUse ∧ f.ordinances ∧ f.publicWorship ∧ f.autonomy ∧
    f.understands p ∧ f.edification ∧ v.inBody x ∧ f.united x ∧ v.shares x p ∧ f.mercy :=
  ⟨a.lutheran.teaching yes,(a.anglican.marks yes).2.2,(a.articles.church yes).2.1,
    a.presbyterian.worship yes,(a.baptist.order yes).1,a.articles.intelligible _ worship prof,
    (a.eub.ends yes).2.1,a.pentecostal.body _ newLife, (a.presbyterian.elect x).1 (a.pentecostal.body _ newLife),
    a.presbyterian.care _ _ profession prof can need,(a.pentecostal.purpose yes).2.2.2⟩

/-- The same child at the same date. Universal visibility does not yet
authorize a decision of a particular congregation. -/
theorem different_scope (w : Westminster.Communion f v)
    (s : Bfm2000.CongregationalBond f v) (young : f.child x)
    (parent : f.believingParent x) (dry : ¬ f.immersedAsBeliever x) :
    v.visible x ∧ ¬ v.localMember x :=
  ⟨w.visible _ (.inr ⟨young,parent⟩),fun z => dry (s.baptized _ z)⟩

theorem forced_equivalence_conflicts (w : Westminster.Communion f v)
    (s : Bfm2000.CongregationalBond f v) (young : f.child x)
    (parent : f.believingParent x) (dry : ¬ f.immersedAsBeliever x)
    (collapse : ∀ p, v.visible p → v.localMember p) : False :=
  let z := different_scope w s young parent dry
  z.2 (collapse x z.1)

theorem earlier_policy_at_same_child (ctx : BaptismContext W)
    (wa ba : W.Person → Prop) (west : Westminster.BaptismRecipients ctx wa)
    (bapt : Bfm2000.BaptismRecipients ctx ba) (child : ctx.isInfant x)
    (parent : ctx.hasBelievingParent x) (absence : ¬ ctx.believesInChrist x)
    (sameChild : ctx.isInfant x → f.child x)
    (profession : ctx.hasBelievingParent x → f.believingParent x)
    (visible : Westminster.Communion f v) (church : Bfm2000.CongregationalBond f v)
    (transport : f.immersedAsBeliever x → ba x) :
    wa x ∧ ¬ ba x ∧ v.visible x ∧ ¬ v.localMember x :=
  let z := admissibility_differs ctx wa ba west bapt x child parent absence
  ⟨z.1,z.2,different_scope visible church (sameChild child) (profession parent)
    (fun bath => z.2 (transport bath))⟩

def SameDay (f d : ChurchFacts W) := f.wordToday = d.wordToday ∧ f.tableToday = d.tableToday

theorem practice_apart_from_day (obs : SameDay f d) (a : SixReadings f v)
    (yes : v.acknowledged) (l : Augsburg.Congregation d j)
    (missing : ¬ d.ordinances) :
    SameDay f d ∧ f.ordinances ∧ ¬ j.acknowledged ∧
    ¬ (d.gospel ∧ d.ordinances ∧ d.rightUse) ∧ ¬ (d.autonomy ∧ d.ordinances ∧ d.mission ∧ d.gospel) :=
  ⟨obs,(a.lutheran.sacraments yes).1,(fun y => missing (l.sacraments y).1),fun z => missing z.2.1,fun z => missing z.2.1⟩

theorem insufficient_teaching (a : ThirtyNineArticles.Visible f v) (lost : ¬ f.gospel) :
    ¬ v.acknowledged := fun ok => lost (a.marks ok).1

theorem missing_call (a : ThirtyNineArticles.Visible f v) (notCalled : ¬ f.recognizedMinister x) :
    ¬ v.office x := fun office => notCalled (a.call x office)

theorem threshold_alone (a : AssembliesOfGod.Council f v)
    (b : AssembliesOfGod.Council d j) (below : f.voters = 19) (atLimit : d.voters = 20)
    (noCert : ¬ d.certificate) (care : ∀ p q, v.shares p q ↔ j.shares p q)
    (visible : v.inBody x) (stable : v.inBody x → j.inBody x) :
    ¬ v.affiliated ∧ AssembliesOfGod.Threshold d ∧ ¬ j.affiliated ∧ j.inBody x ∧
    (∀ p q, v.shares p q ↔ j.shares p q) :=
  ⟨AssembliesOfGod.too_few a (below.symm ▸ Nat.lt_succ_self 19),Nat.le_of_eq atLimit.symm,
    AssembliesOfGod.no_certificate b noCert,stable visible,care⟩

end TheoLib.Profiles.Comparison
