# Ascensão: resultados da formalização e validação

Data: 25 de dezembro de 2026.

**Estado:** Portão 1 ([revisao-ascensao.md](revisao-ascensao.md)) e Portão 2 ([spec.md](../specs/ascensao/spec.md)) aprovados pelo usuário em 25/12/2026. Dois módulos Lean, duas fronteiras de importação, 33 teoremas de controle e 38 auditorias de ausência de axiomas implementados e validados no WSL, sem avisos Lean. `TheoLib/Core/*`, `Incarnation.lean`, `Resurrection.lean`, `Profiles/*`, arquivos compartilhados e Obsidian permanecem inalterados; sem commit ou push.

## 1. Fontes, representação e reutilização do núcleo

As conferências bíblicas (NAA © 2017 SBB, Bible.com / SBB) e das seis famílias confessionais — incluindo as notas textuais sobre Artigos anglicanos IV, Artigos metodistas III, Confissão EUB II e Constituição AG 2025 art. V §3.f — são reaproveitadas de [revisao-ascensao.md](revisao-ascensao.md). O contrato formal está em [spec.md](../specs/ascensao/spec.md). Não houve nova consulta primária nesta implementação.

- `TheoLib.Scripture.Ascension` ([Ascension.lean](../../TheoLib/Scripture/Ascension.lean)) importa apenas `TheoLib.Core.Scripture` e formaliza `PB-ASC1`–`PB-ASC5` (`luke245051LiftedUpToHeaven`, `acts1911VisiblyTakenUp`, `eph12022SeatedAndPowersSubjected`, `firstPet322GoneToHeavenAndPowersSubordinated`, `heb13SeatedAtRightHandOfMajesty`).
- `PB-ASC6` (Atos 3:21) e `PB-ASC7` (Efésios 4:10) permanecem limites documentais sem predicado harmonizador.
- `TheoLib.Christology` ([Ascension.lean](../../TheoLib/Christology/Ascension.lean)) importa apenas `TheoLib.Christology.Resurrection` e `TheoLib.Scripture.Ascension`, reutilizando `TemporalModel`, `StateModel`, `RespectsExistence`, `Exclusive`, `moments_ne_of_distinct_states`, `IncarnationConfession`, `ResurrectionModel`, `ResurrectionConfession`, `death_and_resurrection_moments_distinct` e `son_exists_at_death_and_resurrection` sem alterá-los.
- `hRes`, `hDistinctDead` e `hDistinctRisen` entram como hipóteses estruturais explícitas, **não** escondidas dentro de `AscensionBridge`.

## 2. Fichas dos 5 resultados públicos

| # | Declaração e módulo | Objeto / fonte | Hipóteses principais | Conclusão | Inferência e limite |
|---|---|---|---|---|---|
| 1 | `TheoLib.Scripture.Ascension.ascension_claim_holds` ([Scripture/Ascension.lean](../../TheoLib/Scripture/Ascension.lean)) | `PB-ASC1`–`PB-ASC5` | `C`, `hPremises : AscensionPremises C`, `claim` | `(scripture C).meaning claim` | Análise de casos e projeção. Não prova exegese, inspiração ou `ScriptureTruthfulness` universal |
| 2 | `TheoLib.Christology.ascension_confession_of_scripture` ([Christology/Ascension.lean](../../TheoLib/Christology/Ascension.lean)) | Ascensão delimitada | `hPremises`, `hBridge`, `hRes`, `hDistinctDead`, `hDistinctRisen` | `AscensionConfession M T C TM SM R A tDead tRisen tAscended` | Usa efetivamente todos os campos de `PB-ASC1`–`PB-ASC5`. Não acopla mediação, intercessão, expiação, eclesiologia, *parousia* ou localização espacial |
| 3 | `TheoLib.Christology.resurrection_and_ascension_moments_distinct` ([Christology/Ascension.lean](../../TheoLib/Christology/Ascension.lean)) | Separação temporal | `hAsc`, `hExclusive : SM.Exclusive` | `tDead ≠ tRisen ∧ tRisen ≠ tAscended ∧ tDead ≠ tAscended` | Reutiliza `death_and_resurrection_moments_distinct` e `SM.moments_ne_of_distinct_states`. A cronologia estrita também exclui a coincidência sem exclusividade de estados |
| 4 | `TheoLib.Christology.son_ascended_and_exalted_bodily` ([Christology/Ascension.lean](../../TheoLib/Christology/Ascension.lean)) | Transferência pessoal | `hAsc` | `SM.stateAt T.son tAscended A.ascendedExaltedState ∧ R.sameBodyAcross T.son tRisen tAscended ∧ A.hasCosmicDominion T.son tAscended` | Usa `hAsc.resurrection.incarnation.samePersonAsSon`. Não impõe circunscrição local nem ubiquidade corporal |
| 5 | `TheoLib.Christology.son_exists_at_death_resurrection_and_ascension` ([Christology/Ascension.lean](../../TheoLib/Christology/Ascension.lean)) | Existência temporal | `hAsc`, `hRespects : SM.RespectsExistence` | `TM.existsAt T.son tDead ∧ TM.existsAt T.son tRisen ∧ TM.existsAt T.son tAscended` | Usa `son_exists_at_death_and_resurrection`, `son_ascended_and_exalted_bodily` e `hRespects`. Não impõe linearidade ou persistência global |

## 3. Controles semânticos e auditorias

[tests/Ascension.lean](../../tests/Ascension.lean) reúne **33 teoremas de controle** construtivos e **38 auditorias `#guard_msgs in #print axioms`** (5 resultados públicos + 33 controles), todos sem dependência de axiomas (`sorryAx`, `Classical.choice`, `propext`, `Quot.sound`).

| Grupo | Controle | Teoremas |
|---|---|---|
| 1 | Cadastro bíblico e exposição (`PB-ASC1`–`PB-ASC5`) | `claims_distinct`, `attributed`, `positive_premises`, `exposed_luke245051`, `exposed_acts1911`, `exposed_eph12022`, `exposed_firstPet322`, `exposed_heb13` |
| 2 | Modelo positivo fiel | `positive_exclusive`, `positive_respects_existence`, `positive_incarnation`, `positive_res_confession`, `positive_bridge`, `positive_confession`, `positive_distinct_moments`, `positive_son_ascended`, `positive_son_exists` |
| 3 | Indispensabilidade de `PB-ASC1`–`PB-ASC5` | `missing_luke245051_fails`, `missing_acts1911_fails`, `missing_eph12022_fails`, `missing_firstPet322_fails`, `missing_heb13_fails` |
| 4 | Ascensão desencarnada/simbólica rejeitada | `non_bodily_ascension_fails` |
| 5 | Ruptura de continuidade corporal rejeitada | `broken_bodily_continuity_fails` |
| 6 | Colapso de estados rejeitado | `collapsed_risen_ascended_fails`, `collapsed_dead_ascended_fails` |
| 7 | Cronologia revisada e contramodelos auditados | `collapsed`, `simultaneous_rising_and_ascent`, `cycle_rejected`, `brokenChain`, `complete_timeline` |
| 8 | Independência de mediação, intercessão sacerdotal e expiação | `mediation_atonement_independent` |
| 9 | Independência de presença/localização espacial e de `PB-ASC6`/`PB-ASC7` | `spatial_presence_and_tensions_independent` |
| 10 | Independência escatológica (*parousia* / juízo final) | `parousia_judgment_independent` |
| 11 | Universos independentes (`u = 1`, `v = 0`, `w = 0`, `z = 1`) | `lifted_premises`, `lifted_bridge`, `independent_universes` |
| 12 | Auditorias sem axiomas | 38 verificações `#guard_msgs in #print axioms` (5 resultados públicos + 33 controles) |

### Fronteiras de importação

- [tests/AscensionScriptureImports.lean](../../tests/AscensionScriptureImports.lean): importa apenas `TheoLib.Scripture.Ascension`; confirma suas 5 declarações públicas e ausência de `TheoLib.Ontology`, `TheoLib.TemporalModel`, `TheoLib.Christology.ResurrectionConfession`, `TheoLib.Christology.AscensionConfession`, `TheoLib.TheologyProper.DivineKnowledgeCoverage`, `TheoLib.Prolegomena.DivineAffirmationModel`, `TheoLib.Profiles.BaptismContext` e `TheoLib.Legacy.Person`.
- [tests/AscensionImports.lean](../../tests/AscensionImports.lean): importa apenas `TheoLib.Christology.Ascension`; confirma suas 7 declarações públicas e ausência de `TheoLib.TheologyProper.DivineKnowledgeCoverage`, `TheoLib.Prolegomena.DivineAffirmationModel`, `TheoLib.Profiles.BaptismContext`, `TheoLib.Examples.Ephesians289.SalvationContext` e `TheoLib.Legacy.Person`.

## 4. Validação executada no WSL

Ambiente: symlink dedicado `.lake` em `~/.cache/theolib-wsl/ascensao` (cópia de `~/.cache/theolib-wsl/077a5d327989`).

1. **Build dos módulos** (`lake build --wfail TheoLib.Scripture.Ascension TheoLib.Christology.Ascension`):
   - **Resultado:** `Build completed successfully (22 jobs).` Zero erros e zero avisos na primeira execução.
2. **Primeira execução de `tests/Ascension.lean`:** acusou `[propext, Classical.choice]` em 17 teoremas de teste devido a padrões coringa (`| _ =>` / `| _, _ =>`) nos `match` sintéticos do arquivo de teste (os 5 resultados públicos já haviam passado sem axiomas). Os ramos coringa em `tests/Ascension.lean` foram substituídos por branches exaustivos explícitos.
3. **Revalidação final dos testes e fronteiras** (`lake env lean -DwarningAsError=true`):

```bash
cd '/mnt/c/Users/andre/Repositórios Git/TheoLib-ascensao' && \
lake env lean -DwarningAsError=true tests/Ascension.lean && \
lake env lean -DwarningAsError=true tests/AscensionScriptureImports.lean && \
lake env lean -DwarningAsError=true tests/AscensionImports.lean
```

   - **Resultado:** código de saída `0`, zero erros, zero avisos, todas as 38 auditorias sem axiomas e ambas as fronteiras de importação aprovadas.

## 5. Pendências reservadas para integração na `main`

- Agregadores Lean: `TheoLib/Scripture.lean`, `TheoLib/Christology.lean`, `TheoLib.lean`, `TheoLib/Basic.lean`.
- CI e testes compartilhados: `.github/workflows/`, `tests/PublicImports.lean`, `tests/BasicImports.lean`.
- Documentação compartilhada e memória: `docs/plano-longo-prazo.md`, `docs/README.md`, `docs/implementation_plan.md`, `docs/fundamentos/matriz-confessional.md` e Obsidian.

Sem regressão global do repositório inteiro, sem commit, sem push e sem consulta ao GitHub nesta entrega.
