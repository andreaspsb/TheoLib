# Contrato proposto: *Imago Dei* — dignidade e ponte ética (Candidata C, Opção 1)

**Integração aprovada de B2 com C1a, C1b e C2.** [ImagoDeiPostFallEthics.lean](../../../TheoLib/Anthropology/ImagoDeiPostFallEthics.lean) reúne os módulos independentes. `BroadImageSupportsEthics` transporta a imagem ampla para o predicado ético no mesmo humano pós-queda. `post_fall_image_ethics` aplica separadamente as três leis a essa pessoa. Os testes `ethical_cain` e `nonemptyGap` verificam o caso positivo e a lacuna de uma leitura ética que reconhece somente Sete. O módulo ético isolado mantém suas fronteiras de importação.

Data: 25 de dezembro de 2026.

**Estado:** **Portão 2 aprovado pelo usuário em 25/12/2026**. Implementação e validação da **Candidata C** (**Opção 1**: **C1a**, **C1b** e **C2** independentes) concluídas no worktree isolado `..\TheoLib-imago-dei` (branch `recorte/imago-dei`, sobre o commit `4dd2c68` da Candidata B); ver fichas em [imago-dei-dignidade-resultados.md](../../antropologia/imago-dei-dignidade-resultados.md). Build dos 3 módulos (12 jobs), regressão `TheoLib theolib` (199 jobs), 4 testes com `-DwarningAsError=true` e 32 auditorias com zero axiomas aprovados no WSL. Nenhum arquivo das Candidatas A e B ou compartilhado/Obsidian foi alterado. Sem commit, sem push e sem consulta ao GitHub.

---

## 1. Objetivo e limites (Opção 1: C1a, C1b e C2 independentes)

Formalizar, sobre `TheoLib.Core.Ontology` e `TheoLib.Core.Scripture`, três leis normativas **mutuamente independentes**:

- **C1a:** proibição moral do homicídio injusto fundamentada na imagem de Deus (`PB-ID3`, Gênesis 9:6).
- **C1b:** proibição moral de amaldiçoar pessoas fundamentada na semelhança de Deus (`PB-ID4`, Tiago 3:9).
- **C2:** dignidade intrínseca / respeito moral fundamentado na imagem de Deus (explicitamente separada de **C1a** e **C1b**, sem depender da extensão da expiação mencionada em BFM III).

| ID | Requisito |
|---|---|
| `IDC1` | Reutilizar `TheoLib.Core.Ontology` (`O.Person`, `O.HasHumanNature`, `O.IsDivinePerson`) sem alterar `Ontology.lean` |
| `IDC2` | Preservar intactos os módulos, testes e documentos das Candidatas A (`6256517`) e B (`4dd2c68`) |
| `IDC3` | Cadastrar `PB-ID3` (`unjustKillingProhibitedGenesis96`) e `PB-ID4` (`cursingProhibitedJames39`) com significados normativos **distintos** em `TheoLib/Scripture/ImagoDeiEthics.lean`, sem `axiom`, `sorry` ou significado constante `True` |
| `IDC4` | Manter `bearsImageOfGod`, `unjustKillingProhibited`, `cursingProhibited` e `hasInherentDignity` como dados livres e **mutuamente independentes** em `ImagoDeiEthicsModel O` |
| `IDC5` | Nas pontes bíblicas para **C1a** e **C1b**, exigir testemunha conjunta (`C.bearsImageOfGod s ∧ R.represents p s`) e preservação normativa explícita, sem derivar **C2** automaticamente de `PB-ID3` ou `PB-ID4` |
| `IDC6` | Excluir pena capital judicial, legítima defesa, guerra justa, bioética aplicada e extensão da expiação |
| `IDC7` | Manter isolamento paralelo; adiar agregadores compartilhados, `PublicImports`/`BasicImports`, `.github/workflows/`, matriz/plano/índice e Obsidian para a integração na `main` |

---

## 2. Arquivos e fronteiras

| Arquivo novo (no worktree `..\TheoLib-imago-dei`) | Conteúdo e importações diretas |
|---|---|
| `TheoLib/Scripture/ImagoDeiEthics.lean` | Contexto normativo, `PB-ID3`/`PB-ID4` com significados distintos e premissa bíblica indexada; importar **somente** `TheoLib.Core.Scripture` |
| `TheoLib/Anthropology/ImagoDeiEthics.lean` | Modelo ético neutro, leis **C1a**, **C1b**, **C2** e aplicações diretas; importar **somente** `TheoLib.Core.Ontology` |
| `TheoLib/Anthropology/BiblicalImagoDeiEthics.lean` | Representação e pontes integradas para **C1a** (`PB-ID3`) e **C1b** (`PB-ID4`); importar **somente** `TheoLib.Scripture.ImagoDeiEthics` e `TheoLib.Anthropology.ImagoDeiEthics` |

Nenhum módulo novo importa as Candidatas A ou B, `Prolegomena`, `TheologyProper`, `Profiles`, `Examples` ou `Legacy`. Sem `axiom`, `sorry` ou instâncias globais.

---

## 3. Dados e premissas bíblicas com significados distintos (`TheoLib.Scripture.ImagoDeiEthics`)

Namespace `TheoLib.Scripture.ImagoDeiEthics`:

```lean
universe u

structure ImagoDeiEthicsContext where
  Subject : Type u
  bearsImageOfGod : Subject → Prop
  unjustKillingProhibited : Subject → Prop
  cursingProhibited : Subject → Prop

inductive Claim where
  | unjustKillingProhibitedGenesis96
  | cursingProhibitedJames39
```

Definir `scripture (C : ImagoDeiEthicsContext.{u}) : ScriptureModel` (em `Type 0`) com significados **distintos**:

- `.unjustKillingProhibitedGenesis96 => ∀ s : C.Subject, C.bearsImageOfGod s → C.unjustKillingProhibited s`
- `.cursingProhibitedJames39 => ∀ s : C.Subject, C.bearsImageOfGod s → C.cursingProhibited s`
- `affirmed := fun _ => True`

```lean
structure BiblicalImagoDeiEthics
    (C : ImagoDeiEthicsContext.{u}) (claim : Claim) : Prop where
  holds : (scripture C).meaning claim
```

- **Resultado público 1 (R1):** `biblical_imago_dei_ethics_holds C sourceClaim hPremise : (scripture C).meaning sourceClaim`.

---

## 4. Vocabulário ético neutro e leis C1a, C1b, C2 (`TheoLib.Anthropology`)

Em `TheoLib/Anthropology/ImagoDeiEthics.lean`, namespace `TheoLib.Anthropology`:

```lean
universe u

structure ImagoDeiEthicsModel (O : Ontology.{u}) where
  bearsImageOfGod : O.Person → Prop
  unjustKillingProhibited : O.Person → Prop
  cursingProhibited : O.Person → Prop
  hasInherentDignity : O.Person → Prop

/-- C1a: image-bearing grounds the prohibition of unjust killing (Gen 9:6). -/
structure ImagoDeiGroundsUnjustKillingProhibition {O : Ontology.{u}}
    (M : ImagoDeiEthicsModel.{u} O) : Prop where
  prohibitsUnjustKilling : ∀ p : O.Person,
    O.HasHumanNature p → M.bearsImageOfGod p → M.unjustKillingProhibited p

/-- C1b: likeness/image-bearing grounds the prohibition of cursing humans (Jas 3:9). -/
structure ImagoDeiGroundsCursingProhibition {O : Ontology.{u}}
    (M : ImagoDeiEthicsModel.{u} O) : Prop where
  prohibitsCursing : ∀ p : O.Person,
    O.HasHumanNature p → M.bearsImageOfGod p → M.cursingProhibited p

/-- C2: image-bearing grounds inherent human dignity (distinct from C1a and C1b). -/
structure ImagoDeiGroundsInherentDignity {O : Ontology.{u}}
    (M : ImagoDeiEthicsModel.{u} O) : Prop where
  grantsDignity : ∀ p : O.Person,
    O.HasHumanNature p → M.bearsImageOfGod p → M.hasInherentDignity p
```

- **Resultado público 2 (R2):** `unjust_killing_prohibited_of_imago_dei` — aplica **C1a**.
- **Resultado público 3 (R3):** `cursing_prohibited_of_imago_dei` — aplica **C1b**.
- **Resultado público 4 (R4):** `inherent_dignity_of_imago_dei` — aplica **C2**.

---

## 5. Correspondência e pontes bíblicas para C1a e C1b (`TheoLib.Anthropology`)

Em `TheoLib/Anthropology/BiblicalImagoDeiEthics.lean`, namespace `TheoLib.Anthropology`:

```lean
universe u v

structure ImagoDeiEthicsRepresentation
    (C : TheoLib.Scripture.ImagoDeiEthics.ImagoDeiEthicsContext.{u})
    {O : Ontology.{v}}
    (M : ImagoDeiEthicsModel.{v} O) where
  represents : O.Person → C.Subject → Prop
```

Hipóteses explícitas:

- `hReflection : ∀ p : O.Person, O.HasHumanNature p → M.bearsImageOfGod p → ∃ s : C.Subject, C.bearsImageOfGod s ∧ R.represents p s`
- `hKillingPreservation : ∀ p : O.Person, ∀ s : C.Subject, R.represents p s → C.unjustKillingProhibited s → M.unjustKillingProhibited p`
- `hCursingPreservation : ∀ p : O.Person, ∀ s : C.Subject, R.represents p s → C.cursingProhibited s → M.cursingProhibited p`

Resultados públicos:

- **Resultado público 5 (R5):** `unjust_killing_prohibition_of_genesis96` — deriva `ImagoDeiGroundsUnjustKillingProhibition M` (**C1a**) a partir de `BiblicalImagoDeiEthics C .unjustKillingProhibitedGenesis96`, `hReflection` e `hKillingPreservation`.
- **Resultado público 6 (R6):** `cursing_prohibition_of_james39` — deriva `ImagoDeiGroundsCursingProhibition M` (**C1b**) a partir de `BiblicalImagoDeiEthics C .cursingProhibitedJames39`, `hReflection` e `hCursingPreservation`.

**Nota:** **C2** (`ImagoDeiGroundsInherentDignity M`) **não** é derivada automaticamente de `PB-ID3` ou `PB-ID4` sozinhos, preservando a separação documental registrada na consolidação.

---

## 6. Controles semânticos exigidos (`tests/ImagoDeiEthics.lean`)

Modelos construtivos com `#guard_msgs in #print axioms` exigindo **zero axiomas** (sem `sorryAx`, `Classical.choice`, `propext` ou `Quot.sound`):

| Controle | Resultado exigido |
|---|---|
| Proveniência e não-equivalência de `PB-ID3` / `PB-ID4` | `unjustKillingProhibitedGenesis96 ≠ cursingProhibitedJames39`; modelo em que `PB-ID3` vale e `PB-ID4` falha, e modelo em que `PB-ID4` vale e `PB-ID3` falha; R1 em ambos |
| Modelo positivo não vazio | Duas pessoas humanas distintas portadoras da imagem, uma pessoa divina não humana e uma pessoa humana sem `bearsImageOfGod`; R2–R6 aplicados |
| **Independência mútua C1a × C1b × C2** | Modelos em que: (a) só **C1a** vale; (b) só **C1b** vale; (c) só **C2** vale; (d) **C1a** e **C1b** valem sem **C2** |
| **Ontologia sozinha não deriva ética** | `O.HasHumanNature p ∧ M.bearsImageOfGod p` sem C1a/C1b/C2 não implica `unjustKillingProhibited`, `cursingProhibited` nem `hasInherentDignity` |
| Indispensabilidade das pontes | Falha de `BiblicalImagoDeiEthics`, `hReflection`, `hKillingPreservation`, `hCursingPreservation` e testemunha conjunta refuta respectivamente C1a / C1b |
| Distinção divina e escopo excluído | `IsDivinePerson` separado dos predicados éticos; predicados auxiliares para pena capital judicial e extensão da expiação permanecem independentes |
| Não-unicidade, vacuidade e universos | Múltiplas testemunhas válidas; `PEmpty` e `bearsImageOfGod := fun _ => False`; `C` em `Type 1` e `O`/`M` em `Type 2` |

---

## 7. Testes de fronteiras de importação

1. `tests/ImagoDeiEthicsScriptureImports.lean` — importa **somente** `TheoLib.Scripture.ImagoDeiEthics`.
2. `tests/ImagoDeiEthicsLawImports.lean` — importa **somente** `TheoLib.Anthropology.ImagoDeiEthics`.
3. `tests/BiblicalImagoDeiEthicsImports.lean` — importa **somente** `TheoLib.Anthropology.BiblicalImagoDeiEthics`.

Todos confirmam ausência de dependência das Candidatas A e B, `Prolegomena`, `TheologyProper`, `Profiles` e `Legacy`.

---

## 8. Fichas, validação no WSL e aceite

Após aprovação deste contrato (**Portão 2**):

1. Criar `docs/antropologia/imago-dei-dignidade-resultados.md` com fontes, `PB-ID3`/`PB-ID4`, R1–R6, auditorias, controles e limites.
2. Executar no WSL (reaproveitando o symlink `.lake` dedicado `/home/andreas/.cache/theolib-wsl/imago-dei`):
   - `lake build --wfail TheoLib.Scripture.ImagoDeiEthics TheoLib.Anthropology.ImagoDeiEthics TheoLib.Anthropology.BiblicalImagoDeiEthics`
   - `lake env lean -DwarningAsError=true` nos 4 novos arquivos `tests/*ImagoDeiEthics*.lean`
   - `lake build --wfail TheoLib theolib`
3. Conferir links relativos e `git diff --check` / `git status --short` no Windows.
