# Regeneração e habitação do Espírito Santo — contrato Lean aprovado

Portão 2 aprovado pelo usuário. A aprovação inclui as duas vias bíblicas, a continuidade com Santificação e Perseverança e os testes confessionais. O usuário aprovou no Portão 1 a [formulação, os limites e os quatro usos complementares](../../pneumatologia/revisao-regeneracao-habitacao.md). Reutilizam-se as consultas, edições, localizadores e interpretações da revisão. A aprovação dos complementos vale para este recorte. As regras de aplicação, as provas e as leituras de perfil abaixo foram aprovadas para implementação.

> Pelo Espírito Santo, Deus nos dá vida nova em Jesus Cristo. O mesmo Espírito habita em cada pessoa que pertence a Cristo e a capacita a viver para Deus.

## 1. Perguntas e decisão de modelagem

Como reconhecer a ação do mesmo Espírito no novo nascimento e na vida do fiel? Que informação a Santificação e a Perseverança já fornecem? A habitação de todo fiel é compatível com os diferentes usos confessionais de batismo no Espírito? O que uma leitura do intervalo em Samaria teria de afirmar para desafiar a proposta?

Proponho distinguir uma ação de dar vida, uma relação presente e uma capacidade. O novo nascimento terá uma testemunha temporal. A presença e a capacidade serão avaliadas por pessoa, história e momento. A ordem da demonstração organiza as razões para crer em cada afirmação e deixa aberta a prioridade causal entre graça, fé e novo nascimento.

Para uma pessoa p, Cristo c, Espírito E, história h e momento t, exigir estas conclusões centrais:

1. Aquele a quem Deus dá vida nova em Cristo nasce pelo Espírito. Identificar o Espírito como agente e Cristo como aquele em quem a pessoa recebe vida. A atribuição se refere ao novo nascimento salvífico.
2. Se p pertence a c em h e t, então o próprio Espírito E habita em p nessa história e nesse momento.
3. Nessa condição, E capacita p a resistir ao pecado e a viver para Deus. A realização do fruto em amor conserva a hipótese de fé viva da Santificação.

A prova aplicada a um fiel deverá ainda produzir um caso de novo nascimento da mesma pessoa. A ligação entre seu pertencimento e a vida recebida em Cristo será uma interpretação explícita. Um teorema independente de habitação deve funcionar sem informação sobre a data do nascimento.

## 2. Camada bíblica e hipóteses textuais

Criar TheoLib/Scripture/RegenerationIndwelling.lean, importando apenas TheoLib.Core.Scripture. Usar RegenerationIndwellingBiblicalContext sobre Subject, Claim, scripture, RegenerationIndwellingPremises e regeneration_indwelling_claim_holds. Distinguir atribuição, sentido interpretado e aplicação ao modelo. Identificar o sujeito de cada leitura segundo a passagem. Um texto que fala do Espírito sem identificar nominalmente o Filho conserva esse alcance. A identificação com o Filho e o Espírito do contexto trinitário fica nas aplicações.

| Leituras da revisão | Papel no contrato |
|---|---|
| Jo 3.1–10 e Tt 3.3–8 | Dois dados para a origem da nova vida. Jo 3 identifica a ação de nascer do Espírito. Tt 3 associa misericórdia, regeneração, renovação e a mediação de Cristo. |
| Rm 8.9–11 | Distinguir a falta do Espírito que exclui pertencimento, a identificação de Espírito de Deus e de Cristo e a relação entre ter o Espírito e sua habitação. |
| 1Co 6.12–20 | Aplicação pessoal da presença recebida de Deus ao corpo e ao serviço de Deus. |
| Rm 8.12–17 e Gl 5.16–25 | Leitura de resistência ao pecado pelo Espírito e leitura de vida orientada pelo Espírito. Distinguir a luta presente da vivificação corporal futura. |
| Ez 36.22–28 e 1Co 3.1–3,16–17 | Promessa a Israel e comunidade de Corinto como templo. Conservar referentes coletivos e provar resultado separado sobre o templo comunitário, inclusive com imaturidade. |
| Gl 4.4–7, Jo 14.15–18,25–26, 1Jo 4.11–16 e 2Tm 1.13–14 | Envio do Espírito do Filho pelo Pai, promessa do Consolador aos discípulos, comunhão e auxílio a Timóteo. Aplicações próprias sobre presença, auxílio e tarefa particular. |
| Gl 3.1–5,13–14 e Ef 1.13–14 | Recepção pela fé e selo associado à fé. Reservar a identificação de selo, habitação e instante da regeneração. |
| Jo 7.37–39, At 8.12–24, 10.44–48 e 19.1–7 e 1Co 12.4–13 | Controles sobre o horizonte da promessa, sequências de recepção e incorporação ao corpo em meio à diversidade de dons. |

Para cada resultado, passar apenas as leituras pertinentes. As duas primeiras linhas de evidência têm perguntas diferentes. Demonstrar a habitação sem depender de uma cronologia de Atos. Reservar dados próprios para a comparação de textos narrativos e de perfis.

## 3. Modelo e identidades

Criar TheoLib/Pneumatology/RegenerationIndwelling.lean. Importar a nova camada bíblica e TheoLib.Soteriology.Perseverance. Reutilizar [TrinityContext](../../../TheoLib/Core/Contexts.lean), [SamePersonAsSon e SharesTrinityDivineNature](../../../TheoLib/Christology/Incarnation.lean), o modelo temporal e a ontologia existentes. T designa Pai, Filho e Espírito. C identifica Cristo. Exigir as hipóteses de distinção pessoal e natureza divina compartilhada para situar o agente. Reaproveitar as projeções da Encarnação e da Ressurreição onde estiverem disponíveis. A designação do Espírito permanece ligada a T.spirit em todas as passagens. Controlar a troca por outra pessoa ou por um efeito impessoal.

RegenerationIndwellingModel é indexado pelo mesmo PerseveranceModel P. Usar P.History, P.actual, P.allowed e os momentos de TM. Carregar o mesmo sujeito p, o mesmo Cristo C.christ e o mesmo Espírito. A ordem local será a de R.precedes sob cronologia estrita. Toda data pessoal usada precisa ser válida na vida de p. Admitir nascimento anterior ao começo do intervalo observado, inclusive no caso de quem ainda não pode exercer profissão verbal.

| Predicado proposto | Interpretação |
|---|---|
| newLifeIn h p c b | Deus dá vida nova em Cristo a p em b. |
| bornBy h p E b | O Espírito E opera o novo nascimento de p em b. |
| belongsNow h p c t | Pertença salvífica pessoal a Cristo no instante examinado. |
| hasSpirit h p E t | A pessoa tem o Espírito no sentido de Rm 8.9. |
| indwells h E p t | O próprio Espírito habita em p. Ordem dos argumentos explicita quem habita em quem. |
| empowersResistance e empowersService | A capacitação pessoal pelo Espírito para resistir ao pecado e viver para Deus em t. |
| assistedBy h E p t | Atribuição pessoal do auxílio no momento de fé. Distinguir a identidade do agente da afirmação de que houve auxílio. |

Separar predicados de presença pessoal, dons, ação transitória e templo da comunidade. O beneficiário continua pessoa humana criada. Distinguir possuir um dom de receber a presença da pessoa divina. A comunidade não deve ser cadastrada como uma quarta pessoa divina nem confundida com um de seus membros.

Definições propostas. Regenerated reúne vida nova em Cristo e ação do Espírito no mesmo b. RegeneratedBy exige testemunha de b igual ou anterior a t para p, com a relação de existência pertinente. IndwellingConfession reúne pertencimento atual, posse, habitação e as duas capacidades no mesmo t. RegenerationIndwellingConfession reúne RegeneratedBy e IndwellingConfession. As definições deixam a fé, a justificação e o batismo fora da datação automática do novo nascimento.

## 4. Regras de aplicação e provas públicas

RegenerationIndwellingBridge deve fornecer identidades e regras gerais de aplicação, nunca a confissão inteira. Conferir Cristo e Espírito antes de transportar as leituras. Distinguir a afirmação causal sobre a obra do Espírito do estabelecimento de que a pessoa recebeu essa vida.

1. lifeOfMember. A interpretação de Tt 3 aplicada ao beneficiário da salvação em Cristo dá uma testemunha de vida nova em Cristo até o momento observado. Explicitar a passagem de pertencer a Cristo a participar dessa obra salvífica. A eventual relação entre essa vida e a fé causalmente anterior ou posterior fica em aberto.
2. birthBySpirit. Com Jo 3 e Tt 3, atribuir o novo nascimento dessa pessoa ao Espírito em b. Conservar o mesmo Filho e o mesmo beneficiário. Distinguir o novo nascimento da obediência que se segue.
3. membershipTest. Usar Rm 8.9 para obter que carecer do Espírito de Cristo exclui pertencer a Cristo. A contraposição, em Lean construtivo, produz a dupla negação de posse. Exigir uma premissa local explícita de estabilidade da posse, ou uma leitura positiva independente que dê a posse. Proponho demonstrar as duas vias em separado e usar a positiva na composição principal. A via positiva aplica o envio aos filhos de Gl 4.4–7 com a premissa declarada de filiação de quem pertence a Cristo. Mostrar que a via da contraposição dispensa a identificação com a filiação e exige sua própria premissa. Preservar a independência de axiomas das provas.
4. personalPresence. Usar Rm 8.9–11 e 1Co 6 para passar da posse à habitação pessoal. Exigir que o Espírito de Deus e de Cristo nesses textos seja o mesmo Espírito Santo. Documentar o vínculo entre a referência à comunidade em Romanos e sua aplicação ao indivíduo. A prova recebe pertencimento determinado independentemente da habitação.
5. enable. Aplicar Rm 8.12–17 e Gl 5 em regras distintas à presença pessoal. Obter capacidade de resistir e de viver para Deus. A passagem a uma ação de serviço ao próximo requer a hipótese de fé viva e a regra de fruto já formalizada.
6. Aplicações auxiliares. Provar, em separado, a presença no templo comunitário e a diferença entre presença e maturidade, a ação prometida pelo Pai e o auxílio ao dever de Timóteo. Associar fé, recepção e selo com regras explícitas. Identificar o povo de Ez 36 e os destinatários de Jo 14 antes de estender a aplicação. Preservar o limite histórico de Jo 7.

Teoremas principais propostos, com argumentos de contexto omitidos na apresentação.

- regeneration_of_new_life obtém o agente de um novo nascimento identificado.
- spirit_of_belonging_by_contraposition e spirit_of_belonging_by_adoption separam as duas vias. Na primeira, mostrar a dedução até a dupla negação antes da hipótese de estabilidade.
- indwelling_of_belonging obtém habitação e capacitação para quem pertence ao Filho, sem receber o instante do novo nascimento. A via por adoção assume a filiação como proposição teológica local. A conclusão universal aprovada deve poder ser instanciada também para quem carece de capacidade de profissão exterior.
- regeneration_and_indwelling_of_belonging combina o testemunho do novo nascimento com a habitação no instante de observação. Exigir a mesma pessoa, Cristo, Espírito e história. Os resultados genéricos recebem a história admissível e o momento da pessoa viva como parâmetros.

## 5. Continuidade com Santificação e Perseverança

Usar as APIs atuais, preservando os módulos anteriores. Distinguir d, a morte de Cristo, de a, o presente do fiel, b, o instante testemunhado de seu novo nascimento, e, o termo de sua vida de fé, e v, a vinda. O instante b pode coincidir com a ou precedê-lo. O recorte não impõe prioridade entre b e o primeiro ato de fé.

### Santificação

Usar [sanctification_of_justification](../../../TheoLib/Soteriology/Sanctification.lean) com JustificationConfession, leituras e ponte de Santificação. Empregar o resultado para a mesma pessoa em uma prova chamada regeneration_indwelling_of_sanctification.

- A confiança em Cristo que vem de s.justified.faith, a renovação s.renewed e a regra identify da [Perseverança](../../../TheoLib/Soteriology/Perseverance.lean) fornecem os dados presentes. Explicitar uma leitura de aplicação que, para esse fiel renovado que confia em Cristo, estabelece o pertencimento pessoal a Cristo agora. Ela exige a identificação de Cristo e do destinatário. O perfil de recepção ou uma hipótese local pode suprir a passagem. Evitar qualquer definição de pertencimento em termos de habitação.
- Usar o pertencimento para obter o resultado de novo nascimento e habitação. A ligação entre S.renewedBySpirit e a obra do Espírito no novo nascimento é uma interpretação sobre a renovação salvífica desta pessoa. Testar separadamente uma renovação de conduta sem informação sobre a origem da vida. Não definir o nascimento como mera cópia do predicado anterior.
- Provar a concordância da capacitação para resistir e servir com S.canResistSin e S.canLiveForGod no caso atual por uma regra explícita de aplicação das capacidades novas ao vocabulário anterior. Apresentar um resultado que use essa aplicação, bem como o resultado obtido diretamente da confissão anterior, deixando visível a redundância das duas conclusões já disponíveis. Para testar a necessidade da regra, usar um modelo com as capacidades temporalmente indexadas e sem a confissão anterior completa.
- Provar a consequência de serviço em amor por s.fruit quando se acrescenta S.livingFaith p C.christ. Exibir a confissão nova com capacitação e sem a premissa de fé viva, sem serviço efetivo em um modelo. Distinguir capacidade de sua realização.

### Perseverança

Em perseverance_with_indwelling chamar [perseverance_of_sanctification](../../../TheoLib/Soteriology/Perseverance.lean) com Horizon, CommonReadings e PerseveranceBridge, preservando as condições, o risco de pecar e o perdão condicionado ao retorno. Devolver PerseveranceConfession e RegenerationIndwellingConfession no presente da história atual, além da atribuição do auxílio ao Espírito. Exigir que a leitura pneumatológica do auxílio aplique o testemunho pessoal da presença à ajuda efetivamente afirmada por P.helped. A identificação do agente é uma premissa interpretativa separada. Para torná-la verificável, exigir que o resultado reúna P.helped na história e no momento pertinentes, a habitação de T.spirit e assistedBy para o mesmo destinatário. Omitir separadamente cada premissa da atribuição e conservar as conclusões anteriores que independem dela.

Em aid_during_faith usar a dependência já demonstrada pela Perseverança. Para cada história admissível e momento válido de fé, aplicar a identificação local desse exercício de fé com o pertencimento a Cristo nesse instante, obter a habitação e, com o auxílio de Perseverança, concluir auxílio pelo mesmo Espírito. Delimitar a aplicação às histórias em que o modelo fornece essas condições. Evitar inferir pertencimento da mera profissão de fé. Manter a distinção entre P.faith e S.livingFaith.

Como teste de integração, exigir uma pessoa ligada à mesma confissão de Justificação. Construir a Santificação por sanctification_of_justification, usar essa prova nas duas continuidades e devolver o testemunho de nascimento, a habitação e a capacitação em a, a confissão de Perseverança, o auxílio pessoal atribuído ao Espírito em a e a promessa de perdão para uma queda e um retorno concretos. Exibir uma segunda pessoa e outra história em que permutar o tempo, o Cristo ou o beneficiário altera a conclusão.

Em living_with_risk compor a presença atual, a capacidade de resistir da nova camada e resistance_and_risk. Instanciar uma testemunha que ainda pertence a Cristo, é habitada pelo Espírito e cai em pecado. Separar da testemunha de abandono da fé. Exigir um controle com perdão e confiança renovada e verificar que isso não fixa o pertencimento para toda história futura.

Preservar o [contramodelo de Perseverança](../../../tests/Perseverance.lean) em uma extensão concreta. Provar que uma confissão completa de Regeneração e Habitação hoje, inclusive com fé viva e serviço, é compatível com uma alternativa sem pertencimento ao mesmo Cristo na vinda. Preservar a promessa condicional de perdão e as demais regras. Distinguir o alcance da afirmação comum da garantia que os perfis possam acrescentar.

## 6. Comparação confessional

As seis famílias entram no registro documental aprovado. Para cada uma, manter os localizadores e funções dos documentos na [revisão](../../pneumatologia/revisao-regeneracao-habitacao.md), com um controle habitado da ressalva de perfil indicada na tabela. Proponho formalizar as duas aplicações que dão sentidos particularmente distintos à expressão batismo no Espírito. A comparação considera uma pessoa concreta vinculada à síntese comum, com contextos não vazios e sujeitos e atos identificáveis.

A pergunta é se a incorporação ao corpo de Cristo na regeneração e a experiência de poder para serviço posterior ao novo nascimento podem ser afirmadas conjuntamente, e o que seria necessário para concluir que ambas designam um mesmo acontecimento.

Criar TheoLib/Profiles/RegenerationIndwelling.lean e módulos de mesmo nome em Bfm2000, AssembliesOfGod e Comparison. Usar uma relação de precedência estrita com as provas locais de irreflexividade e transitividade. Separar evento, pessoa, Cristo, Espírito, momento e finalidade. Distinguir o instante da regeneração do instante de observação. A data do evento identificado é única. Permitir atos distintos no mesmo instante. Manter independentes incorporação, presença, plenitude para o serviço e batismo em água.

| Testemunho | Obrigação de perfil e limite |
|---|---|
| BFM 2000 II.C e IV.A–C | Para um beneficiário identificado como crente regenerado, exigir evento de incorporação pelo Espírito no corpo de Cristo no momento do novo nascimento. Preservar a habitação de IV.C. A identidade com uma capacitação posterior precisa de argumento próprio. |
| Assembleias de Deus dos EUA, art. V §§5, 7 e 9 com parecer de 2010 | Manter o Espírito como agente do novo nascimento e habitante de quem pertence a Cristo mesmo enquanto aguarda capacitação. Aplicar a distinção e a posterioridade de §7 se o batismo capacitador ocorrer. Representar a promessa e o chamado a buscá-lo sem deduzir experiência consumada em toda pessoa. |
| Luterana | Preservar a distinção de sentidos do Epítome III §8 e a atuação pessoal descrita na Declaração Sólida. A ponte que identifica renovação e regeneração requer sentido declarado. |
| Reformada | Preservar o caso de Westminster X.3 em que a incapacidade de profissão exterior não impede a obra do Espírito. A aplicação exige o antecedente próprio do perfil. |
| Anglicana | A homilia aprovada apoia novo nascimento e habitação diretamente. Manter o uso instrumental e a recepção correta de XXVII como questões a representar em perfil sacramental. |
| Wesleyana | Preservar a pergunta de Wesley sobre o estado atual, a habilitação de IX e XI e a distinção da inteira santificação. O nascimento e a presença hoje não decidem a perfeição no amor. |

Provas e controles comparativos propostos.

1. Exibir uma pessoa que pertence a Cristo e em quem o Espírito habita quando nasce de novo. Ela é incorporada nesse instante, ainda aguarda capacitação específica e, em momento posterior, tem essa experiência. Provar a coexistência dos dois perfis nesta interpretação, permitindo que um mesmo Espírito opere com finalidades distintas. A habitação no instante do novo nascimento é concretizada na testemunha por pertencimento nesse instante. Declarar uma regra de perfil que situe a habitação no novo nascimento quando o texto do perfil a requerer. A presença em dois pontos, isoladamente, não demonstra continuidade em todos os pontos intermediários.
2. Provar que identificar os dois acontecimentos para essa pessoa obriga o mesmo evento a ocorrer no instante inicial e estritamente depois dele, contrariando a unicidade de data e a irreflexividade. Demonstrar separadamente que uma finalidade comum ou o mesmo agente por si só não basta para identificar eventos. Testar a retirada da identidade, da data única e da posterioridade uma de cada vez na incompatibilidade temporal. A diferença de eventos declarada pelo próprio §7 já exclui a identidade independentemente das datas. Isolar a prova temporal desse segundo argumento antes de variar suas hipóteses. Controles que relaxam uma cláusula de perfil serão identificados como tais.
3. Exibir outra pessoa já habitada e ainda à espera, sem batismo capacitador observado. Demonstrar que a promessa e o dever de buscar são compatíveis com esse caso. Se toda habitação exigir experiência capacitadora já ocorrida, derivar o conflito com essa testemunha. Testar ainda o caso de mero desconhecimento da experiência sem afirmar sua ausência.
4. Variar o sujeito ou o momento. Uma diferença de datas para pessoas diferentes não refuta a tese sobre o mesmo fiel. A mesma data atribuída a dois atos não prova sua identidade. Reservar a evidência inicial de línguas e a classificação dos dons. A comparação não conclui equivalência nem incompatibilidade global entre as seis famílias.

## 7. Controles de interpretação e limites

- Retirar uma leitura e uma regra de aplicação de cada vez, mantendo as demais relevantes. Exibir contraexemplos com atribuição dada e sentido falso, Cristo trocado, Espírito trocado, destinatário trocado, história inadmissível, pessoa ausente e momento errado. Exigir sujeitos reais e momentos habitados no domínio.
- Variar isoladamente novo nascimento, posse, habitação, capacitação, serviço e dons. Admitir atividade do Espírito antes do novo nascimento em um modelo. Um dom ou efeito isolado não estabelece presença pessoal. Manter a distinção entre templo comunitário e pessoal. Mostrar também que pessoa habitada pode continuar imatura.
- Testar a passagem do pertencimento à posse do Espírito em Rm 8 com aplicação individual própria. A direção inversa e o recebimento inicial ficam separados. Omitir a estabilidade na via negativa e provar a dupla negação. Para justificar a necessidade construtiva da hipótese, testar a passagem geral de dupla negação a afirmação por redução a uma regra lógica conhecida, sem acrescentar axiomas. Um modelo clássico de proposições não refuta essa passagem.
- Modelar At 8 com recepção da Palavra, batismo em água e imposição de mãos em ordem. Comparar uma interpretação em que a recepção posterior manifesta publicamente a presença, outra em que marca capacitação e outra em que se afirma ausência prévia da habitação. A última colide com a universalidade se a mesma pessoa já pertence a Cristo antes da imposição. Retirar essa identificação, variar o tempo de pertencimento e mostrar a diferença. At 10 e 19 devem conservar suas sequências e condições próprias. Não inferir salvação de Simão da profissão ou do rito.
- Exibir dois modelos com ordens distintas entre o exercício da fé e o instante do novo nascimento, mantendo o núcleo e a relação de pertencimento em observação posterior. Distinguir o exercício inicial da confiança da classificação salvífica usada para a prova. O modelo atesta o que a formulação deixa aberto. A escolha de uma ordem depende de interpretação de perfil.
- Testar fé atual e auxílio sem premissa de pertencimento, pertencimento atual sem pertencimento na vinda, fé interrompida e restauração, e a retirada de cada aplicação em morte e vida quando pertinente. Distinguir presença do Espírito e firmeza sem pecado. Verificar que os resultados auxiliares sobrevivem quando a regra retirada lhes é alheia.

## 8. Aceite e validação

Auditar com #print axioms todos os teoremas públicos e provas nomeadas dos controles. Exigir independência de axiomas, sem sorry, admit ou novos postulados. Preservar Core, os contratos anteriores e o sentido de cada perfil. Provar isolamento da camada bíblica, da camada comum sem perfis, dos dois perfis sem importar o par e da comparação sem legado ou agregadores. Adotar avisos fatais. Na raiz, no WSL, executar:

```bash
lake build --wfail TheoLib.Scripture.RegenerationIndwelling TheoLib.Pneumatology.RegenerationIndwelling TheoLib.Profiles.Comparison.RegenerationIndwelling
lake env lean -DwarningAsError=true tests/RegenerationIndwellingScriptureImports.lean
lake env lean -DwarningAsError=true tests/RegenerationIndwellingImports.lean
lake env lean -DwarningAsError=true tests/Bfm2000RegenerationIndwellingImports.lean
lake env lean -DwarningAsError=true tests/AssembliesOfGodRegenerationIndwellingImports.lean
lake env lean -DwarningAsError=true tests/RegenerationIndwellingComparisonImports.lean
lake env lean -DwarningAsError=true tests/RegenerationIndwelling.lean
lake env lean -DwarningAsError=true tests/RegenerationIndwellingComparison.lean
lake env lean -DwarningAsError=true tests/Sanctification.lean
lake env lean -DwarningAsError=true tests/Perseverance.lean
lake env lean -DwarningAsError=true tests/Glorification.lean
```

Na integração, atualizar o índice, o plano e os agregadores, acrescentar TheoLib/Pneumatology.lean e os novos testes ao workflow. Executar o build integral com lake build --wfail TheoLib theolib, todos os tests/*.lean em lake env com avisos fatais e a demonstração ./.lake/build/bin/theolib. Registrar em docs/pneumatologia/regeneracao-habitacao-resultados.md os comandos, a auditoria, as duas continuidades, a comparação, a cobertura das seis famílias, os limites e as premissas efetivamente usadas.

O usuário aprovou a implementação e a validação integral no WSL.

Implementação concluída. [Resultados e validação no WSL](../../pneumatologia/regeneracao-habitacao-resultados.md).
