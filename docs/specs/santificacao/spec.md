# Santificação — contrato Lean proposto

Portão 2 aprovado pelo usuário em 30/12/2026, incluindo a hipótese explícita de fé viva e os três testes confessionais. O usuário aprovou a [formulação comum e seus limites](../../soteriologia/revisao-santificacao.md) em 30/12/2026. As pontes e os perfis foram aprovados para o alcance delimitado abaixo.

> Por sua graça, Deus justifica o pecador mediante a fé em Jesus Cristo. Pelo Espírito Santo, Deus renova a vida de quem crê em Cristo, capacitando-o a combater o pecado e a viver para Deus. Nessa vida renovada, a fé viva se manifesta em boas obras de amor ao próximo. Essas obras não merecem a justificação.

## 1. Perguntas e escopo

Que premissa liga a justificação de uma pessoa à sua renovação? O que permite passar da capacidade à prática? A corrupção remanescente de Westminster XIII.2 exclui a inteira santificação em amor da Confissão metodista XI sob quais interpretações de perfeição e possibilidade?

As seis famílias fundamentam o núcleo conforme a revisão. Comparar formalmente os dois artigos que tratam diretamente da última pergunta. Reservar cronologia da aplicação, necessidade para a salvação final, harmonização de Tg 2 e demais limites aprovados. O legado permanece isolado.

## 2. Leituras e modelo

Em TheoLib/Scripture/Sanctification.lean importar apenas TheoLib.Core.Scripture. Seguir o padrão de Justification com SanctificationBiblicalContext sobre Subject, christ, Claim, scripture, SanctificationPremises e sanctification_claim_holds. Distinguir atribuição e sentido. Cada leitura é um predicado do sujeito cristológico, sem embutir a conclusão pessoal.

| Campo | Leitura interpretada e função |
|---|---|
| titus | Tt 3.3–8 reúne justificação graciosa e renovação pelo Espírito por meio de Cristo. |
| romansSix | Rm 6.1–14,19–22 associa participação em Cristo à entrega a Deus em santidade. |
| romansEight | Rm 8.12–14 situa o combate ao pecado na atuação do fiel pelo Espírito, lido com 8.9–11 para identificar o Espírito de Cristo. |
| galatians | Gl 5.6,13–25 liga fé em Cristo, amor e serviço no Espírito. |
| james | Tg 2.14–26 distingue a profissão morta da fé que age em favor do necessitado, com o objeto da fé identificado em 2.1. |
| ephesians | Ef 2.8–10 exclui obras como origem da salvação e as situa como finalidade em Cristo. |

Conferência complementar em 30/12/2026 de [Rm 8.9–11, NAA](https://www.bible.com/pt/bible/1840/ROM.8.NAA) e [Tg 2.1, NAA](https://www.bible.com/pt/bible/1840/JAS.2.NAA). A identificação cristológica contextual não resolve a interpretação de justificar em Tg 2.24.

Em TheoLib/Soteriology/Sanctification.lean importar o módulo bíblico e TheoLib.Soteriology.Justification. Reutilizar C, TM, J, K e tDead do [contrato anterior](../justificacao/spec.md). SanctificationModel sobre O contém renewedBySpirit, canResistSin, canLiveForGod, worksEarnJustification sobre pessoa e livingFaith, servesNeighborInLove sobre pessoa e Cristo. O último predicado significa serviço efetivo em amor como expressão da fé nesse Cristo. A unidade de avaliação é uma vida de fé, sem índice de instante individual.

SanctificationConfession C J S tDead p reúne JustificationConfession C J tDead p, renovação, ambas as capacidades, a implicação de livingFaith p C.christ para servesNeighborInLove p C.christ e a negação de worksEarnJustification p. Distinguir o mérito das obras de J.believingEarnsJustification. Preservar a condicional sobre fé viva mesmo quando ainda não há testemunho de seu exercício.

## 3. Pontes e provas obrigatórias

SanctificationBridge exige igualdade do Cristo bíblico com C.christ. Cada regra abaixo é quantificada sobre pessoas e recebe os sentidos indicados para esse Cristo. As regras expressam aplicações interpretativas condicionais. Proibir um campo que forneça a confissão inteira.

1. renew usa Tito, J.godJustifiesByGrace x, J.receivesByFaith x C.christ e J.trusts x C.christ para obter S.renewedBySpirit x. Esta é a premissa de aplicação conjunta dos benefícios.
2. resist usa Rm 8 e renovação para obter canResistSin. dedicate usa Rm 6 e renovação para obter canLiveForGod.
3. fruit usa Gl 5, Tg 2, renovação, capacidade de viver para Deus e exercício de fé viva nesse Cristo para obter serviço em amor. A exigência de fruto ao longo da vida é uma leitura substantiva. Não definir fé viva pela própria conclusão.
4. excludeMerit usa Ef 2, J.groundedInWork x C.christ tDead e J.godJustifiesByGrace x para excluir mérito das obras. Tornar explícita a aplicação da salvação de Ef 2 à justificação fundada em Cristo.

Resultados públicos propostos, com parâmetros de contexto omitidos na apresentação:

- sanctification_of_justification recebe a confissão anterior, leituras e ponte de Santificação e constrói SanctificationConfession por projeção e aplicação das quatro etapas.
- justification_and_renewal_of_atonement chama justification_of_atonement_and_faith com AtonementConfession C SM R A tDead, JustificationPremises, JustificationBridge, J.sinner p, J.trusts p C.christ e K.additional p. Aplica sanctification_of_justification ao resultado. Devolve JustificationConfession C J tDead p ∧ S.renewedBySpirit p ∧ S.canResistSin p ∧ S.canLiveForGod p. Exigir a composição real das provas. O instante identifica apenas a morte de Cristo. Conservar todas as condições adicionais.
- service_of_living_faith aplica a manifestação da confissão à hipótese S.livingFaith p C.christ e conclui serviço efetivo e ausência de mérito. Não deduzir essa hipótese da mera disponibilidade das capacidades.

## 4. Comparação confessional

Releitura direta em 30/12/2026 de [Westminster XIII.2–3, OPC](https://www.opc.org/wcf.html) e [Confissão da Evangelical United Brethren XI, UMC](https://www.umc.org/en/content/confession-of-faith). Westminster mantém remanescentes de corrupção em todas as partes da pessoa durante esta vida. XI admite obtenção da inteira santificação nesta vida por todo crente regenerado e conserva fraquezas, ignorância, enganos e possibilidade de pecar depois. A possibilidade de pecado futuro e a corrupção presente exigem predicados distintos.

Criar TheoLib/Profiles/Sanctification.lean, Profiles/Westminster/Sanctification.lean, Profiles/Wesleyan/Sanctification.lean e Profiles/Comparison/Sanctification.lean sob TheoLib. Os perfis importam a base de comparação, a comparação importa os dois perfis. A base usa o modelo soteriológico e distingue pessoas, estados possíveis nesta vida e partes da pessoa. Exigir partes habitadas. Fixar a mesma pessoa regenerada e crente em Cristo nos dois perfis. Ancorar o caso positivo na confissão comum e em um estado atual admissível. A relação admissible p s indica possibilidade para essa pessoa nesta vida, sem afirmar ocorrência ou sequência temporal.

- Westminster exige, em cada estado admissível do fiel considerado, corrupção remanescente em cada parte e combate persistente. Explicitar que estender a tese a todos os estados admissíveis é a leitura modal proposta.
- Wesleyan exige para cada crente regenerado um estado admissível de inteira santificação. Nesse estado exigir amor integral a Deus e ao próximo, justiça, santidade e libertação do poder do pecado. Manter a possibilidade de pecado posterior distinta da corrupção atual. Permitir fraqueza, ignorância e engano, sem exigir sua ocorrência universal.
- Provar por testemunha se há realização conjunta com amor perfeito e remanescente no mesmo estado. Usar dois estados distintos, um atual sem amor perfeito e outro acessível com ele, e duas partes. Exibir neste último liberdade do domínio do pecado, remanescente em ambas as partes e possibilidade de pecado posterior. O modelo verifica a consistência das distinções escolhidas. A legitimidade exegética de combinar esses predicados permanece em exame.
- Testar a hipótese adicional de que amor perfeito exclui todo remanescente no mesmo estado. Demonstrar a consequência para os dois perfis usando a testemunha metodista e uma parte habitada. Testar também a versão restrita de Westminster ao estado atual com a mesma exclusão e um estado possível distinto. Verificar cada perfil isoladamente sob a exclusão. Registrar o alcance de cada resultado sem atribuir a hipótese adicional a XI.

## 5. Controles de regressão e limites

Construir modelos concretos e provar as propriedades relevantes em Lean. Ao remover uma regra ou leitura, manter as restantes e refutar o resultado correspondente no modelo reduzido, sem inferir falsidade da simples ausência de prova.

1. Caso positivo da cadeia desde a Expiação com condição adicional satisfeita e serviço efetivo. Variar K.additional como em Justificação. Exibir dois indivíduos para impedir generalização indevida.
2. Preservar JustificationConfession sem renovação ao retirar renew. Omitir resist e dedicate separadamente e preservar a outra capacidade. Retirar fruit com fé viva e serviço falso. Retirar excludeMerit com mérito das obras verdadeiro e mérito do crer falso.
3. Retirar cada leitura separadamente, preservando as regras e demais leituras. Para Gl e Tg manter fé viva verdadeira. Mostrar atribuição com sentido falso e Cristo bíblico divergente com leituras verdadeiras apenas sobre o outro sujeito.
4. Com a confissão comum e capacidades verdadeiras, variar o exercício de fé viva e a prática. Refutar serviço incondicional e provar que fé viva com ausência de serviço contradiz a confissão. Exibir serviço sem justificação em outra pessoa para testar a inversão.
5. Na comparação, verificar que possibilidade não implica ocorrência atual, que risco futuro sozinho não implica corrupção presente e que a retirada do alcance modal altera o teste de incompatibilidade. Evitar domínios vazios e perfis satisfeitos por ausência de crentes.

## 6. Aceite

Auditar com #print axioms todos os resultados e controles nomeados, sem dependência de axiomas, sorry, admit ou postulados novos. Verificar importações isoladas das camadas bíblica, comum e comparativa, a disponibilidade das APIs anteriores e a ausência de dependências de legado e agregadores nos módulos específicos.

No WSL, a partir da raiz, executar com avisos fatais:

```bash
lake build --wfail TheoLib.Scripture.Sanctification TheoLib.Soteriology.Sanctification TheoLib.Profiles.Comparison.Sanctification
lake env lean -DwarningAsError=true tests/SanctificationScriptureImports.lean
lake env lean -DwarningAsError=true tests/SanctificationImports.lean
lake env lean -DwarningAsError=true tests/Sanctification.lean
lake env lean -DwarningAsError=true tests/SanctificationComparisonImports.lean
lake env lean -DwarningAsError=true tests/SanctificationComparison.lean
lake env lean -DwarningAsError=true tests/Justification.lean
lake env lean -DwarningAsError=true tests/Imputation.lean
```

Na integração atualizar agregadores e workflow, executar build integral, suíte completa e demonstração no WSL com avisos fatais. Registrar em docs/soteriologia/santificacao-resultados.md a continuidade, comparação, leituras, controles, auditorias, limitações e comandos efetivamente executados. Atualizar índice e plano. Implementação concluída. [Resultados e limites](../../soteriologia/santificacao-resultados.md).
