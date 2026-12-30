# Contrato proposto: Antropologia — Perfis comparados de Pecado Original (Opção B: 5 perfis)

**Revisão aprovada.** X.3 exige regeneração e salvação de eleitos que morrem na infância. A capacidade natural para o bem espiritual e a capacidade assistida pela graça têm predicados separados. R8 e R11 dependem de uma inferência extra da segunda para a primeira no não regenerado. R9 depende da leitura adicional sobre infantes anterior à capacidade moral. R10 admite coexistência.

Data: 25 de dezembro de 2026.

**Estado:** **Portão 1 (Opção B: 5 perfis)** e **Portão 2** aprovados pelo usuário em **25/12/2026** ([revisao-perfis-pecado-original.md](../../antropologia/revisao-perfis-pecado-original.md)). Implementação dos 7 módulos Lean e dos 2 arquivos de teste concluída e validada no WSL sem avisos (20 jobs nos novos módulos, 258 jobs em `TheoLib theolib`, 30/30 auditorias sem axiomas); ver fichas em [perfis-pecado-original-resultados.md](../../antropologia/perfis-pecado-original-resultados.md). Continuação agrupada em `recorte/pecado-original` sobre o commit local `6381dc8`; núcleo **H1–H3** ([OriginalSin.lean](../../../TheoLib/Anthropology/OriginalSin.lean) e [BiblicalOriginalSin.lean](../../../TheoLib/Anthropology/BiblicalOriginalSin.lean)) inalterado; nenhum arquivo compartilhado ou nota no Obsidian alterado. Sem commit desta frente, sem push e sem consulta ao GitHub.

---

## 1. Objetivo e requisitos (`OP1`–`OP8`)

Formalizar, sobre `OriginalSinModel O` e as leis **H1–H3** (sem alterá-las), uma camada neutra de dados para os quatro eixos confessionais e **cinco perfis confessionais explícitos** (**Westminster**, **Augsburgo/Luterano**, **39 Artigos/Anglicano**, **Wesleyano/UMC–EUB** e **BFM 2000/Batista**), preservando **AG 2025 §4** como silêncio aberto.

Fontes, citações, nova conferência de `WCF X.3`, cuidados anticaricatura e silêncios são reaproveitados de [revisao-perfis-pecado-original.md](../../antropologia/revisao-perfis-pecado-original.md). Não há nova pesquisa documental neste contrato.

| ID | Requisito |
|---|---|
| `OP1` | Não alterar `TheoLib/Core/*`, `TheoLib/Scripture/OriginalSin.lean`, `TheoLib/Anthropology/OriginalSin.lean`, `TheoLib/Anthropology/BiblicalOriginalSin.lean`, `ImagoDeiPostFall.lean` ou `Incarnation.lean` |
| `OP2` | Concentrar o vocabulário neutro dos quatro eixos em `TheoLib/Profiles/OriginalSin.lean` (predicados livres, sem leis ocultas) e `SharedOriginalSinCore M` (reunindo explicitamente `H1`, `H2` e `H3`) |
| `OP3` | Isolar cada um dos 5 perfis em módulo próprio (`Westminster`, `Augsburg`, `ThirtyNineArticles`, `Wesleyan`, `BFM`), preservando todos os cuidados anticaricatura (`AC XVIII` justiça civil; `WCF X.3` infantes eleitos sem universalismo; `UMC VII` omissão editorial; `39 Artigos IX–X` combinação singular concupiscência + graça preveniente; `BFM III` capacidade de ação moral) |
| `OP4` | Isolar os teoremas comparativos em `TheoLib/Profiles/Comparison/OriginalSin.lean`, provando comparações condicionais reais sob testemunhas não vazias (e demonstrando a indispensabilidade dessas testemunhas nos controles) |
| `OP5` | Garantir compatibilidade individual de todos os 5 perfis com `SharedOriginalSinCore M` e com a exceção cristológica (`IncarnationConfession` / `IncarnationModel.isSinless`) |
| `OP6` | Preservar o silêncio aberto de `AG 2025 §4` e manter `EUB XI` (santificação inteira) fora do escopo |
| `OP7` | Isolamento paralelo estrito nos arquivos do recorte; adiar `TheoLib/Profiles.lean`, `TheoLib.lean`, `TheoLib/Basic.lean`, `.github/workflows/`, `docs/plano-longo-prazo.md`, `docs/README.md`, `docs/fundamentos/matriz-confessional.md` e Obsidian para a integração na `main` |
| `OP8` | Provas 100% construtivas, universos independentes e **zero axiomas** nas auditorias (`#guard_msgs in #print axioms` sem `sorryAx`, `Classical.choice`, `propext` ou `Quot.sound`) |

---

## 2. Organização e fronteiras de importação

Após aprovação própria deste contrato no **Portão 2**, serão criados exclusivamente os arquivos abaixo dentro de `..\TheoLib-pecado-original`:

| Arquivo | Responsabilidade e importações diretas |
|---|---|
| `TheoLib/Profiles/OriginalSin.lean` | Camada neutra dos 4 eixos e `SharedOriginalSinCore`; importa **somente** `TheoLib.Anthropology.OriginalSin` |
| `TheoLib/Profiles/Westminster/OriginalSin.lean` | Perfil reformado (`WCF VI.3–5, IX.3, X.3`); importa **somente** `TheoLib.Profiles.OriginalSin` |
| `TheoLib/Profiles/Augsburg/OriginalSin.lean` | Perfil luterano (`AC II, AC XVIII`); importa **somente** `TheoLib.Profiles.OriginalSin` |
| `TheoLib/Profiles/ThirtyNineArticles/OriginalSin.lean` | Perfil anglicano (`39 Artigos IX–X`); importa **somente** `TheoLib.Profiles.OriginalSin` |
| `TheoLib/Profiles/Wesleyan/OriginalSin.lean` | Perfil wesleyano/metodista (`UMC VII–VIII, EUB VII`); importa **somente** `TheoLib.Profiles.OriginalSin` |
| `TheoLib/Profiles/BFM/OriginalSin.lean` | Perfil batista (`BFM 2000 III`); importa **somente** `TheoLib.Profiles.OriginalSin` |
| `TheoLib/Profiles/Comparison/OriginalSin.lean` | Incompatibilidades comparativas; importa **somente** os 5 módulos de perfil acima |
| `tests/OriginalSinProfiles.lean` | Controles semânticos, compatibilidade com `Incarnation`, comparações condicionais e auditorias zero axiomas |
| `tests/OriginalSinProfilesImports.lean` | Fronteiras de importação dos 7 novos módulos |
| `docs/antropologia/perfis-pecado-original-resultados.md` | Fichas de resultados e registro de validação no WSL (pós-implementação) |

---

## 3. Camada neutra (`TheoLib.Profiles.OriginalSin`)

Namespace: `TheoLib.Profiles`.

```lean
universe u

structure OriginalSinProfileData (O : Ontology.{u}) where
  hasImputedAdamicGuilt : O.Person → Prop
  concupiscenceIsProperlySin : O.Person → Prop
  hasTotalSpiritualInability : O.Person → Prop
  retainsCivilRighteousness : O.Person → Prop
  hasPrevenientEnablingGrace : O.Person → Prop
  canWillSpiritualGoodByOwnStrength : O.Person → Prop
  /-- Spiritual good accompanying salvation, distinct from civil righteousness. -/
  canWillSpiritualGood : O.Person → Prop
  isCapableOfMoralAction : O.Person → Prop
  transgressesAtMoralOnset : O.Person → Prop
  entersCondemnationAtMoralOnset : O.Person → Prop
  deservesCondemnation : O.Person → Prop
  underCondemnation : O.Person → Prop
  isInfant : O.Person → Prop
  isRegenerate : O.Person → Prop
  isBaptizedAndReborn : O.Person → Prop
  isElect : O.Person → Prop
  diesInInfancy : O.Person → Prop
  isSavedInInfancy : O.Person → Prop

def NonExemptPostFallHuman {O : Ontology.{u}} (M : OriginalSinModel.{u} O)
    (p : O.Person) : Prop :=
  O.HasHumanNature p ∧ M.inPostFallScope p ∧ ¬ M.isExemptFromPostFallSinScope p

structure SharedOriginalSinCore {O : Ontology.{u}}
    (M : OriginalSinModel.{u} O) : Prop where
  fallEntry : HistoricalFallAndSinEntry M
  corruptionAndGrace : PostFallCorruptionAndGraceNeed M
  universality : PostFallUniversalityOfSin M
```

- **Resultado público 1 (R1):** `shared_core_applies_to_non_exempt_post_fall_human` — dado `SharedOriginalSinCore M` e `hP : NonExemptPostFallHuman M p`, conclui `(M.historicalFallOccurred ∧ M.sinAndDeathEnteredHumanHistory) ∧ (M.corruptedOrInclinedToSin p ∧ ¬ M.hasOriginalRighteousness p) ∧ M.underSin p ∧ M.needsDivineGrace p`.

---

## 4. Os cinco perfis confessionais (e resultados `R2`–`R7`)

O predicado `deservesCondemnation` refere-se ao demérito da corrupção de origem. `underCondemnation` descreve a situação presente. `entersCondemnationAtMoralOnset` registra o ingresso em condenação por transgressão pessoal.

A aplicação comparativa usa `GraceAbilityImpliesNaturalAbility` apenas quando se assume que a capacidade sob graça do não regenerado implica capacidade pelas forças naturais. O modelo `graceData` refuta essa passagem e preserva uma testemunha concreta de graça. A hipótese `NoInfantCondemnationBeforeCapacity` é uma inferência de BFM III. A distinção entre entrada em condenação e estado atual preserva a possibilidade de absolvição de BFM IV.B.

### 4.1. Westminster (`TheoLib.Profiles.Westminster` — `WCF VI.3–5, IX.3, X.3`)

```lean
structure WestminsterOriginalSinProfile {O : Ontology.{u}}
    (M : OriginalSinModel.{u} O) (D : OriginalSinProfileData.{u} O) : Prop where
  sharedCore : SharedOriginalSinCore M
  imputedAdamicGuilt :
    ∀ p, NonExemptPostFallHuman M p → D.hasImputedAdamicGuilt p
  concupiscenceSinInRegenerate :
    ∀ p, NonExemptPostFallHuman M p → D.isRegenerate p → D.concupiscenceIsProperlySin p
  /-- IX.3 concerns spiritual good accompanying salvation by natural strength. -/
  totalSpiritualInabilityUnregenerate :
    ∀ p, NonExemptPostFallHuman M p → ¬ D.isRegenerate p →
      D.hasTotalSpiritualInability p ∧ ¬ D.canWillSpiritualGoodByOwnStrength p
  electInfantsSaved :
    ∀ p, NonExemptPostFallHuman M p → D.isInfant p → D.isElect p →
      D.diesInInfancy p → D.isRegenerate p ∧ D.isSavedInInfancy p
```

- **R2:** `westminster_unregenerate_imputed_and_unable` — para humano pós-queda não isento e não regenerado, conclui `D.hasImputedAdamicGuilt p ∧ D.hasTotalSpiritualInability p ∧ ¬ D.canWillSpiritualGoodByOwnStrength p`.
- **R3:** `westminster_elect_infant_saved_without_universalism` — para infante eleito pós-queda não isento que morre na infância, conclui `D.isSavedInInfancy p ∧ D.hasImputedAdamicGuilt p` (sem afirmar universalismo de infantes).

### 4.2. Augsburgo / Luterano (`TheoLib.Profiles.Augsburg` — `AC II, AC XVIII`)

```lean
structure AugsburgOriginalSinProfile {O : Ontology.{u}}
    (M : OriginalSinModel.{u} O) (D : OriginalSinProfileData.{u} O) : Prop where
  sharedCore : SharedOriginalSinCore M
  concupiscenceIsTrulySin :
    ∀ p, NonExemptPostFallHuman M p → D.concupiscenceIsProperlySin p
  unrebornUnderCondemnation :
    ∀ p, NonExemptPostFallHuman M p → ¬ D.isBaptizedAndReborn p → D.underCondemnation p
  spiritualInabilityWithCivilRighteousness :
    ∀ p, NonExemptPostFallHuman M p → ¬ D.isRegenerate p →
      D.hasTotalSpiritualInability p ∧ D.retainsCivilRighteousness p
```

- **R4:** `augsburg_unreborn_condemned_yet_retains_civil_righteousness` — para humano pós-queda não isento, não batizado/renascido e não regenerado, conclui `D.underCondemnation p ∧ D.concupiscenceIsProperlySin p ∧ D.hasTotalSpiritualInability p ∧ D.retainsCivilRighteousness p`.

### 4.3. Trinta e Nove Artigos / Anglicano (`TheoLib.Profiles.ThirtyNineArticles` — `Art. IX–X`)

```lean
structure ArticlesIXToXProfile {O : Ontology.{u}}
    (M : OriginalSinModel.{u} O) (D : OriginalSinProfileData.{u} O) : Prop where
  sharedCore : SharedOriginalSinCore M
  birthSinDeservesCondemnation :
    ∀ p, NonExemptPostFallHuman M p → D.deservesCondemnation p
  concupiscenceSinInRegenerate :
    ∀ p, NonExemptPostFallHuman M p → D.isRegenerate p → D.concupiscenceIsProperlySin p
  prevenientGraceEnablesGoodWill :
    ∀ p, NonExemptPostFallHuman M p → D.hasPrevenientEnablingGrace p →
      D.canWillSpiritualGood p
```

- **R5:** `anglican_combines_concupiscence_sin_and_prevenient_grace` — para humano pós-queda não isento, regenerado e sob graça preveniente, conclui `D.concupiscenceIsProperlySin p ∧ D.canWillSpiritualGood p`.

### 4.4. Wesleyano / Metodista (`TheoLib.Profiles.Wesleyan` — `UMC VII–VIII, EUB VII`)

```lean
structure WesleyanOriginalSinProfile {O : Ontology.{u}}
    (M : OriginalSinModel.{u} O) (D : OriginalSinProfileData.{u} O) : Prop where
  sharedCore : SharedOriginalSinCore M
  unableWithoutGrace :
    ∀ p, NonExemptPostFallHuman M p → ¬ D.hasPrevenientEnablingGrace p →
      ¬ D.canWillSpiritualGood p
  prevenientGraceRestoresResponsibleFreedom :
    ∀ p, NonExemptPostFallHuman M p → D.hasPrevenientEnablingGrace p →
      D.canWillSpiritualGood p
```

*(Preserva a omissão editorial de `UMC VII`: não exige condenação por nascimento nem concupiscência como pecado nos regenerados.)*

- **R6:** `wesleyan_prevenient_grace_enables_free_will_for_good` — para humano pós-queda não isento sob graça preveniente, conclui `D.canWillSpiritualGood p ∧ M.corruptedOrInclinedToSin p ∧ M.needsDivineGrace p`.

### 4.5. Baptist Faith and Message 2000 (`TheoLib.Profiles.BFM` — `BFM III`)

```lean
structure BFMOriginalSinProfile {O : Ontology.{u}}
    (M : OriginalSinModel.{u} O) (D : OriginalSinProfileData.{u} O) : Prop where
  sharedCore : SharedOriginalSinCore M
  transgressionAndCondemnationAtOnset :
    ∀ p, NonExemptPostFallHuman M p → D.isCapableOfMoralAction p →
      D.transgressesAtMoralOnset p ∧ D.entersCondemnationAtMoralOnset p

def NoInfantCondemnationBeforeCapacity {O : Ontology.{u}}
    (M : OriginalSinModel O) (D : OriginalSinProfileData O) : Prop :=
    ∀ p, NonExemptPostFallHuman M p → D.isInfant p → ¬ D.isCapableOfMoralAction p →
      ¬ D.underCondemnation p
```

- **R7:** `bfm_distinguishes_incapable_infant_from_moral_transgressor` — sob `NoInfantCondemnationBeforeCapacity`, dados `inf` (infante incapaz de ação moral) e `adult` (capaz de ação moral), ambos pós-queda não isentos, conclui `¬ D.underCondemnation inf ∧ D.entersCondemnationAtMoralOnset adult`.

---

## 5. Comparações formais (`TheoLib.Profiles.Comparison.OriginalSin`, resultados `R8`–`R11`)

Namespace: `TheoLib.Profiles.Comparison`.

| # | Nome | Testemunha explícita | Conclusão |
|---|---|---|---|
| **R8** | `westminster_and_wesleyan_incompatible_on_unregenerate_prevenient_grace` | `GraceAbilityImpliesNaturalAbility` e `∃ p, NonExemptPostFallHuman M p ∧ ¬ D.isRegenerate p ∧ D.hasPrevenientEnablingGrace p` | `¬ (WestminsterOriginalSinProfile M D ∧ WesleyanOriginalSinProfile M D)` |
| **R9** | `augsburg_and_bfm_incompatible_on_unreborn_incapable_infant` | `NoInfantCondemnationBeforeCapacity` e `∃ p, NonExemptPostFallHuman M p ∧ D.isInfant p ∧ ¬ D.isCapableOfMoralAction p ∧ ¬ D.isBaptizedAndReborn p` | `¬ (AugsburgOriginalSinProfile M D ∧ BFMOriginalSinProfile M D)` |
| **R10** | `anglican_and_bfm_distinguish_desert_from_status` | Perfil anglicano, premissa adicional sobre infantes e infante no escopo sem capacidade moral | `D.deservesCondemnation p ∧ ¬ D.underCondemnation p` |
| **R11** | `westminster_and_anglican_incompatible_on_unregenerate_prevenient_grace` | `GraceAbilityImpliesNaturalAbility` e `∃ p, NonExemptPostFallHuman M p ∧ ¬ D.isRegenerate p ∧ D.hasPrevenientEnablingGrace p` | `¬ (WestminsterOriginalSinProfile M D ∧ ArticlesIXToXProfile M D)` |

---

## 6. Controles semânticos exigidos (`tests/OriginalSinProfiles.lean`)

Modelos construtivos, sem axiomas e com testemunhas explícitas:

| # | Controle | Resultado exigido |
|---|---|---|
| 1 | Compatibilidade individual dos 5 perfis | Cinco modelos positivos distintos compatíveis com `SharedOriginalSinCore` + `IncarnationConfession`/`isSinless`, aplicando **R1–R7** |
| 2 | Três incompatibilidades condicionais e uma coexistência | Aplicar **R8**, **R9**, **R10** e **R11** em testemunhas concretas não vazias |
| 3 | Indispensabilidade das testemunhas em **R8–R11** | Modelos sem testemunha divergente nos quais os respectivos pares coexistem vacuamente |
| 4 | Omissão editorial em `UMC VII` | Modelo onde `WesleyanOriginalSinProfile` vale com regenerado tendo `¬ D.concupiscenceIsProperlySin`, refutando `Westminster`, `Augsburg` e `ArticlesIXToX` |
| 5 | Justiça civil em `AC XVIII` | Modelo luterano válido com `D.hasTotalSpiritualInability p ∧ D.retainsCivilRighteousness p` |
| 6 | Infantes eleitos em `WCF X.3` | Modelo Westminster válido com infante eleito salvo e infante não eleito não salvo (sem forçar universalismo) |
| 7 | Silêncio aberto de `AG 2025 §4` | `SharedOriginalSinCore` coexiste com atribuições divergentes dos quatro eixos sem forçar adesão a nenhum dos 5 perfis |
| 8 | Exceção cristológica explícita | `C.christ = T.son` permanece isento (`isExemptFromPostFallSinScope` e `isSinless`) em todos os modelos dos 5 perfis |
| 9 | Universos independentes | Instanciação em `Ontology.{1}` / `OriginalSinProfileData.{1}` |
| 10 | Auditorias de axiomas | `#guard_msgs in #print axioms` em **R1–R11** e todos os teoremas de controle exigindo **zero axiomas** |

---

## 7. Fronteiras, validação no WSL e fechamento (pós-Portão 2)

1. `tests/OriginalSinProfilesImports.lean`: verifica as declarações públicas dos 7 novos módulos e ausência de `TheologyProper`, `Prolegomena`, `Examples`, `Legacy` e perfis não relacionados (`BaptismContext`, `Canon`).
2. Comandos WSL após aprovação do **Portão 2** (reaproveitando o symlink `.lake` dedicado `~/.cache/theolib-wsl/pecado-original`):
   - `lake build --wfail` dos 7 novos módulos;
   - `lake env lean -DwarningAsError=true tests/OriginalSinProfiles.lean`;
   - `lake env lean -DwarningAsError=true tests/OriginalSinProfilesImports.lean`;
   - `lake build --wfail TheoLib theolib`.
3. Criar `docs/antropologia/perfis-pecado-original-resultados.md` e executar o **checkpoint obrigatório de fechamento (`AGENTS.md`)** propondo a integração completa do recorte `recorte/pecado-original` (commit `6381dc8` + perfis) na `main` (commit, rebase, atualização dos arquivos compartilhados, revalidação no WSL, limpeza do worktree e atualização do Obsidian).
