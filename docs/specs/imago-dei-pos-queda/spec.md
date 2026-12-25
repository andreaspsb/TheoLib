# Contrato proposto: *Imago Dei* — pós-queda e retidão original (Candidata B, Opção 1)

Data: 25 de dezembro de 2026.

**Estado:** **Portão 2 aprovado pelo usuário em 25/12/2026**. Implementação e validação da **Candidata B** (**Opção 1**: **B1** e **B2** independentes) concluídas no worktree isolado `..\TheoLib-imago-dei` (branch `recorte/imago-dei`, sobre o commit `6256517` da Candidata A); ver fichas em [imago-dei-pos-queda-resultados.md](../../antropologia/imago-dei-pos-queda-resultados.md). Build dos 3 módulos (12 jobs), regressão `TheoLib theolib` (193 jobs), 4 testes com `-DwarningAsError=true` e 29 auditorias com zero axiomas aprovados no WSL. Nenhum arquivo da Candidata A ou compartilhado/Obsidian foi alterado. Sem commit, sem push e sem consulta ao GitHub.

---

## 1. Objetivo e limites (Opção 1: B1 e B2 separados)

Formalizar, sobre `TheoLib.Core.Ontology` e `TheoLib.Core.Scripture`, as duas proposições **independentes** aprovadas na **Opção 1**:

- **B1 (núcleo comum nas seis famílias):** *No pós-queda, o ser humano carece da retidão original, mas permanece criatura e obra de Deus.*
- **B2 (leitura bíblica pós-queda explícita via `PB-ID3` / `PB-ID4`, com diferenças terminológicas registradas):** *No pós-queda, o ser humano retém o estatuto amplo/criacional de imagem e semelhança de Deus, distinto da retidão moral perdida.*

Não se força implicação **B1 → B2** (preservando a terminologia luterana de *SD* I §11) nem **B2 → B1**. A passagem `PB-ID2` (Gênesis 5:1–3) permanece documentada como pano de fundo narrativo/genealógico contextual e **não** é cadastrada como premissa universal equivalente a `PB-ID3`/`PB-ID4`.

| ID | Requisito |
|---|---|
| `IDB1` | Reutilizar `TheoLib.Core.Ontology` (`O.Person`, `O.HasHumanNature`, `O.IsDivinePerson`) sem alterar `Ontology.lean` |
| `IDB2` | Preservar intactos os módulos, testes e documentos aprovados da Candidata A (commit `6256517`) |
| `IDB3` | Cadastrar `PB-ID3` (`postFallImageGenesis96`) e `PB-ID4` (`postFallLikenessJames39`) com proveniências distintas em `TheoLib/Scripture/ImagoDeiPostFall.lean`, sem `axiom`, `sorry` ou significado constante `True` |
| `IDB4` | Manter `inPostFallScope`, `hasOriginalRighteousness`, `remainsCreatedWorkOfGod` e `bearsBroadImageOfGod` como dados livres e **mutuamente independentes** em `ImagoDeiPostFallModel O` |
| `IDB5` | Exigir testemunha conjunta (`C.isPostFallHuman s ∧ R.represents p s`) e preservação explícita de imagem na ponte para **B2**, produzindo `PostFallHumanityBearsBroadImagoDei M` sem recebê-la como campo oculto |
| `IDB6` | Preservar separação estrita em relação à Candidata C (dignidade/ética), imagem cristológica eterna, renovação soteriológica e código legado |
| `IDB7` | Manter o trabalho paralelo isolado nos arquivos próprios do recorte; adiar agregadores compartilhados, `PublicImports`/`BasicImports`, `.github/workflows/`, matriz/plano/índice e Obsidian para a integração na `main` |

---

## 2. Arquivos e fronteiras

| Arquivo novo (no worktree `..\TheoLib-imago-dei`) | Conteúdo e importações diretas |
|---|---|
| `TheoLib/Scripture/ImagoDeiPostFall.lean` | Contexto pós-queda, identificadores `PB-ID3`/`PB-ID4` e premissa bíblica indexada; importar **somente** `TheoLib.Core.Scripture` |
| `TheoLib/Anthropology/ImagoDeiPostFall.lean` | Modelo neutro pós-queda, leis **B1** e **B2** e aplicações diretas; importar **somente** `TheoLib.Core.Ontology` |
| `TheoLib/Anthropology/BiblicalImagoDeiPostFall.lean` | Representação de sujeitos e ponte bíblica integrada para **B2**; importar **somente** `TheoLib.Scripture.ImagoDeiPostFall` e `TheoLib.Anthropology.ImagoDeiPostFall` |

Os módulos da **Candidata A** (`TheoLib/Scripture/ImagoDeiCreation.lean`, `TheoLib/Anthropology/ImagoDeiCreation.lean`, `TheoLib/Anthropology/BiblicalImagoDeiCreation.lean`) e todos os arquivos compartilhados permanecem **intocados**. Nenhum módulo novo importa `Prolegomena`, `TheologyProper`, `Profiles`, `Examples` ou `Legacy`. Sem `axiom`, `sorry` ou instâncias globais.

---

## 3. Dados e premissa bíblica indexada (`TheoLib.Scripture.ImagoDeiPostFall`)

Namespace `TheoLib.Scripture.ImagoDeiPostFall`:

```lean
universe u

structure ImagoDeiPostFallContext where
  Subject : Type u
  isPostFallHuman : Subject → Prop
  bearsBroadImageOfGod : Subject → Prop

inductive Claim where
  | postFallImageGenesis96
  | postFallLikenessJames39
```

Definir `scripture (C : ImagoDeiPostFallContext.{u}) : ScriptureModel` (em `Type 0`, pois `Claim : Type`) com:

- `Claim := Claim`
- `meaning := fun _ => ∀ s : C.Subject, C.isPostFallHuman s → C.bearsBroadImageOfGod s`
- `affirmed := fun _ => True`

```lean
structure BiblicalImagoDeiPostFall
    (C : ImagoDeiPostFallContext.{u}) (claim : Claim) : Prop where
  holds : (scripture C).meaning claim
```

| Identificador | Proveniência e leitura aprovada | Limite preservado |
|---|---|---|
| `postFallImageGenesis96` | `PB-ID3`, NAA 2017, Gênesis 9:6 (em 9:1–7): estatuto pós-queda de criatura feita segundo a imagem de Deus | Não formaliza a norma contra o homicídio (Candidata C) nem a cláusula penal |
| `postFallLikenessJames39` | `PB-ID4`, NAA 2017, Tiago 3:9 (em 3:8–12): qualificação de pessoas em geral como criadas à semelhança de Deus | Não formaliza a proibição ética de amaldiçoar (Candidata C) nem distinção *eikon*/*homoiosis* |

As leituras mínimas formais coincidem neste recorte; os textos, contextos e forças originais permanecem distintos. Não usar `propext` para igualá-las.

### Resultado público 1 — exposição da premissa escolhida (R1)

`biblical_imago_dei_post_fall_holds (C : ImagoDeiPostFallContext.{u}) (sourceClaim : Claim) (hPremise : BiblicalImagoDeiPostFall C sourceClaim) : (scripture C).meaning sourceClaim`

- Método: projetar `hPremise.holds`.

---

## 4. Vocabulário antropológico pós-queda e leis B1 / B2 (`TheoLib.Anthropology`)

Em `TheoLib/Anthropology/ImagoDeiPostFall.lean`, namespace `TheoLib.Anthropology`:

```lean
universe u

structure ImagoDeiPostFallModel (O : Ontology.{u}) where
  inPostFallScope : O.Person → Prop
  hasOriginalRighteousness : O.Person → Prop
  remainsCreatedWorkOfGod : O.Person → Prop
  bearsBroadImageOfGod : O.Person → Prop

/-- B1: post-Fall humans lack original righteousness while remaining
creatures and works of God. -/
structure PostFallCreaturehoodWithoutOriginalRighteousness {O : Ontology.{u}}
    (M : ImagoDeiPostFallModel.{u} O) : Prop where
  lacksOriginalRighteousness : ∀ p : O.Person,
    O.HasHumanNature p → M.inPostFallScope p → ¬ M.hasOriginalRighteousness p
  remainsCreature : ∀ p : O.Person,
    O.HasHumanNature p → M.inPostFallScope p → M.remainsCreatedWorkOfGod p

/-- B2: post-Fall humans retain the broad creational image/likeness status
(distinct from lost original righteousness). -/
structure PostFallHumanityBearsBroadImagoDei {O : Ontology.{u}}
    (M : ImagoDeiPostFallModel.{u} O) : Prop where
  allPostFallHumansBearBroadImage : ∀ p : O.Person,
    O.HasHumanNature p → M.inPostFallScope p → M.bearsBroadImageOfGod p
```

- **Resultado público 2 (R2):** `post_fall_human_remains_creature_without_original_righteousness` — dado `M`, `hB1 : PostFallCreaturehoodWithoutOriginalRighteousness M`, `p`, `hHuman`, `hPostFall`, conclui `¬ M.hasOriginalRighteousness p ∧ M.remainsCreatedWorkOfGod p`.
- **Resultado público 3 (R3):** `post_fall_human_bears_broad_imago_dei` — dado `M`, `hB2 : PostFallHumanityBearsBroadImagoDei M`, `p`, `hHuman`, `hPostFall`, conclui `M.bearsBroadImageOfGod p`.
- **Resultado público 4 (R4):** `post_fall_human_bears_broad_image_without_original_righteousness` — combina explicitamente `hB1` e `hB2` (ambos fornecidos) para concluir `M.bearsBroadImageOfGod p ∧ M.remainsCreatedWorkOfGod p ∧ ¬ M.hasOriginalRighteousness p`.

---

## 5. Correspondência e ponte bíblica para B2 (`TheoLib.Anthropology`)

Em `TheoLib/Anthropology/BiblicalImagoDeiPostFall.lean`, namespace `TheoLib.Anthropology`:

```lean
universe u v

structure ImagoDeiPostFallRepresentation
    (C : TheoLib.Scripture.ImagoDeiPostFall.ImagoDeiPostFallContext.{u})
    {O : Ontology.{v}}
    (M : ImagoDeiPostFallModel.{v} O) where
  represents : O.Person → C.Subject → Prop
```

Hipóteses de ligação:

```text
hReflection : ∀ p : O.Person, O.HasHumanNature p → M.inPostFallScope p →
  ∃ s : C.Subject, C.isPostFallHuman s ∧ R.represents p s

hImagePreservation : ∀ p : O.Person, ∀ s : C.Subject,
  R.represents p s → C.bearsBroadImageOfGod s → M.bearsBroadImageOfGod p
```

- **Resultado público 5 (R5):** `post_fall_human_bears_broad_imago_dei_of_biblical_premise` — aplicação pontual para `p` com `hSource : (scripture C).meaning sourceClaim`, `hReflection`, `hImagePreservation`, `hHuman`, `hPostFall` → `M.bearsBroadImageOfGod p`.
- **Resultado público 6 (R6):** `post_fall_humanity_bears_broad_imago_dei_of_biblical_premise` — deriva `PostFallHumanityBearsBroadImagoDei M` a partir de `hPremise : BiblicalImagoDeiPostFall C sourceClaim`, `hReflection` e `hImagePreservation`, expondo R1 e aplicando R5.

---

## 6. Controles semânticos exigidos (`tests/ImagoDeiPostFall.lean`)

Modelos construtivos, sem axiomas e com testemunhas explícitas:

| Controle | Resultado exigido |
|---|---|
| Proveniência e identificadores | `postFallImageGenesis96 ≠ postFallLikenessJames39`; ambos atribuídos no cadastro sem verdade automática; R1 aplicado a ambos |
| Modelo positivo não vazio | Duas pessoas humanas pós-queda distintas, uma pessoa divina não humana, e uma pessoa humana fora do escopo pós-queda com `hasOriginalRighteousness = True`; R2–R6 aplicados (R6 com ambos os identificadores) |
| **Independência B1 × B2** | (a) Modelo em que **B1** vale e **B2** falha (refletindo a terminologia estrita luterana sem contradizer B1); (b) modelo em que **B2** vale e **B1** falha (`hasOriginalRighteousness = True` e/ou `remainsCreatedWorkOfGod = False`) |
| Premissa bíblica indispensável | Reflexão e preservação válidas, mas sujeito pós-queda na origem não porta a imagem ampla; refutar `BiblicalImagoDeiPostFall` e **B2** |
| Reflexão indispensável | Origem e preservação válidas, mas pessoa pós-queda alvo sem testemunha; refutar `hReflection` e **B2** |
| Preservação indispensável | Origem e reflexão válidas, mas `bearsBroadImageOfGod` falso no alvo; refutar `hImagePreservation` e **B2** |
| Mesma testemunha conjunta | Sujeito pós-queda e sujeito representado existem separadamente, sem testemunha conjunta; **B2** pode falhar |
| `HasHumanNature` + escopo insuficiente | Sem B1 ou B2, `O.HasHumanNature p ∧ M.inPostFallScope p` não implica `remainsCreatedWorkOfGod`, `¬ hasOriginalRighteousness` ou `bearsBroadImageOfGod` |
| Distinção divina e Candidata C | `bearsBroadImageOfGod` não implica `hasOriginalRighteousness`, `IsDivinePerson` nem predicado auxiliar de dignidade/proibição ética (Candidata C) |
| Correspondência sem unicidade global | Múltiplas testemunhas válidas na origem funcionam sem funcionalidade/injetividade/bijeção |
| Vacuidade | `PEmpty` e `inPostFallScope := fun _ => False` satisfazem B1 e B2 vacuamente sem provar existência |
| Universos independentes | `C` em `Type 1`, `O`/`M` em `Type 2`, sem unificação forçada |

Auditoria obrigatória: `#guard_msgs in #print axioms` em R1–R6 e nos teoremas de controle, exigindo **zero axiomas** (sem `sorryAx`, `Classical.choice`, `propext` ou `Quot.sound`).

---

## 7. Testes de fronteiras de importação

1. `tests/ImagoDeiPostFallScriptureImports.lean` — importa **somente** `TheoLib.Scripture.ImagoDeiPostFall`; confirma ausência de `Ontology`, `Anthropology` (incluindo Candidata A), `Prolegomena`, `TheologyProper`, `Profiles` e `Legacy`.
2. `tests/ImagoDeiPostFallLawImports.lean` — importa **somente** `TheoLib.Anthropology.ImagoDeiPostFall`; confirma ausência de `Scripture.ImagoDeiPostFall`, `ImagoDeiPostFallRepresentation`, Candidata A (`ImagoDeiCreationModel`), `Prolegomena`, `Profiles` e `Legacy`.
3. `tests/BiblicalImagoDeiPostFallImports.lean` — importa **somente** `TheoLib.Anthropology.BiblicalImagoDeiPostFall`; confirma ausência de Candidata A, `Prolegomena`, `TheologyProper`, `Profiles` e `Legacy`.

---

## 8. Fichas, validação no WSL e aceite

Após aprovação deste contrato (**Portão 2**):

1. Criar `docs/antropologia/imago-dei-pos-queda-resultados.md` registrando fontes, `PB-ID2` (contextual), `PB-ID3`/`PB-ID4`, R1–R6, auditorias, controles e limites.
2. Executar no WSL (reaproveitando o symlink `.lake` dedicado `/home/andreas/.cache/theolib-wsl/imago-dei`):
   - `lake build --wfail TheoLib.Scripture.ImagoDeiPostFall TheoLib.Anthropology.ImagoDeiPostFall TheoLib.Anthropology.BiblicalImagoDeiPostFall`
   - `lake env lean -DwarningAsError=true` nos 4 novos arquivos `tests/*ImagoDeiPostFall*.lean`
   - `lake build --wfail TheoLib theolib`
3. Conferir links relativos e `git diff --check` / `git status --short` no Windows.
