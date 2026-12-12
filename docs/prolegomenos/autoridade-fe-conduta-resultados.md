# Autoridade sobre juízos de fé e conduta: aplicações e controles

Data: 12 de dezembro de 2026.

## Aprovações e fontes

O usuário aprovou a formulação normativa, as seis pontes e os usos complementares da [consolidação](../perfis/escritura/consolidacao-suficiencia-fe-vida-pratica.md), mantendo a completude material ampla em investigação. O [contrato operacional](../specs/autoridade-fe-conduta/spec.md) recebeu aprovação própria em resposta posterior, autorizando sua execução.

Fontes, edições, localizadores e limites constam da revisão e da consolidação, incluindo o novo uso de Epítome VI §§1–4 e 7. A evidência documental é reaproveitada nesta implementação; não houve nova consulta direta às fontes ou ao GitHub. A admissão não aprova toda a doutrina do terceiro uso da lei nem identifica os estatutos de confissão, homilia e orientação teológica.

## Aplicação da API existente

Este incremento acrescenta [FaithConductAuthority.lean](../../tests/FaithConductAuthority.lean) e sua execução no workflow. Não cria novo módulo público, registro de autoridade ou wrappers na biblioteca. [Authority.lean](../../TheoLib/Prolegomena/Authority.lean) fornece integralmente os quatro resultados reutilizados.

| Resultado reutilizado | Aplicações verificadas pelo novo arquivo | Hipóteses e limite |
|---|---|---|
| `endorsement_required_of_scriptural_expression` | `faith_required`, `duty_required` | Autoridade, atribuição, escopo e vínculo de expressão exigem endosso do juízo; não provam significado ou ação |
| `endorsement_forbidden_of_scriptural_denial` | `faith_denial_forbidden`, `duty_denial_forbidden` | Mesmas premissas pertinentes à negação proíbem seu endosso; não impõem sanção ou censura ativa |
| `endorsed_of_scriptural_expression_of_conformity` | `faith_endorsed`, `duty_endorsed` | Conformidade adicional permite concluir endosso efetivo; não cumprimento do dever |
| `not_endorsed_of_scriptural_denial_of_conformity` | `faith_denial_not_endorsed`, `duty_denial_not_endorsed` | Conformidade adicional exclui endosso da negação; não certifica uma interpretação real |

O objeto prático é um **juízo sobre o dever**, distinto da ação prescrita. A norma de endosso, a verdade do juízo, sua proveniência e o comportamento são dados/premissas separados. A representação não avalia ainda intenções, responsabilidade ou permissibilidade de cada ação individual.

## Modelo e controles

O novo arquivo importa diretamente `TheoLib.Prolegomena.Authority`. Usa duas afirmações sintéticas, sete candidatos de ensino e situações que separam proposição de fé, dever e comportamento. As classificações de fé e de conduta não precisam formar uma partição, e o modelo não é um catálogo de todos os deveres cristãos.

São 33 declarações de controle, 37 auditorias de ausência de axiomas (incluindo os quatro resultados reutilizados) e três verificações de fronteira de importação.

| Critério do contrato | Evidência principal |
|---|---|
| Domínio não vazio e classificação com escopo explícito | `substantive_domain`, `faith_in_scope`, `conduct_in_scope`, `authority`, `conforms` |
| Quatro aplicações em ambos os domínios | As oito declarações da tabela de aplicações |
| Classificação não cria autoridade | `classification_not_authority`: norma sem exigências/proibições refuta a lei no mesmo domínio |
| Conformidade indispensável | `denial_may_be_endorsed`, `expression_may_be_ignored`: a autoridade pode valer enquanto a posição falha |
| Endosso não produz comportamento | `endorsement_not_behavior`: lei, conformidade, dever e seu endosso coexistem com ausência da ação |
| Norma não produz verdade | `norm_not_semantic_truth`: lei e conformidade coexistem com significados não satisfeitos de fé e dever |
| Significado não produz proveniência | `same_meaning_not_provenance`: equivalência semântica não cria vínculo ou exigência |
| Falhas isoladas | `no_attribution_authority`, `attribution_indispensable`; `no_scope_authority`, `scope_indispensable`; `no_link_authority`, `provenance_indispensable`. Cada par conserva os outros componentes relevantes |
| Escopo sem decisão universal | `outside_not_decided`: candidato vinculado e afirmação atribuída, fora do escopo, sem exigência ou proibição fornecidas |
| Classes sobrepostas e não exaustivas | `overlapping_classes`, `classes_not_exhaustive` |
| Coerência não implícita | `incoherent_authority`, `coherence_not_implicit`: vínculos indevidos podem produzir exigência e proibição simultâneas; nenhuma posição conforme existe nesse caso |
| Vacuidade | `empty_domain_authority`, `empty_domain_no_candidates`; o par de ausência de atribuição também conserva uma lei sem decisão positiva |
| Compatibilidade e universos | `independent_universes`; import direto não traz perfis, exemplo de Efésios 4:25 ou `TheoLib.Legacy.God`. A regressão prevista cobre as entradas e os exemplos antigos |

Os candidatos são controles lógicos, não atribuições à Bíblia real. Em particular, uma afirmação sintética com significado falso não constitui conclusão sobre a veracidade das Escrituras.

## Validação e integração

O novo arquivo passou no WSL com `lake env lean -DwarningAsError=true`: 33 declarações de controle, 37 auditorias sem dependência de axiomas e três fronteiras de importação. O build `lake build --wfail TheoLib theolib` passou com 125 tarefas. Passaram também os 23 arquivos anteriores com avisos tratados como erros e a execução da demonstração. A suíte completa contém 24 arquivos. O novo arquivo foi aprovado antes do build e da regressão; nenhuma verificação aprovada foi repetida sem mudança ou falha que justificasse a repetição.

A API já existe, portanto não houve fase de falha por declaração ausente. Durante a validação, um parâmetro com nome reservado foi renomeado e os padrões dos modelos sintéticos foram explicitados para remover dependência gerada de `propext`. As auditorias mantiveram a exigência de ausência de axiomas. O workflow recebeu o novo teste, preservando seus filtros.

A conferência local confirmou a cobertura dos 24 arquivos pelo workflow, a existência dos destinos locais nas referências alteradas e a ausência de alterações na API da biblioteca, nos perfis, nos exemplos e nos módulos legados. A completude material ampla permanece em investigação. Sem commit, push ou consulta ao GitHub; a sexta etapa permanece em andamento.
