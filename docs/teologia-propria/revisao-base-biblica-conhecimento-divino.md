# Conhecimento divino: das proposições bíblicas à premissa doutrinária

Data: 12 de dezembro de 2026.

**Estado:** revisão autorizada pelo usuário após identificar a ausência de uma ligação sistemática entre proposições bíblicas e premissas doutrinárias. Conferência textual concluída. O usuário aprovou posteriormente as leituras de PB-K1–PB-K4 e o primeiro incremento, autorizando o desenho do [contrato formal](../specs/base-biblica-conhecimento-divino/spec.md). O contrato recebeu aprovação posterior própria e foi implementado, com cadastro e ponte para um par indicado; as [fichas](base-biblica-conhecimento-resultados.md) registram a validação e os limites. PB-K5–PB-K7 continuam questões documentadas, sem aprovação de sua formalização ou harmonização. A formulação confessional, o contrato anterior e seus resultados permanecem aprovados em seus escopos próprios.

## 1. Diagnóstico do estado existente

Os [fundamentos, “Da fonte à prova”](../fundamentos/fundamentos.md#da-fonte-à-prova) já distinguem texto, interpretação, premissa e resultado. O [núcleo escriturístico](../../TheoLib/Core/Scripture.lean) permite registrar identificadores, significados e atribuição à Escritura. Os exemplos de Efésios 4:25 e 2:8–9 exercitam esse procedimento em recortes próprios.

No módulo de conhecimento divino, entretanto, a rastreabilidade implementada começa na [consolidação confessional](consolidacao-conhecimento-divino.md) e recebe `DivineKnowledgeCoverage` como premissa. Os dois teoremas aplicam essa lei ou demonstram uma consequência negativa; não a deduzem de proposições bíblicas previamente cadastradas. A revisão começou sem cadastro dessas premissas. O incremento posterior fornece quatro premissas nomeadas e ponte formal para um par indicado, mas ainda não produz a lei sobre todos os pares divinos. A [validação anterior](conhecimento-divino-resultados.md) verifica as consequências condicionais, sem suprir essa lacuna documental/formal.

O problema não exige restaurar axiomas globais do legado ou descartar o modelo atual. Exige explicitar a origem e o alcance das premissas, distinguindo a base bíblica, a avaliação confessional e a tradução para o modelo.

## 2. Fonte, método e limites da conferência

Foram consultados diretamente os capítulos vinculados na seção 3, na **Nova Almeida Atualizada, NAA © 2017 Sociedade Bíblica do Brasil**, disponibilizada no YouVersion/Bible.com. A edição está identificada nas páginas. Trata-se de escolha local deste estudo, coerente com os exemplos existentes, sem tradução normativa global.

As sínteses são paráfrases. Foram conferidos os versículos e seus contextos próximos indicados; os capítulos serviram como páginas de acesso, sem pretensão de análise exegética integral. Não houve colação de hebraico/grego, crítica textual, estudo de variantes, consulta de comentários ou levantamento exaustivo de referências bíblicas. Títulos editoriais e referências cruzadas da plataforma não foram tratados como proposições do texto bíblico.

As fontes confessionais anteriormente conferidas são reaproveitadas para comparação, sem nova consulta nem aprovação automática de uma interpretação bíblica nas seis famílias. A aprovação confessional da frase mínima e a avaliação das leituras abaixo são decisões distintas.

## 3. Leituras aprovadas e questões documentadas

Os identificadores PB-K1–PB-K7 são documentais. Na conferência inicial eram identificadores documentais. PB-K1–PB-K4 receberam leituras e contrato aprovados e agora possuem cadastro Lean e premissas nomeadas; PB-K5–PB-K7 continuam documentais. A forma exata da admissão está no contrato aprovado.

| ID e localizador | Contexto e proposição candidata | Apoio e limite |
|---|---|---|
| **PB-K1 — [1João 3:19–24, especialmente v. 20][J]** | Na discussão de amor, coração e confiança diante de Deus, o autor atribui a Deus conhecimento de tudo | Principal apoio verbal de totalidade. Ler a cláusula como afirmação abrangente sobre Deus é a interpretação documental aprovada; o contexto pastoral não deve ser apagado. A escolha de um domínio formal de fatos verdadeiros é um passo adicional |
| **PB-K2 — [Salmo 139:1–6, em contexto 1–18][S139]** | O Senhor conhece ações, pensamentos, caminhos e palavras do salmista, inclusive antes de serem pronunciadas; esse conhecimento supera a compreensão do orante | Apoio concreto de interioridade e anterioridade à fala. O testemunho em primeira pessoa não se torna por simples quantificação uma lei sobre todas as pessoas ou todas as verdades |
| **PB-K3 — [Salmo 147:1–6, especialmente vv. 4–5][S147]** | No louvor ao Senhor, aparecem o conhecimento das estrelas e o entendimento que não se pode medir | Apoio de abrangência e incomensurabilidade. Não converter a linguagem poética em cardinalidade de conjuntos nem tomar grandeza/incomensurabilidade como prova lógica isolada de completude |
| **PB-K4 — [Hebreus 4:11–16, especialmente vv. 12–13][H]** | No apelo à perseverança e à prestação de contas, nenhuma criatura fica oculta diante daquele a quem se responde | Apoio amplo quanto às criaturas. A leitura da exposição diante de Deus em termos de conhecimento precisa ser explicitada; o domínio não é automaticamente todo conteúdo abstrato, possível ou contrafactual |
| **PB-K5 — [Isaías 46:8–13, especialmente vv. 9–11][I]** | No contraste com os ídolos, Deus anuncia acontecimentos ainda futuros e afirma a realização de seu propósito | Apoio de anúncio antecipado e ação divina no contexto. Não inferir daí que todos os futuros foram enunciados ou que todo conhecimento divino causa seu objeto; tampouco apagar a relação entre propósito e execução afirmada na passagem |
| **PB-K6 — [1Coríntios 2:6–16, especialmente vv. 10–12][C]** | Na discussão da sabedoria revelada, o Espírito conhece as coisas de Deus e sonda suas profundezas | Apoio relevante para o conhecimento atribuído ao Espírito e para além das criaturas. Sua aplicação à quantificação de pessoas/naturezas do modelo exige ponte trinitária própria; o texto não deve ser convertido em exclusão do conhecimento do Pai ou do Filho |
| **PB-K7 — [Marcos 13:28–37, especialmente v. 32][M]** | Na exortação à vigilância, o dia/hora é apresentado como desconhecido dos anjos e do Filho, sendo conhecido pelo Pai | Texto de tensão que precisa acompanhar o estudo. A distinção formal entre índices humano/divino não demonstra qual índice representa a declaração de Jesus. Sua harmonização cristológica permanece questão interpretativa própria, sem atribuir onisciência indistinta a todo índice |

PB-K5–PB-K7 foram incluídas para delimitar antecipação, sujeito e tensão cristológica, não para encerrar esses temas. Nenhuma das sete paráfrases esgota sua passagem.

**Continuação autorizada:** PB-K6/PB-K7 foram retomadas na [revisão de atribuição trinitária e cobertura dos pares](revisao-atribuicao-trinitaria-conhecimento.md), com João 21:15–19 como novo apoio documental PB-K8. A revisão está concluída para avaliação; isso não formaliza ou harmoniza essas passagens nem amplia automaticamente as aprovações de PB-K1–PB-K4.

## 4. Ligação proposta, com etapas rastreáveis

| Etapa | Registro necessário | O que fica a demonstrar ou justificar |
|---|---|---|
| Texto | Passagem, edição, contexto e localizador | Que a referência é o texto efetivamente consultado |
| Interpretação | Paráfrase selecionada e domínio da afirmação | Que a leitura conserva sujeito, alcance e qualificações relevantes |
| Proposição formal | Identificador, significado e atribuição no modelo escriturístico | Que o significado escolhido representa a leitura aprovada; referência textual não prova essa fidelidade |
| Admissão como premissa | Hipótese nomeada de que o significado vale, ou aplicação explícita de atribuição/veracidade já disponíveis, dentro de seu alcance | Que o uso da proposição foi autorizado e que as hipóteses exigidas estão presentes; C1 sozinho não fornece verdade |
| Ponte ao modelo doutrinário | Relação entre o referente bíblico, conteúdos/fatos e conhecimento atribuído por pessoa/natureza | Que os domínios e sujeitos correspondem adequadamente, sem inserir a conclusão inteira numa condição disfarçada |
| Resultado doutrinário | Lei ou consequência condicional, com dependências indicadas | Qual parte foi assumida da Escritura, qual foi acrescentada pela interpretação e qual foi efetivamente derivada |

“Axioma bíblico” designará aqui a função de uma proposição interpretada admitida na base do raciocínio. Isso é compatível com hipóteses explícitas nomeadas; não exige o comando global `axiom`. O Lean verifica a derivação a partir delas, não decide por si a verdade religiosa, a inspiração ou a fidelidade exegética.

## 5. Como chegar à lei de alcance sem circularidade

Recomenda-se começar por PB-K1 como premissa textual abrangente, mantendo PB-K2–PB-K4 como apoios com seus alcances próprios. Há duas operações diferentes:

1. **Operacionalizar uma afirmação abrangente já admitida.** Se a leitura aprovada de PB-K1 já significa conhecimento de toda verdade no domínio selecionado, uma passagem dessa lei textual a `DivineKnowledgeCoverage` transportará alcance entre representações. Deve ser descrita como tradução/ponte condicional; a universalidade veio da premissa bíblica interpretada, não foi descoberta por uma prova independente.
2. **Derivar alcance de afirmações mais restritas.** Conhecer determinados pensamentos, palavras ou criaturas permite consequências dentro desses domínios. Para concluir conhecimento de toda verdade, seria necessária uma justificativa adicional de que os domínios cobrem todas as verdades relevantes. Um catálogo finito de exemplos e testemunhos particulares não fornece essa cobertura.

A representação de “todas as coisas” por fatos verdadeiros, sua correspondência com `K.Content` e o transporte do conhecimento precisam ser examinados no contrato futuro. Conhecer um objeto não implica automaticamente conhecer toda proposição verdadeira sobre ele. Também não se deve traduzir a expressão por conhecer todas as proposições, incluindo falsidades como verdadeiras.

Permanecem pelo menos três pontes independentes a delimitar:

- **Domínio:** quais realidades/conteúdos a afirmação textual abrange e por que cada conteúdo verdadeiro do modelo é representado nesse alcance. Uma hipótese equivalente à própria completude será identificada como tal, sem promover simples equivalência a fundamentação independente.
- **Referente:** como “Deus”, o Senhor e as designações pessoais das passagens se ligam aos portadores do modelo. O nome de um objeto e `isDivineNature` não autenticam o referente; não se identifica Pai, Filho e Espírito como a mesma pessoa.
- **Modo de atribuição:** por que a afirmação textual pode ser aplicada à pessoa segundo uma natureza classificada divina. A passagem bíblica não contém literalmente os índices da API. Não basta a lei para um portador selecionado para obter a quantificação sobre todos os pares classificados divinos.

O modelo atual continua útil como alvo dessas pontes e para suas consequências já demonstradas. A ponte não deverá receber `DivineKnowledgeCoverage` como hipótese para depois anunciar a própria lei como derivada da Escritura. As dependências interpretativas adicionais deverão aparecer no enunciado e na ficha.

## 6. Relação com as seis famílias e com os resultados existentes

A comparação confessional verificou apoio à formulação mínima e preservou qualificações sobre presciência, independência, tempo e liberdade. Isso não registra, por si, que os seis exemplares aprovam cada leitura de PB-K1–PB-K7 ou uma resolução uniforme de Marcos 13:32.

Esta revisão oferece uma base textual explícita para avaliação; não altera silenciosamente a classificação compartilhada já aprovada nem a transforma em prova bíblica concluída. Não será necessário repetir toda a pesquisa confessional: reabrir apenas os pontos em que uma nova ponte ou ampliação de alcance depender efetivamente de confirmação.

O controle formal de duas naturezas demonstra ausência de transferência automática no modelo. Não resolve a interpretação de Marcos. O controle de independência de causa/decreto mostra ausência de uma implicação lógica automática; não declara que Deus nunca determina os acontecimentos que conhece, inclusive os de Isaías 46.

## 7. Primeiro incremento e contrato aprovados

O usuário aprovou **PB-K1–PB-K4** como primeiro incremento, com PB-K1 como principal afirmação abrangente e as outras três como apoios diferenciados. PB-K5–PB-K7 permanecerão registradas como qualificações e questões para extensões temporal/trinitária/cristológica, sem admissão antecipada de sua formalização ou harmonização.

Após aprovação das leituras e desse recorte, o contrato foi desenhado e recebeu aprovação própria. A implementação registra as proposições bíblicas interpretadas como premissas nomeadas e oferece alcance para um par pessoa/natureza indicado, com representação e transporte explícitos. A ligação à lei sobre todos os pares classificados divinos permanece pendente, sem assumir uma generalização ainda não justificada.

Os controles do contrato devem distinguir atribuição de verdade, remover individualmente as pontes essenciais, preservar o sujeito e o conteúdo, impedir a generalização de casos particulares e mostrar o limite de um portador selecionado frente à quantificação sobre todos os pares. Devem também auditar se a conclusão foi embutida numa definição ou hipótese. Esses requisitos receberam detalhamento no contrato posteriormente aprovado; a suíte e os resultados estão registrados nas fichas.

O critério de conclusão desse próximo incremento será permitir seguir **passagem → leitura → premissa formal → ponte explícita → conclusão**, sabendo qual conteúdo foi assumido e qual consequência foi provada.

## 8. Verificação e estado final

Foram inspecionados o vocabulário escriturístico, o modelo de conhecimento, a lei de alcance, os dois resultados e os registros documentais pertinentes. As sete passagens foram conferidas diretamente na edição identificada. Foram verificados os destinos e rótulos das referências locais alteradas e a formatação do diff.

Não houve alteração Lean, build, teste, commit, push ou consulta ao GitHub. Os resultados anteriores não foram reexecutados, pois esta entrega é documental. A revisão está concluída e as quatro leituras e o primeiro incremento receberam aprovação posterior própria, distinta da autorização de pesquisa. O contrato e suas pontes formais receberam aprovação posterior própria e foram implementados; a validação está nas fichas. O registro original desta revisão foi documental, sem nova execução de testes naquela entrega.

[J]: https://www.bible.com/pt/bible/1840/1JN.3.NAA
[S139]: https://www.bible.com/pt/bible/1840/PSA.139.NAA
[S147]: https://www.bible.com/pt/bible/1840/PSA.147.NAA
[H]: https://www.bible.com/pt/bible/1840/HEB.4.NAA
[I]: https://www.bible.com/pt/bible/1840/ISA.46.NAA
[C]: https://www.bible.com/pt/bible/1840/1CO.2.NAA
[M]: https://www.bible.com/pt/bible/1840/MRK.13.NAA

**Estado posterior da cobertura geral:** o [contrato trinitário](../specs/conhecimento-trinitario-compartilhado/spec.md) foi aprovado e implementado; as [fichas](conhecimento-trinitario-resultados.md) registram a derivação condicional de `DivineKnowledgeCoverage`. As observações de pendência acima descrevem o primeiro incremento e o início da investigação; não substituem esse estado posterior. A extensão preserva o cadastro PB-K1–PB-K4.
