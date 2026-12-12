# Verdade mínima do ensino salvífico: resultados

Data: 11 de dezembro de 2026.

**Estado:** contrato formal aprovado pelo usuário e implementado em [Prolegomena/SalvationTruthfulness.lean](../../TheoLib/Prolegomena/SalvationTruthfulness.lean). A fidelidade interpretativa permanece hipótese separada. O GitHub não foi consultado.

## Fundamento e escolha formal

A [consolidação aprovada das seis famílias](consolidacao-verdade-ensino-salvacao-seis-familias.md) registra a formulação mínima, as pontes, os usos complementares e seus limites. Suas conferências foram reaproveitadas, sem nova consulta às fontes nesta implementação. O [contrato formal](../specs/verdade-ensino-salvacao-compartilhada/spec.md) recebeu aprovação própria para a quantificação por testemunhas e os controles.

`TruthfullyDivinelyCommunicated` exige uma mesma afirmação com atribuição escriturística, ligação ao ensino, atribuição divina e significado válido. `SalvationCommunicationTruthfulness` fornece essa testemunha quando um ensino é necessário e dispõe de comunicação. A testemunha verdadeira pode ser diferente da inicialmente fornecida por CD.

A lei não contém CD, disponibilidade de ensino ou transporte semântico como campos. Pode valer por vacuidade sem comunicação. Não garante verdade de toda representação, B universal, inerrância ampla ou fidelidade de qualquer modelo real.

## Fichas dos quatro resultados

| Resultado | Hipóteses e conclusão | Limite |
|---|---|---|
| `divine_communication_of_truthful_communication` | Uma testemunha verdadeira fornece comunicação do mesmo ensino, descartando apenas seu componente de verdade | Não cria disponibilidade global ou necessidade salvífica |
| `truthful_communication_witness_of_necessary` | Lei restrita, necessidade e comunicação fornecidas permitem obter uma testemunha com as quatro condições | Não exige que seja o identificador recebido inicialmente; não conclui o significado do ensino |
| `salvation_communication_truthfulness_of_divine_truthfulness` | B fornecida permite construir a lei restrita | B é hipótese suficiente, sem ser requisito da definição ou nova doutrina comum; a ponte não exige CD ou fidelidade |
| `necessary_teaching_holds_of_salvation_communication_truthfulness` | CD, lei restrita, necessidade e transporte explícito `S.meaning c → C.meaning t` pela ligação permitem concluir `C.meaning t` | Não exige B universal e não elimina a hipótese de fidelidade; não permite inverter a direção semântica |

As provas são construtivas e as auditorias não apontam dependência de axiomas. Elas verificam consequências condicionais; não certificam a interpretação de fontes nem preenchem premissas para a Bíblia real.

## Controles

[SharedSalvationTruthfulness.lean](../../tests/SharedSalvationTruthfulness.lean) contém 26 declarações de controle e 30 asserções de ausência de axiomas, incluindo os quatro resultados públicos.

| Critério do contrato | Evidência principal |
|---|---|
| Aplicação e fidelidade separada | `witness_contract`, `faithful_meanings`, `necessary_teaching_holds`, `truthful_witness_supplies_communication` |
| Coincidência das quatro condições | `missing_scriptural_attribution`, `missing_link`, `missing_divine_attribution`, `missing_truth`, `separate_conditions_exist`, `separate_conditions_do_not_combine` |
| Troca de testemunha e ausência de unicidade | `initial_witness_may_be_false`, `valid_witnesses_need_not_be_unique`; uma representação falsa não se torna verdadeira por existir outra válida |
| Necessidade isolada de veracidade e fidelidade | `truthfulness_is_indispensable` fornece efetivamente CD e transporte; `fidelity_is_indispensable` fornece efetivamente CD e lei restrita |
| Relação com B e escopo | `truth_from_B`, `restricted_not_universal_truth`, `nonnecessary_communication_may_lack_truth` |
| Disponibilidade e vacuidade | `restricted_law_without_availability`, `no_necessity_vacuity`, `empty_teaching_domain`; necessário sem identificadores de afirmação refuta CD, mas não a lei condicional vazia |
| Direção semântica e recepção | `semantic_transport_cannot_be_reversed`, `truth_does_not_supply_reception`; verdade do ensino não inverte a ponte ou fornece leitores e compreensão atual |
| Compatibilidade | `independent_universes`, fronteiras de imports no teste direto e verificações das seis declarações novas em `PublicImports.lean` e `BasicImports.lean` |

Os modelos sintéticos não classificam doutrinas reais ou a salvação de pessoas. A coincidência é exigida dentro da testemunha verdadeira, sem obrigar que todas as representações do ensino compartilhem seu valor de verdade.

## Validação e integração

O primeiro controle falhou pela ausência das declarações antes da implementação. Depois, passaram no WSL o build de 117 tarefas com `lake build --wfail TheoLib theolib`, os 21 arquivos de testes com `-DwarningAsError=true` e a execução da demonstração. A suíte compreende os vinte arquivos anteriores e o novo, com seus 26 controles e 30 auditorias de ausência de axiomas. O novo arquivo foi verificado primeiro na regressão; só então foram executados os existentes.

As assinaturas anteriores de Core, A, B, CD, S1, clareza e perfis não foram alteradas. O agregador exporta o novo módulo; o workflow inclui o teste novo e preserva os filtros. A conferência local confirmou a cobertura de todos os arquivos de testes pelo workflow. A demonstração não foi modificada.

Sem commit, push ou consulta ao GitHub. A sexta etapa permanece em andamento.
