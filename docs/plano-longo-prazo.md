# Plano de longo prazo do TheoLib

Data: 10 de dezembro de 2026.

Este documento registra o plano discutido para a evolução do projeto. As etapas são propostas de execução; sua presença neste documento não significa que já foram implementadas ou validadas.

## Direção do projeto

O TheoLib seguirá uma **base comum às tradições protestantes, com diferenças confessionais explicitadas**, conforme decisão do usuário. Cada conclusão deverá permitir identificar suas premissas e o escopo confessional em que elas são assumidas.

A evolução será organizada por marcos, sem datas rígidas neste momento. Cada etapa termina quando atende a critérios verificáveis. A organização existente será aproveitada, com revisão progressiva da modelagem.

## 1. Definir a identidade e os limites do projeto

**Estado em 10/12/2026: concluída e aprovada pelo usuário.** Foram aprovados as seis famílias, as fontes iniciais, o recorte pentecostal trinitário, o critério de inclusão, C1–C5 com seus limites e as seis regras editoriais dos [fundamentos](fundamentos/fundamentos.md). A [matriz inicial](fundamentos/matriz-confessional.md), a [revisão das formulações](fundamentos/revisao-nucleo-comum.md) e a [conferência direta da fonte pentecostal](fundamentos/conferencia-fonte-pentecostal.md) completam a entrega. O critério de conclusão foi atendido: os documentos permitem justificar a inclusão de uma afirmação no núcleo comum, em um perfil ou como questão em investigação. A conclusão é documental; a implementação e os desenvolvimentos dos perfis pertencem às etapas seguintes.

Preparar um documento de fundamentos que estabeleça:

- O propósito: representar conceitos, explicitar pressupostos e verificar consequências lógicas.
- A distinção entre texto bíblico, interpretação, axioma formal e teorema.
- O significado operacional de “base comum”: quais tradições e documentos serão considerados.
- A política para temas disputados, resultados incompletos e mudanças de interpretação.

“Comum” não significa concordância presumida de todos os protestantes. Cada inclusão precisará de justificativa e fontes.

**Entrega:** fundamentos do projeto e matriz inicial de convergências e diferenças.

**Critério de conclusão:** conseguir justificar por que uma afirmação pertence ao núcleo comum ou a um perfil confessional.

## 2. Estabilizar a base técnica existente

**Estado em 10/12/2026: concluída, com validação local e na CI do GitHub.** `TheoLib.Basic` foi corrigido e incluído na compilação de todos os módulos da biblioteca; os quatro avisos foram tratados e o executável passou no WSL. Os comandos passaram localmente após limpeza dos artefatos do pacote e na [execução nº 4 da Lean Action CI](https://github.com/andreaspsb/TheoLib/actions/runs/48608285268), no commit `984176d908b0b68975136609fb2ed67d75b30962`. Foram validados build, importação pública e demonstração. O [registro técnico](arquitetura/base-tecnica.md) documenta os alvos, comandos e limites. O critério de conclusão foi atendido: os alvos mantidos possuem comandos documentados e resultados conhecidos.

Corrigir os problemas identificados na avaliação inicial, preservando a organização aproveitável:

- Resolver o erro de `Basic.lean` e esclarecer seu papel.
- Investigar separadamente a falha de compilação do executável.
- Garantir que a CI cubra todos os módulos públicos.
- Documentar instalação e validação no Windows.
- Rever os quatro avisos de variáveis não utilizadas observados no build inicial.
- Manter versões fixadas e atualizar dependências em mudanças próprias, com validação.

O executável continuará secundário; a biblioteca e suas provas são o produto principal.

**Entrega:** ambiente reproduzível e documentação coerente com o funcionamento observado.

**Critério de conclusão:** todos os alvos mantidos possuem comandos de verificação documentados e resultados conhecidos.

## 3. Reconstruir o núcleo conceitual

**Estado em 10/12/2026: concluída, com validação local e na CI do GitHub.** Os cinco incrementos do [desenho aprovado](arquitetura/nucleo-conceitual.md) estão implementados: ontologia, tempo, afirmações interpretadas, contextos com nomes e [migração da API](arquitetura/migracao-api.md). A raiz e a entrada de conveniência expõem o novo núcleo; os nove módulos anteriores permanecem somente sob importação explícita de `TheoLib.Legacy`. Após limpeza dos artefatos do pacote, passaram no WSL o build completo de 46 tarefas, os oito arquivos de testes, os 45 controles de modelos, as auditorias de dependências e a nova demonstração. Build, oito arquivos de testes e demonstração também passaram na [execução nº 6 da Lean Action CI](https://github.com/andreaspsb/TheoLib/actions/runs/48623943323), no commit `11aa96b9a055fa249a32e1e12719505b53e1e165`. O critério de conclusão foi atendido: indivíduos distintos e relações relevantes são representáveis e os controles detectam simplificações indevidas. A formalização completa de C2 e C3, o piloto de Prolegômenos da etapa 4 e a substituição dos módulos legados da etapa 6 permanecem separados.

Revisar `Person`, `Time`, natureza divina, pessoa divina, natureza humana e afirmação escriturística.

Essa etapa deverá resolver problemas como a igualdade automática entre todas as pessoas no modelo inicial e a ausência de relações entre indivíduos e estados. Também definirá como representar:

- Identidade e distinção.
- Propriedades e relações.
- Existência e unicidade.
- Mudança temporal, quando necessária.
- Afirmações bíblicas e suas interpretações formais.

A complexidade será introduzida conforme a necessidade dos primeiros resultados.

**Entrega:** núcleo pequeno, documentado e acompanhado de exemplos.

**Critério de conclusão:** representar indivíduos distintos e relações relevantes, com verificações que detectem simplificações indesejadas.

## 4. Concluir um primeiro módulo de referência

**Estado em 10/12/2026: concluída, com contrato aprovado e validação local e na CI do GitHub.** O [piloto de Prolegômenos](prolegomenos/piloto-prolegomenos.md) separa atribuição divina e veracidade em duas premissas explícitas e demonstra três consequências condicionais. As [fichas dos resultados](prolegomenos/prolegomenos-resultados.md) documentam fontes, interpretações, escopo, enunciados, hipóteses e limites de cada declaração pública. Passaram no WSL o build completo de 52 tarefas, os nove arquivos de testes, os nove controles novos com doze asserções de ausência de axiomas e a demonstração atualizada. Build, nove arquivos de testes e demonstração também passaram na [execução nº 8 da Lean Action CI](https://github.com/andreaspsb/TheoLib/actions/runs/48658679745), no commit `8c8a9d0aff77c63adc977364e2d841431e8d724e`. O critério de conclusão foi atendido: cada resultado tem conteúdo identificável, fontes, premissas e limites explícitos e prova verificável. A classificação confessional de A e B permanece em investigação; a formulação aprovada para uso condicional não foi incorporada a C1 ou ao núcleo comum.

Usar Prolegômenos como piloto: distinguir afirmação escriturística, autoria divina e veracidade; depois demonstrar consequências condicionais dessas premissas.

O piloto deverá conter:

- Conceitos com significado explícito.
- Fontes e justificativas das premissas.
- Teoremas cujo enunciado corresponda à explicação.
- Inspeção de dependências com `#print axioms`.
- Exemplos de aplicação e limites.

A inerrância poderá ser estudada aqui, mas sua formulação e classificação confessional precisarão de análise própria. Não será incorporada automaticamente ao núcleo comum.

**Entrega:** primeiro módulo que possa servir de modelo aos demais.

**Critério de conclusão:** cada resultado representa conteúdo identificável e permite explicar exatamente o que foi assumido e demonstrado.

## 5. Introduzir os perfis confessionais

**Estado em 10/12/2026: entrega restrita aprovada, implementada e validada localmente.** A primeira comparação é Westminster × BFM 2000, sobre destinatários do batismo. O [contrato aprovado](perfis/batismo/perfis-confessionais.md) e as [fichas dos resultados](perfis/batismo/perfis-confessionais-resultados.md) documentam fontes, vocabulário, premissas parciais, quatro consequências condicionais e seus limites. Passaram no WSL o build de 67 tarefas, dez arquivos de testes, quinze controles novos com dezenove asserções de ausência de axiomas e o demonstrador. Foram verificados critérios separados sobre os mesmos fatos, um caso de divergência e outro de compatibilidade, além dos limites das implicações. A entrega atende ao critério desta etapa: distinguir vocabulário compartilhado, consequências específicas e conclusões não estabelecidas. As seis famílias e o núcleo comum permanecem preservados. O workflow inclui o novo teste e mantém os filtros de caminhos. A CI remota não foi consultada; seu resultado poderá ser acompanhado pelo usuário no VS Code.

Separar três elementos:

| Elemento | Responsabilidade |
|---|---|
| Núcleo compartilhado | Vocabulário e premissas justificadamente comuns |
| Perfil confessional | Premissas adicionais ou interpretações próprias de uma tradição |
| Resultado condicionado | Conclusão acompanhada das hipóteses necessárias |

Na execução desta etapa, o usuário escolheu Westminster e BFM 2000 para o primeiro recorte de comparação. A sugestão inicial de um par luterano e reformado era exemplificativa e foi substituída por essa escolha. As fontes e os limites constam do contrato acima.

Premissas alternativas deverão permanecer separadas. Importar diferentes perfis não poderá ativar silenciosamente todas as suas posições.

**Entrega:** uma demonstração pequena de como hipóteses confessionais diferentes afetam os resultados.

**Critério de conclusão:** identificar quais conclusões são compartilhadas, específicas ou ainda não estabelecidas.

## 6. Desenvolver o conteúdo teológico dos módulos atuais

**Etapa encerrada em 30/12/2026 no escopo aprovado pelo usuário.** O [balanço dos sete temas](balanco-sexta-etapa.md) registra a cobertura das seis famílias, a entrega parcial de Trindade e os adiamentos aprovados com suas condições de retomada. O [balanço de Escritura e fundamentos](prolegomenos/balanco-sexta-etapa.md) conserva os adiamentos do primeiro ciclo.

### Situação dos recortes de Escritura

| Recorte implementado | Classificação atual | Trabalho comparativo restante |
|---|---|---|
| Autoridade normativa de C1 | Formulação documental comum aprovada; recorte operacional aprovado separadamente, com premissas explícitas e quatro teoremas condicionais | Não estender automaticamente a verdade, suficiência, cânon ou prática efetiva |
| Juízos de fé e conduta | Formulação complementar, pontes e contrato aprovados; aplicações com a API de C1 e [controles próprios](prolegomenos/autoridade-fe-conduta-resultados.md) | Não confundir endosso de um dever com seu cumprimento; suficiência material aprovada separadamente sob limites documentais; API aprovada em contrato próprio, com resultados e validação nas fichas materiais |
| Efésios 4:25 | Exemplo interpretativo delimitado que aplica C1; quatro consequências condicionais | Outras passagens e ampliações requerem justificativa própria; o exemplo não é uma nova tese confessional comum |
| Limites à imposição salvífica | Perfis parciais preservados; formulação mínima, pontes e contrato comum aprovados e implementados, com [fichas próprias](prolegomenos/limites-imposicao-compartilhados-resultados.md) | Lei ampla dos perfis, cláusula sobre artigos de fé e diferenças documentais permanecem distintas; a regra mínima não as fornece automaticamente |
| S1: suficiência do conteúdo necessário à salvação | Formulação mínima, pontes e contrato aprovados; API compartilhada implementada e validada em Prolegômenos, com compatibilidade para os perfis dos Artigos | Vias específicas permanecem distintas; EUB sem registro positivo específico. Imposição, clareza e alcance amplo não decorrem da suficiência mínima |
| Clareza quanto ao necessário à salvação | CL mínima, pontes, complementos e contrato aprovados; API mínima em Prolegômenos e ponte explícita de Westminster implementadas e validadas | Aquisição atual, possibilidade para todo leitor e regra completa de Westminster não decorrem da lei mínima; sem novo perfil de 1689 |

As [fichas de autoridade](prolegomenos/autoridade-normativa-resultados.md), do [exemplo](exemplos/efesios-4-25-resultados.md), de [imposição](perfis/escritura/limites-imposicao-salvacao-resultados.md), de [S1](perfis/escritura/suficiencia-conteudo-salvacao-resultados.md) e de [clareza](perfis/escritura/clareza-westminster-resultados.md) registram contratos, fontes, controles e validações locais. A [implementação compartilhada de S1](prolegomenos/suficiencia-compartilhada-resultados.md) foi validada posteriormente no WSL: build de 93 tarefas, dezesseis arquivos de testes e demonstração, com avisos tratados como erros. Passaram os vinte e um controles novos e as vinte e quatro auditorias sem dependência de axiomas. O GitHub não foi consultado.

### Regra de desenvolvimento comparativo

O objetivo é construir uma base comum com diferenças explícitas. **Não se escolhe uma única fonte para representar cada tema.** Um primeiro perfil é um incremento parcial; a conclusão temática depende de uma comparação documentada ou de um adiamento explícito das questões restantes.

Distinguir em cada recorte:

- Vocabulário e teoremas genéricos reutilizáveis, sem concordância doutrinária presumida.
- Formulação comum aprovada segundo o critério de apoio positivo nas seis famílias.
- Premissas e consequências de perfis documentais identificados, sem presumir exclusividade.
- Exemplos interpretativos e questões ainda em investigação.

Aprovar um perfil não o promove ao núcleo comum. O silêncio de uma fonte ou a ausência de um arquivo Lean não demonstra discordância. Os Artigos metodistas e a EUB são documentos do conjunto wesleyano/metodista, não duas famílias distintas. As premissas do piloto de veracidade continuam condicionais e sua classificação confessional permanece aberta.

**Consolidação documental de suficiência em 11/12/2026:** a [comparação das seis famílias](perfis/escritura/consolidacao-suficiencia-seis-familias.md) registra S1 mínima — as Escrituras fornecem o conteúdo de ensino necessário à salvação — e as pontes aprovadas pelo usuário como compartilhadas, inclusive a leitura contextual da BFM. Também confere correspondências de imposição nas seis famílias, sem equiparar os respectivos domínios. Vias específicas de fundamento e formulações amplas permanecem vinculadas aos documentos. S1 tem aprovação documental comum e contrato formal aprovado, implementado e validado em Prolegômenos; os nomes públicos anteriores dos perfis foram preservados.

**Recorte concluído:** o [contrato de suficiência compartilhada](specs/suficiencia-compartilhada/spec.md) e o [plano de implementação](implementation_plan.md) foram executados: lei canônica em Prolegômenos, compatibilidade da API anterior, transporte por inclusão explícita e controles validados. A sexta etapa permanece em andamento.

**Consolidação documental de clareza em 11/12/2026:** a [comparação das seis famílias](perfis/escritura/consolidacao-clareza-seis-familias.md) distingue o corpus inicial dos complementos conferidos. Registra a aprovação de CL mínima — o ensino escriturístico necessário à salvação pode ser compreendido suficientemente, sob a ação do Espírito e com meios apropriados de recepção —, de suas pontes e dos seis complementos identificados, como base documental compartilhada. Confirma a correspondência de 1689 I.7 com Westminster e registra outros apoios positivos, sem equiparar seus domínios e condições. A aprovação documental não promove a regra detalhada de Westminster a lei comum. O contrato formal foi aprovado separadamente, implementado e validado em Prolegômenos, com [fichas próprias](prolegomenos/clareza-compartilhada-resultados.md).

**Recorte de clareza mínima concluído:** o [contrato formal](specs/clareza-compartilhada/spec.md) e o [plano de implementação](implementation_plan.md) foram aprovados e executados: testemunha de recepção possível por conteúdo necessário, sem generalização para todo leitor, e ponte de Westminster com existência explícita de leitor elegível. Passaram no WSL o build de 99 tarefas, os dezessete arquivos de testes e a demonstração, com avisos tratados como erros. Os trinta e um controles novos e as trinta e quatro auditorias passaram sem dependência de axiomas. A sexta etapa permanece em andamento. A regra detalhada de Westminster conserva seu alcance documental e sua implementação.

**Revisão documental de cânon e estatutos, em 11/12/2026:** após a aprovação do recorte pelo usuário, a [comparação das seis famílias](perfis/escritura/revisao-canon-estatuto-livros.md) começou por Westminster I.2–3 e Artigos anglicanos VI. Distingue reconhecimento canônico, autoridade doutrinária e uso de leitura, com catálogos, agrupamentos, contagens e lacunas atribuídos às fontes. O cotejo complementar registra 1689 I.2–3, UMC ¶105, a posição AG de 2015 e uma fonte editorial luterana, com funções e alcances próprios. Não aprova um catálogo completo comum ou altera a implementação existente.

**Contrato comparativo desenhado em 11/12/2026:** o usuário aprovou o encaminhamento e solicitou o [contrato de reconhecimento e usos](specs/canon-usos-comparados/spec.md), começando por Westminster I.3 e Artigos anglicanos VI. O desenho propõe três juízos independentes, dois perfis parciais e cinco resultados condicionais. A leitura em Westminster fica limitada à permissão fornecida para escritos humanos, sem autorização ou proibição geral; a regra anglicana fornece leitura edificante para sua categoria identificada. O contrato e as escolhas operacionais foram aprovados e implementados, com cinco resultados condicionais e [fichas dos controles e validações](perfis/escritura/canon-usos-resultados.md). Passaram no WSL o build de 111 tarefas, os dezenove arquivos de testes e a demonstração; os vinte e sete controles semânticos e as trinta e duas auditorias passaram sem dependência de axiomas. A CI inclui os dois testes e preserva filtros; o GitHub não foi consultado. A contagem comum, a identidade de cada unidade e as regras das demais fontes continuam em investigação.

**Comunicação divina mínima compartilhada, em 11/12/2026:** a [revisão inicial](prolegomenos/revisao-inspiracao-atribuicao-divina.md) foi seguida da [consolidação das seis famílias](prolegomenos/consolidacao-comunicacao-divina-seis-familias.md). O usuário aprovou a formulação “Deus comunica, por meio das Escrituras do Antigo e do Novo Testamento, o ensino necessário à salvação”, as seis pontes e os usos complementares como compartilhados. O [contrato formal](specs/comunicacao-divina-compartilhada/spec.md) foi aprovado e implementado com testemunhas por ensino, relações explícitas e quatro resultados condicionais; as [fichas](prolegomenos/comunicacao-divina-compartilhada-resultados.md) registram controles e validação local. A aprovação documental não estende CD mínima a A universal, não altera o piloto nem incorpora B. Veracidade, inerrância e processos mais amplos permanecem em investigação.

**Verdade mínima do ensino salvífico, em 11/12/2026:** após a [revisão](prolegomenos/revisao-veracidade-ensino-salvacao.md) e a [consolidação das seis famílias](prolegomenos/consolidacao-verdade-ensino-salvacao-seis-familias.md), o usuário aprovou a formulação mínima, as seis pontes e os usos complementares como compartilhados. O [contrato formal](specs/verdade-ensino-salvacao-compartilhada/spec.md) foi aprovado e implementado com testemunha verdadeira para o ensino necessário comunicado e fidelidade separada; as [fichas](prolegomenos/verdade-ensino-salvacao-resultados.md) registram quatro resultados, controles e validação local. B universal e inerrância ampla permanecem em investigação. As aprovações e APIs anteriores foram preservadas.

**Exemplo salvífico integrado de Efésios 2:8–9:** [revisão interpretativa](exemplos/revisao-efesios-2-8-9.md) e [contrato](specs/exemplo-efesios-2-8-9/spec.md) apresentados em 11/12/2026; implementação autorizada pela solicitação de continuidade em 12/12. O exemplo aplica S1, CD e verdade restrita com necessidade e fidelidade explícitas; os cinco resultados, controles e validação estão nas [fichas](exemplos/efesios-2-8-9-resultados.md). Não há nova classificação comum de necessidade salvífica ou identificação de salvação com justificação.

**Limites à imposição salvífica, consolidação em 12/12/2026:** o recorte autorizado resultou na [comparação das seis famílias](perfis/escritura/consolidacao-limites-imposicao-seis-familias.md). O usuário aprovou explicitamente a restrição de impor exigências religiosas meramente humanas como condições necessárias à salvação, as seis pontes, o complemento de Augsburgo XXVIII e o [contrato formal](specs/limites-imposicao-compartilhados/spec.md), autorizando a implementação. Preserva os domínios de consciência, tradições, artigos de fé e acréscimos salvíficos. A lei restrita recebe classificação explícita e conformidade separada; a ponte exige prova de ausência de fundamento, sem promover a lei ampla dos perfis a norma comum. Implementação concluída: build de 125 tarefas, 23 arquivos de testes e demonstração passaram no WSL, com 29 controles novos e 33 auditorias sem axiomas. Detalhes e limites nas [fichas](prolegomenos/limites-imposicao-compartilhados-resultados.md).

**Suficiência para fé e vida/prática, revisão em 12/12/2026:** a [conferência das seis famílias](perfis/escritura/revisao-suficiencia-fe-vida-pratica.md), autorizada pelo usuário, distingue suficiência material, suficiência como regra e decisões circunstanciais. Reabriu Westminster I.6, a formulação assembleiana e os localizadores das demais famílias, com novo uso comparativo dos complementos anglicano e metodista. Há apoio positivo a alcance doutrinário/prático, sem uma lei material ampla aprovada nesta entrega. A [consolidação posterior](perfis/escritura/consolidacao-suficiencia-fe-vida-pratica.md), autorizada pelo usuário, foi concluída: registrou a aprovação posterior da formulação normativa sobre fé e conduta, das seis pontes e dos usos complementares, com conferência adicional de Epítome VI. A formulação material foi aprovada em decisão posterior própria, registrada abaixo. O [contrato operacional aprovado](specs/autoridade-fe-conduta/spec.md) reutiliza C1 para juízos de fé e de dever, distinguindo endosso de comportamento; passaram no WSL os 33 controles novos, as 37 auditorias sem axiomas, o build de 125 tarefas, os 24 arquivos de testes e a demonstração. Fontes e limites constam das [fichas](prolegomenos/autoridade-fe-conduta-resultados.md). A redação/API anteriores de C1 e S1 permanecem preservadas. A alteração Lean ficou restrita ao arquivo de controles; sem mudança da biblioteca ou consulta ao GitHub.

**Completude material de fé e vida, continuação em 12/12/2026:** a [investigação complementar](perfis/escritura/revisao-suficiencia-fe-vida-pratica.md#6-investigação-material-complementar-em-12122026) conferiu localizadores do Catecismo Maior, Regras Gerais metodistas UMC 2016, 1689 I.6 e BFM I. A [seção material da consolidação](perfis/escritura/consolidacao-suficiencia-fe-vida-pratica.md#7-formulação-material-aprovada) registra a aprovação explícita de “As Escrituras fornecem o ensino necessário à fé e à vida cristãs”, das seis pontes e dos usos complementares como compartilhados. O [contrato formal aprovado](specs/suficiencia-fe-vida/spec.md) recebe domínio, necessidade e fundamento e prevê ponte para S1 sob duas inclusões explícitas. API e controles receberam aprovação própria e foram implementados; passaram no WSL o build de 128 tarefas, os 25 arquivos de testes e a demonstração, com 37 controles novos e 41 auditorias sem axiomas. As [fichas materiais](prolegomenos/suficiencia-fe-vida-resultados.md) registram as hipóteses e os limites. Circunstâncias, vias documentais, normatividade e S1 anteriores permanecem preservadas.

**Inerrância e infalibilidade amplas, revisão em 12/12/2026:** a [comparação das seis famílias](perfis/escritura/revisao-inerrancia-infalibilidade.md), autorizada por continuidade, foi concluída, distinguindo verdade, norma, originais, transmissão, traduções e interpretação. Não propõe uma definição técnica ampla uniforme como comum. O recorte BFM 2000 I × AG 2015 foi aprovado e sua [consolidação](perfis/escritura/consolidacao-inerrancia-bfm-ag.md) está concluída: formulações operacionais de verdade e transporte condicionado posteriormente aprovadas, com objetos e limites documentais preservados. A comparação não acrescenta à BFM as qualificações explícitas da AG nem representa as outras quatro famílias; seus apoios e lacunas permanecem identificados. O [contrato formal aprovado](specs/inerrancia-bfm-ag/spec.md) foi implementado distinguindo modelos, classificação de original e hipóteses de cobertura/transporte semântico; passaram no WSL o build de 137 tarefas, os 26 arquivos de testes e a demonstração, com 42 controles novos e 45 auditorias sem axiomas. Os limites constam das [fichas](perfis/escritura/inerrancia-bfm-ag-resultados.md). O uso adicional da conclusão da homilia anglicana continua identificado para avaliação; não há nova definição técnica comum. As pendências de Escritura e os demais temas da sexta etapa permanecem identificados; o encerramento posterior do primeiro ciclo delimitado está registrado abaixo.

**Transição aprovada em 12/12/2026:** o usuário concordou com o [encerramento do primeiro ciclo de Escritura e fundamentos](prolegomenos/balanco-sexta-etapa.md#encerramento-do-primeiro-ciclo-de-escritura-e-fundamentos) e os adiamentos explícitos, mantendo abertas as extensões de cânon, veracidade ampla comum, artigos de fé, autenticidade/transmissão e demais itens do balanço. O [inventário de atributos divinos](teologia-propria/inventario-atributos-divinos.md) foi iniciado e concluído: identifica a insuficiência dos placeholders legados e os recursos atuais reutilizáveis. A primeira revisão comparativa de conhecimento divino/onisciência e a consolidação foram concluídas; a aprovação posterior da formulação e o estado do contrato estão registrados abaixo. A sexta etapa não foi encerrada; não houve alteração Lean ou nova validação neste incremento documental.

**Conhecimento divino/onisciência, revisão em 12/12/2026:** a [comparação das seis famílias](teologia-propria/revisao-conhecimento-divino.md), autorizada pelo usuário, conferiu conhecimento, sabedoria e qualificações de alcance, temporalidade, possibilidades e causalidade. Propõe consolidar “Nenhuma verdade está oculta ao conhecimento de Deus”, com pontes explícitas e usos delimitados de Declaração Sólida XI, oração inicial da Comunhão anglicana, Wesley 58 e posição AG de 2017. Preserva diferenças e funções documentais; não aprova as doutrinas inteiras de eleição/liberdade ou uma definição formal de onisciência. A [consolidação autorizada](teologia-propria/consolidacao-conhecimento-divino.md) foi concluída: recomenda a candidata, as seis pontes e os quatro usos complementares, explicitando a generalização anglicana e a abstração luterana. O usuário aprovou posteriormente a formulação mínima, as seis pontes e os quatro usos complementares, registrando-a como compartilhada e autorizando o desenho. O [contrato aprovado](specs/conhecimento-divino-minimo/spec.md) foi implementado: separa interpretação e conhecimento por pessoa/natureza, com lei explícita para atribuições divinas, dois resultados e controles de limites/compatibilidade. Quantificação, API e controles receberam aprovação própria. Passaram no WSL o build de 146 tarefas, os 28 arquivos de testes e a demonstração, com 24 controles novos e 26 auditorias sem axiomas. As [fichas](teologia-propria/conhecimento-divino-resultados.md) registram os resultados e limites. Não há consulta remota de CI.

**Ligação bíblica das premissas, revisão em 12/12/2026:** após apontamento do usuário, a [revisão da base bíblica de conhecimento divino](teologia-propria/revisao-base-biblica-conhecimento-divino.md) conferiu sete passagens na NAA 2017. O módulo existente aplica uma lei fornecida; ainda não a deriva de proposições bíblicas cadastradas. A revisão propõe avaliar 1João 3:20, Salmos 139:1–6 e 147:4–5 e Hebreus 4:12–13 como primeiro incremento, com alcances distintos; Isaías 46:9–11, 1Coríntios 2:10–12 e Marcos 13:32 delimitam questões temporal, trinitária e cristológica. A abrangência de 1João, o transporte de conteúdos e a atribuição por pessoa/natureza exigem pontes explícitas; casos particulares não fornecem universalidade por si. Antes de avançar a outro atributo, o usuário aprovou as leituras de PB-K1–PB-K4 e o recorte inicial, autorizando o desenho da ligação. O [contrato](specs/base-biblica-conhecimento-divino/spec.md) recebeu aprovação própria e foi implementado: quatro premissas bíblicas nomeadas, três resultados e representação/transporte separados para um par pessoa/natureza indicado. Passaram no WSL o build de 152 tarefas, os 30 arquivos de testes e a demonstração, com 38 controles novos e 41 auditorias sem axiomas. As [fichas](teologia-propria/base-biblica-conhecimento-resultados.md) registram resultados e limites. A passagem à lei para todos os pares recebeu uma extensão trinitária condicional posterior, registrada abaixo, sem revogação ou alteração das aprovações e APIs deste primeiro incremento.

**Atribuição trinitária e cobertura dos pares, revisão em 12/12/2026:** o usuário aprovou esse recorte e autorizou a [revisão documental](teologia-propria/revisao-atribuicao-trinitaria-conhecimento.md), agora concluída. Foram reabertos 1João 3, 1Coríntios 2 e Marcos 13 e conferido João 21:15–19, além dos trechos confessionais das seis famílias sobre unidade, distinção e divindade. A revisão propõe consolidar a atribuição de conhecimento de toda verdade ao Pai, ao Filho e ao Espírito segundo a única natureza divina, com pontes pessoais distintas e Marcos 13:32 preservado como tensão sem harmonização antecipada. A inspeção do núcleo distingue exaustividade pessoal de cobertura das naturezas: propõe avaliar índice canônico para cada natureza divina possuída, sem deduzir igualdade de identificadores da unidade de essência. A [consolidação posterior](teologia-propria/consolidacao-atribuicao-trinitaria-conhecimento.md), autorizada pelo usuário, está concluída: explicita a candidata, três pontes pessoais, seis pontes confessionais, usos delimitados e a opção canônica somente para naturezas divinas possuídas. Distingue admissão teológica e convenção de índices, mantendo Marcos sem harmonização e exigindo identificar as dependências bíblicas efetivas da futura prova. O usuário aprovou explicitamente a formulação compartilhada, as pontes pessoais/confessionais, os usos e a convenção canônica, autorizando o desenho. O [contrato](specs/conhecimento-trinitario-compartilhado/spec.md) recebeu aprovação própria e foi implementado: três premissas bíblicas pessoais distintas, representação comum e três transportes explícitos, fechamento por exaustividade e canonicidade e seis resultados, incluindo a lei integrada. API, quantificação operacional e controles receberam aprovação própria. Passaram no WSL o build de 158 tarefas, os 33 arquivos de testes e a demonstração, com 68 controles novos e 74 auditorias sem axiomas. As [fichas](teologia-propria/conhecimento-trinitario-resultados.md) registram as seis declarações, as premissas e os limites. A lei geral é agora produzida condicionalmente pela ponte, sem ser hipótese do resultado integrado; isso não autentica referentes, resolve Marcos ou conclui a sexta etapa.

**Correção do conhecimento divino, revisão em 12/12/2026:** o usuário concordou com o recorte e autorizou a [revisão bíblica/confessional](teologia-propria/revisao-correcao-conhecimento-divino.md), concluída. Foram conferidos Jó 37:14–16, com Eliú identificado em 36:1, e Isaías 40:13–14, além dos localizadores das seis famílias sobre conhecimento, sabedoria e presciência. A candidata “O conhecimento divino é isento de erro” permanece para consolidação: Westminster e BFM têm qualificações mais explícitas; os outros apoios exigem avaliar pontes e eventuais complementos dirigidos. A revisão recomenda conservar o modelo bruto e fornecer correção separadamente, distinguindo factividade de ausência de crenças falsas, veracidade de fala e necessidade modal. A ponte de alcance existente não fornece a direção inversa: transportar correção exigirá controlar conhecimento adicional no alvo e fidelidade semântica. A [consolidação autorizada](teologia-propria/consolidacao-correcao-conhecimento-divino.md) foi concluída: recomenda a candidata mínima com seis pontes e três novos complementos delimitados — Lutero, De servo arbitrio §XCIV; Tillotson, Sermão CXXXIV, item 4; Edgar R. Lee, Enrichment Fall 2002, abertura do artigo sobre teísmo aberto. Distingue esses textos de autor dos padrões e da posição oficial AG, sem atribuir à AG a resolução ETS citada pelo artigo. O usuário aprovou posteriormente formulação mínima, leituras, pontes, usos e condição semântica separada dos dados, registrando a correção como compartilhada e autorizando o desenho. O [contrato](specs/correcao-conhecimento-divino/spec.md) recebeu aprovação própria e foi implementado: uma premissa bíblica de correção em Jó, três reflexões pessoais, preservação semântica e fechamento por exaustividade/canonicidade, com seis resultados e bicondicional local sob alcance separado. As [fichas dos resultados](teologia-propria/correcao-conhecimento-resultados.md) registram hipóteses e limites. Em 13/12/2026 passaram no WSL o build de 167 tarefas, os 37 arquivos de testes, a demonstração e 57 auditorias sem dependência de axiomas, com avisos tratados como erros. A sexta etapa permanece em andamento; sem commit, push ou consulta ao GitHub neste incremento.

**Veracidade das afirmações divinas, revisão em 13/12/2026:** recorte e revisão aprovados pelo usuário após a correção do conhecimento. A [comparação bíblica e confessional](teologia-propria/revisao-veracidade-afirmacoes-divinas.md) foi concluída: Números 23:19, Tito 1:2 e Hebreus 6:18 em contexto; seis famílias e complementos dirigidos de Tillotson CXL, Gill 22 e Wesley 42. Propõe consolidar “Tudo o que Deus afirma é verdadeiro”, distinguindo verdade assertiva, sinceridade, intenção e impossibilidade modal, sem derivar fala verdadeira apenas de conhecimento correto. Passagens de tensão sobre engano e juízo foram identificadas, sem harmonização comum adotada. A [consolidação posterior](teologia-propria/consolidacao-veracidade-afirmacoes-divinas.md), autorizada pelo usuário, foi concluída para avaliação: delimita a candidata, três leituras bíblicas, seis pontes e os três usos autorais, com recomendação de partir de premissa bíblica nomeada num contrato futuro. O usuário aprovou posteriormente a formulação mínima, três leituras bíblicas, seis pontes e usos complementares delimitados, registrando-a como compartilhada e autorizando o desenho conforme o encaminhamento recomendado. O [contrato](specs/veracidade-afirmacoes-divinas/spec.md) recebeu aprovação própria e foi implementado: dois módulos, premissa bíblica indexada pela passagem escolhida, correspondência/justificação semântica e três resultados até a B existente, com A separada e controles de limites e compatibilidade. As [fichas](teologia-propria/veracidade-afirmacoes-resultados.md) registram resultados e limites. Em 13/12/2026 passaram no WSL o build de 173 tarefas, 41 arquivos de testes, demonstração e 55 auditorias sem dependência de axiomas, com avisos tratados como erros. A sexta etapa permanece em andamento. Sem commit, push ou consulta ao GitHub neste incremento. A atribuição divina ampla em A, a autenticidade de um modelo arbitrário e os adiamentos anteriores permanecem separados.

**Atribuição divina ampla, revisão em 13/12/2026:** recorte e revisão autorizados pelo usuário após a ligação bíblica até B. A [revisão bíblica e confessional](prolegomenos/revisao-atribuicao-divina-ampla.md) está concluída: 2Timóteo 3, 2Pedro 1, Atos 4 e Mateus 22, com controles documentais de Gênesis 3 e 1Coríntios 7; comparação das seis famílias, novo localizador de Tillotson CXL e Notes de Wesley sobre 2Timóteo 3. Propõe consolidar “O que as Escrituras efetivamente afirmam é comunicado por Deus por meio de autores humanos”, explicitando as pontes de inspiração/testemunho para atribuição assertiva, sobretudo a metodista. Distingue relato, endosso, locutor, composição e recepção, sem teoria comum de ditado mecânico. Registra que A ampla combinada com B implicará verdade do ensino assertivo sob ligações fiéis, sem equiparar essa consequência a todos os qualificadores técnicos dos perfis de inerrância. A [consolidação posterior](prolegomenos/consolidacao-atribuicao-divina-ampla.md), autorizada pelo usuário, está concluída para avaliação: quatro leituras com funções distintas, seis pontes e usos delimitados, sem transformar casos particulares em leis universais. Explicita o efeito de A+B e exige que o contrato futuro identifique como tratará a mediação humana, que a relação A atual não representa. O usuário aprovou posteriormente a candidata, quatro leituras, seis pontes e usos delimitados, com limites e efeito de A+B, registrando a formulação como compartilhada e autorizando desenho com participação humana. O [contrato](specs/atribuicao-divina-ampla/spec.md) recebeu aprovação própria e foi implementado: premissa bíblica de inspiração, premissa sistemática de mediação, testemunha da mesma pessoa com natureza humana e contribuição no texto, fidelidade semântica e transporte até A, com quatro resultados e composição antiga com B. O cadastro formal usa PB-A1; as outras leituras mantêm funções documentais distintas, sem quatro leis universais equivalentes. As [fichas](prolegomenos/atribuicao-divina-ampla-resultados.md) registram resultados e limites. A validação concluída no WSL foi registrada em 14/12/2026: build de 179 tarefas, 44 arquivos de testes, demonstração e 86 auditorias sem dependência de axiomas, com avisos tratados como erros. A sexta etapa permanece em andamento. Sem commit, push ou consulta ao GitHub neste incremento. Os adiamentos anteriores permanecem preservados.

### Demais conteúdos e conclusão

Usar o legado como referência histórica das intenções anteriores. Desenvolver definições, premissas e provas nos módulos atuais; não há obrigação de recriar nomes ou corrigir placeholders históricos.

A seleção de temas permanece:

1. Escritura e fundamentos — primeiro ciclo encerrado, com adiamentos aprovados.
2. Atributos divinos — conhecimento mínimo aprovado e implementado; primeiro recorte da ligação bíblica aprovado e implementado para um par indicado, com validação nas fichas antes de novo atributo. A ponte até a lei geral foi aprovada, implementada e validada sob premissas bíblicas pessoais, transportes, exaustividade e índice canônico; correção mínima, pontes e contrato aprovados, com implementação validada no WSL em 13/12/2026; demais temas/extensões abertos.
3. Trindade — o usuário aceitou como entrega parcial a distinção das três pessoas, o compartilhamento da natureza divina, a exaustividade sob hipóteses e a aplicação ao conhecimento. O [balanço](balanco-sexta-etapa.md) registra o adiamento da formalização integral de C2, incluindo a unicidade divina, e dos estudos sobre relações de origem e essência.
4. Antropologia e pecado — recorte *Imago Dei* concluído e integrado em 25/12/2026 (Candidatas [A — criação](antropologia/imago-dei-criacao-resultados.md), [B — pós-queda, Opção 1: B1 × B2](antropologia/imago-dei-pos-queda-resultados.md) e [C — dignidade e ponte ética, Opção 1: C1a × C1b × C2](antropologia/imago-dei-dignidade-resultados.md); 9 módulos Lean, 12 testes novos e 83 auditorias sem axiomas); recorte Pecado e Pecado Original concluído e integrado em 25/12/2026 ([núcleo H1–H3](antropologia/pecado-original-resultados.md) e [5 perfis comparados, Opção B](antropologia/perfis-pecado-original-resultados.md); 10 módulos Lean, 6 testes novos e 78 auditorias sem axiomas; `AG 2025 §4` preservado como silêncio aberto); 1Co 11:7, renovação da imagem em Cristo, definição de pecado/lei (`1Jo 3:4`), penalidade de morte (`Rm 6:23`) e teorias finas de transmissão seguem em aberto.
5. Encarnação, ressurreição e ascensão — recortes concluídos e integrados em 25/12/2026 ([Encarnação / C3](cristologia/encarnacao-resultados.md), [perfis de *Communicatio Idiomatum*: Epítome VIII × Westminster VIII.7](cristologia/communicatio-idiomatum-resultados.md), [Ressurreição corporal / C4](cristologia/ressurreicao-resultados.md) e [Ascensão](cristologia/ascensao-resultados.md); 10 módulos Lean, 11 testes novos, 20 resultados públicos e 129 auditorias sem axiomas); mediação e demais temas cristológicos seguem em aberto.
6. Expiação — [morte na cruz pelos nossos pecados](soteriologia/expiacao-resultados.md) aprovada, implementada e validada localmente no WSL com continuidade de C4. Mecanismo e alcance seguem abertos. A aplicação individual condicionada aparece no item 7.
7. Justificação — [justificação graciosa mediante a fé em Cristo](soteriologia/justificacao-resultados.md) aprovada, implementada e validada localmente no WSL. A prova usa a Expiação e condições explícitas de recepção. A [comparação sobre fé e imputação](soteriologia/imputacao-resultados.md) foi concluída localmente no WSL. Augsburgo IV e Westminster XI.1–2 coexistem sob a leitura receptiva. A leitura substitutiva conflita com a exclusão expressa de XI.1 para a mesma pessoa no mesmo juízo.

Essa ordem poderá mudar conforme as necessidades de modelagem.

Para cada tema selecionado, identificar o que já foi atendido e classificar o desenvolvimento necessário como definição, premissa, consequência demonstrável ou conteúdo ainda em investigação. Formular e fundamentar o conteúdo nas fontes, com o escopo confessional explícito. Nomes e enunciados antigos poderão ser reformulados ou abandonados quando não corresponderem ao conteúdo pretendido.

**Entrega:** desenvolvimento progressivo de conteúdo formal substantivo nos módulos atuais, acompanhado de fontes, contratos, exemplos e provas, com as lacunas restantes identificadas.

**Critério de conclusão:** os conteúdos selecionados possuem definições e enunciados fiéis às formulações documentadas, premissas explícitas, provas verificadas quando aplicáveis e limites registrados. Cada recorte identifica o que é compartilhado, próprio de perfis ou ainda em investigação, distinguindo classificação documental de implementação formal. Sua comparação registra a cobertura das seis famílias e as pendências adiadas explicitamente; implementar um perfil isolado não encerra o tema. Não é necessário resolver todas as questões abertas, mas elas não podem aparecer como conclusões. Placeholders históricos não são apresentados como resultados atuais nem sua edição serve como medida de progresso.

## 7. Ampliar a cobertura teológica

Depois de consolidar os módulos atuais, avançar para:

- [Santificação](soteriologia/revisao-santificacao.md) com formulação, limites e [contrato](specs/santificacao/spec.md) aprovados em 30/12/2026. [Implementação validada no WSL](soteriologia/santificacao-resultados.md), com continuidade desde a Justificação e comparação de Westminster XIII e Confissão metodista XI sob hipóteses explícitas.
- [Glorificação](soteriologia/revisao-glorificacao.md) com síntese bíblica, limites e [contrato](specs/glorificacao/spec.md) aprovados. [Implementação validada no WSL](soteriologia/glorificacao-resultados.md), com continuidade desde Santificação e Ressurreição de Cristo, pertencimento explícito na vinda e comparação de XI e XXXII.
### Ordem aprovada para a continuidade

1. [Perseverança e afastamento da graça](soteriologia/revisao-perseveranca.md). Formulação comum, limites, complementos assembleianos e [contrato Lean](specs/perseveranca/spec.md) aprovados. [Implementação validada no WSL](soteriologia/perseveranca-resultados.md). A ligação com a Glorificação usa fé no termo ou garantia de perfil aplicável aos falecidos e vivos. A comparação das seis famílias explicita as condições de conflito.
2. Pneumatologia. [Regeneração e habitação do Espírito Santo](pneumatologia/revisao-regeneracao-habitacao.md) com revisão bíblica e confessional das seis famílias concluída. Formulação comum, limites e quatro complementos temáticos aprovados no Portão 1. [Contrato Lean](specs/regeneracao-habitacao/spec.md) aprovado no Portão 2. [Resultados e validação no WSL](pneumatologia/regeneracao-habitacao-resultados.md). Concluída a [revisão de batismo no Espírito Santo e línguas](pneumatologia/revisao-batismo-espirito-linguas.md). Formulação, aplicação bíblica, quatro limites e três complementos aprovados no Portão 1. [Contrato Lean](specs/batismo-espirito-linguas/spec.md) aprovado no Portão 2. [Resultados e validação no WSL](pneumatologia/batismo-espirito-linguas-resultados.md). Ver a [matriz](fundamentos/matriz-confessional.md#outros-pontos-que-precisam-de-perfis-ou-investigação-própria).
3. Eclesiologia e sacramentos.
4. Escatologia.

### Ordem aprovada para Eclesiologia e sacramentos

**A Igreja como corpo de Cristo e a reunião local para edificação mútua.** Os dois recortes previstos de Pneumatologia foram implementados e validados. Os [resultados sobre batismo no Espírito e línguas](pneumatologia/batismo-espirito-linguas-resultados.md) já distinguem incorporação, capacitação, exercício de dons e mensagem dirigida a uma reunião. A [camada comum](../TheoLib/Pneumatology/SpiritBaptismTongues.lean) tem um corpo de referência e assembleias.

O usuário aprovou a sequência em três recortes.

1. [A Igreja como corpo de Cristo e a reunião local para edificação mútua](eclesiologia/revisao-igreja-corpo-reuniao-local.md). A revisão bíblica e confessional das seis famílias está concluída. O usuário aprovou a formulação comum, a aplicação ao encorajamento mútuo, os quatro limites e os três complementos temáticos no Portão 1. O [contrato Lean](specs/igreja-corpo-reuniao-local/spec.md) foi aprovado no Portão 2. [Resultados e validação no WSL](eclesiologia/igreja-corpo-reuniao-local-resultados.md). A prova aplica a participação no corpo e a capacidade de servir ao dever local de encorajar. A comparação preserva as distinções de alcance das seis famílias.
2. **Batismo em água.** A [comparação de destinatários](../TheoLib/Profiles/Comparison/BaptismRecipients.lean) já confronta Westminster e BFM sob condições locais. Retomar esse resultado e investigar os demais perfis, separando destinatários, modo e eficácia.
3. **Ceia do Senhor.** Investigar presença, recepção e memorial a partir da [matriz](fundamentos/matriz-confessional.md).

Governo, ministérios, disciplina e condições de admissão exigem decisões próprias. Permanecem abertas também santificação inteira, cessação e continuidade dos dons e as demais pendências registradas na matriz.

Cada expansão começará por um levantamento das fontes, dos pontos compartilhados e das diferenças confessionais. Um módulo poderá possuir uma base comum pequena e desenvolvimentos confessionais mais extensos.

**Entrega:** cobertura progressiva da teologia sistemática.

**Critério de conclusão por módulo:** conceitos, fontes, hipóteses e provas revisados, com limites documentados.

## 8. Tornar a biblioteca revisável por outras pessoas

Construir documentação para dois públicos: quem conhece teologia e quem conhece Lean.

Para cada resultado público, apresentar:

- Enunciado em linguagem acessível.
- Formulação formal.
- Premissas utilizadas.
- Fontes e escopo confessional.
- Limitações conhecidas.

Antes de uma versão considerada estável, buscar revisão teológica e revisão de formalização. Compilar comprova que uma prova é aceita pelo Lean sob as premissas usadas; não comprova, por si só, fidelidade interpretativa ou consistência global dos axiomas.

**Entrega:** documentação navegável e processo de contribuição.

**Critério de conclusão:** alguém externo consegue compreender, reproduzir e contestar uma formalização de maneira fundamentada.

## Acompanhamento do progresso

Acompanhar:

- Cobertura substantiva dos temas selecionados nos módulos atuais, distinguindo hipóteses, resultados e lacunas. A quantidade de placeholders preservados no arquivo histórico não será uma medida de progresso.
- Rastreabilidade das premissas.
- Correspondência entre enunciados formais e comentários.
- Cobertura da CI sobre os módulos e alvos mantidos.
- Revisão das fontes e identificação do escopo confessional.

A quantidade de teoremas, isoladamente, não será uma medida suficiente.

## Primeiro ciclo de trabalho proposto

1. Documentar a nova identidade.
2. Estabilizar o build.
3. Revisar os tipos fundamentais.
4. Concluir o piloto de Prolegômenos.

Esse ciclo dará evidência para estimar o esforço das fases seguintes e ajustar o plano sem comprometer sua direção.

## Contexto relacionado

- [Handoff do trabalho anterior](historico/HANDOFF-CODEX.md).
- [Visão geral do projeto](../README.md).

O handoff e o README registram o contexto anterior, incluindo a orientação reformada inicial. A direção registrada neste plano passa a ser a referência para a evolução futura; a revisão dos demais documentos ainda deverá ser realizada.
