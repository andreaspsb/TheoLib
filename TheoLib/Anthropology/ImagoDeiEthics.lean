import TheoLib.Core.Ontology

/-!
# Neutral ethical vocabulary for Imago Dei (Option 1: C1a, C1b and C2)

Reuses `TheoLib.Core.Ontology` without modifying it. Keeps image-bearing,
unjust-killing prohibition (C1a), cursing prohibition (C1b) and inherent
dignity (C2) mutually independent, making the ontological-to-normative
bridge explicit rather than tautological.
-/

set_option autoImplicit false

namespace TheoLib.Anthropology

universe u

/-- Explicit ethical data over a supplied ontology model.
All four predicates remain mutually independent data. -/
structure ImagoDeiEthicsModel (O : Ontology.{u}) where
  bearsImageOfGod : O.Person → Prop
  unjustKillingProhibited : O.Person → Prop
  cursingProhibited : O.Person → Prop
  hasInherentDignity : O.Person → Prop

/-- C1a: image-bearing grounds the prohibition of unjust killing (Gen 9:6).
Does not imply C1b, C2 or judicial capital-punishment conclusions. -/
structure ImagoDeiGroundsUnjustKillingProhibition {O : Ontology.{u}}
    (M : ImagoDeiEthicsModel.{u} O) : Prop where
  prohibitsUnjustKilling : ∀ p : O.Person,
    O.HasHumanNature p → M.bearsImageOfGod p → M.unjustKillingProhibited p

/-- C1b: likeness/image-bearing grounds the prohibition of cursing humans (Jas 3:9).
Does not imply C1a or C2. -/
structure ImagoDeiGroundsCursingProhibition {O : Ontology.{u}}
    (M : ImagoDeiEthicsModel.{u} O) : Prop where
  prohibitsCursing : ∀ p : O.Person,
    O.HasHumanNature p → M.bearsImageOfGod p → M.cursingProhibited p

/-- C2: image-bearing grounds inherent human dignity (distinct from C1a, C1b
and atonement-scope premises). -/
structure ImagoDeiGroundsInherentDignity {O : Ontology.{u}}
    (M : ImagoDeiEthicsModel.{u} O) : Prop where
  grantsDignity : ∀ p : O.Person,
    O.HasHumanNature p → M.bearsImageOfGod p → M.hasInherentDignity p

/-- Direct application of C1a (R2). -/
theorem unjust_killing_prohibited_of_imago_dei
    {O : Ontology.{u}} (M : ImagoDeiEthicsModel.{u} O)
    (hC1a : ImagoDeiGroundsUnjustKillingProhibition M)
    (p : O.Person) (hHuman : O.HasHumanNature p) (hImage : M.bearsImageOfGod p) :
    M.unjustKillingProhibited p :=
  hC1a.prohibitsUnjustKilling p hHuman hImage

/-- Direct application of C1b (R3). -/
theorem cursing_prohibited_of_imago_dei
    {O : Ontology.{u}} (M : ImagoDeiEthicsModel.{u} O)
    (hC1b : ImagoDeiGroundsCursingProhibition M)
    (p : O.Person) (hHuman : O.HasHumanNature p) (hImage : M.bearsImageOfGod p) :
    M.cursingProhibited p :=
  hC1b.prohibitsCursing p hHuman hImage

/-- Direct application of C2 (R4). -/
theorem inherent_dignity_of_imago_dei
    {O : Ontology.{u}} (M : ImagoDeiEthicsModel.{u} O)
    (hC2 : ImagoDeiGroundsInherentDignity M)
    (p : O.Person) (hHuman : O.HasHumanNature p) (hImage : M.bearsImageOfGod p) :
    M.hasInherentDignity p :=
  hC2.grantsDignity p hHuman hImage

end TheoLib.Anthropology
