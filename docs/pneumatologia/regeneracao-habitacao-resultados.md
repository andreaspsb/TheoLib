# Regeneração e habitação do Espírito Santo — resultados

O usuário aprovou no Portão 1 a [formulação comum](revisao-regeneracao-habitacao.md), seus limites e os quatro complementos temáticos. A aprovação do [contrato Lean](../specs/regeneracao-habitacao/spec.md) no Portão 2 incluiu as duas vias bíblicas, a continuidade e a comparação. Implementação concluída e validada localmente no WSL. As fontes, os localizadores e os graus de apoio são os da revisão já realizada.

## O que a prova estabelece

A [camada bíblica](../../TheoLib/Scripture/RegenerationIndwelling.lean) distingue 19 leituras. O [módulo comum](../../TheoLib/Pneumatology/RegenerationIndwelling.lean) exige a identificação do Pai, do Filho e do Espírito, a natureza divina compartilhada e um destinatário humano criado, vivo naquele instante e naquela história admissível. As conclusões dependem das leituras e das pontes indicadas.

- **Novo nascimento.** A aplicação de Tt 3 a quem pertence a Cristo fornece uma data de vida nova até o momento examinado. Jo 3 e Tt 3 atribuem o nascimento ao Espírito nessa data. A prova de habitação funciona separadamente, sem conhecer a data do nascimento.
- **Posse do Espírito.** Na via positiva, a filiação e o envio do Espírito do Filho em Gl 4 fundamentam a posse. Na via negativa, Rm 8.9 exclui o pertencimento de quem carece do Espírito. Obter a posse por essa via exige estabilidade local depois da dupla negação. O controle com uma proposição arbitrária mostra que eliminar essa exigência em geral daria o terceiro excluído.
- **Habitação e capacidade.** A leitura pessoal de Rm 8 e 1Co 6 aplica ao membro a presença do mesmo Espírito. Rm 8 e Gl 5 fundamentam separadamente resistência e serviço. A promessa a Israel, o templo coletivo imaturo, os discípulos, a comunhão, o depósito, a recepção, o selo e a glorificação conservam destinatários e condições próprios.

## Continuidade e controles

A [integração](../../tests/RegenerationIndwelling.lean) parte de uma única confissão de Justificação e aplica Santificação ao mesmo fiel. A renovação e a confiança exigem uma ponte de pertencimento atual. A prova transporta as capacidades para o vocabulário da Santificação. A própria confissão anterior já as fornece, e o teste retira cada transporte em modelos parciais. O serviço em amor usa fé viva. A data da renovação, a ordem do exercício inicial da confiança e a profissão exterior ficam abertas.

A composição com Perseverança usa o horizonte pessoal, o exercício da fé identificado com pertencimento e a atribuição explícita do auxílio ao Espírito que habita naquela pessoa. No exemplo, o nascimento ocorre em 1, a observação em 2, a queda em 3 e o retorno em 4. Aplicar a prova ao retorno requer interpretar a confiança renovada como fé nesse instante. O teste obtém perdão e auxílio, admite pecado durante a habitação e conserva histórias de interrupção, restauração, recaída e abandono. Uma alternativa perde o pertencimento na vinda mesmo com a confissão presente completa.

Os controles variam leituras e aplicações, destinatário, identidade dos agentes, tempo, admissibilidade, ajuda e atribuição. A presença pessoal e os dons são predicados distintos. Os casos auxiliares preservam a diferença entre o templo comunitário e o fiel individual.

## Comparação confessional

Podem a incorporação na regeneração e a capacitação posterior ocorrer na mesma pessoa? A [comparação](../../TheoLib/Profiles/Comparison/RegenerationIndwelling.lean) e os [modelos concretos](../../tests/RegenerationIndwellingComparison.lean) demonstram que sim, sob as aplicações declaradas.

| Família | Resultado e alcance |
| --- | --- |
| Batista, BFM II.C e IV | O [perfil batista](../../TheoLib/Profiles/Bfm2000/RegenerationIndwelling.lean) requer incorporação no nascimento e habitação. A testemunha pertence a Cristo nesse momento. |
| Assembleiana, §§5, 7 e 9 e parecer de 2010 | O [perfil assembleiano](../../TheoLib/Profiles/AssembliesOfGod/RegenerationIndwelling.lean) preserva promessa, busca e habitação. Uma pessoa recebe poder em 3. Outra aguarda sem experiência. A primeira também distingue falta de registro e ausência real. |
| Luterana | O teste mantém a justificação e a renovação ao retirar a aplicação específica ao nascimento. Identificar os sentidos amplo e estrito exige explicitar o uso de regeneração. |
| Reformada | A testemunha sem profissão exterior admite ação pessoal do Espírito. Aplicar Westminster X.3 a alguém exige as condições do próprio artigo. |
| Anglicana | A mesma presença admite variação da recepção correta com o rito mantido. A instrumentalidade sacramental de XXVII fica reservada. |
| Wesleyana | A capacidade atual admite variação da perfeição no amor. A pergunta sobre a presença hoje permanece distinta da inteira santificação. |

As quatro últimas linhas testam os limites de inferência do núcleo. Os dois perfis de eventos recebem estruturas próprias. A comparação preserva a diferença entre os eventos declarada pelo §7. Independentemente dessa cláusula, identificar os atos com data única e posterioridade estrita produz contradição. Os controles retiram separadamente a identidade, a unicidade da data e a posterioridade. Dois atos de mesma data e finalidade podem ser distintos. Exigir que toda habitação inclua capacitação já ocorrida conflita com o fiel em espera.

Em At 8, manifestação pública e capacitação admitem presença anterior. A ausência prévia colide com pertencimento do mesmo sujeito antes das mãos. Adiar o pertencimento remove esse conflito. At 10 conserva a recepção antes da água e At 19 distingue o batismo de João, o ensino, a água e as mãos. O controle de 1Co 12 conserva membros com dons diferentes. Ficam abertas a situação de Simão, a evidência inicial de línguas, a classificação dos dons e a continuidade entre instantes observados.

## Validação local

No WSL, com avisos fatais, passaram o build dirigido dos três módulos de entrada e o build integral `lake build --wfail TheoLib theolib`. A [lista de comandos dirigidos](../specs/regeneracao-habitacao/spec.md) está na seção 8 do contrato. A regressão executou o Lean do ambiente Lake com `-DwarningAsError=true` em todos os 112 arquivos de testes, inclusive Santificação, Perseverança e Glorificação. Passaram os dois testes de conteúdo e os cinco de isolamento. A demonstração `./.lake/build/bin/theolib` terminou com sucesso.

As 153 consultas distintas de `#print axioms` retornaram independência de axiomas para 37 teoremas dos módulos e 116 provas nos controles. A primeira auditoria encontrou dependência de extensão proposicional na distinção de atos simultâneos. A prova final projeta o identificador de cada ato e compara os números. O [workflow](../../.github/workflows/lean_action_ci.yml) inclui os sete arquivos novos. A validação registrada é local.
