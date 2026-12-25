# Contrato proposto: Antropologia — Pecado e Pecado Original (H1, H2 e H3)

Data: 25 de dezembro de 2026.

**Estado:** **Portão 1** e **Portão 2** aprovados pelo usuário em **25/12/2026** ([consolidacao-pecado-original.md](../../antropologia/consolidacao-pecado-original.md)). Implementação dos 3 módulos Lean e dos 4 arquivos de teste concluída e validada no WSL sem avisos (12 jobs nos módulos do recorte, 244 jobs em `TheoLib theolib`, 48/48 auditorias sem axiomas); ver fichas em [pecado-original-resultados.md](../../antropologia/pecado-original-resultados.md). Worktree isolado `..\TheoLib-pecado-original` (`recorte/pecado-original`, a partir de `main` em `ed24947`), sem alteração de arquivos compartilhados, sem atualização do Obsidian, sem commit, sem push e sem consulta ao GitHub.

---

## 1. Objetivo e requisitos (`OS1`–`OS8`)

Formalizar, sobre `TheoLib.Core.Ontology` e `TheoLib.Core.Scripture`, as três proposições **mutuamente independentes** aprovadas na consolidação das seis famílias:

- **H1 (queda histórica e entrada do pecado):** *A humanidade foi originalmente criada boa/reta, mas pela transgressão voluntária (queda de Adão) o pecado entrou na história humana, resultando em perda ou afastamento da retidão original, separação de Deus e morte.*
- **H2 (corrupção/inclinação moral pós-queda e necessidade da graça):** *Em consequência da queda, os seres humanos no escopo pós-queda encontram-se corrompidos ou inclinados ao pecado, destituídos da justiça original e dependentes da graça de Deus para reconciliação e vida diante dele.*
- **H3 (universalidade do pecado pós-queda, com exceção cristológica explícita):** *Todos os seres humanos no escopo pós-queda — preservada explicitamente a exceção cristológica (Jesus Cristo, `PB-INC5` / Hb 4:15) e sem decidir o estatuto de infantes antes da capacidade de ação moral — estão sob o pecado e necessitam da graça redentora.*

Fontes, edições, citações e limites são reaproveitados de [revisao-pecado-original.md](../../antropologia/revisao-pecado-original.md) e [consolidacao-pecado-original.md](../../antropologia/consolidacao-pecado-original.md). Não há nova pesquisa documental neste contrato.

| ID | Requisito |
|---|---|
| `OS1` | Reutilizar `TheoLib.Core.Ontology` (`O.Person`, `O.HasHumanNature`, `O.IsDivinePerson`) sem alterar `Ontology.lean`, `ImagoDeiPostFall.lean` ou `Incarnation.lean` |
| `OS2` | Cadastrar `PB-SIN1` (Gn 3:1–7, 17–19), `PB-SIN2` (Rm 3:9–23), `PB-SIN3` (Rm 5:12–19), `PB-SIN5` (Ef 2:1–3) e `PB-SIN6` (1Jo 1:8–10) com proveniências distintas em `TheoLib/Scripture/OriginalSin.lean`, sem `axiom`, `sorry` ou significado constante `True`. Manter `PB-SIN4` (Salmos 51:5, gênero poético-penitencial) como apoio contextual documental (não como premissa universal autônoma) e reutilizar `PB-INC5` (Hebreus 4:15) diretamente de `TheoLib.Scripture.Incarnation`, sem duplicá-lo |
| `OS3` | Manter todos os campos de `OriginalSinModel O` livres e mutuamente independentes, com predicado explícito `isExemptFromPostFallSinScope : O.Person → Prop` para a exceção cristológica (nunca assumida implicitamente) |
| `OS4` | Manter **H1**, **H2** e **H3** mutuamente independentes e compatíveis com `ImagoDeiPostFall` (B1/B2) e `Incarnation` (`isSinless`, `IncarnationConfession`) |
| `OS5` | Exigir testemunha conjunta (`C.inPostFallHumanScope s ∧ R.represents p s`) e hipóteses explícitas de preservação nas pontes bíblicas, sem circularidade |
| `OS6` | Preservar fora do núcleo comum as cinco exclusões obrigatórias: (1) imputação forense imediata da culpa de Adão (`WCF VI.3`); (2) concupiscência como pecado propriamente dito nos regenerados (`AC II`, `WCF VI.5`, 39 Artigos `IX`); (3) escolha entre incapacidade moral total monergista e graça preveniente capacitadora; (4) estatuto de infantes; (5) santificação inteira (`EUB XI`) e implicação automática de `O.HasHumanNature` para pecaminosidade |
| `OS7` | Manter o trabalho paralelo isolado nos arquivos próprios do recorte; adiar agregadores compartilhados (`TheoLib/Scripture.lean`, `TheoLib/Anthropology.lean`, `TheoLib.lean`, `TheoLib/Basic.lean`), `PublicImports`/`BasicImports`, `.github/workflows/`, `docs/plano-longo-prazo.md`, `docs/README.md`, `docs/implementation_plan.md`, `docs/fundamentos/matriz-confessional.md` e Obsidian para a integração na `main` |
| `OS8` | Resultados públicos e controles construtivos, com universos independentes e **zero axiomas** nas auditorias (`#guard_msgs in #print axioms` sem `sorryAx`, `Classical.choice`, `propext` ou `Quot.sound`) |

---

## 2. Arquivos e fronteiras de importação

Após aprovação deste contrato no **Portão 2**, serão criados exclusivamente arquivos pertencentes ao recorte:

| Arquivo novo (no worktree `..\TheoLib-pecado-original`) | Responsabilidade e importações diretas |
|---|---|
| `TheoLib/Scripture/OriginalSin.lean` | Contexto bíblico, identificadores `PB-SIN1`, `PB-SIN2`, `PB-SIN3`, `PB-SIN5`, `PB-SIN6` e premissa indexada; importa **somente** `TheoLib.Core.Scripture` |
| `TheoLib/Anthropology/OriginalSin.lean` | Modelo antropológico neutro, leis independentes **H1**, **H2** e **H3** e aplicações diretas; importa **somente** `TheoLib.Core.Ontology` |
| `TheoLib/Anthropology/BiblicalOriginalSin.lean` | Correspondência de sujeitos e pontes bíblicas para **H1**, **H2** e **H3**; importa **somente** `TheoLib.Scripture.OriginalSin` e `TheoLib.Anthropology.OriginalSin` |
| `tests/OriginalSin.lean` | Controles semânticos, contramodelos, compatibilidade conjunta com `TheoLib.Anthropology.ImagoDeiPostFall` e `TheoLib.Christology.Incarnation`, e auditorias de axiomas |
| `tests/OriginalSinScriptureImports.lean` | Fronteira de importação do módulo bíblico |
| `tests/OriginalSinLawImports.lean` | Fronteira de importação do módulo antropológico neutro |
| `tests/BiblicalOriginalSinImports.lean` | Fronteira de importação da ponte bíblica |
| `docs/antropologia/pecado-original-resultados.md` | Fichas de resultados, auditorias, limites e registro de validação no WSL (pós-implementação) |

Restrições de dependência:

- `TheoLib/Scripture/OriginalSin.lean` não importa `Ontology`, `Anthropology`, `Christology`, `Prolegomena`, `TheologyProper`, `Profiles`, `Examples` ou `Legacy`.
- `TheoLib/Anthropology/OriginalSin.lean` não importa `Scripture`, `Christology`, `Prolegomena`, `TheologyProper`, `Profiles`, `Examples` ou `Legacy`.
- `TheoLib/Anthropology/BiblicalOriginalSin.lean` não importa `Christology`, `ImagoDeiPostFall`, `Prolegomena`, `TheologyProper`, `Profiles`, `Examples` ou `Legacy`.
- Nenhum módulo existente (`Ontology.lean`, `ImagoDeiPostFall.lean`, `Incarnation.lean`, `TheoLib/Scripture/Incarnation.lean`) será editado. Sem `axiom`, `sorry` ou instâncias globais.

---

## 3. Cadastro bíblico (`TheoLib.Scripture.OriginalSin`)

Namespace: `TheoLib.Scripture.OriginalSin`.

```lean
universe u

structure OriginalSinContext where
  Subject : Type u
  historicalFallEnteredSinAndDeath : Prop
  inPostFallHumanScope : Subject → Prop
  corruptedOrInclinedToSin : Subject → Prop
  needsDivineGrace : Subject → Prop
  underSin : Subject → Prop

inductive Claim where
  | genesis3FallAndDeath
  | romans3923AllUnderSin
  | romans51219FallAndUniversality
  | ephesians213CorruptedAndNeedsGrace
  | firstJohn1810UnderSinNeedsGrace
```

Definir `scripture (C : OriginalSinContext.{u}) : ScriptureModel.{0}` com `Claim := Claim`, `affirmed := fun _ => True` e os seguintes significados:

| Identificador | Proveniência (NAA 2017) | Significado em `scripture C` |
|---|---|---|
| `.genesis3FallAndDeath` | `PB-SIN1`, Gênesis 3:1–7, 17–19 | `C.historicalFallEnteredSinAndDeath` |
| `.romans3923AllUnderSin` | `PB-SIN2`, Romanos 3:9–23 | `∀ s : C.Subject, C.inPostFallHumanScope s → C.underSin s` |
| `.romans51219FallAndUniversality` | `PB-SIN3`, Romanos 5:12–19 | `C.historicalFallEnteredSinAndDeath ∧ (∀ s : C.Subject, C.inPostFallHumanScope s → C.underSin s)` |
| `.ephesians213CorruptedAndNeedsGrace` | `PB-SIN5`, Efésios 2:1–3 | `∀ s : C.Subject, C.inPostFallHumanScope s → C.corruptedOrInclinedToSin s ∧ C.needsDivineGrace s` |
| `.firstJohn1810UnderSinNeedsGrace` | `PB-SIN6`, 1João 1:8–10 | `∀ s : C.Subject, C.inPostFallHumanScope s → C.underSin s ∧ C.needsDivineGrace s` |

```lean
structure BiblicalOriginalSinPremise
    (C : OriginalSinContext.{u}) (claim : Claim) : Prop where
  holds : (scripture C).meaning claim
```

- **Nota de escopo:** `PB-SIN4` (Salmos 51:5) permanece registrado documentalmente como apoio poético-penitencial contextual e não entra como `Claim` universal autônomo. `PB-INC5` (Hebreus 4:15) permanece em `TheoLib.Scripture.Incarnation`, sendo reutilizado nos testes de compatibilidade sem duplicação. Atribuir os cinco identificadores à Escritura não prova exegese, inspiração ou veracidade automática.

### Resultado público 1 (R1)

`biblical_original_sin_holds (C : OriginalSinContext.{u}) (sourceClaim : Claim) (hPremise : BiblicalOriginalSinPremise C sourceClaim) : (scripture C).meaning sourceClaim`

- Método: projetar `hPremise.holds`.

---

## 4. Vocabulário antropológico e leis H1, H2, H3 (`TheoLib.Anthropology.OriginalSin`)

Namespace: `TheoLib.Anthropology`.

```lean
universe u

structure OriginalSinModel (O : Ontology.{u}) where
  historicalFallOccurred : Prop
  sinAndDeathEnteredHumanHistory : Prop
  inPostFallScope : O.Person → Prop
  isExemptFromPostFallSinScope : O.Person → Prop
  hasOriginalRighteousness : O.Person → Prop
  corruptedOrInclinedToSin : O.Person → Prop
  underSin : O.Person → Prop
  needsDivineGrace : O.Person → Prop

/-- H1: historical transgression/fall and entry of sin and death into human history. -/
structure HistoricalFallAndSinEntry {O : Ontology.{u}}
    (M : OriginalSinModel.{u} O) : Prop where
  fallOccurred : M.historicalFallOccurred
  sinAndDeathEntered : M.sinAndDeathEnteredHumanHistory

/-- H2: non-exempt post-Fall humans are corrupted or inclined to sin, lack
original righteousness, and depend on divine grace. -/
structure PostFallCorruptionAndGraceNeed {O : Ontology.{u}}
    (M : OriginalSinModel.{u} O) : Prop where
  corruptedOrInclined : ∀ p : O.Person,
    O.HasHumanNature p → M.inPostFallScope p → ¬ M.isExemptFromPostFallSinScope p →
      M.corruptedOrInclinedToSin p
  lacksOriginalRighteousness : ∀ p : O.Person,
    O.HasHumanNature p → M.inPostFallScope p → ¬ M.isExemptFromPostFallSinScope p →
      ¬ M.hasOriginalRighteousness p
  needsGrace : ∀ p : O.Person,
    O.HasHumanNature p → M.inPostFallScope p → ¬ M.isExemptFromPostFallSinScope p →
      M.needsDivineGrace p

/-- H3: non-exempt post-Fall humans are under sin and need divine grace. -/
structure PostFallUniversalityOfSin {O : Ontology.{u}}
    (M : OriginalSinModel.{u} O) : Prop where
  allNonExemptPostFallHumansUnderSin : ∀ p : O.Person,
    O.HasHumanNature p → M.inPostFallScope p → ¬ M.isExemptFromPostFallSinScope p →
      M.underSin p
  allNonExemptPostFallHumansNeedGrace : ∀ p : O.Person,
    O.HasHumanNature p → M.inPostFallScope p → ¬ M.isExemptFromPostFallSinScope p →
      M.needsDivineGrace p
```

Justificativa de modelagem:

- A guarda explícita `¬ M.isExemptFromPostFallSinScope p` impede que **H2** e **H3** colidam com a impecabilidade fática de Cristo (`IncarnationModel.isSinless`), sem esconder essa exceção em nomes de variáveis ou axiomas implícitos.
- `inPostFallScope` permanece um predicado livre em `OriginalSinModel O`, permitindo relacioná-lo explicitamente a `ImagoDeiPostFallModel.inPostFallScope` em modelos integrados sem criar dependência de compilação entre `OriginalSin.lean` e `ImagoDeiPostFall.lean`.
- `hasOriginalRighteousness` permanece livre e sem acoplamento automático a `corruptedOrInclinedToSin` ou `underSin`.

### Resultados públicos em `TheoLib.Anthropology.OriginalSin`

| # | Nome | Hipóteses principais | Conclusão |
|---|---|---|---|
| **R2** | `historical_fall_entered_sin_and_death` | `hH1 : HistoricalFallAndSinEntry M` | `M.historicalFallOccurred ∧ M.sinAndDeathEnteredHumanHistory` |
| **R3** | `post_fall_human_corrupted_and_needs_grace` | `hH2 : PostFallCorruptionAndGraceNeed M`, `p`, `hHuman`, `hPostFall`, `hNotExempt` | `M.corruptedOrInclinedToSin p ∧ ¬ M.hasOriginalRighteousness p ∧ M.needsDivineGrace p` |
| **R4** | `post_fall_human_under_sin_and_needs_grace` | `hH3 : PostFallUniversalityOfSin M`, `p`, `hHuman`, `hPostFall`, `hNotExempt` | `M.underSin p ∧ M.needsDivineGrace p` |
| **R5** | `post_fall_hamartiology_combined` | `hH1`, `hH2`, `hH3`, `p`, `hHuman`, `hPostFall`, `hNotExempt` | `(M.historicalFallOccurred ∧ M.sinAndDeathEnteredHumanHistory) ∧ (M.corruptedOrInclinedToSin p ∧ ¬ M.hasOriginalRighteousness p) ∧ M.underSin p ∧ M.needsDivineGrace p` |

---

## 5. Correspondência e pontes bíblicas (`TheoLib.Anthropology.BiblicalOriginalSin`)

Namespace: `TheoLib.Anthropology`.

```lean
universe u v

structure OriginalSinRepresentation
    (C : TheoLib.Scripture.OriginalSin.OriginalSinContext.{u})
    {O : Ontology.{v}}
    (M : OriginalSinModel.{v} O) where
  represents : O.Person → C.Subject → Prop
```

Hipóteses explícitas de ligação (sem campos ocultos em `OriginalSinRepresentation`):

```text
hFallBridge :
  C.historicalFallEnteredSinAndDeath →
    M.historicalFallOccurred ∧ M.sinAndDeathEnteredHumanHistory

hReflection : ∀ p : O.Person,
  O.HasHumanNature p → M.inPostFallScope p → ¬ M.isExemptFromPostFallSinScope p →
    ∃ s : C.Subject, C.inPostFallHumanScope s ∧ R.represents p s

hCorruptionPreservation : ∀ p : O.Person, ∀ s : C.Subject,
  R.represents p s → C.corruptedOrInclinedToSin s → M.corruptedOrInclinedToSin p

hRighteousnessLossBridge : ∀ p : O.Person,
  O.HasHumanNature p → M.inPostFallScope p → ¬ M.isExemptFromPostFallSinScope p →
    M.corruptedOrInclinedToSin p → ¬ M.hasOriginalRighteousness p

hUnderSinPreservation : ∀ p : O.Person, ∀ s : C.Subject,
  R.represents p s → C.underSin s → M.underSin p

hGraceNeedPreservation : ∀ p : O.Person, ∀ s : C.Subject,
  R.represents p s → C.needsDivineGrace s → M.needsDivineGrace p
```

### Resultados públicos em `TheoLib.Anthropology.BiblicalOriginalSin`

Exercitam todas as cinco passagens cadastradas (`PB-SIN1`, `PB-SIN2`, `PB-SIN3`, `PB-SIN5`, `PB-SIN6`):

| # | Nome | Premissa(s) bíblica(s) e hipóteses de ponte | Conclusão |
|---|---|---|---|
| **R6a** | `historical_fall_of_genesis3` | `hPremise : BiblicalOriginalSinPremise C .genesis3FallAndDeath`, `hFallBridge` | `HistoricalFallAndSinEntry M` |
| **R6b** | `historical_fall_of_romans5` | `hPremise : BiblicalOriginalSinPremise C .romans51219FallAndUniversality`, `hFallBridge` | `HistoricalFallAndSinEntry M` |
| **R7** | `post_fall_corruption_of_ephesians2` | `hPremise : BiblicalOriginalSinPremise C .ephesians213CorruptedAndNeedsGrace`, `hReflection`, `hCorruptionPreservation`, `hRighteousnessLossBridge`, `hGraceNeedPreservation` | `PostFallCorruptionAndGraceNeed M` |
| **R8a** | `post_fall_universality_of_first_john1` | `hPremise : BiblicalOriginalSinPremise C .firstJohn1810UnderSinNeedsGrace`, `hReflection`, `hUnderSinPreservation`, `hGraceNeedPreservation` | `PostFallUniversalityOfSin M` |
| **R8b** | `post_fall_universality_of_romans3_and_grace` | `hRom3 : BiblicalOriginalSinPremise C .romans3923AllUnderSin`, `hEph2 : BiblicalOriginalSinPremise C .ephesians213CorruptedAndNeedsGrace`, `hReflection`, `hUnderSinPreservation`, `hGraceNeedPreservation` | `PostFallUniversalityOfSin M` |
| **R8c** | `post_fall_universality_of_romans5_and_grace` | `hRom5 : BiblicalOriginalSinPremise C .romans51219FallAndUniversality`, `hEph2 : BiblicalOriginalSinPremise C .ephesians213CorruptedAndNeedsGrace`, `hReflection`, `hUnderSinPreservation`, `hGraceNeedPreservation` | `PostFallUniversalityOfSin M` |

---

## 6. Controles semânticos exigidos (`tests/OriginalSin.lean`)

Modelos construtivos, sem axiomas e com testemunhas explícitas:

| # | Controle | Resultado exigido |
|---|---|---|
| 1 | Proveniência e identificadores | Os 5 construtores de `Claim` são distintos par a par; todos são atribuídos no cadastro sem verdade automática; **R1** aplicado a todos |
| 2 | Modelo positivo fiel integrado | Pessoas distintas (`father`, `son`, `spirit`, `adam`, `eve`, `abel`), integrando `Ontology`, `ImagoDeiPostFall` (B1 e B2 com o mesmo `inPostFallScope`) e `Incarnation` (`isSinless`, `IncarnationConfession`); aplicar **R2–R8c** aos humanos pós-queda não isentos |
| 3 | Exceção cristológica explícita | No mesmo modelo positivo, `C.christ = T.son` satisfaz `O.HasHumanNature C.christ ∧ I.isSinless C.christ ∧ M.isExemptFromPostFallSinScope C.christ`, `¬ M.underSin C.christ`, `¬ M.corruptedOrInclinedToSin C.christ`, `¬ M.needsDivineGrace C.christ` — provando compatibilidade sem contradição com **H1–H3** |
| 4 | Independência mútua **H1 × H2 × H3** | Três contramodelos explícitos: (a) **H1** vale, **H2** e **H3** falham; (b) **H2** vale, **H1** e **H3** falham; (c) **H3** vale, **H1** e **H2** falham |
| 5 | Indispensabilidade das premissas e pontes | Contramodelos retirando individualmente: premissa bíblica (origem falsa), `hFallBridge`, `hReflection`, `hCorruptionPreservation`, `hRighteousnessLossBridge`, `hUnderSinPreservation`, `hGraceNeedPreservation`, e ausência de testemunha conjunta (existem `s₁` em `inPostFallHumanScope` e `s₂` representado separadamente, sem testemunha única) |
| 6 | `HasHumanNature` + `inPostFallScope` insuficientes | Sem **H2**/**H3**, possuir natureza humana no escopo pós-queda não implica `corruptedOrInclinedToSin`, `¬ hasOriginalRighteousness`, `underSin` ou `needsDivineGrace` |
| 7 | Não derivação das quatro divergências confessionais | Predicados auxiliares apenas nos testes mostrando modelos onde **H1–H3** valem e: (a) `hasImputedAdamicGuilt` é falso; (b) `concupiscenceIsProperlySin` é falso; (c) coexistem um modelo com incapacidade total monergista e outro com graça preveniente capacitadora; (d) `infantIsCondemnedBeforeMoralAction` é falso |
| 8 | Sem unicidade global e vacuidade | Múltiplas testemunhas válidas funcionam sem funcionalidade/injetividade/bijeção; `PEmpty` e `inPostFallScope := fun _ => False` satisfazem **H2** e **H3** vacuamente sem provar existência |
| 9 | Universos independentes | `OriginalSinContext` em `Type 1` e `Ontology`/`OriginalSinModel` em `Type 2`, sem unificação forçada |
| 10 | Auditorias de axiomas | `#guard_msgs in #print axioms` em **R1–R8c** e nos teoremas de controle, exigindo **zero axiomas** (sem `sorryAx`, `Classical.choice`, `propext` ou `Quot.sound`) |

---

## 7. Testes de fronteiras de importação

1. `tests/OriginalSinScriptureImports.lean` — importa **somente** `TheoLib.Scripture.OriginalSin`; confirma ausência de `Ontology`, `Anthropology`, `Christology`, `Prolegomena`, `TheologyProper`, `Profiles` e `Legacy`.
2. `tests/OriginalSinLawImports.lean` — importa **somente** `TheoLib.Anthropology.OriginalSin`; confirma ausência de `Scripture.OriginalSin`, `OriginalSinRepresentation`, `ImagoDeiPostFallModel`, `Christology`, `Prolegomena`, `Profiles` e `Legacy`.
3. `tests/BiblicalOriginalSinImports.lean` — importa **somente** `TheoLib.Anthropology.BiblicalOriginalSin`; confirma ausência de `ImagoDeiPostFallModel`, `Christology`, `Prolegomena`, `TheologyProper`, `Profiles` e `Legacy`.

---

## 8. Validação no WSL, fichas e fechamento do recorte (pós-Portão 2)

Somente após aprovação expressa deste contrato (**Portão 2**):

1. Criar no WSL o symlink `.lake` dedicado em `~/.cache/theolib-wsl/pecado-original` (copiando o cache existente no Linux para reaproveitar dependências, sem compartilhar o diretório `.lake` com outro worktree).
2. Implementar os 3 módulos Lean e os 4 arquivos de teste dentro de `..\TheoLib-pecado-original`.
3. Executar no WSL:
   - `lake build --wfail TheoLib.Scripture.OriginalSin TheoLib.Anthropology.OriginalSin TheoLib.Anthropology.BiblicalOriginalSin`
   - `lake env lean -DwarningAsError=true` nos 4 arquivos `tests/*OriginalSin*.lean`
   - `lake build --wfail TheoLib theolib`
4. Criar `docs/antropologia/pecado-original-resultados.md` registrando fontes, `PB-SIN1`–`PB-SIN6`, `PB-INC5` (reutilizado), `R1`–`R8c`, auditorias, controles, limites e saídas do WSL.
5. **Checkpoint obrigatório de fechamento (`AGENTS.md`):** ao concluir implementação, validação no WSL e fichas `*-resultados.md`, sinalizar explicitamente o fechamento do recorte e propor a integração na `main` (rebase, atualização dos arquivos compartilhados — agregadores Lean, `PublicImports`/`BasicImports`, `.github/workflows/`, `docs/plano-longo-prazo.md`, `docs/README.md`, `docs/fundamentos/matriz-confessional.md` —, revalidação no WSL, limpeza do worktree e atualização da memória no Obsidian) antes de iniciar qualquer próximo tema.
