# Glorificação — contrato Lean proposto

Portão 2 aprovado pelo usuário, incluindo o pertencimento explícito a Cristo na sua vinda e os três testes confessionais. O usuário aprovou no Portão 1 a [formulação comum como síntese bíblica e os limites](../../soteriologia/revisao-glorificacao.md). Reutilizam-se as conferências registradas ali, inclusive a distinção entre apoio direto das seis famílias e detalhamento paulino.

> Deus, que pelo Espírito Santo renova a vida dos que creem em Jesus Cristo, levará a salvação deles à plenitude. Na vinda de Cristo, os que morreram nele ressuscitarão e os fiéis que estiverem vivos serão transformados. Todos eles viverão para sempre com o Senhor em corpos incorruptíveis, participando de sua glória.

## 1. Perguntas e alcance

Como ligar a renovação presente da mesma pessoa à vitória corporal do mesmo Cristo? Que diferença faz estar vivo ou morto na vinda dele? Em que condições a perfeição em amor nesta vida ou a perfeição da alma após a morte implicariam que o corpo já foi glorificado?

Provar uma promessa aplicada condicionalmente. Manter explícito quem pertence a Cristo na sua vinda. Para quem já morreu, esse pertencimento designa estar entre os mortos em Cristo. Preservar as condições adicionais de cada interpretação. Deixar abertas a perseverança, a metafísica do corpo, a descrição geral do estado intermediário, a cronologia escatológica, a renovação cósmica e a força modal de Rm 8.30. O recorte trata da plenitude corporal. Isso permite que um perfil atribua glória à alma em outro sentido.

## 2. Leituras e vocabulário

TheoLib/Scripture/Glorification.lean importa apenas TheoLib.Core.Scripture. Usar GlorificationBiblicalContext sobre Subject, christ, Claim, scripture, GlorificationPremises e glorification_claim_holds, separando atribuição textual e sentido como em Santificação. Fixar em cada leitura o Cristo a que ela se refere. As leituras exprimem interpretações gerais, sem presumir o destino da pessoa do modelo.

| Leitura da revisão | Uso delimitado |
|---|---|
| 2Ts 2.13–15 | O chamado pelo evangelho orienta os santificados pelo Espírito e crentes na verdade à participação na glória de Cristo. |
| Rm 8.11–25,29–30 | O Espírito que dá vida aos corpos une renovação, esperança de redenção corporal e conformidade ao Filho. |
| 1Co 15.12–23 | Cristo ressuscitado é as primícias dos que lhe pertencem na vinda. |
| 1Co 15.35–44,49–58 | Distinguir a ressurreição incorruptível dos mortos e a transformação dos vivos. |
| Fp 3.20–21 | Cristo conforma o corpo do fiel ao seu corpo glorioso. |
| 1Ts 4.13–18 | O mesmo Senhor reúne os dois grupos para comunhão permanente. |
| 1Jo 3.1–3 | A esperança da semelhança futura motiva a purificação presente. |
| Jo 5.24–29 | Distinguir ressurreição para vida e ressurreição para juízo. |

Em TheoLib/Soteriology/Glorification.lean importar TheoLib.Soteriology.Sanctification, TheoLib.Christology.Resurrection e a nova camada bíblica. Reusar O, C, TM, SM, R e os instantes d da morte e r da ressurreição de Cristo. Acrescentar v para a vinda. Exigir R.precedes r v e vinda de C.christ em v. Derivar d anterior a v e distinção dos três instantes pela cronologia existente. Usar d em JustificationConfession e SanctificationConfession como fundamento histórico. A santificação presente é predicado pessoal sem data própria.

GlorificationModel TM distingue:

- Pertencimento a Cristo, chamado à glória e promessa de vivificação para p e C.christ. Indexar pertencimento e cumprimento por v. GlorificationConditions.additional p v declara requisitos suplementares do perfil, inclusive quando triviais.
- Condição de p imediatamente antes da intervenção em v, por tipo com dois casos, morto e vivo. Separar essa condição do resultado em v. O tipo classifica o caso fornecido, sem inferir a morte de todo crente.
- Predicados independentes para ressuscitar, ressuscitar para a vida, ressuscitar para juízo, ser transformado em vida, corpo incorruptível, conformidade corporal ao Cristo identificado, participação em sua glória e vida eterna com ele. O último exprime permanência como conteúdo primitivo. Não inferir duração infinita de um ponto temporal isolado.
- GlorifiedBody reúne incorruptibilidade e conformidade corporal ao mesmo Cristo no estado de chegada. GlorificationConfession reúne a realização própria da condição inicial, GlorifiedBody, participação na glória e vida eterna com o Senhor. Para o morto exigir ressurreição e sua destinação à vida. Para o vivo exigir transformação em vida. A confissão preserva o resultado distinto sem identificar transformação dos vivos com morte seguida de retorno.

## 3. Pontes e continuidade obrigatória

GlorificationBridge exige identidade do sujeito bíblico com C.christ. Cada regra é geral sobre pessoas. Manter as seguintes passagens separadas, com hipóteses visíveis e sem um campo que entregue a conclusão inteira.

1. Aplicar 2Ts 2 à renovação pelo Espírito e à confiança em Cristo extraídas de SanctificationConfession C J S d p. Concluir chamado à glória. A identificação dessa confiança com a fé na verdade anunciada é a interpretação proposta.
2. Aplicar 1Co 15.12–23 à ressurreição corporal de C.christ em r. Usar risenAt e bodilyRisen de ResurrectionConfession e a precedência até a vinda para identificar o Cristo ressuscitado como primícias. A projeção corporal não contém por si a promessa aos fiéis.
3. Usar Rm 8 com as primícias, renovação, chamado, pertencimento em v, vinda e condições adicionais para obter a promessa de vivificação aplicável a p. Essa é a ponte soteriológica. Manter explícita a aplicação aos que pertencem a Cristo, sem inferir o pertencimento futuro da capacidade de obedecer ou da fé viva.
4. Aplicar 1Co 15.35–58 à promessa e ao caso fornecido. Obter para o morto ressurreição para a vida com corpo incorruptível e para o vivo transformação com corpo incorruptível. Exigir regras separadas para os dois casos. Usar Fp 3 para a conformidade corporal de cada beneficiário ao Cristo ressuscitado.
5. Aplicar 1Ts 4 à reunião com o Senhor a partir de cada resultado. Obter a vida permanente com ele. Aplicar 2Ts 2 ao chamado e ao cumprimento corporal para concluir participação na glória. Declarar a passagem da finalidade ao cumprimento como regra interpretativa condicionada.
6. Tratar 1Jo 3 e Jo 5 em resultados auxiliares com premissas próprias. A esperança de semelhança motiva a purificação sem fornecer mérito ou uma quota de obras. Jo 5 distingue destinos incompatíveis de uma mesma ressurreição. A regra de exclusão de glória salvífica para o ressuscitado para juízo exige ainda que essa glória implique vida com Cristo incompatível com tal juízo. Preservar essa premissa separada.

Resultados públicos propostos:

- glorification_of_sanctification_and_resurrection recebe as duas confissões, as seis leituras principais, a ponte, a vinda, a precedência, o pertencimento e as condições. Constrói GlorificationConfession para p mediante análise da condição inicial.
- glorification_of_scripture_and_justification chama [resurrection_confession_of_scripture](../../../TheoLib/Christology/Resurrection.lean) com leituras, ponte, Encarnação e estados distintos. Chama [sanctification_of_justification](../../../TheoLib/Soteriology/Sanctification.lean) com a Justificação da mesma pessoa e suas premissas de Santificação. Usa os dois resultados na prova anterior e devolve ambas as confissões anteriores e a Glorificação. Compartilhar C, TM, SM, R e d onde aplicáveis. Conferir as igualdades de sujeitos das três camadas. Proibir substituir essa composição por uma hipótese de glorificação.
- Fornecer projeções nomeadas para mortos e vivos e prova conjunta para duas pessoas distintas na mesma vinda, com o mesmo Cristo e destino comum. Provar separadamente a precedência histórica, a motivação presente de 1Jo e o limite de Jo 5.

## 4. Comparação confessional

Reaproveitar a revisão e a comparação da [Santificação](../../soteriologia/santificacao-resultados.md). Conferência complementar de [Confissão metodista XI, UMC](https://www.umc.org/en/content/confession-of-faith) e [Westminster XXXII.1–3, OPC](https://www.opc.org/wcf.html). XI admite a inteira santificação nesta vida. XXXII.1 atribui à alma do justo falecido perfeição em santidade enquanto aguarda a plena redenção do corpo. XXXII.2–3 situa a transformação corporal no último dia.

Em TheoLib/Profiles/Glorification.lean ligar HolinessModel ao modelo comum por uma relação explícita entre estado admissível e momento da vida de p. Distinguir realização atual, possibilidade nesta vida, morte, perfeição da alma, espera de redenção do corpo e plenitude corporal. Usar TheoLib/Profiles/Wesleyan/Glorification.lean, Westminster/Glorification.lean e Comparison/Glorification.lean. Reservar os perfis ao alcance dos artigos indicados.

1. Metodista. Reusar Wesleyan.ArticleXI e Entire. Examinar a possibilidade de amor perfeito e a hipótese mais forte de sua realização atual. Construir um caso com regeneração, confissão de Santificação, amor perfeito efetivo, risco de pecado posterior e corpo ainda corruptível. Testar separadamente um estado admissível distinto do atual para impedir a passagem automática de possibilidade a ocorrência.
2. Reformada. Para o justo falecido exigir a perfeição da alma em santidade e a espera pela plena redenção corporal. Formalizar a premissa de que aguardar essa plenitude implica que ela ainda não ocorreu naquele momento. Testar se a conclusão muda retirando apenas essa interpretação da espera. Distinguir a glória da alma da conformidade corporal.
3. Comparação. Para a mesma pessoa, testar se os perfis permitem uma história com amor perfeito em vida, perfeição da alma após a morte e glorificação corporal na vinda. Reusar a prova comum no estado final. Verificar também a adição separada das hipóteses de que cada perfeição já implica GlorifiedBody no próprio momento. Identificar a premissa que produz eventual conflito. Distinguir coexistência de XI e XXXII da questão sobre corrupção remanescente de XIII. Tornar a ordem local explícita, sem exigir que todos morram. Fornecer ainda um crente vivo na vinda.

As testemunhas devem ter sujeitos e tempos distintos onde exigido, partes habitadas e casos efetivamente instanciados. Os quatro outros testemunhos confessionais fundamentam o núcleo conforme a revisão. A questão formal selecionada envolve esses dois artigos.

## 5. Controles

- Construir instâncias positivas desde as duas provas anteriores, com condição adicional satisfeita, ambos os ramos e uma terceira pessoa fora do alcance. Variar isoladamente a condição adicional e o pertencimento. Preservar a fé viva e a capacidade de resistir ao pecado em um caso sem conclusão de glória.
- Retirar a ressurreição corporal de Cristo mantendo a renovação. Retirar a renovação mantendo o Cristo ressuscitado. Mostrar o que falha em cada caso mediante modelo concreto. Trocar separadamente o Cristo dos textos, a pessoa beneficiária e a data da vinda. Confirmar a insuficiência de primícias sem aplicação e de uma vinda anterior à ressurreição de Cristo.
- Retirar cada leitura e cada regra em separado com as demais preservadas. Exibir atribuição com sentido falso. Nas duas leituras auxiliares refutar apenas a conclusão auxiliar afetada. Nas omissões de regras comuns testar os dois ramos. Verificar que perder um ramo preserva o outro.
- Exibir mera ressurreição com juízo e ausência de vida eterna. Isolar incorruptibilidade, conformidade, participação na glória e comunhão eterna por contramodelos. Testar que a classificação dos vivos dispensa morte prévia e que a conclusão para os mortos exige mais que mudança genérica.
- Para cada hipótese comparativa conservar o restante dos dados relevantes e apresentar testemunha ou incompatibilidade demonstrada. Impedir sucesso por vacuidade e distinguir ausência de derivação de negação. Nenhum controle deverá extrair perseverança da confissão anterior.

## 6. Aceite e integração

Auditar com #print axioms todos os teoremas públicos e provas nomeadas dos controles, exigindo independência de axiomas. Proibir sorry, admit e postulados novos. Testar as fronteiras bíblica, soteriológica e comparativa com nomes disponíveis e ausências esperadas de legado, agregadores e perfis alheios. Preservar Core e os contratos anteriores.

No WSL executar na raiz:

```bash
lake build --wfail TheoLib.Scripture.Glorification TheoLib.Soteriology.Glorification TheoLib.Profiles.Comparison.Glorification
lake env lean -DwarningAsError=true tests/GlorificationScriptureImports.lean
lake env lean -DwarningAsError=true tests/GlorificationImports.lean
lake env lean -DwarningAsError=true tests/Glorification.lean
lake env lean -DwarningAsError=true tests/GlorificationComparisonImports.lean
lake env lean -DwarningAsError=true tests/GlorificationComparison.lean
lake env lean -DwarningAsError=true tests/Resurrection.lean
lake env lean -DwarningAsError=true tests/Sanctification.lean
lake env lean -DwarningAsError=true tests/SanctificationComparison.lean
```

Na integração atualizar agregadores e workflow. Executar lake build --wfail TheoLib theolib, todos os arquivos tests/*.lean com avisos fatais em lake env e a demonstração ./.lake/build/bin/theolib. Registrar em docs/soteriologia/glorificacao-resultados.md as duas continuidades, comparação, controles, auditorias, comandos, resultados e limites. Atualizar índice e plano. Implementação concluída. [Resultados e limites](../../soteriologia/glorificacao-resultados.md).
