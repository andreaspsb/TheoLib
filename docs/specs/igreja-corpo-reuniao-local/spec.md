# Igreja e reunião local — contrato Lean aprovado

**Portões 1 e 2 aprovados pelo usuário, incluindo as premissas de continuidade, as quatro comparações e os controles das seis famílias.** A [revisão das seis famílias](../../eclesiologia/revisao-igreja-corpo-reuniao-local.md) fixa a formulação, a aplicação ao encorajamento, os quatro limites e os três complementos. Reutilizam-se as edições, os localizadores e as paráfrases ali conferidos. A ficha de resultados registra a API implementada. O usuário autorizou a implementação e a validação integral no WSL.

> A Igreja é o corpo de Cristo. Sob o senhorio de Cristo, os fiéis se reúnem para ouvir a Palavra de Deus e adorar. Devem servir uns aos outros em amor, conforme os dons recebidos, para a edificação de todos.

## 1. Perguntas e arquitetura

Como a pertença ao mesmo corpo se manifesta na comunidade reunida? Quando a capacidade de servir se liga ao dever pessoal de encorajar? Se duas fontes aplicam critérios diferentes, estão classificando a mesma comunidade, o mesmo vínculo, a mesma reunião ou a mesma ação?

Criar ChurchAndLocalAssembly.lean em Scripture, Ecclesiology, Profiles, nos seis diretórios confessionais existentes e em Profiles/Comparison. A camada bíblica importa somente Core.Scripture. A comum importa essa camada e [Pneumatologia](../../../TheoLib/Pneumatology/SpiritBaptismTongues.lean). Os perfis usam um vocabulário de comparação próprio, com entradas independentes. A entrada Wesleyan reunirá MethodistArticles e Eub com testemunhos separados. Somente a comparação reunirá os seis perfis. A [prova batismal existente](../../../TheoLib/Profiles/Comparison/BaptismRecipients.lean) poderá ser importada no teste de integração de perfis. Preservar suas hipóteses.

Reutilizar O, TM, P, N, U : BodyLife N e A : Speech U do mesmo contexto. Reutilizar a história admitida h, o momento t, o mesmo Jesus Cristo C.christ e o mesmo Espírito T.spirit. Verificar Alignment, Agents, distinção pessoal e natureza compartilhada. Cada pessoa a quem se aplicar o dever concreto precisa de RecipientAt na história e data em questão. Nenhuma propriedade humana é atribuída a uma instituição.

| Dado proposto | Distinção exigida |
| --- | --- |
| LocalChurch e A.Meeting | Uma comunidade pode reunir-se várias vezes. Registrar comunidade responsável, história, momento e ocorrência da reunião. Uma reunião possível pode ser cancelada. |
| recognized, manifests, A.assembly | Reconhecimento da comunidade segundo premissas identificadas, manifestação local do corpo e referência da reunião a U.church. Tornar explícita a ligação entre os três. Conservar duas comunidades distintas que manifestam o mesmo corpo. |
| U.member, attached, admitted, present | Participação no corpo, vínculo comunitário, admissão segundo um perfil e presença. Indexar vínculo e admissão por comunidade, história, sujeito e data. A presença exige reunião realizada. Distinguir a decisão de admissão no passado do estado atual. |
| wordAim, worshipAim, hears, worships | Distinguir o fim da reunião, a atividade ocorrida e a recepção pessoal. Um visitante pode ouvir sem confessar. |
| U.gives, U.able, fitFor, opportunity | Distinguir o dom concedido, a capacidade geral, a aptidão para uma necessidade e uma oportunidade concreta. O mesmo dom não precisa estar presente em todos. |
| obligation, encourages, benefits | Dever dirigido a um agente e destinatário, gesto realizado e benefício recebido. Cada dever identifica história, comunidade, ocasião e conteúdo. |

A unidade da Igreja em Cristo não exige que o tipo U.Body tenha um só valor. O mesmo identificador U.church deve atravessar as provas. O vínculo local não será uma abreviação da incorporação ao corpo. Admitir um visitante que pertence a Cristo e tem vínculo com outra comunidade.

## 2. Escritura e regras de aplicação

Usar afirmação, sentido e designadores separados, conforme o padrão de ScriptureModel. Receber em cada prova as leituras pertinentes e as regras que as aplicam. Reutilizar leituras anteriores quando cobrirem o trecho e o sentido. Uma aplicação nova aos versículos sobre os fracos, os visitantes ou a igreja local terá leitura identificada.

| Passagens da revisão | Conteúdo e aplicação |
| --- | --- |
| Ef 1.20–23, Ef 4.1–16 | Situar o corpo sob Cristo e aplicar a unidade no Espírito ao crescimento em amor. Conservar a contribuição diversa das partes e a preparação para servir. |
| 1Co 1.1–3 e 12.4–13,21–28 | Aplicar a atribuição paulina de corpo aos destinatários de Corinto. Para outra comunidade exigir identificação com Cristo e uma ponte que aplique o exemplo local à comunidade reconhecida. Incluir a necessidade de cuidado dos mais fracos. |
| At 2.37–47 e Hb 10.23–25 | Preservar acolhimento, batismo, agregação, ensino, oração, partir do pão e cuidado. Explicitar a interpretação que liga a prática apostólica à finalidade regular de ouvir a Palavra e adorar. Usar a exortação de Hebreus para o dever habitual de congregar e estimular. A obrigação não implica uma frequência observada. |
| Rm 12.3–13 e 1Pe 4.8–11 | Aplicar dons diferentes ao serviço recíproco com amor. Distinguir serviço, ensino, contribuição e misericórdia. Preservar a origem da força em Deus. |
| 1Co 11.17–22,33–34 e 14.12,16–19,23–28,39–40 | Permitir reunião com divisão e humilhação do pobre. Derivar a finalidade edificante das contribuições. Conservar o caso do visitante, a compreensão e a ordem. Usar as regras anteriores para mensagens em línguas. |
| 1Co 5.12–13 e Hb 13.7,17,24 | Mostrar a distinção contextual entre os de dentro e os de fora e o cuidado de guias identificáveis. Transportar essas categorias para um rol administrativo ou para um regime de governo exige hipótese de perfil. |
| 1Ts 5.11–15 | Aplicar a exortação a uma necessidade identificada. Distinguir consolar o desanimado, amparar o fraco e advertir quem vive desordenadamente. Preservar a paciência e o bem de todos. |

Testar separadamente o registro histórico sobre Corinto e a regra geral de aplicação. Uma reunião com ensino e oração exercita finalidades comuns. As condições sacramentais e ministeriais permanecem disponíveis para os perfis que as exigem. A aplicação de Hb 10 distingue ausência ocasional e abandono habitual, com a classificação do impedimento declarada. Evitar converter um único fato observado em decisão de exclusão.

## 3. Continuidade e resultados exigidos

**Da habitação ao serviço local.** Em local_service_of_belonging chamar one_body_and_service_of_belonging. Usar os campos de BodyService referentes a Cristo, à participação e à capacidade para obter a participação do fiel na vida daquela comunidade sob premissas de reconhecimento e vínculo. O modelo local identifica a relação entre o corpo e a comunidade e transporta a capacidade para o contexto local. Retirar cada ponte e preservar as conclusões anteriores. Em two_communities_one_body usar same_body com duas pessoas ligadas a comunidades diferentes. Verificar que compartilham o corpo sem transferir admissão ou presença entre comunidades.

**Dos dons ao encorajamento.** Em encouragement_due obter um dever de serviço recíproco com base na participação local, no serviço possível, na leitura de Rm 12 e na regra de 1Pe 4. Usar distributed_for_all onde o argumento exigir um dom útil recebido. A testemunha genérica de dom útil não identifica por si o dom adequado ao caso. Tornar explícita a aptidão. Aplicar 1Ts 5 à relação de cuidado já identificada entre dois sujeitos distintos, com necessidade conhecida e ocasião concreta. A ponte de aplicação recebe a exortação, os fatos e a aptidão. Evitar passar o dever específico pronto como hipótese. Provar uma instância na reunião e outra de cuidado em casa, com o destinatário impedido de comparecer. O cumprimento por alguém não assegura o benefício efetivo do desanimado.

**Composição completa.** Em integrated_local_encouragement usar integrated_birth_body_and_service, conservando as hipóteses de Justificação, Santificação, Perseverança, Regeneração e Habitação. Reutilizar sua conclusão de BodyService na prova do dever. Obter, para a mesma pessoa, o testemunho temporal do nascimento, o auxílio pessoal num instante de fé, a participação no corpo e a obrigação concreta. Manter a identificação da confiança com o pertencimento em cada instante relevante. Ao invocar o serviço em amor já demonstrado na Santificação, passar a premissa de fé viva. Testar outra história, interrupção, retorno e o caso de duas pessoas. A prova de continuidade deve falhar quando se retira uma premissa indispensável à sua aplicação, mesmo conservando as conclusões independentes.

**Contribuição pública.** Em public_service_with_order ligar uma mensagem real da mesma reunião, corpo, história, falante e data à finalidade de edificação. Transportar a obrigação anterior por uma regra explícita de correspondência com Discipline.ought. Usar silence_without_interpreter e violation com a mesma reunião para demonstrar o dever de silêncio na ausência de intérprete e uma infração possível. Distinguir a falta de intérprete da falta de interpretação efetiva. A possibilidade de encorajar alguém por outra via continua aberta. Preservar o caso de oração sem mensagem pública e os limites sobre línguas.

**Ocasião e responsabilidade.** A prova concreta terá como entrada um agente, um destinatário distinto, a comunidade de referência, a história e o momento da oportunidade. Para o cuidado em casa identificar a reunião de origem e sua ligação com a visita posterior. Exigir uma ponte temporal se a capacidade foi observada apenas na reunião. A presença do destinatário na assembleia não é requisito da visita. Atribuir envio missionário ou batismo a um simples ouvinte requer prova separada.

## 4. Controles da formulação comum

Cada controle deve ter pessoas e casos concretos. Manter uma realização positiva completa e retirar uma leitura ou regra relevante de cada vez. Conferir aplicação com atribuição textual preservada e leitura falsa, Cristo ou Espírito trocado, corpo diverso, outra comunidade, outra reunião, inadmissibilidade da história e data fora da vida do sujeito.

1. **Vínculo e presença.** Na mesma reunião receber visitante de outra igreja e visitante descrente. Na mesma história conservar membro enfermo ligado à igreja e ausente. Variar vínculo, ato de admissão e presença separadamente. Impedir que uma admissão passada se transforme em vínculo perpétuo por definição.
2. **Finalidade e prática.** Construir uma reunião de Corinto reconhecida que prejudica pessoas. Distinguir desordem do culto e perda de reconhecimento. Exibir comunidade com ensino e oração no dia observado, mantendo e retirando a prática sacramental habitual em histórias diferentes. Uma reunião cancelada não pode contar como ocorrência.
3. **Dever e execução.** Conservar o dever quando o agente apto se omite. Exibir o ato com e sem benefício constatado. Retirar separadamente capacidade, dom pertinente quando invocado, conhecimento do desânimo, oportunidade e regra de aplicação. Nesses modelos mostrar que deixa de seguir aquela obrigação particular enquanto subsistem, quando cabíveis, o dever geral e o serviço a terceiros. A falta de uma premissa suficiente não constitui dispensa universal.
4. **Pessoa e função.** Alternar quem serve e quem recebe, incluindo alguém que, em outra ocasião, só pode receber cuidado. A testemunha de serviço deve poder carecer de autorização pública. Variar mandato ministerial, interpretação e linguagem compreendida sem transferir um ofício a todo membro.

## 5. Comparação confessional

**Pergunta a decidir.** Pode a mesma comunidade, com a mesma vida observável, satisfazer as descrições das seis fontes? Em que condições muda o juízo sobre a comunidade ou sobre uma pessoa? Comparar separadamente a identidade da igreja, sua unidade, o grau de pureza, a boa ordem de um ato e uma decisão administrativa.

Usar um domínio compartilhado de fatos antes de aplicar os critérios. Cada perfil explicitará o alcance da passagem, o referente de igreja, a direção da inferência e a função de cada condição. Admitir três resultados para uma questão documental: apoio, oposição expressa ou ausência de decisão. Empregar juízos distintos para corpo em Cristo, igreja visível universal, comunidade particular, profissão, admissão local, bom uso e filiação institucional. Testar coexistência, divergência sob uma ponte e incompatibilidade sob identificação fundamentada. Uma testemunha que cumpre os requisitos selecionados demonstra consistência dessas aplicações. Atribuir à fonte um critério suficiente exige apoio positivo específico.

| Perfil e localizadores da revisão | Resultado e controle habitado |
| --- | --- |
| Augsburg, VI, VII, VIII, XXIV e Catecismo Maior §§51–53 | Mostrar comunidade sob Cristo com dons diferentes, ensino do evangelho, sacramentos e amor. Para a unidade de duas igrejas conservar o acordo em evangelho e sacramentos variando cerimônias humanas. Testar ministro indigno e a distinção entre eficácia e conduta. A regra de suficiência de VII tem como conclusão a unidade. |
| Westminster XXV e XXVI | Distinguir eleitos sob Cristo, professantes e seus filhos na igreja visível universal e igrejas particulares. Variar pureza de ensino, ordenanças e culto, mantendo casos de mistura. Separar degeneração extrema. Derivar comunhão e auxílio segundo necessidade e possibilidade, incluindo serviço além da comunidade local. |
| ThirtyNineArticles XIX, XXIII, XXIV, XXVI e XXXIV e ação de graças da Santa Comunhão | Preservar Palavra, sacramentos e a leitura litúrgica do corpo. Testar compreensão do povo, ministro legitimamente chamado, recepção diante de ministro indigno e variação de cerimônias para edificação. A autorização de pregar publicamente precisa de fundamento próprio. |
| Bfm2000 II.C, VI e VII | Preservar regeneração e corpo dos remidos, congregação local autônoma de crentes batizados unidos por pacto, duas ordenanças, serviço pelos dons e missão. Mostrar fiel de outra comunidade presente sem pacto local. Distinguir imersão, admissibilidade ao rito e privilégios da membresia. |
| MethodistArticles XIII, XV, XVII e Eub III, V, X | Usar dois registros identificados dentro da família. Relacionar Palavra, sacramentos, culto inteligível e finalidade edificante à comunidade de crentes sob Cristo. Testar serviço com e sem atribuição de ofício. Manter batismo infantil distinto do exercício presente da fé e das regras de recepção. |
| AssembliesOfGod V §§10–11 e XI §1.a(1)–(3) | Usar o crente nascido do Espírito, a comunhão geral, o culto, a edificação, a missão e a compaixão. Reutilizar waiting_with_service para exibir participação e serviço antes da capacitação específica. Separar padrão de membresia, direito de voto e filiação. Testar 19 e 20 votantes ativos mantendo os demais requisitos, com pedido e certificado separados. |

### Comparações obrigatórias

1. **Mesma população, classificações diferentes.** Construir uma comunidade com pessoas reais, reunião, ensino, culto, serviço e beneficiário. Na mesma interpretação comparar as seis perguntas de perfil com seus próprios domínios. Exibir ao menos dois perfis simultaneamente satisfeitos, além de cada perfil habitado. Ao alegar coexistência de todos, exigir uma testemunha conjunta com todas as condições declaradas. A diversidade de termos sozinha não prova compatibilidade nem conflito.
2. **Filho de professante e membro local.** Para a mesma criança de professante, fornecer explicitamente a profissão pertinente, a ligação familiar e a ponte para Westminster XXV.2. Distinguir pertencer à igreja visível universal da admissão na congregação batista. Construir um caso de incompatibilidade condicional em que uma hipótese exigir que a inclusão visível baste para aquele vínculo local e haja exclusão batista demonstrada para o mesmo vínculo e data. Mostrar coexistência sem a identificação, variar o vínculo parental, o batismo, a fé e o pacto. A prova anterior admissibility_differs usa ausência local de crença. Transportá-la à admissão exigirá regras próprias entre admissibilidade, batismo efetivo e privilégios. Evitar uma premissa universal de incredulidade infantil.
3. **Reunião e prática duradoura.** Manter fixo o culto observado sem Ceia naquele dia em duas comunidades ou histórias. Variar a administração habitual, a fidelidade da pregação ou a autorização do ministro de cada vez. Para cada fonte, localizar se muda uma condição expressa da descrição, um juízo de pureza, um dever ou uma condição de exercício. Só concluir perda de reconhecimento sob regra com essa direção. Exibir comunidade servidora que ainda falha numa condição de perfil.
4. **Vínculo e administração.** Conservar participação, reunião e dever de cuidado ao variar o número de votantes ativos. Provar insuficiência de 19 para a modalidade examinada e insuficiência de atingir 20 isoladamente para obter o certificado. Preservar a reunião quando o visitante entra e a obrigação de cuidar quando alguém está ausente.

Circunscrever o Catecismo Maior à comunhão nos dons, a oração anglicana à identificação com o corpo místico e o art. XI assembleiano ao alcance administrativo. Retirar cada complemento e localizar a conclusão que perde sua justificativa específica. Preservar os resultados das fontes principais. O exame de cada perfil deverá indicar quais perguntas permanecem silenciosas e quais pontes ainda exigem aprovação própria.

## 6. Aceite e validação no WSL

Provar isolamento das entradas bíblica, comum, dos seis perfis e da comparação, com nove testes de importação. A entrada comum não pode introduzir regras de admissão confessionais. Os testes de conteúdo devem cobrir as seis famílias, o uso real dos teoremas anteriores, a retirada isolada de premissas e os modelos habitados. Auditar com #print axioms todos os teoremas públicos novos e todas as provas nomeadas dos controles. Exigir independência de axiomas e ausência de sorry e admit. Preservar os módulos anteriores.

~~~bash
lake build --wfail TheoLib.Scripture.ChurchAndLocalAssembly TheoLib.Ecclesiology.ChurchAndLocalAssembly TheoLib.Profiles.Comparison.ChurchAndLocalAssembly
lake env lean -DwarningAsError=true tests/ChurchAndLocalAssemblyScriptureImports.lean
lake env lean -DwarningAsError=true tests/ChurchAndLocalAssemblyImports.lean
lake env lean -DwarningAsError=true tests/AugsburgChurchAndLocalAssemblyImports.lean
lake env lean -DwarningAsError=true tests/WestminsterChurchAndLocalAssemblyImports.lean
lake env lean -DwarningAsError=true tests/ThirtyNineArticlesChurchAndLocalAssemblyImports.lean
lake env lean -DwarningAsError=true tests/Bfm2000ChurchAndLocalAssemblyImports.lean
lake env lean -DwarningAsError=true tests/WesleyanChurchAndLocalAssemblyImports.lean
lake env lean -DwarningAsError=true tests/AssembliesOfGodChurchAndLocalAssemblyImports.lean
lake env lean -DwarningAsError=true tests/ChurchAndLocalAssemblyComparisonImports.lean
lake env lean -DwarningAsError=true tests/ChurchAndLocalAssembly.lean
lake env lean -DwarningAsError=true tests/ChurchAndLocalAssemblyComparison.lean
lake env lean -DwarningAsError=true tests/SpiritBaptismTongues.lean
lake env lean -DwarningAsError=true tests/SpiritBaptismTonguesComparison.lean
lake env lean -DwarningAsError=true tests/RegenerationIndwelling.lean
lake env lean -DwarningAsError=true tests/Sanctification.lean
lake env lean -DwarningAsError=true tests/Perseverance.lean
lake build --wfail TheoLib theolib
~~~

Criar o agregador TheoLib/Ecclesiology.lean, incluir os módulos nas entradas adequadas e adicionar os onze arquivos novos ao workflow. Executar também cada tests/*.lean no ambiente Lake com avisos fatais e ./.lake/build/bin/theolib. Conferir referências e links alterados. Registrar comandos, auditoria, premissas, continuidade, quatro comparações e limites em docs/eclesiologia/igreja-corpo-reuniao-local-resultados.md. Atualizar índice, plano e matriz conforme o resultado.


**Implementação concluída.** [Resultados das provas, da comparação e da validação local](../../eclesiologia/igreja-corpo-reuniao-local-resultados.md).
