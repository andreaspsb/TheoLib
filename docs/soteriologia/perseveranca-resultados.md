# Perseverança e afastamento da graça — resultados e limites

O usuário aprovou a [formulação comum, os limites e os dois complementos assembleianos](revisao-perseveranca.md), bem como o [contrato Lean](../specs/perseveranca/spec.md) com histórias alternativas, fé final distinta da fé ininterrupta e testes das seis famílias. As referências, edições e leituras confessionais são as da revisão aprovada. A implementação foi validada no WSL.

## O que fornece o pertencimento na vinda?

A [camada bíblica](../../TheoLib/Scripture/Perseverance.lean) distingue atribuição e sentido em doze leituras. Para a reunião na vinda são reutilizadas as leituras de 1Co 15 e 1Ts 4 da Glorificação. As regras de aplicação são hipóteses interpretativas. O Lean verifica as consequências de cada leitura admitida.

O [módulo soteriológico](../../TheoLib/Soteriology/Perseverance.lean) compõe três resultados.

1. perseverance_of_sanctification toma a [Santificação](santificacao-resultados.md) da mesma pessoa, a confiança que vem da Justificação e a renovação pelo Espírito. A regra de identificação aplica a confiança ao presente. A morte de Cristo continua sendo o fundamento histórico. Hb 3 sustenta o chamado a permanecer. 1Pe 1 liga o auxílio à fé exercida. A exposição à tentação, 1Co 10 e 1Jo 2 dão uma história admissível com pecado posterior. O arrependimento dessa falta e a confiança renovada levam, pela regra de confissão e por 1Jo 1 e 2, ao perdão em Cristo. Lc 22 trata de Pedro e Gl 6 fundamenta o dever de restaurar com mansidão e vigilância.
2. belonging_of_perseverance reúne confiança inicial e fé no termo. Para o falecido, a regra de 1Ts 4 aplica a fé ao morrer em Cristo. A inclusão na vinda usa essa morte em Cristo, as primícias de 1Co 15 e a reunião de 1Ts 4. Para o vivo, o termo coincide com a vinda. A regra dos vivos usa a fé nesse momento. O falecido dispensa atos de fé no intervalo após a morte.
3. glorification_of_perseverance compõe as provas anteriores com a Ressurreição corporal do mesmo Cristo e chama a [prova validada de Glorificação](glorificacao-resultados.md). Devolve a confissão de Perseverança, o pertencimento demonstrado e a confissão de Glorificação. A continuidade preserva a vinda, a ordem temporal e a condição adicional. A fé terminal entra como evidência própria ou por garantia de perfil demonstrada. O controle additional_only conserva pertencimento e regras da Glorificação e retira apenas a condição adicional, refutando a confissão final nessa interpretação.

## Histórias e controles de continuidade

Nos [testes](../../tests/Perseverance.lean), os instantes 0 e 1 representam morte e Ressurreição de Cristo. As histórias partem do presente 2, com a mesma pessoa, o mesmo Cristo, fatos anteriores comuns e a mesma classificação na vinda. O fiel falecido morre em 5 e o vivo chega à vinda em 6. A prova simultânea os reúne nessa vinda e mantém uma terceira pessoa fora da conclusão.

A história atual do exemplo positivo tem queda em 3, retorno em 4 e fé subsistente. Outra história admite interrupção em 3 e retorno em 4 com fé no termo. A propriedade Unbroken implica EndFaith. O caso de interrupção refuta a inversa. Uma terceira história registra perdão e novo afastamento. Outra admite falta sem retorno observado até o termo. Também se admite uma vida sem queda no intervalo. A capacidade de resistir coexiste com a possibilidade de pecar.

O teste common_without_guarantee preserva Santificação, fé viva e a confissão comum de Perseverança, com uma alternativa sem pertencimento nem Glorificação. Um segundo modelo toma esse desfecho como atual. O [controle da Glorificação](../../tests/Glorification.lean#L350) permanece válido. Assim a insuficiência das premissas comuns e a interpretação confessional de uma apostasia são questões separadas.

Os controles isolam identificação da fé, exortação, auxílio, tentação, vulnerabilidade, arrependimento, confiança renovada, confissão e perdão. Variam separadamente os textos e as regras do caso de Pedro, da restauração do próximo e da inclusão de mortos e vivos. Há testemunhas com atribuição e sentido falso, Cristo divergente, troca de pessoa, data e ordem, fé no instante errado e perda das condições de cada ramo. Os casos de omissão refutam o resultado na interpretação construída. A ausência de prova em um perfil não autoriza negar o pertencimento de uma pessoa.

## Comparação de seis famílias

Pergunta formulada no contrato. Em que condições as afirmações de preservação e de afastamento se excluem? O [modelo de perfis](../../TheoLib/Profiles/Perseverance.lean) distingue a classificação inicial, o benefício, o intervalo e o conjunto de histórias admissíveis. A presença de uma história atual admissível permite aplicar uma garantia a ela. A [comparação](../../TheoLib/Profiles/Comparison/Perseverance.lean) testa a incompatibilidade e os [modelos concretos](../../tests/PerseveranceComparison.lean) variam cada identificação.

| Testemunha | Resultado condicional e limite |
|---|---|
| [Augsburgo XII](../../TheoLib/Profiles/Augsburg/Perseverance.lean) | Há perda do Espírito e retorno com perdão. O modelo preserva a justificação quando distingue os benefícios. Igualar o benefício perdido ao protegido em todo o intervalo produz conflito. Para fornecer pertencimento, ainda se requer fé terminal ou outra ponte justificada. |
| [Westminster XI.5 e XVII](../../TheoLib/Profiles/Westminster/Perseverance.lean) | XI preserva justificação para o justificado. XVII aplica a proteção do estado de graça ao aceito, chamado eficazmente e santificado. Cada via precisa da ligação declarada entre benefício e fé terminal. Há pecado grave com desagrado paterno e perda de consolo por dois instantes distintos, preservação da graça e restauração de consolo. |
| [Artigos anglicanos XVI e XVII](../../TheoLib/Profiles/Anglican/Perseverance.lean) | Afastamento e restauração de quem recebeu o Espírito coexistem com a promessa aos eleitos. Para a via de XVII exigem-se eleição da pessoa e interpretação que ligue salvação à fé terminal. A diferença entre grupos é testada com um eleito real no modelo. |
| [BFM 2000 V](../../TheoLib/Profiles/Bfm2000/Perseverance.lean) | O teste by_profile usa confiança inicial e renovação como critério interpretativo de verdadeiro crente. A cláusula de fé final fornece o dado para a composição efetiva. A cláusula sobre aceitos e santificados protege a graça e requer ligação à fé. Mantida a classificação atual e ampliado o conjunto de histórias, a garantia precisa de nova demonstração. |
| [Artigos metodistas XII, Confissão EUB IX e XI](../../TheoLib/Profiles/Wesleyan/Perseverance.lean) | O regenerado pode afastar-se e retornar. A vigilância continua após inteira santificação. A classificação como regenerado ou justificado admite sujeito ainda sem inteira santificação. Os testes contrastam perda seguida de restauração com uma extensão que admite perda final. A aplicação comum exige fé no termo. |
| [Assembleias de Deus dos EUA](../../TheoLib/Profiles/AssembliesOfGod/Perseverance.lean) | A união viva conserva o benefício mediante fé. A leitura dos Estatutos IX.B §1 como possibilidade positiva de perda é explícita. O parecer de 2017 informa a promessa de retorno arrependido. Há modelo com perda temporária de salvação e restauração garantida ao final e outro com alternativa de perda terminal sob resistência. Para aplicar a continuidade comum requer-se evidência de fé no termo. |

No modelo comparativo a história atual é a do retorno. Na faixa estreita de alternativas a perda no momento 2 é seguida de retorno em 3 e restauração no termo 4. A faixa ampla inclui ainda uma alternativa sem retorno. Ambas conservam os dados iniciais e a história atual. A perda possível do benefício durante o percurso contradiz proteção contínua desse mesmo benefício. Uma perda apenas temporária é compatível com garantia no termo.

O teste de Westminster e BFM diante da perda terminal assembleiana produz conflito sob identificação da pessoa uma vez salva com os destinatários da garantia, transferência do benefício protegido para salvação e cobertura da história de perda pela garantia. Os controles variam uma condição por vez. A hipótese ToFaith também é testada isoladamente. Uma interpretação pode manter o predicado de justificação e ainda carecer da ligação com a confiança no termo. A prova formal dessa independência aparece em state_without_faith_link. A comparação entre seis famílias diz respeito a essas aplicações documentadas. Os modelos não classificam indivíduos reais.

Jo 10 exige identificação independente da ovelha e aplicação da promessa. Em Jo 15 e Lc 8 a identificação de ramo e ouvinte com o justificado é variável. Hb 6 testa o conflito de estender impossibilidade de renovação a todo pecado diante de um arrependimento concreto. Gl 5 distingue a procura de justificação pela lei de uma falta qualquer. As alternativas nominais e os testes de remoção tornam explícito o que depende das leituras suplementares.

## Onde conferir a implementação

- [Provas da continuidade](../../TheoLib/Soteriology/Perseverance.lean#L182), [aplicação aos dois fiéis](../../tests/Perseverance.lean#L279) e [composição por perfil](../../tests/Perseverance.lean#L374).
- [Teste sem garantia comum](../../tests/Perseverance.lean#L379), [condição adicional isolada](../../tests/Perseverance.lean#L609) e [controle da faixa de histórias](../../tests/PerseveranceComparison.lean#L170).
- [Revisão dos seis testemunhos](revisao-perseveranca.md) e [matriz de referência](../fundamentos/matriz-confessional.md).

## Validações executadas

WSL, Lean 4.37.0. Os avisos foram tratados como erros. O Core e os contratos Lean anteriores foram preservados.

- Build dirigido com lake build --wfail TheoLib.Scripture.Perseverance TheoLib.Soteriology.Perseverance TheoLib.Profiles.Comparison.Perseverance, concluído com 54 tarefas. Build integral lake build --wfail TheoLib theolib, concluído com 370 tarefas.
- Em lake env, lean -DwarningAsError=true para os dois testes de provas, três fronteiras de camadas e seis fronteiras confessionais da Perseverança, mais Sanctification.lean e Glorification.lean. Todos passaram. Incluídos onze arquivos na [rotina de CI](../../.github/workflows/lean_action_ci.yml) e os módulos nos três agregadores.
- Regressão de todos os 105 arquivos tests/*.lean em lake env, um processo lean -DwarningAsError=true por arquivo, 105 sucessos. Demonstração ./.lake/build/bin/theolib concluída com código zero. Após reforçar controles pastorais e comparativos, os dois arquivos de provas alterados foram validados de novo com os mesmos avisos fatais. Os registros dos 105 arquivos correspondem às versões finais, considerando essas revalidações.
- A auditoria inicial detectou propext e Classical.choice nas funções que escolhiam o grupo, o benefício e a leitura em modelos de teste. Os modelos passaram a usar os recursores primitivos dos tipos de índices. Cada uma das 178 consultas #print axioms terminou sem dependência de axiomas, cobrindo 32 teoremas públicos e 146 provas nomeadas de controle. Ausência de sorry, admit e postulados novos verificada nos módulos e testes deste tema. Uma chamada ao shell retornou erro por causa de um caractere de fim de linha após os testes dirigidos. A execução corrigida confirmou as saídas dos testes e da demonstração.

## Decisões de alcance

A perseverança incondicional, a possibilidade de perda definitiva de todo justificado, a condenação de uma pessoa concreta, o pecado imperdoável e a certeza subjetiva da salvação permanecem fora da síntese comum. Mesmo a privação de um benefício no termo exige uma interpretação adicional para concluir condenação. Pneumatologia é o próximo recorte da ordem aprovada.
