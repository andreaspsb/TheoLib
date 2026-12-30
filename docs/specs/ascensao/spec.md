# Contrato proposto: Cristologia — Ascensão

**Revisão aprovada após os contramodelos.** A ponte recebe também o instante da morte. A composição da continuidade é uma hipótese local sobre o corpo do mesmo Cristo nos três momentos. `ascension_chronology_and_body` deriva a distinção par a par, a precedência entre morte e ascensão, a ressurreição no terceiro dia e a continuidade corporal entre os extremos.

Data: 25 de dezembro de 2026.

**Estado:** revisão bíblica e confessional aprovada no **Portão 1** ([revisao-ascensao.md](../../cristologia/revisao-ascensao.md)) e contrato aprovado no **Portão 2** pelo usuário em 25/12/2026. Dois módulos Lean, duas fronteiras de importação e controles implementados e validados no WSL sem avisos e sem axiomas nas provas auditadas; resultados e limites em [ascensao-resultados.md](../../cristologia/ascensao-resultados.md). Recorte isolado em `..\TheoLib-ascensao` (`recorte/ascensao`); `TheoLib/Core/*`, `Incarnation.lean`, `Resurrection.lean`, perfis de *communicatio idiomatum* e arquivos compartilhados permanecem inalterados; sem atualização do Obsidian e sem commit ou push.

## 1. Objetivo e requisitos

Formalizar a candidata delimitada de **Ascensão** (ascensão corporal ao céu e sessão/exaltação celestial à direita de Deus com domínio sobre todos os poderes, em continuidade pessoal e corporal com o mesmo Filho encarnado e corporalmente ressuscitado), reutilizando `TheoLib.Core.Temporal` (`TemporalModel`, `StateModel`, `RespectsExistence`, `Exclusive`, `moments_ne_of_distinct_states`), `TheoLib.Christology.Incarnation` (`IncarnationConfession`) e `TheoLib.Christology.Resurrection` (`ResurrectionModel`, `ResurrectionConfession`, `death_and_resurrection_moments_distinct`), sem alterá-los.

| ID | Requisito |
|---|---|
| ASC1 | Manter proveniência e significados próprios para `PB-ASC1` (Lucas 24:50–51), `PB-ASC2` (Atos 1:9–11), `PB-ASC3` (Efésios 1:20–22), `PB-ASC4` (1Pedro 3:22) e `PB-ASC5` (Hebreus 1:3) |
| ASC2 | Separar premissas bíblicas interpretadas (`TheoLib.Scripture.Ascension`), modelos reutilizados (`TemporalModel`, `StateModel`, `ResurrectionModel`, `ResurrectionConfession`), vocabulário explícito da ascensão (`AscensionModel`), ponte bíblica (`AscensionBridge`) e hipóteses estruturais explícitas (`ResurrectionConfession`, `R.deadBuriedState ≠ A.ascendedExaltedState`, `R.bodilyRisenState ≠ A.ascendedExaltedState`), sem circularidade |
| ASC3 | Derivar `tDead ≠ tRisen ∧ tRisen ≠ tAscended ∧ tDead ≠ tAscended` construtivamente sob `SM.Exclusive` (reutilizando `death_and_resurrection_moments_distinct` e `SM.moments_ne_of_distinct_states`) e `TM.existsAt T.son tDead ∧ TM.existsAt T.son tRisen ∧ TM.existsAt T.son tAscended` sob `SM.RespectsExistence`, sem impor linearidade temporal global nem persistência automática |
| ASC4 | Exigir explicitamente ascensão **corporal** ao céu (`R.isBodilyState A.ascendedExaltedState`, `A.isAscendedToHeaven A.ascendedExaltedState`), **continuidade corporal** desde a ressurreição (`R.sameBodyAcross C.christ tRisen tAscended`), **sessão/exaltação à direita de Deus** (`A.isExaltedAtRightHand A.ascendedExaltedState`) e **domínio cósmico sobre poderes** (`A.hasCosmicDominion C.christ tAscended`), transferidos a `T.son` via `hRes.incarnation.samePersonAsSon` |
| ASC5 | Preservar fronteiras semânticas: não acoplar mediação, intercessão sacerdotal, reconciliação, expiação/purificação dos pecados, eclesiologia (Ef 1:22), ação santificadora pelo Espírito (Augsburgo III §5) nem retorno escatológico/juízo (*parousia*); manter neutralidade espacial (sem impor circunscrição local exclusiva nem ubiquidade corporal) e independência frente a `PB-ASC6` (Atos 3:21) e `PB-ASC7` (Efésios 4:10), respeitando integralmente os perfis de *communicatio idiomatum* já integrados sem reabri-los nem importá-los no módulo compartilhado |
| ASC6 | Não alterar `TheoLib/Core/*`, `Incarnation.lean`, `Resurrection.lean`, `Profiles/*` nem arquivos compartilhados durante o recorte isolado |
| ASC7 | Níveis de universo independentes (`u` para contexto bíblico, `v` para `Ontology`, `w` para `Moment`, `z` para `State`) |
| ASC8 | Provas 100% construtivas e zero axiomas nas auditorias (`#print axioms` sem `sorryAx`, `Classical.choice`, `propext`, `Quot.sound`) |

Fontes, citações, notas textuais confessionais (Artigos anglicanos IV, Artigos metodistas III, Confissão EUB II e Constituição AG 2025 art. V §3.f) e limites são reaproveitados de [revisao-ascensao.md](../../cristologia/revisao-ascensao.md). Não há nova pesquisa documental neste desenho.

## 2. Organização, importações e isolamento paralelo

Após aprovação própria deste contrato no **Portão 2**, serão criados apenas arquivos pertencentes a este subtema no worktree `..\TheoLib-ascensao` (`recorte/ascensao`):

| Arquivo | Responsabilidade e importações diretas |
|---|---|
| `TheoLib/Scripture/Ascension.lean` | Cadastro bíblico interpretado (`PB-ASC1`–`PB-ASC5`), premissas e exposição; importa **somente** `TheoLib.Core.Scripture` |
| `TheoLib/Christology/Ascension.lean` | `AscensionModel`, `AscensionConfession`, `AscensionBridge` e resultados públicos 2–5; importa **somente** `TheoLib.Christology.Resurrection` e `TheoLib.Scripture.Ascension` (reutilizando `TemporalModel`/`StateModel`, `IncarnationConfession` e `ResurrectionConfession` sem alterá-los) |
| `tests/Ascension.lean` | Controles semânticos, contramodelos e auditorias de axiomas |
| `tests/AscensionScriptureImports.lean` | Fronteira de importação do módulo bíblico |
| `tests/AscensionImports.lean` | Fronteira de importação do módulo cristológico |
| `docs/cristologia/ascensao-resultados.md` | Fichas de resultados e validação no WSL (pós-implementação) |

Agregadores (`TheoLib/Scripture.lean`, `TheoLib/Christology.lean`, `TheoLib.lean`, `TheoLib/Basic.lean`), workflow CI e documentos compartilhados (`docs/plano-longo-prazo.md`, `docs/README.md`, `docs/implementation_plan.md`, `docs/fundamentos/matriz-confessional.md`, Obsidian) ficam reservados para a integração na `main`.

## 3. Dados bíblicos interpretados (`TheoLib.Scripture.Ascension`)

Namespace: `TheoLib.Scripture.Ascension`.

```lean
universe u

structure AscensionBiblicalContext where
  Subject : Type u
  liftedUpToHeaven : Subject → Prop
  visiblyTakenUpToHeaven : Subject → Prop
  seatedAtRightHandInHeavenlies : Subject → Prop
  allThingsUnderFeet : Subject → Prop
  goneToHeavenAtRightHand : Subject → Prop
  angelsAndPowersSubordinated : Subject → Prop
  sonSeatedAtRightHandOfMajesty : Subject → Prop
  christ : Subject

inductive Claim where
  | luke245051LiftedUpToHeaven
  | acts1911VisiblyTakenUp
  | eph12022SeatedAndPowersSubjected
  | firstPet322GoneToHeavenAndPowersSubordinated
  | heb13SeatedAtRightHandOfMajesty
```

Definir `scripture (C : AscensionBiblicalContext.{u}) : ScriptureModel.{0}` (`affirmed := fun _ => True`):

| Identificador | Significado em `scripture C` | Proveniência |
|---|---|---|
| `.luke245051LiftedUpToHeaven` | `C.liftedUpToHeaven C.christ` | `PB-ASC1`, Lucas 24:50–51 |
| `.acts1911VisiblyTakenUp` | `C.visiblyTakenUpToHeaven C.christ` | `PB-ASC2`, Atos 1:9–11 |
| `.eph12022SeatedAndPowersSubjected` | `C.seatedAtRightHandInHeavenlies C.christ ∧ C.allThingsUnderFeet C.christ` | `PB-ASC3`, Efésios 1:20–22 |
| `.firstPet322GoneToHeavenAndPowersSubordinated` | `C.goneToHeavenAtRightHand C.christ ∧ C.angelsAndPowersSubordinated C.christ` | `PB-ASC4`, 1Pedro 3:22 |
| `.heb13SeatedAtRightHandOfMajesty` | `C.sonSeatedAtRightHandOfMajesty C.christ` | `PB-ASC5`, Hebreus 1:3 |

- `AscensionPremises (C : AscensionBiblicalContext.{u}) : Prop` — registro com um campo por `Claim`.
- **Resultado público 1:** `ascension_claim_holds (C : AscensionBiblicalContext.{u}) (hPremises : AscensionPremises C) (claim : Claim) : (scripture C).meaning claim`.
- **Limites preservados:** `PB-ASC6` (Atos 3:21) e `PB-ASC7` (Efésios 4:10) permanecem limites documentais sem predicado harmonizador.

## 4. Vocabulário explícito da Ascensão (`TheoLib.Christology`)

```lean
universe u v w z

structure AscensionModel {O : Ontology.{v}}
    (TM : TemporalModel.{v, w} O) (SM : StateModel.{v, w, z} TM) where
  ascendedExaltedState : SM.State
  isAscendedToHeaven : SM.State → Prop
  isExaltedAtRightHand : SM.State → Prop
  hasCosmicDominion : O.Person → TM.Moment → Prop

structure AscensionConfession {O : Ontology.{v}}
    (M : IncarnationModel O) (T : TrinityContext O) (C : ChristologyContext O)
    (TM : TemporalModel.{v, w} O) (SM : StateModel.{v, w, z} TM)
    (R : ResurrectionModel TM SM) (A : AscensionModel TM SM)
    (tDead tRisen tAscended : TM.Moment) : Prop where
  resurrection : ResurrectionConfession M T C TM SM R tDead tRisen
  distinctFromDead : R.deadBuriedState ≠ A.ascendedExaltedState
  distinctFromRisen : R.bodilyRisenState ≠ A.ascendedExaltedState
  ascendedAt : SM.stateAt C.christ tAscended A.ascendedExaltedState
  precedesAfterResurrection : R.precedes tRisen tAscended
  bodilyAscended : R.isBodilyState A.ascendedExaltedState
  composeContinuity :
    R.sameBodyAcross C.christ tDead tRisen →
    R.sameBodyAcross C.christ tRisen tAscended →
    R.sameBodyAcross C.christ tDead tAscended
  bodilyContinuityFromResurrection : R.sameBodyAcross C.christ tRisen tAscended
  ascendedToHeaven : A.isAscendedToHeaven A.ascendedExaltedState
  exaltedAtRightHand : A.isExaltedAtRightHand A.ascendedExaltedState
  cosmicDominion : A.hasCosmicDominion C.christ tAscended
```

## 5. Ponte bíblica e resultados públicos (`TheoLib.Christology`)

```lean
structure AscensionBridge
    (B : TheoLib.Scripture.Ascension.AscensionBiblicalContext.{u})
    {O : Ontology.{v}} (C : ChristologyContext O)
    (TM : TemporalModel.{v, w} O) (SM : StateModel.{v, w, z} TM)
    (R : ResurrectionModel TM SM) (A : AscensionModel TM SM)
    (tDead tRisen tAscended : TM.Moment) : Prop where
  liftedUpToAscendedStateAndPrecedes :
    B.liftedUpToHeaven B.christ →
      SM.stateAt C.christ tAscended A.ascendedExaltedState ∧ R.precedes tRisen tAscended
  composeContinuity :
    R.sameBodyAcross C.christ tDead tRisen →
    R.sameBodyAcross C.christ tRisen tAscended →
    R.sameBodyAcross C.christ tDead tAscended
  visiblyTakenUpToBodilyContinuity :
    B.visiblyTakenUpToHeaven B.christ →
      R.isBodilyState A.ascendedExaltedState ∧ R.sameBodyAcross C.christ tRisen tAscended
  goneToHeavenToAscendedPredicate :
    B.goneToHeavenAtRightHand B.christ →
      A.isAscendedToHeaven A.ascendedExaltedState
  seatedInHeavenliesAndMajestyToExalted :
    B.seatedAtRightHandInHeavenlies B.christ →
    B.sonSeatedAtRightHandOfMajesty B.christ →
      A.isExaltedAtRightHand A.ascendedExaltedState
  powersSubordinatedToCosmicDominion :
    B.allThingsUnderFeet B.christ →
    B.angelsAndPowersSubordinated B.christ →
      A.hasCosmicDominion C.christ tAscended
```

`hRes : ResurrectionConfession M T C TM SM R tDead tRisen`, `hDistinctDead : R.deadBuriedState ≠ A.ascendedExaltedState` e `hDistinctRisen : R.bodilyRisenState ≠ A.ascendedExaltedState` entram como **hipóteses estruturais explícitas** (não escondidas em `AscensionBridge`).

### Resultados públicos (além do resultado 1 em `TheoLib.Scripture.Ascension`)

| # | Nome | Hipóteses principais | Conclusão |
|---|---|---|---|
| 2 | `ascension_confession_of_scripture` | `hPremises : AscensionPremises B`, `hBridge : AscensionBridge B C TM SM R A tDead tRisen tAscended`, `hRes : ResurrectionConfession M T C TM SM R tDead tRisen`, `hDistinctDead : R.deadBuriedState ≠ A.ascendedExaltedState`, `hDistinctRisen : R.bodilyRisenState ≠ A.ascendedExaltedState` | `AscensionConfession M T C TM SM R A tDead tRisen tAscended` (usa efetivamente todos os campos de `PB-ASC1`–`PB-ASC5`) |
| 3 | `resurrection_and_ascension_moments_distinct` | `hAsc : AscensionConfession ...`, `hExclusive : SM.Exclusive` | `tDead ≠ tRisen ∧ tRisen ≠ tAscended ∧ tDead ≠ tAscended` (reutilizando `death_and_resurrection_moments_distinct` e `SM.moments_ne_of_distinct_states`) |
| 4 | `son_ascended_and_exalted_bodily` | `hAsc : AscensionConfession ...` | `SM.stateAt T.son tAscended A.ascendedExaltedState ∧ R.sameBodyAcross T.son tRisen tAscended ∧ A.hasCosmicDominion T.son tAscended` (via `hAsc.resurrection.incarnation.samePersonAsSon`) |
| 5 | `son_exists_at_death_resurrection_and_ascension` | `hAsc : AscensionConfession ...`, `hRespects : SM.RespectsExistence` | `TM.existsAt T.son tDead ∧ TM.existsAt T.son tRisen ∧ TM.existsAt T.son tAscended` |

## 6. Fidelidade do contexto e limites semânticos

- `SM.Exclusive` e `SM.RespectsExistence` são verificados nas instâncias positivas dos testes e recebidos explicitamente nos resultados 3 e 5, sem virarem leis globais embutidas em `TemporalModel`.
- A formalização não acopla mediação, intercessão sacerdotal, reconciliação, expiação/purificação dos pecados, eclesiologia (Ef 1:22), ação santificadora pelo Espírito (Augsburgo III §5) nem retorno escatológico/juízo final (*parousia*).
- O contrato mantém neutralidade espacial (sem impor circunscrição local exclusiva nem ubiquidade corporal) e independência frente a `PB-ASC6` (Atos 3:21) e `PB-ASC7` (Efésios 4:10), respeitando integralmente os perfis de *communicatio idiomatum* já integrados (sem reabri-los nem importá-los no módulo compartilhado).

## 7. Controles semânticos exigidos (`tests/Ascension.lean`)

Os testes devem usar modelos construtivos cobrindo os 12 grupos abaixo:

| # | Controle | Resultado esperado |
|---|---|---|
| 1 | Cadastro bíblico | `claims_distinct`, `attributed` e exposição individual de `PB-ASC1`–`PB-ASC5` via resultado 1 |
| 2 | Modelo positivo fiel | `SM.Exclusive`, `SM.RespectsExistence`, `IncarnationConfession`, `ResurrectionConfession`, `AscensionPremises`, `AscensionBridge`, aplicando resultados 2–5 |
| 3 | Indispensabilidade de `PB-ASC1`–`PB-ASC5` | Cinco contramodelos retirando individualmente cada premissa e refutando `AscensionPremises` |
| 4 | Ascensão desencarnada/simbólica rejeitada | `¬ R.isBodilyState A.ascendedExaltedState` refuta `AscensionConfession` |
| 5 | Ruptura de continuidade corporal rejeitada | `¬ R.sameBodyAcross C.christ tRisen tAscended` refuta `AscensionConfession` |
| 6 | Colapso de estados rejeitado | `R.bodilyRisenState = A.ascendedExaltedState` e `R.deadBuriedState = A.ascendedExaltedState` refutam `AscensionConfession` |
| 7 | Ordem e composição | Rejeitar colapso temporal, ciclo e ruptura corporal entre os extremos mesmo com as duas ligações adjacentes |
| 8 | Independência de mediação, intercessão sacerdotal e expiação | Predicados auxiliares apenas nos testes verdadeiros ou falsos sob o mesmo `AscensionConfession` |
| 9 | Independência de presença/localização espacial e de `PB-ASC6`/`PB-ASC7` | Predicados auxiliares apenas nos testes para circunscrição local, ubiquidade corporal, Atos 3:21 e Efésios 4:10 verdadeiros ou falsos sob o mesmo `AscensionConfession` |
| 10 | Independência escatológica (*parousia* / juízo final) | Predicado auxiliar apenas nos testes verdadeiro ou falso sob o mesmo `AscensionConfession` |
| 11 | Universos independentes | `u = 1`, `v = 0`, `w = 0`, `z = 1` (com `ULift`) |
| 12 | Auditorias de axiomas | `#guard_msgs in #print axioms` para os 5 resultados públicos e todos os teoremas de controle, exigindo ausência total de axiomas |

## 8. Fronteiras, validação no WSL e integração futura

- `tests/AscensionScriptureImports.lean`: importa apenas `TheoLib.Scripture.Ascension`; confirma suas 5 declarações públicas e ausência de `Ontology`, `TemporalModel`, `ResurrectionConfession`, `AscensionConfession`, `TheologyProper`, `Prolegomena`, `Profiles` e `Legacy`.
- `tests/AscensionImports.lean`: importa apenas `TheoLib.Christology.Ascension`; confirma suas declarações públicas e ausência de `TheologyProper`, `Prolegomena`, `Profiles`, `Examples` e `Legacy`.
- Comandos WSL após aprovação do **Portão 2** (symlink dedicado `~/.cache/theolib-wsl/ascensao`, mantendo `git` no Windows e `lake` no WSL):

```bash
cd '/mnt/c/Users/andre/Repositórios Git/TheoLib-ascensao' && \
lake build --wfail TheoLib.Scripture.Ascension TheoLib.Christology.Ascension && \
lake env lean -DwarningAsError=true tests/Ascension.lean && \
lake env lean -DwarningAsError=true tests/AscensionScriptureImports.lean && \
lake env lean -DwarningAsError=true tests/AscensionImports.lean
```

- **Checkpoint de fechamento e integração futura na `main`:** ao concluir implementação, validação no WSL e `docs/cristologia/ascensao-resultados.md`, sinalizar explicitamente o fechamento do recorte e propor a integração na `main` (rebase, arquivos compartilhados, agregadores Lean, CI, revalidação, limpeza do worktree e atualização do Obsidian) antes de iniciar qualquer próximo tema.

## 9. Critérios de aceite e parada no Portão 2

O aceite da futura implementação exigirá os 5 resultados públicos, os 12 grupos de controles e fronteiras, build/testes sem avisos no WSL, nenhuma alteração em `TheoLib/Core/*` ou nos módulos anteriores e zero axiomas nas provas auditadas.

**Parada explícita no Portão 2:** este contrato aguarda aprovação própria do usuário antes da configuração do `.lake` no WSL e da implementação em Lean.
