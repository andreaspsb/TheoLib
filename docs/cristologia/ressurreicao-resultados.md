# Ressurreição corporal (C4): resultados da formalização e validação

Data: 25 de dezembro de 2026.

**Estado:** Portão 1 ([revisao-ressurreicao.md](revisao-ressurreicao.md)) e Portão 2 ([spec.md](../specs/ressurreicao/spec.md)) aprovados pelo usuário em 25/12/2026. Dois módulos Lean, fronteiras de importação, 26 teoremas de controle e 31 auditorias de ausência de axiomas implementados e validados no WSL, sem avisos Lean. `TheoLib/Core/*`, `Incarnation.lean`, `CommunicatioIdiomatum.lean`, arquivos compartilhados e Obsidian permanecem inalterados; sem commit ou push.

## 1. Fontes, representação e reutilização do núcleo

As conferências bíblicas (NAA © 2017 SBB, Bible.com) e das seis famílias confessionais — incluindo a leitura contextual já aprovada de Augsburgo III §§1–4 e a nota textual sobre Artigos metodistas III — são reaproveitadas de [revisao-ressurreicao.md](revisao-ressurreicao.md). O contrato formal está em [spec.md](../specs/ressurreicao/spec.md). Não houve nova consulta primária nesta implementação.

- `TheoLib.Scripture.Resurrection` ([Resurrection.lean](../../TheoLib/Scripture/Resurrection.lean)) importa apenas `TheoLib.Core.Scripture` e formaliza `PB-RES1`–`PB-RES3` (`firstCor1534DiedBuriedRose`, `luke2439FleshAndBones`, `john2027CrucifixionMarks`).
- `PB-RES4` (1Coríntios 15:44) e `PB-RES5` (João 20:26) permanecem limites documentais sem predicado harmonizador.
- `TheoLib.Christology` ([Resurrection.lean](../../TheoLib/Christology/Resurrection.lean)) importa apenas `TheoLib.Core.Temporal`, `TheoLib.Christology.Incarnation` e `TheoLib.Scripture.Resurrection`, reutilizando `TemporalModel`, `StateModel`, `RespectsExistence`, `Exclusive`, `moments_ne_of_distinct_states` e `IncarnationConfession` sem alterá-los.
- `hIncarnation` e `hDistinctStates` entram como hipóteses estruturais explícitas, **não** escondidas dentro de `ResurrectionBridge`.

## 2. Fichas dos 5 resultados públicos

| # | Declaração e módulo | Objeto / fonte | Hipóteses principais | Conclusão | Inferência e limite |
|---|---|---|---|---|---|
| 1 | `TheoLib.Scripture.Resurrection.resurrection_claim_holds` ([Scripture/Resurrection.lean](../../TheoLib/Scripture/Resurrection.lean)) | `PB-RES1`–`PB-RES3` | `C`, `hPremises : ResurrectionPremises C`, `claim` | `(scripture C).meaning claim` | Análise de casos e projeção. Não prova exegese, inspiração ou `ScriptureTruthfulness` universal |
| 2 | `TheoLib.Christology.resurrection_confession_of_scripture` ([Christology/Resurrection.lean](../../TheoLib/Christology/Resurrection.lean)) | C4 delimitada | `hPremises`, `hBridge`, `hIncarnation`, `hDistinctStates` | `ResurrectionConfession M T C TM SM R tDead tRisen` | Usa efetivamente `PB-RES1`–`PB-RES3`. Não acopla soteriologia, *descensus ad inferos* ou ubiquidade pós-ascensão |
| 3 | `TheoLib.Christology.death_and_resurrection_moments_distinct` ([Christology/Resurrection.lean](../../TheoLib/Christology/Resurrection.lean)) | Separação temporal | `hRes`, `hExclusive : SM.Exclusive` | `tDead ≠ tRisen` | Reutiliza `SM.moments_ne_of_distinct_states`. A cronologia estrita também exclui a coincidência sem exclusividade de estados |
| 4 | `TheoLib.Christology.son_died_and_rose_bodily` ([Christology/Resurrection.lean](../../TheoLib/Christology/Resurrection.lean)) | Transferência pessoal | `hRes` | `SM.stateAt T.son tDead R.deadBuriedState ∧ SM.stateAt T.son tRisen R.bodilyRisenState ∧ R.sameBodyAcross T.son tDead tRisen` | Usa `hRes.incarnation.samePersonAsSon`. Não impõe teorias físicas de glorificação |
| 5 | `TheoLib.Christology.son_exists_at_death_and_resurrection` ([Christology/Resurrection.lean](../../TheoLib/Christology/Resurrection.lean)) | Existência temporal | `hRes`, `hRespects : SM.RespectsExistence` | `TM.existsAt T.son tDead ∧ TM.existsAt T.son tRisen` | Usa `son_died_and_rose_bodily` e `hRespects`. Não impõe linearidade ou persistência global |

## 3. Controles semânticos e auditorias

[tests/Resurrection.lean](../../tests/Resurrection.lean) reúne **26 teoremas de controle** construtivos e **31 auditorias `#guard_msgs in #print axioms`** (5 resultados públicos + 26 controles), todos sem dependência de axiomas (`sorryAx`, `Classical.choice`, `propext`, `Quot.sound`).

| Grupo | Controle | Teoremas |
|---|---|---|
| 1 | Cadastro bíblico e exposição | `claims_distinct`, `attributed`, `positive_premises`, `exposed_firstCor1534`, `exposed_luke2439`, `exposed_john2027` |
| 2 | Modelo positivo fiel | `positive_exclusive`, `positive_respects_existence`, `positive_incarnation`, `positive_bridge`, `positive_confession`, `positive_distinct_moments`, `positive_son_died_and_rose`, `positive_son_exists` |
| 3 | Indispensabilidade de `PB-RES1`–`PB-RES3` | `missing_firstCor1534_fails`, `missing_luke2439_fails`, `missing_john2027_fails` |
| 4 | Leitura simbólica/docética rejeitada | `non_bodily_fails_confession` |
| 5 | Substituição de corpo rejeitada | `replaced_body_fails_confession` |
| 6 | Colapso de estados rejeitado | `collapsed_states_fails_confession` |
| 7 | Cronologia revisada e contramodelos auditados | `collapsed`, `wrong_day`, `third_day_preserved` |
| 8 | Independência soteriológica | `soteriology_independent` |
| 9 | Independência de `PB-RES4` e `PB-RES5` | `tensions_1cor1544_john2026_independent` |
| 10 | Universos independentes (`u = 1`, `v = 0`, `w = 0`, `z = 1`) | `lifted_premises`, `lifted_bridge`, `independent_universes` |
| 11 | Auditorias sem axiomas | 31 verificações `#guard_msgs in #print axioms` (5 resultados públicos + 26 controles) |

### Fronteiras de importação

- [tests/ResurrectionScriptureImports.lean](../../tests/ResurrectionScriptureImports.lean): importa apenas `TheoLib.Scripture.Resurrection`; confirma suas 5 declarações públicas e ausência de `TheoLib.Ontology`, `TheoLib.TemporalModel`, `TheoLib.Christology.ResurrectionConfession`, `TheoLib.TheologyProper.DivineKnowledgeCoverage`, `TheoLib.Prolegomena.DivineAffirmationModel`, `TheoLib.Profiles.BaptismContext` e `TheoLib.Legacy.Person`.
- [tests/ResurrectionImports.lean](../../tests/ResurrectionImports.lean): importa apenas `TheoLib.Christology.Resurrection`; confirma suas 7 declarações públicas e ausência de `TheoLib.TheologyProper.DivineKnowledgeCoverage`, `TheoLib.Prolegomena.DivineAffirmationModel`, `TheoLib.Profiles.BaptismContext`, `TheoLib.Examples.Ephesians289.SalvationContext` e `TheoLib.Legacy.Person`.

## 4. Validação executada no WSL

Ambiente: symlink dedicado `.lake` em `~/.cache/theolib-wsl/encarnacao`.

Comandos executados (saída `0`, zero erros e zero avisos na primeira execução):

```bash
cd '/mnt/c/Users/andre/Repositórios Git/TheoLib-encarnacao' && \
lake build --wfail TheoLib.Scripture.Resurrection TheoLib.Christology.Resurrection && \
lake env lean -DwarningAsError=true tests/Resurrection.lean && \
lake env lean -DwarningAsError=true tests/ResurrectionScriptureImports.lean && \
lake env lean -DwarningAsError=true tests/ResurrectionImports.lean
```

- **Resultado:** `Build completed successfully (18 jobs)` e os três arquivos de testes passaram com `-DwarningAsError=true`.

## 5. Pendências reservadas para integração na `main`

- Agregadores Lean: `TheoLib/Scripture.lean`, `TheoLib/Christology.lean`, `TheoLib.lean`, `TheoLib/Basic.lean`.
- CI e testes compartilhados: `.github/workflows/`, `tests/PublicImports.lean`, `tests/BasicImports.lean`.
- Documentação compartilhada e memória: `docs/plano-longo-prazo.md`, `docs/README.md`, `docs/fundamentos/matriz-confessional.md` e Obsidian.

Sem regressão global do repositório inteiro, sem commit, sem push e sem consulta ao GitHub nesta entrega.
