# Glorificação — resultados e limites

O usuário aprovou a [formulação comum como síntese bíblica e os limites](revisao-glorificacao.md) e o [contrato Lean](../specs/glorificacao/spec.md), incluindo o pertencimento a Cristo na vinda e os três testes confessionais. Implementação concluída e validada localmente no WSL.

## Continuidade com os dois recortes

Em [Glorificação](../../TheoLib/Soteriology/Glorification.lean), glorification_of_scripture_and_justification chama [resurrection_confession_of_scripture](../../TheoLib/Christology/Resurrection.lean) e [sanctification_of_justification](../../TheoLib/Soteriology/Sanctification.lean). A prova conserva a identidade de Cristo, a pessoa beneficiária e a morte histórica que fundamenta sua justificação. A cronologia estrita estabelece morte anterior à ressurreição e ressurreição anterior à vinda. A data do fundamento histórico não data a renovação da pessoa.

A [camada bíblica](../../TheoLib/Scripture/Glorification.lean) distingue afirmação e sentido. Seis leituras entram na prova principal. A confiança e a renovação pelo Espírito são aplicadas ao chamado à glória de 2Ts 2. A ressurreição corporal do Cristo identificado e a precedência histórica sustentam as primícias de 1Co 15.12–23. A interpretação de Rm 8 aplica a promessa à mesma pessoa mediante chamado, renovação, primícias, vinda, pertencimento e requisitos adicionais. Cada uma dessas aplicações é condicional à ponte interpretativa.

Na mesma vinda, 1Co 15.35–58 fornece ressurreição para a vida aos mortos e transformação aos vivos. Em ambos os casos obtém-se incorruptibilidade. Fp 3 fundamenta a conformidade corporal, 2Ts 2 a participação na glória e 1Ts 4 a comunhão permanente com o Senhor. O conteúdo de permanência é primitivo. A distinção entre mortos e vivos é fornecida para a entrada na vinda. O instante da morte do fiel e a mecânica da identidade corporal ficam abertos.

Dois resultados independentes tratam da purificação motivada pela esperança (1Jo 3) e da distinção entre vida e juízo (Jo 5). Para excluir participação na glória salvífica no caso de juízo, a prova declara ainda que essa participação implica comunhão permanente incompatível com aquele juízo.

## Testemunhas e contramodelos

Os [testes de composição e limites](../../tests/Glorification.lean) constroem testemunhas para um fiel falecido e outro vivo, com o mesmo Cristo e a mesma vinda. O terceiro personagem ressuscita para juízo. O pertencimento futuro é hipótese independente. Mesmo preservando fé viva, resistência ao pecado e primícias, retirar o pertencimento de um fiel permite um modelo sem sua glorificação. A condição suplementar também pode variar separadamente. O teste verifica a insuficiência das premissas reduzidas, deixando a perseverança aberta.

Os controles retiram as leituras individualmente e desativam cada regra em separado. Atribuição textual e verdade são distintas. As omissões comuns afetam ambos os ramos. A perda da regra dos mortos conserva o caso positivo dos vivos e vice-versa. As hipóteses auxiliares são testadas separadamente, inclusive a passagem de glória a comunhão e sua incompatibilidade com juízo. Há controles de Cristo divergente, troca de pessoa e de data, vinda anterior à Páscoa, falta de renovação com Ressurreição preservada e falta de Ressurreição corporal com Santificação preservada. Outros modelos isolam incorruptibilidade, conformidade, participação e comunhão. O vivo é transformado sem ser ressuscitado. Para o morto, mudança genérica é insuficiente.

## Comparação confessional

Pergunta anterior aos testes. A perfeição em amor nesta vida ou a perfeição da alma após a morte basta para concluir glorificação corporal naquele momento? A [história pessoal](../../TheoLib/Profiles/Glorification.lean) liga estados admissíveis e momentos. A [comparação](../../TheoLib/Profiles/Comparison/Glorification.lean) explicita as hipóteses adicionais e as [testemunhas](../../tests/GlorificationComparison.lean) verificam seu alcance.

1. [Artigo XI metodista](../../TheoLib/Profiles/Wesleyan/Glorification.lean). A possibilidade admite um estado distinto do atual. Mesmo na testemunha mais forte, com amor perfeito atual, risco posterior de pecado e mortalidade, falta incorruptibilidade. A implicação de amor perfeito para plenitude corporal conflita com a mortalidade presente. Outro modelo admite essa implicação quando se retira a restrição corporal presente.
2. [Westminster XXXII](../../TheoLib/Profiles/Westminster/Glorification.lean). A alma do falecido pode ser perfeita em santidade e estar em glória enquanto espera a redenção corporal. A regra que interpreta essa espera como ausência de plenitude corporal naquele momento produz conflito com a hipótese de plenitude imediata. Retirada a regra, um modelo conserva a espera como predicado, admite plenitude antecipada e satisfaz o resultado corporal no último dia. Esse controle testa a interpretação do predicado de espera.
3. O teorema joint_history nos testes de composição instancia a mesma pessoa regenerada e santificada em três momentos estritamente ordenados. Há amor perfeito em vida, depois perfeição da alma enquanto aguarda o corpo e finalmente glorificação corporal pela prova integrada. O segundo fiel permanece vivo na vinda. A testemunha estabelece compatibilidade dos recortes indicados sob essas leituras. A questão de Westminster XIII sobre a corrupção remanescente continua na [comparação anterior](santificacao-resultados.md).

As seis famílias dão o apoio delimitado na revisão. O teste formal dos dois artigos não decide as demais teses confessionais. Permanecem reservados o estado intermediário em geral, o calendário escatológico, a renovação cósmica, a metafísica do corpo e a força modal de Rm 8.30.

## Validação no WSL

Lean 4.37.0, a partir da raiz. Agregadores de Escritura, Soteriologia e Perfis atualizados e cinco arquivos incluídos no [workflow](../../.github/workflows/lean_action_ci.yml).

- Build dirigido dos três alvos do contrato com lake build --wfail, 46 tarefas concluídas. Build integral com lake build --wfail TheoLib theolib, 340 tarefas concluídas.
- Os 94 arquivos tests/*.lean passaram com lean -DwarningAsError=true por arquivo em lake env, incluindo Resurrection, Sanctification e SanctificationComparison. As fronteiras [bíblica](../../tests/GlorificationScriptureImports.lean), [comum](../../tests/GlorificationImports.lean) e [comparativa](../../tests/GlorificationComparisonImports.lean) passaram.
- As 86 consultas #print axioms registraram independência de axiomas. A conferência de nomes cobriu todos os 86 teoremas dos módulos e testes novos. Nenhum sorry, admit ou axioma novo encontrado.
- A demonstração ./.lake/build/bin/theolib concluiu com código zero. O invólucro da suíte retornou código 1 após informar 94 sucessos e imprimir a contagem de linhas da demonstração. Por essa incerteza, a demonstração foi conferida isoladamente. Os registros individuais da suíte e do build documentaram o sucesso das etapas anteriores. Validação local.
