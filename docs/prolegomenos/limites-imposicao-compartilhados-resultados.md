# Limite mínimo compartilhado à imposição salvífica: resultados e controles

Data: 12 de dezembro de 2026.

## Fontes, aprovação e interpretação

O usuário aprovou explicitamente a formulação “Não se devem impor exigências religiosas meramente humanas como condições necessárias à salvação”, as seis pontes interpretativas, o complemento de Augsburgo XXVIII §§34–35 e 50–56 e o [contrato formal](../specs/limites-imposicao-compartilhados/spec.md), autorizando a implementação. As fontes primárias, edições, localizadores, conferência de 12/12 e diferenças documentais constam da [consolidação das seis famílias](../perfis/escritura/consolidacao-limites-imposicao-seis-familias.md); sua evidência é reaproveitada, sem nova consulta às fontes ou ao GitHub.

“Meramente humanas” delimita exigências religiosas instituídas por autoridade humana sem fundamento na Palavra; não abrange automaticamente toda linguagem humana, interpretação ou regra de organização. Os identificadores de ensino podem representar proposições que exigem uma observância; aplicações concretas precisam justificar essa representação. A aprovação não classifica qualquer requisito real, não equipara as vias de fundamento e não promove a lei ampla dos perfis a norma comum.

## Representação e hipóteses

[Prolegomena/SalvationImposition.lean](../../TheoLib/Prolegomena/SalvationImposition.lean) importa apenas o contexto canônico de suficiência. `HumanSalvationImpositionLimit C H F` recebe uma classificação `H` e uma proibição `F`, fornecendo `∀ t, H t → F t` como premissa explícita. A prática `I` e sua conformidade `∀ t, F t → ¬ I t` são recebidas separadamente.

O registro não certifica o sentido documental de `H`, não infere `H` de uma proibição e não prova ausência de fundamento pelo nome do predicado. Não recebe instância padrão ou axioma global. Verdade do conteúdo, necessidade salvífica, suficiência e cumprimento efetivo não são produzidos pela mera construção dos dados.

## Fichas dos quatro resultados

| Resultado | Hipóteses e conclusão | Limite |
|---|---|---|
| `forbidden_as_necessary_of_human_requirement` | Lei mínima e prova `H t` fornecem `F t` | Não cria classificação nem cumprimento |
| `not_imposed_as_necessary_of_human_requirement` | Lei mínima, `H t` e conformidade da prática fornecem `¬ I t` | Proibição isolada não garante obediência |
| `human_imposition_limit_of_class_inclusion` | Lei para `source` e inclusão `target → source` fornecem lei para `target` | Restringe a classe; não permite extensão inversa |
| `human_imposition_limit_of_unsupported` | Lei ampla de perfil e ponte `H → ¬ supported` fornecem lei mínima com a mesma norma | A ponte fica em [Profiles/Comparison](../../TheoLib/Profiles/Comparison/SalvationImposition.lean); não define equivalência entre classes nem fornece a lei ampla a partir da mínima |

A conformidade antiga é reutilizada diretamente pela sua definição. Os tipos, construtores, projeções, recursores e resultados de `Profiles.Salvation`, dos Artigos anglicanos/metodistas e da EUB não foram movidos ou alterados. Não se introduz conversão entre leitura/prova e revelação/estabelecimento.

## Controles e correspondência com o contrato

O teste direto [SharedSalvationImposition.lean](../../tests/SharedSalvationImposition.lean) contém 18 declarações de controle, 21 auditorias sem axiomas e três verificações de fronteira de importação. A extensão de [SalvationImposition.lean](../../tests/SalvationImposition.lean) acrescenta 11 controles e 12 auditorias. São 29 controles e 33 auditorias novas, incluindo os quatro resultados públicos.

| Critério | Controles principais |
|---|---|
| Aplicação não vazia e conformidade | `substantive_case`, `obedient_case`, `existing_conformity_reused` |
| Dados não criam lei ou cumprimento | `classification_not_law`, `law_not_compliance` |
| Classificação e proibição independentes | `outside_class_not_forbidden`, `prohibition_not_classification`, `classification_not_grounding_certificate` |
| Suficiência, verdade e necessidade não criam norma | `sufficiency_truth_necessity_not_norm` |
| Sem conclusão positiva pelo converso | `grounding_not_necessity_or_practice`, `unprohibited_not_necessary_or_practised`; a API tampouco possui teorema de autorização positiva |
| Transporte só para classe menor | `restriction`, `restriction_not_extension`, `inclusion_direction` |
| Ponte e suas hipóteses | `articles_no_grounding`, `eub_no_grounding`, `articles_bridge`, `eub_bridge`, `bridge_premise_indispensable` |
| Uma via excluída não elimina fundamento | `single_route_exclusion_not_bridge`, `single_eub_route_exclusion_not_bridge`; controles anteriores de registro ausente preservados |
| Mínima não fornece lei ampla | `minimal_not_broad`, `nonempty_minimal_not_broad`, inclusive com classificação não vazia |
| Falta de registro e vacuidade | `missing_record_not_classification`, `empty_class_vacuity`, `empty_domain_vacuity` |
| Contextos e compatibilidade | `generic_context`, `old_constructors_and_projections`; fronteiras de importação e verificações da API em `PublicImports` e `BasicImports` |

Todos os candidatos são sintéticos. O controle que combina uma classificação com fundamento positivo mostra que predicados independentes não certificam sua interpretação pretendida; não é uma classificação documental de exigência real. O modelo com proibição descumprida mostra independência da prática, não legitimidade do descumprimento.

## Validação e integração

Passaram no WSL:

- `lake build --wfail TheoLib theolib`: 125 tarefas.
- Os 23 arquivos de testes com `lake env lean -DwarningAsError=true`, incluindo o novo teste comum e as extensões da ponte. O teste comum passou primeiro; após corrigir a formulação de um controle de construtores, passaram o teste dos perfis e os 21 demais arquivos. Não houve repetição do build ou do teste comum já aprovados sem mudança correspondente.
- As 33 auditorias novas: quatro resultados públicos e 29 declarações de controle sem dependência de axiomas.
- A execução da demonstração, a cobertura de todos os testes pelo workflow e a conferência de destinos locais dos links alterados.

O controle inicial, anterior à implementação, falhou pela ausência do objeto compilado do módulo previsto. A falha posterior de um teste de compatibilidade foi corrigida antes da regressão final. Nenhum resultado de CI remota foi consultado. As provas verificam consequências das premissas explícitas, sem certificar as interpretações documentais ou a classificação de requisitos reais.

Os agregadores exportam a regra e a ponte; o workflow inclui o novo arquivo e conserva os filtros. Nenhum perfil antigo, exemplo, demonstração ou módulo legado foi editado. A sexta etapa permanece em andamento. Sem commit, push ou consulta ao GitHub.
