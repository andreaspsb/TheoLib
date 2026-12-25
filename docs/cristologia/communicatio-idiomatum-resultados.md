# Communicatio Idiomatum: resultados da formalização e validação

Data: 25 de dezembro de 2026.

**Estado:** Portão 1 ([revisao-communicatio-idiomatum.md](revisao-communicatio-idiomatum.md)) e Portão 2 ([spec.md](../specs/communicatio-idiomatum/spec.md)) aprovados pelo usuário em 25/12/2026. Quatro módulos Lean, fronteira de importação, 18 teoremas de controle e 23 auditorias de ausência de axiomas implementados e validados no WSL, sem avisos Lean. Núcleo compartilhado da Encarnação (`Incarnation.lean`), arquivos compartilhados e Obsidian permanecem inalterados; sem commit ou push.

## 1. Fontes, representação e isolamento

As conferências bíblicas (NAA © 2017 SBB, Bible.com) — incluindo a nota textual sobre João 3:13 (`PB-CI4`, ausência da cláusula “que está no céu” na NAA 2017) — e o cotejo confessional (Fórmula de Concórdia, Epítome VIII §§1–3 e §§6–8; Confissão de Westminster VIII.2 e VIII.7; silêncio aberto das outras quatro famílias) são reaproveitados de [revisao-communicatio-idiomatum.md](revisao-communicatio-idiomatum.md). O contrato formal está em [spec.md](../specs/communicatio-idiomatum/spec.md). Não houve nova consulta primária nesta implementação.

- **Camada neutra:** [TheoLib/Profiles/CommunicatioIdiomatum.lean](../../TheoLib/Profiles/CommunicatioIdiomatum.lean) importa apenas `TheoLib.Christology.Incarnation`, distinguindo `essentialToNature` de `communicatedToHumanByUnion` em `PropertyModel.{v, w}`.
- **Perfil luterano:** [TheoLib/Profiles/FormulaOfConcord/CommunicatioIdiomatum.lean](../../TheoLib/Profiles/FormulaOfConcord/CommunicatioIdiomatum.lean) representa `EpitomeVIIIProfile` sem confusão essencial eutiquiana.
- **Perfil reformado:** [TheoLib/Profiles/Westminster/CommunicatioIdiomatum.lean](../../TheoLib/Profiles/Westminster/CommunicatioIdiomatum.lean) representa `WestminsterVIII7Profile`.
- **Comparação:** [TheoLib/Profiles/Comparison/CommunicatioIdiomatum.lean](../../TheoLib/Profiles/Comparison/CommunicatioIdiomatum.lean) demonstra a incompatibilidade mútua diante de uma testemunha majestática.
- **Inalterados:** `TheoLib/Core/*`, `TheoLib/Scripture/Incarnation.lean` e `TheoLib/Christology/Incarnation.lean` (`da664c2`).

## 2. Fichas dos 5 resultados públicos

| # | Declaração e módulo | Objeto / fonte | Hipóteses principais | Conclusão | Limite |
|---|---|---|---|---|---|
| 1 | `TheoLib.Profiles.son_attributed_of_essential_nature_property` ([CommunicatioIdiomatum.lean](../../TheoLib/Profiles/CommunicatioIdiomatum.lean)) | Camada neutra (*genus idiomaticum*, convergente em Epítome VIII e Westminster VIII.7) | `SharedPredicationCore O M P T C`, `prop`, `P.essentialToNature C.divineNature prop ∨ P.essentialToNature C.humanNature prop` | `P.attributedToPerson T.son prop` | Usa `samePersonAsSon`; não decide comunicação entre naturezas nem harmoniza Marcos 13:32 / Lucas 2:52 |
| 2 | `TheoLib.Profiles.essential_properties_not_confused` ([CommunicatioIdiomatum.lean](../../TheoLib/Profiles/CommunicatioIdiomatum.lean)) | Não confusão de propriedades essenciais (anti-eutiquianismo) | `SharedPredicationCore O M P T C`, `prop` | `¬ (P.essentialToNature C.divineNature prop ∧ P.essentialToNature C.humanNature prop)` | Regula apenas propriedades essenciais, não `communicatedToHumanByUnion` |
| 3 | `TheoLib.Profiles.FormulaOfConcord.lutheran_majestic_communicated_without_essential_confusion` ([FormulaOfConcord/CommunicatioIdiomatum.lean](../../TheoLib/Profiles/FormulaOfConcord/CommunicatioIdiomatum.lean)) | Epítome VIII §§1–3 e §§6–8 | `EpitomeVIIIProfile`, `prop`, `hMaj : P.isDivineMajestic prop` | `P.communicatedToHumanByUnion prop ∧ ¬ P.essentialToNature C.humanNature prop ∧ P.attributedToPerson T.son prop` | Perfil luterano, não núcleo comum; não formaliza presença eucarística nem *kenosis* |
| 4 | `TheoLib.Profiles.Westminster.reformed_majestic_attributed_to_son_not_communicated_to_human` ([Westminster/CommunicatioIdiomatum.lean](../../TheoLib/Profiles/Westminster/CommunicatioIdiomatum.lean)) | Westminster VIII.2 e VIII.7 | `WestminsterVIII7Profile`, `prop`, `hMaj : P.isDivineMajestic prop` | `P.attributedToPerson T.son prop ∧ ¬ P.essentialToNature C.humanNature prop ∧ ¬ P.communicatedToHumanByUnion prop` | Perfil reformado, não núcleo comum; não projeta cláusula ausente na NAA 2017 em João 3:13 |
| 5 | `TheoLib.Profiles.Comparison.lutheran_and_reformed_profiles_incompatible_on_majestic_property` ([Comparison/CommunicatioIdiomatum.lean](../../TheoLib/Profiles/Comparison/CommunicatioIdiomatum.lean)) | Comparação explícita entre os dois perfis | `hWitness : ∃ prop, P.isDivineMajestic prop` | `¬ (EpitomeVIIIProfile O M P T C ∧ WestminsterVIII7Profile O M P T C)` | A testemunha majestática é indispensável (sem ela os perfis coexistem vacuamente) |

## 3. Controles semânticos e auditorias

[tests/CommunicatioIdiomatum.lean](../../tests/CommunicatioIdiomatum.lean) contém **18 teoremas de controle** construtivos e **23 auditorias `#guard_msgs in #print axioms`** (5 resultados públicos + 18 controles), todos sem dependência de axiomas (`sorryAx`, `Classical.choice`, `propext`, `Quot.sound`).

| Grupo | Controle | Teoremas |
|---|---|---|
| 1 | Perfil luterano positivo | `base_confession`, `lutheran_profile`, `lutheran_son_attributed_majestic`, `lutheran_son_attributed_human`, `lutheran_essential_not_confused`, `lutheran_majestic_result` |
| 2 | Perfil reformado positivo | `reformed_profile`, `reformed_son_attributed_majestic`, `reformed_son_attributed_human`, `reformed_essential_not_confused`, `reformed_majestic_result` |
| 3 | Incompatibilidade mútua | `profiles_incompatible_on_omnipresence` |
| 4 | Indispensabilidade da testemunha majestática | `vacuous_profiles_coexist` |
| 5 | Confusão essencial rejeitada | `eutychian_confusion_rejected` |
| 6 | Ausência de *genus idiomaticum* rejeitada | `missing_genus_idiomaticum_rejected` |
| 7 | Independência de `PB-K7` e `PB-INC6` | `tensions_mark1332_luke252_independent` |
| 8 | Universos independentes (`v = 0`, `w = 1`) | `lifted_lutheran_profile`, `independent_universes_incompatible` |
| 9 | Auditorias sem axiomas | 23 verificações `#guard_msgs in #print axioms` (5 resultados públicos + 18 controles) |

### Fronteira de importação

- [tests/CommunicatioIdiomatumImports.lean](../../tests/CommunicatioIdiomatumImports.lean): importa `TheoLib.Profiles.Comparison.CommunicatioIdiomatum`; confirma as 11 declarações públicas dos quatro módulos e a ausência de `TheoLib.TheologyProper.DivineKnowledgeCoverage`, `TheoLib.Prolegomena.DivineAffirmationModel`, `TheoLib.Examples.Ephesians289.SalvationContext`, `TheoLib.Legacy.Person`, `TheoLib.Profiles.BaptismContext` e `TheoLib.Profiles.CanonContext`.

## 4. Validação executada no WSL

Ambiente: symlink dedicado `.lake` em `~/.cache/theolib-wsl/encarnacao`.

Comandos executados (saída `0`, zero erros e zero avisos na primeira execução):

```bash
cd '/mnt/c/Users/andre/Repositórios Git/TheoLib-encarnacao' && \
lake build --wfail \
  TheoLib.Profiles.CommunicatioIdiomatum \
  TheoLib.Profiles.FormulaOfConcord.CommunicatioIdiomatum \
  TheoLib.Profiles.Westminster.CommunicatioIdiomatum \
  TheoLib.Profiles.Comparison.CommunicatioIdiomatum && \
lake env lean -DwarningAsError=true tests/CommunicatioIdiomatum.lean && \
lake env lean -DwarningAsError=true tests/CommunicatioIdiomatumImports.lean
```

- **Resultado:** `Build completed successfully (20 jobs)` e ambos os arquivos de testes passaram com `-DwarningAsError=true`.

## 5. Pendências reservadas para integração na `main`

- Agregadores Lean: `TheoLib/Profiles.lean`, `TheoLib.lean`, `TheoLib/Basic.lean`.
- CI e testes compartilhados: `.github/workflows/`, `tests/PublicImports.lean`, `tests/BasicImports.lean`.
- Documentação compartilhada e memória: `docs/plano-longo-prazo.md`, `docs/README.md`, `docs/fundamentos/matriz-confessional.md` e Obsidian.

Sem regressão global do repositório inteiro, sem commit, sem push e sem consulta ao GitHub nesta entrega.
