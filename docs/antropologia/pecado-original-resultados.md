# Antropologia — Pecado e Pecado Original (H1, H2, H3): fichas e validação

Data: 25 de dezembro de 2026.

**Estado:** implementação e validação concluídas no worktree isolado `..\TheoLib-pecado-original` (branch `recorte/pecado-original`, a partir de `main` em `ed24947`), seguindo o [contrato aprovado](../specs/pecado-original/spec.md) (**Portão 2** em 25/12/2026). Nenhum arquivo existente (`Ontology.lean`, `ImagoDeiPostFall.lean`, `Incarnation.lean`, `TheoLib/Scripture/Incarnation.lean`) nem arquivo compartilhado (agregadores Lean, `PublicImports`/`BasicImports`, `.github/workflows/`, `docs/plano-longo-prazo.md`, `docs/README.md`, `docs/implementation_plan.md`, `docs/fundamentos/matriz-confessional.md` ou Obsidian) foi alterado. Sem commit, sem push e sem consulta ao GitHub. **Recorte pronto para checkpoint de fechamento e integração na `main`.**

---

## 1. Fontes, formulações e exclusões preservadas

Reaproveitam-se a [revisão](revisao-pecado-original.md) e a [consolidação aprovada](consolidacao-pecado-original.md) (**Portão 1** em 25/12/2026):

- **H1 (queda histórica e entrada do pecado):** *A humanidade foi originalmente criada boa/reta, mas pela transgressão voluntária (queda de Adão) o pecado entrou na história humana, resultando em perda ou afastamento da retidão original, separação de Deus e morte.*
- **H2 (corrupção/inclinação moral pós-queda e necessidade da graça):** *Em consequência da queda, os seres humanos no escopo pós-queda encontram-se corrompidos ou inclinados ao pecado, destituídos da justiça original e dependentes da graça de Deus para reconciliação e vida diante dele.*
- **H3 (universalidade do pecado pós-queda, com exceção cristológica explícita):** *Todos os seres humanos no escopo pós-queda — preservada explicitamente a exceção cristológica (Jesus Cristo, `PB-INC5` / Hb 4:15) e sem decidir o estatuto de infantes antes da capacidade de ação moral — estão sob o pecado e necessitam da graça redentora.*
- **Proveniência bíblica (NAA © 2017 Sociedade Bíblica do Brasil):**
  - `PB-SIN1` (`Claim.genesis3FallAndDeath`) — Gênesis 3:1–7, 17–19;
  - `PB-SIN2` (`Claim.romans3923AllUnderSin`) — Romanos 3:9–23;
  - `PB-SIN3` (`Claim.romans51219FallAndUniversality`) — Romanos 5:12–19;
  - `PB-SIN5` (`Claim.ephesians213CorruptedAndNeedsGrace`) — Efésios 2:1–3;
  - `PB-SIN6` (`Claim.firstJohn1810UnderSinNeedsGrace`) — 1João 1:8–10;
  - `PB-SIN4` (Salmos 51:5, gênero poético-penitencial) mantido documentalmente como apoio contextual (não cadastrado como premissa universal autônoma);
  - `PB-INC5` (Hebreus 4:15) reutilizado diretamente de `TheoLib.Scripture.Incarnation`, sem duplicação.
- **Cinco exclusões obrigatórias preservadas fora do núcleo comum:** (1) imputação forense imediata da culpa de Adão (`WCF VI.3`); (2) concupiscência como pecado propriamente dito nos regenerados (`AC II`, `WCF VI.5`, 39 Artigos `IX`); (3) escolha entre incapacidade moral total monergista e graça preveniente capacitadora; (4) estatuto de infantes; (5) santificação inteira (`EUB XI`) e implicação automática de `O.HasHumanNature` para pecaminosidade.

---

## 2. Módulos implementados

| Módulo | Importações diretas | Conteúdo principal |
|---|---|---|
| [OriginalSin.lean (Scripture)](../../TheoLib/Scripture/OriginalSin.lean) | `TheoLib.Core.Scripture` | `OriginalSinContext`, `Claim` (`PB-SIN1`, `PB-SIN2`, `PB-SIN3`, `PB-SIN5`, `PB-SIN6`), `scripture`, `BiblicalOriginalSinPremise` e **R1** |
| [OriginalSin.lean (Anthropology)](../../TheoLib/Anthropology/OriginalSin.lean) | `TheoLib.Core.Ontology` | `OriginalSinModel` (8 campos independentes, incluindo `isExemptFromPostFallSinScope`), **H1**, **H2**, **H3** e **R2–R5** |
| [BiblicalOriginalSin.lean](../../TheoLib/Anthropology/BiblicalOriginalSin.lean) | Os dois módulos acima | `OriginalSinRepresentation` (universos `u` e `v` independentes), **R6a**, **R6b**, **R7**, **R8a**, **R8b** e **R8c** |

---

## 3. Fichas dos resultados públicos (`R1`–`R8c`)

| ID | Teorema | Hipóteses efetivas | Conclusão | Auditoria `#print axioms` | Limite principal |
|---|---|---|---|---|---|
| **R1** | `TheoLib.Scripture.OriginalSin.biblical_original_sin_holds` | `C`, `sourceClaim`, `hPremise` | `(scripture C).meaning sourceClaim` | `does not depend on any axioms` | Expõe a leitura escolhida; não prova exegese ou inspiração |
| **R2** | `TheoLib.Anthropology.historical_fall_entered_sin_and_death` | `M`, `hH1` | `M.historicalFallOccurred ∧ M.sinAndDeathEnteredHumanHistory` | `does not depend on any axioms` | Aplicação direta de **H1**; não deriva **H2** ou **H3** |
| **R3** | `TheoLib.Anthropology.post_fall_human_corrupted_and_needs_grace` | `M`, `hH2`, `p`, `hHuman`, `hPostFall`, `hNotExempt` | `M.corruptedOrInclinedToSin p ∧ ¬ M.hasOriginalRighteousness p ∧ M.needsDivineGrace p` | `does not depend on any axioms` | Aplicação direta de **H2** sob guarda explícita de não isenção |
| **R4** | `TheoLib.Anthropology.post_fall_human_under_sin_and_needs_grace` | `M`, `hH3`, `p`, `hHuman`, `hPostFall`, `hNotExempt` | `M.underSin p ∧ M.needsDivineGrace p` | `does not depend on any axioms` | Aplicação direta de **H3**; não se aplica a sujeitos isentos |
| **R5** | `TheoLib.Anthropology.post_fall_hamartiology_combined` | `M`, `hH1`, `hH2`, `hH3`, `p`, `hHuman`, `hPostFall`, `hNotExempt` | Combinação explícita de **H1**, **H2** e **H3** | `does not depend on any axioms` | Exige as três leis explicitamente |
| **R6a** | `TheoLib.Anthropology.historical_fall_of_genesis3` | `C`, `M`, `hPremise` (`PB-SIN1`), `hFallBridge` | `HistoricalFallAndSinEntry M` (**H1**) | `does not depend on any axioms` | Depende de ponte explícita da queda |
| **R6b** | `TheoLib.Anthropology.historical_fall_of_romans5` | `C`, `M`, `hPremise` (`PB-SIN3`), `hFallBridge` | `HistoricalFallAndSinEntry M` (**H1**) | `does not depend on any axioms` | Não decide o mecanismo de transmissão |
| **R7** | `TheoLib.Anthropology.post_fall_corruption_of_ephesians2` | `C`, `M`, `R`, `hPremise` (`PB-SIN5`), `hReflection`, `hCorruptionPreservation`, `hRighteousnessLossBridge`, `hGraceNeedPreservation` | `PostFallCorruptionAndGraceNeed M` (**H2**) | `does not depend on any axioms` | Requer testemunha conjunta e pontes explícitas |
| **R8a** | `TheoLib.Anthropology.post_fall_universality_of_first_john1` | `C`, `M`, `R`, `hPremise` (`PB-SIN6`), `hReflection`, `hUnderSinPreservation`, `hGraceNeedPreservation` | `PostFallUniversalityOfSin M` (**H3**) | `does not depend on any axioms` | Preserva exceção explícita; não decide concupiscência nos regenerados |
| **R8b** | `TheoLib.Anthropology.post_fall_universality_of_romans3_and_grace` | `C`, `M`, `R`, `hRom3` (`PB-SIN2`), `hEph2` (`PB-SIN5`), `hReflection`, `hUnderSinPreservation`, `hGraceNeedPreservation` | `PostFallUniversalityOfSin M` (**H3**) | `does not depend on any axioms` | Combina duas premissas bíblicas explícitas |
| **R8c** | `TheoLib.Anthropology.post_fall_universality_of_romans5_and_grace` | `C`, `M`, `R`, `hRom5` (`PB-SIN3`), `hEph2` (`PB-SIN5`), `hReflection`, `hUnderSinPreservation`, `hGraceNeedPreservation` | `PostFallUniversalityOfSin M` (**H3**) | `does not depend on any axioms` | Não deriva imputação federal de culpa adâmica |

---

## 4. Controles semânticos e fronteiras verificados

### Teste semântico: [tests/OriginalSin.lean](../../tests/OriginalSin.lean)

Todos os 10 grupos de controles exigidos no contrato passaram com **48/48 auditorias `#guard_msgs in #print axioms`** sem dependência de axiomas (11 resultados públicos + 37 teoremas de controle):

1. Distinção par a par dos 5 construtores de `Claim` (`claims_pairwise_distinct`), atribuição (`all_claims_affirmed`) e **R1** em todos (`r1_all`).
2. Modelo positivo fiel integrado (`father`, `son`, `spirit`, `adam`, `eve`, `abel`), reunindo `Ontology`, `ImagoDeiPostFall` (**B1** e **B2**), `Incarnation` (`IncarnationConfession` com `isSinless` e `PB-INC5`) e **R2–R8c** (`positive_trinity_distinct`, `positive_incarnation`, `positive_imago_b1_integrated`, `positive_imago_b2_integrated`, `r6a_gen3`, `r6b_rom5`, `r7_eph2`, `r8a_1jn1`, `r8b_rom3`, `r8c_rom5`, `r2_applied`, `r3_adam`, `r4_eve`, `r5_abel`).
3. Exceção cristológica explícita (`christological_exemption_compatible`, `joint_b1_b2_incarnation_h1_h2_h3`): `C.christ = T.son` satisfaz `O.HasHumanNature`, `I.isSinless`, `M.isExemptFromPostFallSinScope`, `¬ M.underSin`, `¬ M.corruptedOrInclinedToSin` e `¬ M.needsDivineGrace` sem contradição com **H1–H3**.
4. Independência mútua **H1 × H2 × H3** (`h1_without_h2_h3`, `h2_without_h1_h3`, `h3_without_h1_h2`).
5. Indispensabilidade de premissas bíblicas, `hFallBridge`, `hReflection`, `hCorruptionPreservation`, `hRighteousnessLossBridge`, `hUnderSinPreservation`, `hGraceNeedPreservation` e testemunha conjunta (`biblical_fall_premise_indispensable`, `fall_bridge_indispensable`, `biblical_universality_premise_indispensable`, `reflection_indispensable`, `corruption_preservation_indispensable`, `righteousness_loss_bridge_indispensable`, `under_sin_preservation_indispensable`, `grace_need_preservation_indispensable`, `joint_witness_indispensable`).
6. `HasHumanNature` + `inPostFallScope` + não isenção insuficiente sem **H2**/**H3** (`human_nature_and_scope_insufficient`).
7. Não derivação das quatro divergências confessionais (`h1_h2_h3_do_not_derive_divergences`, com flags auxiliares apenas no teste).
8. Múltiplas testemunhas válidas sem unicidade global (`non_unique_witnesses_work`) e vacuidade (`empty_vacuous`, `empty_scope_vacuous`).
9. Universos independentes (`Type 1` origem, `Type 2` alvo — `independent_universes`).
10. Auditorias `#guard_msgs in #print axioms`: 48/48 `does not depend on any axioms`.

### Testes de fronteira de importação

- [OriginalSinScriptureImports.lean](../../tests/OriginalSinScriptureImports.lean) — confirma isolamento de `Scripture.OriginalSin`.
- [OriginalSinLawImports.lean](../../tests/OriginalSinLawImports.lean) — confirma isolamento de `Anthropology.OriginalSin`.
- [BiblicalOriginalSinImports.lean](../../tests/BiblicalOriginalSinImports.lean) — confirma isolamento de `Anthropology.BiblicalOriginalSin`.

---

## 5. Validação executada no WSL

Executada em `/mnt/c/Users/andre/Repositórios Git/TheoLib-pecado-original` com symlink `.lake` dedicado apontando para `/home/andreas/.cache/theolib-wsl/pecado-original`:

| Comando | Resultado |
|---|---|
| `lake build --wfail TheoLib.Scripture.OriginalSin TheoLib.Anthropology.OriginalSin TheoLib.Anthropology.BiblicalOriginalSin` | `exit 0` — `Build completed successfully (12 jobs).` |
| `lake build --wfail TheoLib theolib` | `exit 0` — `Build completed successfully (244 jobs).` |
| `lake env lean -DwarningAsError=true tests/OriginalSin.lean` | `exit 0` — sem erros, sem avisos; 48/48 auditorias sem axiomas |
| `lake env lean -DwarningAsError=true tests/OriginalSinScriptureImports.lean` | `exit 0` — sem erros, sem avisos |
| `lake env lean -DwarningAsError=true tests/OriginalSinLawImports.lean` | `exit 0` — sem erros, sem avisos |
| `lake env lean -DwarningAsError=true tests/BiblicalOriginalSinImports.lean` | `exit 0` — sem erros, sem avisos |

**Limitação registrada:** por isolamento paralelo, os arquivos compartilhados (`TheoLib/Scripture.lean`, `TheoLib/Anthropology.lean`, `TheoLib.lean`, `TheoLib/Basic.lean`, `PublicImports`/`BasicImports`, `.github/workflows/`, `docs/plano-longo-prazo.md`, `docs/README.md`, `docs/implementation_plan.md`, `docs/fundamentos/matriz-confessional.md` e memória no Obsidian) **ainda não foram atualizados** — ficam para a integração na `main`.

---

## 6. Checkpoint de fechamento (`AGENTS.md`) e integração proposta

O recorte `recorte/pecado-original` está concluído na fase isolada (documentação, 3 módulos Lean, 4 arquivos de teste, validação no WSL e estas fichas). Antes de iniciar qualquer próximo tema, propõe-se a integração na `main`:

1. Autorização de commit do recorte em `recorte/pecado-original`;
2. Rebase sobre a `main` atualizada (verificando conflitos com `TheoLib` e `TheoLib-ascensao-mediacao`);
3. Atualização dos arquivos compartilhados (agregadores Lean, `PublicImports`/`BasicImports`, `.github/workflows/`, `docs/plano-longo-prazo.md`, `docs/README.md`, `docs/fundamentos/matriz-confessional.md`);
4. Revalidação integral no WSL após rebase/integração;
5. Merge na `main`, limpeza do worktree `..\TheoLib-pecado-original` (e cache dedicado, se desejado) e atualização da memória do projeto no Obsidian.
