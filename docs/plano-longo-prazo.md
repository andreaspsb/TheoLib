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

**Estado em 10/12/2026: em andamento, com o primeiro recorte de C1 implementado e validado localmente.** O [inventário de Escritura e fundamentos](prolegomenos/revisao-escritura-fundamentos.md) distingue necessidades já atendidas, temas ainda sem representação substantiva e nomes antigos que não precisam ser recriados. O [contrato aprovado de autoridade normativa](prolegomenos/contrato-autoridade-normativa.md) separa vínculos interpretativos, exigência de acolhimento, proibição de endosso, conformidade efetiva e veracidade. As [fichas dos resultados](prolegomenos/autoridade-normativa-resultados.md) documentam oito declarações públicas e seus limites. Passaram no WSL o build de 70 tarefas, os onze arquivos de testes e a demonstração; os quinze controles novos e quatro teoremas públicos passaram em dezenove asserções de ausência de axiomas. O workflow inclui o novo teste e conserva os filtros de caminhos. O GitHub não foi consultado. Suficiência, clareza, aplicações a passagens reais e as demais revisões permanecem pendentes; o legado não foi alterado.

Usar o legado como referência histórica das intenções anteriores e selecionar o conteúdo teológico que merece desenvolvimento na biblioteca atual. As novas definições, premissas explícitas e provas serão implementadas nos módulos atuais, aproveitando o núcleo, Prolegômenos e os perfis já construídos.

**Continuação implementada:** o [contrato interpretativo de Efésios 4:25](exemplos/contrato-efesios-4-25.md), NAA, foi aprovado pelo usuário e implementado sob importação explícita. As [fichas dos resultados](exemplos/efesios-4-25-resultados.md) documentam fonte, contexto de 4:17–32, escopo comunitário, significados, atribuição e vínculos. Quatro consequências condicionais reutilizam C1; dezoito controles distinguem dever, endosso, prática, escopo e proveniência. Passaram no WSL o build de 72 tarefas, os doze arquivos de testes, as vinte e duas auditorias novas e a demonstração, com avisos tratados como erros. O workflow preserva os filtros e inclui o novo teste. O GitHub não foi consultado. A etapa permanece em andamento; suficiência, clareza e os demais temas do inventário não foram formalizados por este exemplo.

Não é necessário corrigir os placeholders dentro de `TheoLib.Legacy`, reproduzir todos os seus nomes ou estabelecer uma correspondência de um para um entre arquivos antigos e novos. O código legado poderá continuar preservado como histórico. Sua eventual remoção é uma decisão própria, separada do desenvolvimento das doutrinas atuais.

**Continuação documental — suficiência:** a [revisão das fontes](perfis/escritura/revisao-suficiencia-escrituras.md) distingue o conteúdo necessário à salvação, os limites à imposição e o alcance mais amplo de fé e prática. A classificação como núcleo comum permanece em investigação; as condições e redações dos documentos são preservadas. A revisão motivou o recorte de imposição salvífica implementado abaixo, sem formalizar por isso toda a suficiência material ou as formulações amplas.

**Imposição salvífica implementada:** o usuário aprovou o [contrato detalhado](perfis/escritura/contrato-limites-imposicao-salvacao.md), com fundamentos dos Artigos anglicanos VI, metodistas V e EUB IV. As [fichas dos resultados](perfis/escritura/limites-imposicao-salvacao-resultados.md) documentam os três registros, a separação de fundamento, necessidade, norma e prática e os dois teoremas condicionais. Passaram no WSL o build de 84 tarefas, treze arquivos de testes, vinte e sete controles novos com vinte e nove auditorias e o demonstrador, com avisos tratados como erros. O workflow mantém os filtros e inclui o novo teste. Não há novo consenso no núcleo comum; a sexta etapa permanece em andamento. O GitHub não foi consultado.

**Suficiência do conteúdo salvífico implementada nos Artigos:** o usuário aprovou o [contrato detalhado](perfis/escritura/contrato-suficiencia-conteudo-salvacao.md), mantendo a EUB em cotejo documental. Os dois perfis e os dois teoremas genéricos preservam a separação em relação aos limites à imposição. As [fichas](perfis/escritura/suficiencia-conteudo-salvacao-resultados.md) registram validação no WSL: build de 84 tarefas, quatorze arquivos de testes, vinte e três controles novos com vinte e cinco auditorias e demonstração, com avisos tratados como erros. Não há novo consenso das seis famílias. A documentação foi organizada por assunto e ganhou [índice](README.md), com caminhos atualizados, preservando os registros históricos. A sexta etapa permanece em andamento. O GitHub não foi consultado.

**Revisão documental de clareza, em 11/12/2026:** a [comparação das seis famílias](perfis/escritura/revisao-clareza-escrituras.md) começou por Westminster I.7 e distinguiu suficiência, clareza, condições, possibilidade de compreensão, aquisição efetiva e concordância. O encaminhamento recomendado é um contrato parcial de Westminster, sem nova formulação comum das seis famílias. A revisão é documental: não acrescenta Lean, provas ou contrato formal aprovado. A sexta etapa permanece em andamento. O GitHub não foi consultado.

**Perfil parcial de Westminster I.7 implementado:** o usuário aprovou o [contrato detalhado](perfis/escritura/contrato-clareza-westminster.md), incluindo iluminação na situação possível. As duas leis e os dois teoremas preservam exposição e possibilidade condicionada, separadas da aquisição efetiva. As [fichas](perfis/escritura/clareza-westminster-resultados.md) registram validação no WSL: build de 90 tarefas, quinze arquivos de testes, vinte e cinco controles novos com vinte e sete auditorias e demonstração, com avisos tratados como erros. O workflow mantém os filtros e inclui o novo teste. A sexta etapa permanece em andamento, sem nova tese comum das seis famílias. O GitHub não foi consultado.

Revisar os temas em uma sequência inicial de dependências:

1. Escritura e fundamentos.
2. Atributos divinos.
3. Trindade.
4. Antropologia e pecado.
5. Encarnação.
6. Expiação.
7. Justificação.

Essa ordem poderá mudar conforme as necessidades de modelagem.

Para cada tema selecionado, identificar o que já foi atendido e classificar o desenvolvimento necessário como definição, premissa, consequência demonstrável ou conteúdo ainda em investigação. Formular e fundamentar o conteúdo nas fontes, com o escopo confessional explícito. Nomes e enunciados antigos poderão ser reformulados ou abandonados quando não corresponderem ao conteúdo pretendido.

**Entrega:** desenvolvimento progressivo de conteúdo formal substantivo nos módulos atuais, acompanhado de fontes, contratos, exemplos e provas, com as lacunas restantes identificadas.

**Critério de conclusão:** os conteúdos selecionados possuem definições e enunciados fiéis às formulações documentadas, premissas explícitas, provas verificadas quando aplicáveis e limites registrados. Placeholders históricos não são apresentados como resultados atuais nem sua edição serve como medida de progresso.

## 7. Ampliar a cobertura teológica

Depois de consolidar os módulos atuais, avançar para:

- Santificação e glorificação.
- Pneumatologia.
- Eclesiologia e sacramentos.
- Escatologia.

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
