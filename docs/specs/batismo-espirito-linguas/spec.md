# Batismo no Espírito Santo e línguas — contrato Lean aprovado

**Portão 1 aprovado pelo usuário. Portão 2 aprovado pelo usuário, incluindo as premissas de continuidade, os quatro testes comparativos e os controles das seis famílias.** A [revisão](../../pneumatologia/revisao-batismo-espirito-linguas.md) fixa a formulação, a aplicação, os quatro limites e os três complementos. Reutilizar suas edições e localizadores. O usuário autorizou a implementação e a validação integral no WSL.

## 1. Perguntas e dados

Como o pertencimento a Cristo se liga à participação no corpo e ao serviço? Quando uma fala é evidência inicial e quando é uma mensagem à igreja? A exigência assembleiana é compatível com a distribuição de 1Co 12.30? Que premissas alteram a resposta?

Criar SpiritBaptismTongues.lean em Scripture, Pneumatology, Profiles, Profiles/Bfm2000, Profiles/AssembliesOfGod e Profiles/Comparison. Preservar as APIs anteriores. A camada bíblica importa apenas Core.Scripture. A comum importa a nova camada bíblica e [Regeneração e Habitação](../../../TheoLib/Pneumatology/RegenerationIndwelling.lean). Os dois perfis importam separadamente seu antecessor e as novas definições de perfil. A comparação importa ambos.

- Usar o mesmo P, N, história permitida h, pessoa humana criada e viva p, momento t, Cristo C.christ e Espírito T.spirit. Reutilizar RecipientAt, Agents, a identificação do Filho e a natureza divina comum. Exigir correspondência dos designadores entre as duas leituras bíblicas. Uma ponte explícita identifica o corpo de Cristo com a comunidade em questão.
- Na camada comum distinguir corpo, dom, concessão, exercício, destinatário, ocasião de fala, reunião, intérprete e relato. Um corpo pode ter várias assembleias. Identificar cada ocorrência por sujeito, história, data e agente. Distinguir o dom de línguas, uma fala em línguas, a finalidade de sinal, uma mensagem à assembleia e sua interpretação. Permitir que a mesma fala cumpra mais de uma função.
- Na comparação reutilizar [SpiritEvents](../../../TheoLib/Profiles/RegenerationIndwelling.lean), Corresponds, Incorporation, Empowerment, UniqueDate e StrictChronology. Ligar os eventos ao vocabulário comum por uma relação explícita. Manter a data de observação separada da ocorrência. Registrar quem testemunha o sinal e quais dados faltam.

## 2. Leituras e aplicação

Cada leitura é uma proposição sobre o texto com seus designadores. Atribuição, interpretação e aplicação ao modelo têm hipóteses próprias. Passar a cada prova somente as leituras relevantes.

| Localizador da revisão | Resultado proposto e ponte exigida |
|---|---|
| Rm 8.9–11, 1Co 12.12–13, Ef 4.1–6 | Aplicar o todos de Paulo a quem pertence a Cristo. Obter participação no mesmo corpo, inclusive para duas pessoas distintas, e registrar o batismo em um Espírito nesse corpo. Distinguir a unidade confessada em Ef 4 da unicidade da data ou da identidade de dois atos. |
| 1Co 12.4–11,27–31, Ef 4.7–16 e 1Pe 4.8–11 | Mostrar distribuição pelo mesmo Espírito e finalidade comum. A recepção individual exige a aplicação de cada um ao destinatário. Demonstrar diversidade por duas testemunhas do texto aplicadas ao corpo, reutilizando one_body_many_gifts com a leitura anterior de 1Co 12. Para 12.30 explicitar a leitura da pergunta retórica e o domínio de exercício do dom. |
| 1Co 13.1–3,8–13 e 14.1–19,21–28,39–40 | Derivar dever de amor, edificação, inteligibilidade e ordem. Preservar a diferença entre desejo, fato e norma. Separar o sinal diante do visitante da evidência inicial. Registrar a cessação anunciada sem fixar a data. |
| Lc 3.15–17, At 1.4–8 e 2.1–13,32–41 | Identificar Jesus como quem batiza e derrama o Espírito, o poder para testemunhar e a fala concedida aos reunidos. Distinguir o agente que concede a fala dos ouvintes que reconhecem idiomas e das línguas semelhantes a fogo. Conservar os destinatários da promessa. |
| At 4.8,29–31 e 8.12–24 | Distinguir nova plenitude e ousadia da regeneração. Em Samaria reusar Samaria e samaritan_sequence. Preservar o que Simão percebeu, com modelos que variem a manifestação sob o mesmo relato. |
| At 10.44–48 e 11.15–18 | Reutilizar Caesarea e gentile_sequence. Com a recordação de Pedro, ligar o derramamento reconhecido à promessa de batismo. Distinguir línguas, louvor e reconhecimento pelos ouvintes antes da água. |
| At 19.1–7 | Reutilizar Ephesus e ephesus_sequence. Conservar batismo de João, instrução, água, mãos, línguas e profecia. A classificação anterior dos discípulos fica aberta. |

Estender ActsRecord por composição. Construir registros concretos com ordem estrita, datas válidas e sujeitos distintos. Provar tongues_in_acts para os três episódios explícitos com testemunhas próprias. Variar a aplicação a todos os presentes e a ocorrência em algum participante quando o registro for coletivo. Exigir uma premissa explícita para identificar uma recepção com a capacitação técnica de §7. Mostrar que a fala dos três mil, a de Samaria e a da nova plenitude de At 4 permanecem indeterminadas pelos relatos selecionados.

## 3. Continuidade exigida

1. Em one_body_and_service_of_belonging aplicar indwelling_of_belonging ao mesmo membro e usar efetivamente a presença e a capacitação já demonstradas. Aplicar 1Co 12 para obter a participação no corpo e, pela ponte que relaciona a capacidade de viver para Deus ao serviço comunitário, demonstrar capacidade de servir nesse corpo. Devolver a habitação e a capacidade anteriores com os resultados novos. Separar a distribuição de dons da capacidade geral e do serviço realizado. Manter explícita a fé viva quando se invocar o fruto em amor da Santificação.
2. Em integrated_birth_body_and_service obter a confissão anterior por regeneration_indwelling_of_sanctification e usar sua conclusão na nova prova. Conservar o mesmo testemunho de nascimento até t, o auxílio pessoal em um momento de fé por aid_during_faith da Perseverança e o pertencimento nesse instante. Exigir a ponte de fé para pertencimento em cada aplicação. A prova de incorporação comum dispensa a data exata. A data batista exige a premissa própria de perfil.
3. Em waiting_with_service aplicar a comparação anterior two_uses_one_resident à testemunha dos dois perfis e usar o novo resultado de pertença ao corpo. Exibir alguém já habitado, incorporado e capaz de servir que ainda aguarda a experiência de §7. A observação em dois momentos não estabelece presença em todo o intervalo. Conservar uma história alternativa com interrupção da fé. Obter habitação e serviço possível hoje mesmo sem registro de línguas e testar separadamente a hipótese de ausência real de fala.
4. Contramodelos. Retirar a regra de participação mantendo habitação, a de serviço comunitário mantendo a capacidade pessoal e a de distribuição mantendo serviço possível. Variar isoladamente Cristo, Espírito, pessoa, história, data e reunião. Exibir dois membros em um corpo, com dons distintos, e um capacitado sem serviço efetivo. Preservar as operações independentes quando a regra retirada lhes for alheia.

## 4. Assembleia e línguas

Definir obrigações relativas à reunião. Uma mensagem destinada à assembleia exige interpretação. Sem intérprete disponível, demonstrar o dever de silêncio perante a assembleia e a orientação de falar consigo e com Deus. Distinguir intérprete disponível de interpretação efetiva. Provar violação quando uma mensagem pública ocorre sem interpretação e exibir uma reunião em que se cumpre o dever de silêncio. Uma infração não torna o evento logicamente impossível.

Para 1Co 14.27 contar falantes distintos em cada reunião em que haja mensagens em línguas. Aplicar a orientação de dois ou no máximo três, por vez, com ordem dos turnos. Testar dois, três, quatro, sobreposição e reuniões distintas. Separar a instrução de não proibir indiscriminadamente da restrição local. Manter o alcance original em Corinto e explicitar qualquer extensão temporal. Testar uma oração dirigida a Deus sem mensagem pública, uma fala inicial que também se dirige à assembleia e um caso com interpretação sem amor. A classificação de oração privada permanece aberta.

## 5. Comparação confessional

Fixar o domínio antes de comparar. Para a mesma história, corpo e intervalo observado distinguir M, os membros no instante de referência, E, quem recebeu capacitação no período considerado, I, quem falou pelo Espírito como sinal inicial nessa experiência, e D, quem exerceu o dom considerado em 1Co 12.30 nesse período. Registrar separadamente possuir o dom e exercê-lo. A passagem entre esses predicados exige hipótese. Aplicar I e E ao mesmo evento por testemunha antes de projetar a pessoa. Exigir que o sinal seja inicial para cada experiência abrangida, mesmo se houver mais de uma. As conclusões sobre um período não são conclusões sobre toda a vida.

**BFM II.C e VII.** Reutilizar IncorporationAtBirth e aplicar a ponte de incorporação ao corpo comum. Exibir incorporação e serviço com e sem capacitação posterior em modelos do perfil batista. No teste de compatibilidade, ligar o ato de incorporação de II.C à leitura do parecer assembleiano de 1Co 12.13 e explicitar a escolha do referente de Ef 4.5. Manter água distinta e testar a tese de identidade de eventos com a prova temporal já disponível.

**Assembleias de Deus §§5,7–9.** Estender AlreadyIndwelt. Para cada evento capacitador exigir uma fala em línguas concedida pelo mesmo Espírito ao mesmo sujeito na própria ocasião como evidência física inicial. Registrar a relação de evidência com o evento, além da coincidência de data. Uma fala posterior ou de terceiro falha nesse teste. Conservar a mesma natureza da fala e distinguir finalidade e uso, conforme §8 e o parecer. A promessa e a busca deixam aberta a realização. Não exigir dom ministerial como campo do sinal.

### Provas comparativas e controles

1. **Coexistência.** Construir um modelo conjunto com incorporação em 1, experiência posterior em 3 e sinal nessa experiência. Um membro exerce o dom em mensagem interpretada e outro, com sinal inicial, carece do dom ministerial. Um terceiro aguarda. Exibir também todos já capacitados com sinal e apenas alguns exercendo o dom, para isolar a distinção funcional. Verificar as obrigações dos perfis sobre seus destinatários, além das testemunhas individuais.
2. **Conflito condicional.** Provar separadamente a incompatibilidade de M ⊆ E, E ⊆ I, I ⊆ D e uma testemunha em M fora de D. Extrair a segunda relação do perfil assembleiano e a testemunha da leitura aplicada de 1Co 12.30. Testar a remoção de cada premissa em modelos habitados. Retirar a evidência inicial relaxa o §8. Provar ainda a versão local com um capacitado sem exercício do dom. Uma variante que usa posse em lugar de exercício precisa declarar sua própria ponte.
3. **Relato e ausência.** Contrapor ausência real de fala no evento ao §8. Mostrar duas histórias observacionalmente iguais com ocorrência diferente. Exibir sinal sem registro, relato de fala sem capacitação estabelecida e silêncio narrativo em Samaria. Não inferir ausência de ausência de registro. Testar a retirada da ligação com o evento, da identidade do sujeito e da ação do Espírito.
4. **Uso na reunião.** Comparar o caso de sinal sem mensagem, o de sinal que também é mensagem e o de mensagem posterior. Mostrar em qual caso a norma de interpretação se aplica. A hipótese que estende essa norma a toda fala constitui teste separado.

| Outras famílias | Controle habitado obrigatório |
| --- | --- |
| Luterana, Augsburgo XXIV e Catecismo Maior, Credo §§51–53 | Mesma comunidade unida em amor com dons diferentes. Variar a compreensão do ouvinte e conservar a distinção entre língua original e ensino compreendido. |
| Reformada, Westminster I.1, XXI.3 e XXVI.1–2 | Manter comunhão nos dons e oração vocal em língua conhecida. Variar a classificação da fala como antigo modo revelatório e explicitar a premissa de cessação aplicável. |
| Anglicana, XXIV, XXXV e homilia de Pentecostes | Preservar proclamação inteligível e confissão pública por pessoa sem reprodução individual do sinal. Distinguir oração comum e sacramento de mensagem interpretada. |
| Wesleyana, Artigos XV e XVII e EUB III e XI | Exibir membro capacitado, oração e administração compreendidas. Variar inteira santificação e sinal separadamente, mantendo a capacitação comum. |

Cada leitura auxiliar conserva sua fonte e seu alcance na revisão. Testar a remoção de uma leitura e uma aplicação de cada vez. O apoio indireto e o silêncio documental não fornecem negações. Manter as quatro reservas aprovadas, inclusive continuidade ou cessação, classificação linguística, oração privada e evidência contínua.

## 6. Aceite e validação futura no WSL

Auditar com #print axioms cada teorema público e cada prova nomeada dos controles. Exigir independência de axiomas, sem sorry ou admit. Preservar Core e os contratos anteriores. Testar isolamento bíblico, comum, dos dois perfis e da comparação, sem arrastar o perfil irmão, legado ou agregadores nos pontos de entrada isolados.

~~~bash
lake build --wfail TheoLib.Scripture.SpiritBaptismTongues TheoLib.Pneumatology.SpiritBaptismTongues TheoLib.Profiles.Comparison.SpiritBaptismTongues
lake env lean -DwarningAsError=true tests/SpiritBaptismTonguesScriptureImports.lean
lake env lean -DwarningAsError=true tests/SpiritBaptismTonguesImports.lean
lake env lean -DwarningAsError=true tests/Bfm2000SpiritBaptismTonguesImports.lean
lake env lean -DwarningAsError=true tests/AssembliesOfGodSpiritBaptismTonguesImports.lean
lake env lean -DwarningAsError=true tests/SpiritBaptismTonguesComparisonImports.lean
lake env lean -DwarningAsError=true tests/SpiritBaptismTongues.lean
lake env lean -DwarningAsError=true tests/SpiritBaptismTonguesComparison.lean
lake env lean -DwarningAsError=true tests/RegenerationIndwelling.lean
lake env lean -DwarningAsError=true tests/RegenerationIndwellingComparison.lean
lake env lean -DwarningAsError=true tests/Sanctification.lean
lake env lean -DwarningAsError=true tests/Perseverance.lean
lake build --wfail TheoLib theolib
~~~

Executar ainda todos os tests/*.lean no ambiente Lake com avisos fatais e ./.lake/build/bin/theolib. Integrar os módulos aos agregadores e os sete arquivos ao workflow. Registrar comandos, auditoria, continuidade, comparação, controles e limites na ficha docs/pneumatologia/batismo-espirito-linguas-resultados.md. Atualizar plano, índice e matriz conforme o resultado.

Implementação concluída. [Resultados e validação no WSL](../../pneumatologia/batismo-espirito-linguas-resultados.md).
