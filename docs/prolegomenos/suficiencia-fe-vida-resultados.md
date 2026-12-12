# Suficiência material para fé e vida: resultados e controles

Data: 12 de dezembro de 2026.

## Fontes, domínio e aprovações

O usuário aprovou explicitamente “As Escrituras fornecem o ensino necessário à fé e à vida cristãs”, as seis pontes e os usos complementares da [consolidação](../perfis/escritura/consolidacao-suficiencia-fe-vida-pratica.md#7-formulação-material-aprovada). O [contrato formal](../specs/suficiencia-fe-vida/spec.md) recebeu aprovação própria em resposta posterior, autorizando a implementação.

A [investigação complementar](../perfis/escritura/revisao-suficiencia-fe-vida-pratica.md#6-investigação-material-complementar-em-12122026) registra as conferências novas e reaproveitadas, edições, localizadores e limites: Catecismo Maior e Epítome, Westminster, homilia e Artigos anglicanos, Regras Gerais metodistas UMC 2016 e demais documentos metodistas, 1689 I.6 e BFM, introdução do art. V das AG. Essa evidência foi reaproveitada na implementação, sem nova consulta direta às fontes ou ao GitHub.

A classe é o ensino necessário para crer e viver como cristão, incluindo princípios de conduta. Não é todo conhecimento ou a prescrição singular de cada circunstância. As vias de fundamento e os estatutos documentais permanecem identificados, sem incorporar todas as teses dos complementos.

## Lei e premissas

[FaithLifeSufficiency.lean](../../TheoLib/Prolegomena/FaithLifeSufficiency.lean) recebe `Teaching : Type u`, necessidade e fundamento como predicados explícitos. `FaithLifeContentSufficiency Teaching necessary supported` fornece `∀ t, necessary t → supported t` como lei recebida, sem axioma global ou instância padrão.

Não se criou outro contexto redundante ou um alias de S1. Os candidatos podem ser `C.Teaching`, mas a necessidade para fé/vida não é identificada com necessidade salvífica. Significado, veracidade, norma e prática não são campos da nova lei. A interpretação real dos predicados exige documentação; seus nomes não a certificam.

## Fichas dos quatro resultados

| Resultado | Hipóteses e conclusão | Limite |
|---|---|---|
| `supported_of_necessary_for_faith_life` | Lei e necessidade fornecidas permitem concluir fundamento do candidato | Não classifica o domínio ou prova significado |
| `not_necessary_for_faith_life_of_unsupported` | Lei e prova de ausência de fundamento refutam necessidade | Não recebe busca malsucedida como negação; não conclui falsidade ou proibição eclesial |
| `faith_life_sufficiency_of_grounding_inclusion` | Lei para `specific` e inclusão `specific → shared` fornecem lei para `shared` | Mantém o mesmo domínio; não fornece a inclusão inversa ou equivalência entre vias |
| `salvation_sufficiency_of_faith_life_sufficiency` | Lei maior, inclusão `necessário salvífico → necessário fé/vida` e inclusão de fundamento maior no fundamento de destino fornecem S1 | Usa o mesmo tipo de candidatos; ambas as inclusões são premissas, sem identidade automática de critérios ou catálogos |

A ponte global entre fundamentos é uma condição suficiente explícita deste resultado. Não é declarada a única maneira possível de obter S1. A biblioteca não fornece a lei maior a partir de S1 e não ativa qualquer premissa real pela importação do módulo.

## Controles e limites lógicos

O teste direto [FaithLifeSufficiency.lean](../../tests/FaithLifeSufficiency.lean) contém 33 declarações de controle, 37 auditorias de ausência de axiomas e quatro verificações de fronteira de importação. Há três controles/auditorias adicionais em [ScriptureAuthority.lean](../../tests/ScriptureAuthority.lean) e um em [SalvationImposition.lean](../../tests/SalvationImposition.lean). Total: **37 controles e 41 auditorias novas**, incluindo os quatro resultados públicos.

| Critério do contrato | Evidência principal |
|---|---|
| Aplicação não vazia | `substantive_domain`, `faith_supported`, `duty_supported`, `absent_not_necessary`, `sufficiency` |
| Dados não fornecem lei | `law_not_automatic` |
| Fundamento não implica necessidade | `supported_not_necessary` |
| Verdade e comportamento separados | `sufficiency_not_truth`, `sufficiency_not_behavior_or_endorsement`; significado falso e prática ausente são controles sintéticos, não atribuições à Bíblia real |
| Autoridade, posição conforme, verdade e prática não fornecem fundamento | `ScriptureAuthority.FaithLife.authority_truth_practice_not_grounding`, com atribuição e vínculo positivos |
| Lei material não fornece norma, endosso ou comportamento | `ScriptureAuthority.FaithLife.material_not_authority`, `material_not_endorsement_or_behavior`; `SalvationImposition.FaithLife.material_not_imposition_norm` refuta tanto a lei mínima quanto a ampla com norma sem proibições |
| S1 não fornece lei maior | `salvation_only_sufficiency`, `s1_not_larger_law` |
| Duas inclusões indispensáveis | `domain_inclusion_indispensable` fornece lei maior e ponte de fundamento; `grounding_inclusion_indispensable` fornece lei maior e inclusão do domínio. Em cada caso, S1 pode falhar pela outra premissa ausente |
| Ponte positiva e API antiga | `domain_inclusion`, `bridge`, `old_application`, `old_refutation`, `old_constructor` |
| Direção do transporte | `grounding_inclusion`, `transported`, `transport_not_reversible`, `inclusion_not_equivalence` |
| Vias distintas e ausência de só uma via | `westminster_routes`, `baptist_routes`, `routes_not_identified`, `route_adapter` |
| Falta de registro | `no_record_not_no_grounding` |
| Limites da classe | `restricted_class`, `class_extension_not_automatic`, `outside_not_catalogued` |
| Vacuidade | `no_necessity_vacuity`, `empty_domain_vacuity`; não se extrai existência de necessidade ou de candidato da lei |
| Compatibilidade e fronteiras | `generic_context`; import direto não traz autoridade, perfis, exemplos ou legado; novas declarações verificadas em `PublicImports` e `BasicImports` |

Os predicados sintéticos de expressão, consequência e contenção não constituem exegese automática ou alegação de desacordo real entre Westminster e 1689. Mostram que as relações não são identificadas pela API. Os dois predicados de fundamento podem diferir até que uma inclusão apropriada seja fornecida.

## Validação e integração

Passaram no WSL:

- `lake build --wfail TheoLib theolib`: 128 tarefas.
- Os 25 arquivos de testes com `-DwarningAsError=true`, incluindo o novo arquivo e os controles complementares nos testes antigos. Os arquivos alterados foram executados antes dos demais testes na regressão.
- Os 37 controles novos e as 41 auditorias sem dependência de axiomas, incluindo os quatro resultados públicos.
- A execução da demonstração.

O controle inicial, anterior à implementação, falhou pela ausência do objeto compilado do módulo previsto; a validação final passou sem falhas. A verificação formal prova consequências condicionais, não a fidelidade das interpretações documentais ou a correspondência dos predicados com a Bíblia real.

O workflow inclui o novo teste e mantém seus filtros. Nenhuma definição antiga de C1, S1, dos perfis, dos exemplos ou do legado foi alterada. Sem commit, push ou consulta ao GitHub. A sexta etapa permanece em andamento.
