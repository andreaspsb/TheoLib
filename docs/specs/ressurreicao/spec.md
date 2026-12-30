# Contrato proposto: Cristologia — Ressurreição corporal (C4)

**Revisão aprovada após os contramodelos.** A confissão preserva o terceiro dia de 1Co 15.4 mediante `onThirdDay`, com contagem inclusiva fornecida pelo modelo. A ponte transmite essa informação junto com a precedência. A ordem local é irreflexiva e transitiva. O resultado anterior com `Exclusive` segue disponível por compatibilidade.

Data: 25 de dezembro de 2026.

**Estado:** revisão bíblica e confessional aprovada no Portão 1 ([revisao-ressurreicao.md](../../cristologia/revisao-ressurreicao.md)) e contrato aprovado no Portão 2 pelo usuário em 25/12/2026. Dois módulos Lean, fronteiras e controles implementados e validados no WSL sem avisos e sem axiomas nas provas auditadas; resultados e limites em [ressurreicao-resultados.md](../../cristologia/ressurreicao-resultados.md). Recorte isolado em `recorte/encarnacao`; `TheoLib/Core/*` e módulos já validados permanecem inalterados; sem alteração de arquivos compartilhados, sem atualização do Obsidian e sem commit ou push.

## 1. Objetivo e requisitos

Formalizar a candidata delimitada de **C4** (morte real, sepultamento e ressurreição corporal verdadeira do mesmo Filho encarnado, com continuidade pessoal e corporal), reutilizando `TheoLib.Core.Temporal` (`TemporalModel`, `StateModel`, `RespectsExistence`, `Exclusive`, `moments_ne_of_distinct_states`) e `TheoLib.Christology.Incarnation` (`IncarnationConfession`), sem alterá-los.

| ID | Requisito |
|---|---|
| RES1 | Manter proveniência e significados próprios para `PB-RES1` (1Coríntios 15:3–4), `PB-RES2` (Lucas 24:39) e `PB-RES3` (João 20:27) |
| RES2 | Separar premissas bíblicas interpretadas, modelo temporal/de estados (`TemporalModel`, `StateModel`), vocabulário explícito da ressurreição (`ResurrectionModel`), ponte bíblica (`ResurrectionBridge`) e hipóteses estruturais (`IncarnationConfession`, `deadBuriedState ≠ bodilyRisenState`), sem circularidade |
| RES3 | Derivar `tDead ≠ tRisen` construtivamente via `SM.moments_ne_of_distinct_states` sob `SM.Exclusive`, e `TM.existsAt T.son tDead ∧ TM.existsAt T.son tRisen` sob `SM.RespectsExistence`, sem impor linearidade temporal global nem persistência automática |
| RES4 | Exigir explicitamente ressurreição **corporal** (`isBodilyState`) e **continuidade corporal** (`sameBodyAcross`) no mesmo sujeito encarnado `C.christ` (e `T.son` via `samePersonAsSon`), excluindo leituras meramente simbólicas/docéticas ou substituição por outro corpo |
| RES5 | Preservar a separação soteriológica (não acoplar aceitação da expiação, justificação ou necessidade para o evangelho) e deixar fora do núcleo comum *descensus ad inferos*, ubiquidade corporal pós-ascensão e harmonizações de `PB-RES4` (1Coríntios 15:44) e `PB-RES5` (João 20:26) |
| RES6 | Não alterar `TheoLib/Core/*`, `Incarnation.lean`, `CommunicatioIdiomatum.lean` nem arquivos compartilhados durante o recorte isolado |
| RES7 | Níveis de universo independentes (`u` para contexto bíblico, `v` para `Ontology`, `w` para `Moment`, `z` para `State`) |
| RES8 | Provas 100% construtivas e zero axiomas nas auditorias (`#print axioms` sem `sorryAx`, `Classical.choice`, `propext`, `Quot.sound`) |

Fontes, citações, nota textual sobre Artigos metodistas III e limites são reaproveitados de [revisao-ressurreicao.md](../../cristologia/revisao-ressurreicao.md). Não há nova pesquisa documental neste desenho.

## 2. Organização, importações e isolamento paralelo

Após aprovação própria deste contrato no Portão 2, serão criados apenas arquivos pertencentes a este subtema no recorte:

| Arquivo | Responsabilidade e importações diretas |
|---|---|
| `TheoLib/Scripture/Resurrection.lean` | Cadastro bíblico interpretado (`PB-RES1`–`PB-RES3`), premissas e exposição; importa **somente** `TheoLib.Core.Scripture` |
| `TheoLib/Christology/Resurrection.lean` | `ResurrectionModel`, `ResurrectionConfession`, `ResurrectionBridge` e resultados públicos 2–5; importa **somente** `TheoLib.Core.Temporal`, `TheoLib.Christology.Incarnation` e `TheoLib.Scripture.Resurrection` |
| `tests/Resurrection.lean` | Controles semânticos, contramodelos e auditorias de axiomas |
| `tests/ResurrectionScriptureImports.lean` | Fronteira de importação do módulo bíblico |
| `tests/ResurrectionImports.lean` | Fronteira de importação do módulo cristológico |
| `docs/cristologia/ressurreicao-resultados.md` | Fichas de resultados e validação no WSL (pós-implementação) |

Agregadores (`TheoLib/Scripture.lean`, `TheoLib/Christology.lean`, `TheoLib.lean`, `TheoLib/Basic.lean`), workflow CI e documentos compartilhados (`docs/plano-longo-prazo.md`, `docs/README.md`, `docs/fundamentos/matriz-confessional.md`, Obsidian) ficam reservados para a integração na `main`.

## 3. Dados bíblicos interpretados (`TheoLib.Scripture.Resurrection`)

Namespace: `TheoLib.Scripture.Resurrection`.

```lean
universe u

structure ResurrectionBiblicalContext where
  Subject : Type u
  diedAndBuried : Subject → Prop
  roseThirdDay : Subject → Prop
  fleshAndBonesRisen : Subject → Prop
  bearsCrucifixionMarks : Subject → Prop
  christ : Subject

inductive Claim where
  | firstCor1534DiedBuriedRose
  | luke2439FleshAndBones
  | john2027CrucifixionMarks
```

Definir `scripture (C : ResurrectionBiblicalContext.{u}) : ScriptureModel.{0}` (`affirmed := fun _ => True`):

| Identificador | Significado em `scripture C` | Proveniência |
|---|---|---|
| `.firstCor1534DiedBuriedRose` | `C.diedAndBuried C.christ ∧ C.roseThirdDay C.christ` | `PB-RES1`, 1Coríntios 15:3–4 |
| `.luke2439FleshAndBones` | `C.fleshAndBonesRisen C.christ` | `PB-RES2`, Lucas 24:39 |
| `.john2027CrucifixionMarks` | `C.bearsCrucifixionMarks C.christ` | `PB-RES3`, João 20:27 |

- `ResurrectionPremises (C : ResurrectionBiblicalContext.{u}) : Prop` — registro com um campo por `Claim`.
- **Resultado público 1:** `resurrection_claim_holds (C : ResurrectionBiblicalContext.{u}) (hPremises : ResurrectionPremises C) (claim : Claim) : (scripture C).meaning claim`.
- **Limites preservados:** `PB-RES4` (1Coríntios 15:44) e `PB-RES5` (João 20:26) permanecem limites documentais sem predicado harmonizador.

## 4. Vocabulário explícito da Ressurreição (`TheoLib.Christology`)

```lean
universe u v w z

structure ResurrectionModel {O : Ontology.{v}}
    (TM : TemporalModel.{v, w} O) (SM : StateModel.{v, w, z} TM) where
  deadBuriedState : SM.State
  bodilyRisenState : SM.State
  precedes : TM.Moment → TM.Moment → Prop
  onThirdDay : TM.Moment → TM.Moment → Prop
  isBodilyState : SM.State → Prop
  sameBodyAcross : O.Person → TM.Moment → TM.Moment → Prop

structure StrictChronology {O : Ontology.{v}} {TM : TemporalModel.{v, w} O}
    {SM : StateModel.{v, w, z} TM} (R : ResurrectionModel TM SM) : Prop where
  irrefl : ∀ t, ¬ R.precedes t t
  trans : ∀ a b c, R.precedes a b → R.precedes b c → R.precedes a c

structure ResurrectionConfession {O : Ontology.{v}}
    (M : IncarnationModel O) (T : TrinityContext O) (C : ChristologyContext O)
    (TM : TemporalModel.{v, w} O) (SM : StateModel.{v, w, z} TM)
    (R : ResurrectionModel TM SM)
    (tDead tRisen : TM.Moment) : Prop where
  incarnation : IncarnationConfession O M T C
  distinctStates : R.deadBuriedState ≠ R.bodilyRisenState
  deadAt : SM.stateAt C.christ tDead R.deadBuriedState
  risenAt : SM.stateAt C.christ tRisen R.bodilyRisenState
  chronology : StrictChronology R
  thirdDay : R.onThirdDay tDead tRisen
  precedes : R.precedes tDead tRisen
  bodilyRisen : R.isBodilyState R.bodilyRisenState
  bodilyContinuity : R.sameBodyAcross C.christ tDead tRisen
```

## 5. Ponte bíblica e resultados públicos (`TheoLib.Christology`)

```lean
structure ResurrectionBridge
    (B : TheoLib.Scripture.Resurrection.ResurrectionBiblicalContext.{u})
    {O : Ontology.{v}} (C : ChristologyContext O)
    (TM : TemporalModel.{v, w} O) (SM : StateModel.{v, w, z} TM)
    (R : ResurrectionModel TM SM)
    (tDead tRisen : TM.Moment) : Prop where
  diedBuriedToDeadState :
    B.diedAndBuried B.christ →
      SM.stateAt C.christ tDead R.deadBuriedState
  chronology : StrictChronology R
  roseThirdDayToRisenAndPrecedes :
    B.roseThirdDay B.christ →
      SM.stateAt C.christ tRisen R.bodilyRisenState ∧ R.precedes tDead tRisen ∧
        R.onThirdDay tDead tRisen
  fleshAndBonesToBodily :
    B.fleshAndBonesRisen B.christ →
      R.isBodilyState R.bodilyRisenState
  marksToBodilyContinuity :
    B.bearsCrucifixionMarks B.christ →
      R.sameBodyAcross C.christ tDead tRisen
```

`hIncarnation` e `hDistinctStates` entram como **hipóteses estruturais explícitas** (não escondidas em `ResurrectionBridge`).

### Resultados públicos (além do resultado 1 em `TheoLib.Scripture.Resurrection`)

| # | Nome | Hipóteses principais | Conclusão |
|---|---|---|---|
| 2 | `resurrection_confession_of_scripture` | `hPremises : ResurrectionPremises B`, `hBridge : ResurrectionBridge B C TM SM R tDead tRisen`, `hIncarnation : IncarnationConfession O M T C`, `hDistinctStates : R.deadBuriedState ≠ R.bodilyRisenState` | `ResurrectionConfession M T C TM SM R tDead tRisen` (usa efetivamente `PB-RES1`, `PB-RES2`, `PB-RES3`) |
| 3 | `death_and_resurrection_moments_distinct` | `hRes : ResurrectionConfession ...`, `hExclusive : SM.Exclusive` | `tDead ≠ tRisen` (via `SM.moments_ne_of_distinct_states`) |
| 4 | `son_died_and_rose_bodily` | `hRes : ResurrectionConfession ...` | `SM.stateAt T.son tDead R.deadBuriedState ∧ SM.stateAt T.son tRisen R.bodilyRisenState ∧ R.sameBodyAcross T.son tDead tRisen` (via `hRes.incarnation.samePersonAsSon`) |
| 5 | `son_exists_at_death_and_resurrection` | `hRes : ResurrectionConfession ...`, `hRespects : SM.RespectsExistence` | `TM.existsAt T.son tDead ∧ TM.existsAt T.son tRisen` |

## 6. Fidelidade do contexto e limites semânticos

- `SM.Exclusive` e `SM.RespectsExistence` são verificados nas instâncias positivas dos testes e recebidos explicitamente nos resultados 3 e 5, sem virarem leis globais embutidas em `TemporalModel`.
- A formalização não acopla conclusões soteriológicas adicionais (expiação, justificação), não trata *descensus ad inferos* ou ubiquidade pós-ascensão e não impõe harmonização única para `PB-RES4` (1Coríntios 15:44) e `PB-RES5` (João 20:26).

## 7. Controles semânticos exigidos (`tests/Resurrection.lean`)

Os testes devem usar modelos construtivos cobrindo os 11 grupos abaixo:

| # | Controle | Resultado esperado |
|---|---|---|
| 1 | Cadastro bíblico | `claims_distinct`, `attributed` e exposição individual de `PB-RES1`–`PB-RES3` via resultado 1 |
| 2 | Modelo positivo fiel | `SM.Exclusive`, `SM.RespectsExistence`, `IncarnationConfession`, `ResurrectionPremises`, `ResurrectionBridge`, aplicando resultados 2–5 |
| 3 | Indispensabilidade de `PB-RES1`–`PB-RES3` | Três contramodelos retirando individualmente cada premissa e refutando `ResurrectionPremises` |
| 4 | Leitura simbólica/docética rejeitada | `¬ R.isBodilyState R.bodilyRisenState` refuta `ResurrectionConfession` |
| 5 | Substituição de corpo rejeitada | `¬ R.sameBodyAcross C.christ tDead tRisen` refuta `ResurrectionConfession` |
| 6 | Colapso de estados rejeitado | `R.deadBuriedState = R.bodilyRisenState` refuta `ResurrectionConfession` |
| 7 | Ordem estrita | Rejeitar instantes iguais mesmo com estados simultâneos e rejeitar ressurreição posterior fora do terceiro dia |
| 8 | Independência soteriológica | Predicado auxiliar apenas nos testes (`atonementAccepted` verdadeiro ou falso sob o mesmo `ResurrectionConfession`) |
| 9 | Independência de `PB-RES4` e `PB-RES5` | Predicados auxiliares apenas nos testes para 1Coríntios 15:44 e João 20:26 |
| 10 | Universos independentes | `u = 1`, `v = 0`, `w = 0`, `z = 1` (com `ULift`) |
| 11 | Auditorias de axiomas | `#guard_msgs in #print axioms` para os 5 resultados públicos e todos os teoremas de controle, exigindo ausência total de axiomas |

## 8. Fronteiras, validação no WSL e integração futura

- `tests/ResurrectionScriptureImports.lean`: importa apenas `TheoLib.Scripture.Resurrection`; confirma suas 5 declarações públicas e ausência de `Ontology`, `TemporalModel`, `ResurrectionConfession`, `TheologyProper`, `Prolegomena`, `Profiles` e `Legacy`.
- `tests/ResurrectionImports.lean`: importa apenas `TheoLib.Christology.Resurrection`; confirma suas declarações públicas e ausência de `TheologyProper`, `Prolegomena`, `Profiles`, `Examples` e `Legacy`.
- Comandos WSL após aprovação do Portão 2 (symlink `~/.cache/theolib-wsl/encarnacao`):

```bash
cd '/mnt/c/Users/andre/Repositórios Git/TheoLib-encarnacao' && \
lake build --wfail TheoLib.Scripture.Resurrection TheoLib.Christology.Resurrection && \
lake env lean -DwarningAsError=true tests/Resurrection.lean && \
lake env lean -DwarningAsError=true tests/ResurrectionScriptureImports.lean && \
lake env lean -DwarningAsError=true tests/ResurrectionImports.lean
```

- **Pendências reservadas para integração na `main`:** agregadores Lean, CI, docs compartilhados e Obsidian.

## 9. Critérios de aceite e parada no Portão 2

O aceite da futura implementação exigirá os 5 resultados públicos, os 11 grupos de controles e fronteiras, build/testes sem avisos no WSL, nenhuma alteração em `TheoLib/Core/*` ou nos módulos anteriores e zero axiomas nas provas auditadas.

**Parada explícita no Portão 2:** este contrato aguarda aprovação própria do usuário antes da implementação em Lean.
