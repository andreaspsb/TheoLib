# Piloto de Prolegômenos: contrato e fundamentação inicial

Data: 10 de dezembro de 2026.

**Estado:** etapa 4 concluída em 10/12/2026. O contrato aprovado pelo usuário foi implementado e validado no WSL e na [execução nº 8 da CI](https://github.com/andreaspsb/TheoLib/actions/runs/48658679745), no commit `8c8a9d0aff77c63adc977364e2d841431e8d724e`. Passaram build, nove arquivos de testes e demonstração. As [fichas dos resultados](prolegomenos-resultados.md) registram fontes, interpretação, hipóteses e limites. O documento segue os [fundamentos](../fundamentos/fundamentos.md), os [limites aprovados de C1](../fundamentos/revisao-nucleo-comum.md#c1--autoridade-das-escrituras) e o [plano](../plano-longo-prazo.md#4-concluir-um-primeiro-módulo-de-referência).

## Objetivo e limites

- Construir um módulo de referência que distinga afirmação escriturística, atribuição divina e veracidade.
- Reutilizar `ScriptureModel`, sem alterar o significado de `Claim`, `meaning` ou `affirmed`.
- Oferecer consequências condicionais, com cada premissa e escolha interpretativa rastreável.
- Servir a quem revisa teologia e a quem verifica Lean: explicação em português, código e comentários em inglês.
- Preservar C1–C5 como formulações aprovadas documentalmente, sem promover uma nova premissa a consenso.
- Manter o escopo operacional aprovado: biblioteca pública, manutenção pelo usuário, WSL e toolchain fixada; sem serviço, dados pessoais ou metas novas de escala e disponibilidade.

O piloto não exige provar a inspiração a partir de pressupostos neutros, formalizar todo o texto bíblico ou substituir todos os módulos legados. A inerrância, sua terminologia e seu alcance confessional permanecem sujeitos a análise própria.

## Decisão de desenho aprovada

| Alternativa | Benefício | Limite | Encaminhamento |
|---|---|---|---|
| Acrescentar um julgamento de atribuição divina sobre os identificadores atuais | Explicita a ponte e reutiliza a interpretação formal existente | Representa apenas a autoria em sentido assertivo; exige documentar esse recorte | Recomendada |
| Criar uma camada completa de textos, autores humanos, livros e inspiração | Permite investigar processos de composição e transmissão | Amplia a modelagem antes de haver um caso que a exija | Adiar |
| Continuar fornecendo apenas `ScriptureTruthfulness` | Já funciona no núcleo atual | Mantém autoria e veracidade reunidas na hipótese final | Manter como API básica, sem tratar isso como a entrega do piloto |

A alternativa recomendada foi aprovada e implementada: um modelo parametrizado por `S : ScriptureModel`, com o campo `affirms : S.Claim → Prop`, e dois registros de premissas separados. Nenhuma instância ou axioma global fornece esses registros ao importar o módulo.

## Vocabulário e duas premissas

Os contratos abaixo estão implementados em [Prolegomena/Scripture.lean](../../TheoLib/Prolegomena/Scripture.lean):

| Elemento | Significado operacional |
|---|---|
| `S.Claim` | Identificador de uma interpretação formal documentada |
| `S.meaning c` | Proposição formal atribuída à interpretação |
| `S.affirmed c` | O modelo atribui essa interpretação como afirmação ensinada pela Escritura |
| `D : DivineAffirmationModel S` | Modelo de atribuição divina sobre os mesmos identificadores |
| `D.affirms c` | O modelo atribui a Deus a afirmação da proposição interpretada |
| `ScripturalAffirmationsAreDivine S D` | Premissa A: para todo `c`, `S.affirmed c → D.affirms c` |
| `DivineTruthfulness S D` | Premissa B: para todo `c`, `D.affirms c → S.meaning c` |

**Premissa A — ponte de autoria em sentido assertivo:** as afirmações que o modelo atribui à Escritura são atribuídas a Deus. A formulação representa uma leitura teológica da autoria das afirmações. Não descreve sozinha o processo de inspiração, os autores humanos, a transmissão ou a história do cânon.

**Premissa B — veracidade das afirmações divinas:** o significado formal de cada afirmação atribuída a Deus vale. Seu alcance é o domínio de afirmações interpretadas daquele modelo; não constitui uma teoria completa de todos os atos e atributos de Deus.

Os campos são julgamentos fornecidos pelo modelo. A biblioteca não identifica Deus com um tipo vazio, não cria uma pessoa divina adicional na ontologia e não estabelece automaticamente a correção dessas atribuições.

As duas premissas são representadas por registros de provas em `Prop`, com aplicações explícitas nos teoremas. Seus campos não contêm a conclusão `ScriptureTruthfulness S`; essa conclusão resulta da composição de A e B.

### Afirmação e relato de uma fala

Uma frase aparecer em uma narrativa não significa que a narrativa endosse seu conteúdo. Em [Salmos 14:1, NAA][PS], por exemplo, o texto registra uma declaração do insensato. A interpretação de que uma fala foi registrada e a interpretação que endossa o conteúdo dessa fala devem ser identificadores e proposições distinguíveis.

Para o piloto, `S.affirmed` continuará significando atribuição de uma afirmação ensinada, e não ocorrência textual de qualquer frase. A seleção do identificador e a justificativa desse julgamento precisam de revisão documental. Uma prova Lean não transforma um registro de fala em endosso divino.

## Fundamentação inicial das premissas

As sínteses abaixo são paráfrases de trabalho. Os textos foram consultados diretamente em 10/12/2026. NAA é a tradução utilizada para as passagens deste piloto; isso não fixa uma tradução global do projeto. O recorte interpretativo foi aprovado para uso condicional e permanece revisável conforme as regras editoriais.

| Fonte | Leitura adotada para o piloto | Limite da passagem para o formalismo |
|---|---|---|
| [2Timóteo 3:16–17, NAA][TM] | A passagem relaciona inspiração divina e utilidade da Escritura para ensino e formação | Motiva investigar autoria; não apresenta literalmente o registro A nem decide sozinho todo seu alcance |
| [2Pedro 1:19–21, NAA][PE] | A passagem relaciona a palavra profética à ação do Espírito e ao falar da parte de Deus | A aplicação a cada afirmação do modelo é uma ponte interpretativa adicional; não é produzida pelo parser ou kernel |
| [Tito 1:1–3, especialmente v. 2, NAA][TI] | A promessa divina aparece associada à impossibilidade de Deus mentir | Motiva B; a generalização para o domínio formal é explicitada como premissa |
| [Westminster, edição OPC, I.2, I.4–5][R] | A confissão relaciona Escritura, inspiração, autoria de Deus e verdade | É fonte identificada do perfil reformado/presbiteriano; sua formulação não se torna norma automática das seis famílias |
| [Baptist Faith and Message 2000, SBC, I][B] | A declaração reúne autoria divina, revelação e confiança na verdade de toda a Escritura | Oferece apoio a uma leitura forte neste documento batista; não resolve o critério comparativo do núcleo comum |
| [Assemblies of God, Constituição de 2025, art. V, introdução e §1, p. impressa 9/PDF 11][P] | A declaração assembleiana trinitária relaciona inspiração verbal, revelação e regra infalível de fé e conduta | Os termos próprios da declaração precisam ser preservados; a modelagem A/B não é uma transcrição literal da seção |

Essas fontes oferecem motivos identificáveis para formular e examinar as premissas. Não são provas Lean das premissas e não eliminam a distinção entre inspiração, atribuição de uma proposição e veracidade.

### Conferência de alcance nas demais famílias

| Fonte do corpus aprovado | Resultado da conferência inicial |
|---|---|
| [Fórmula de Concórdia, Epítome, Regra e Norma, §1][L] | Oferece apoio ao papel normativo das Escrituras proféticas e apostólicas. Esta seção isolada não estabelece todos os passos do esquema universal A/B |
| [Trinta e Nove Artigos, edição Church of England, VI e XX][A] | Trata suficiência para salvação, uso doutrinário e interpretação eclesial. As seções não são uma formulação literal da composição A/B |
| [Confissão EUB, edição UMC identificada como 2016, IV][M] | Relaciona revelação da Palavra de Deus ao necessário para salvação e à regra de fé e prática. A extensão universal das premissas requer exame adicional |

Essa conferência não atribui negação de A ou B a nenhuma família. Identifica o que os trechos examinados permitem sustentar e o que ainda falta justificar. Uma conclusão comparativa posterior poderá exigir outras seções das fontes aprovadas ou ampliação documental justificada. A [revisão documental posterior de inspiração assertiva](revisao-inspiracao-atribuicao-divina.md), em 11/12/2026, confere as seis famílias e propõe uma candidata mínima de comunicação divina do ensino necessário à salvação. A revisão não promove A universal ou B ao núcleo comum e distingue os novos localizadores e o uso dos complementos. Posteriormente, CD mínima, suas pontes e usos complementares foram aprovados como compartilhados na [consolidação](consolidacao-comunicacao-divina-seis-familias.md); o [contrato formal](../specs/comunicacao-divina-compartilhada/spec.md) foi aprovado e implementado em módulo próprio, com [fichas](comunicacao-divina-compartilhada-resultados.md), permanecendo distinto do piloto. Essa aprovação restrita não altera as premissas universais do piloto.

## Escopo e maturidade

| Item | Escopo adotado | Maturidade atual |
|---|---|---|
| C1 | Núcleo comum, com os limites já aprovados | Aprovação documental preservada |
| Novo modelo de atribuição divina | Vocabulário para raciocínio condicional, sem impor uma crença ao importador | Representação implementada e verificada localmente |
| Premissa A | Formulação aprovada para uso condicional; classificação confessional em investigação | Registro de hipótese implementado e verificado; sua verdade não é afirmada para todo modelo |
| Premissa B | Formulação aprovada para uso condicional; classificação confessional em investigação | Registro de hipótese implementado e verificado; sua verdade não é afirmada para todo modelo |
| Consequências A/B | Raciocínio condicional reutilizável; não inclusão automática das premissas no núcleo doutrinário | Verificadas formalmente no WSL, sob as hipóteses documentadas |

As consequências sob A e B foram verificadas sem declarar que elas são consensuais. Nenhum perfil é instanciado automaticamente, e este piloto não altera as cinco formulações documentais aprovadas. A [revisão posterior de veracidade do ensino salvífico](revisao-veracidade-ensino-salvacao.md) confere as seis famílias e propõe uma candidata mínima; não promove B universal, não certifica interpretações e não altera a API deste piloto.

## Três resultados implementados

| Nome | Enunciado em português | Dependências explícitas |
|---|---|---|
| `scripture_truthfulness_of_divine_affirmations` | Se as afirmações escriturísticas do modelo são atribuídas a Deus e as afirmações divinas têm significado verdadeiro, o modelo satisfaz `ScriptureTruthfulness S` | A e B |
| `scriptural_claim_holds` | Nessas condições, o significado de uma afirmação que o modelo atribui à Escritura vale | A, B e `S.affirmed c` |
| `incompatible_scriptural_claims_not_both_affirmed` | Duas interpretações formalmente incompatíveis não podem ser ambas atribuídas como afirmações escriturísticas nesse modelo | A, B e uma prova de `S.meaning c → S.meaning d → False` |

O terceiro resultado trata incompatibilidade das proposições fornecidas no mesmo modelo e sob as mesmas premissas. Ele não prova sozinho consistência global da Bíblia, fidelidade de uma interpretação ou ausência de tensões entre tradições. Não recebe o nome `scripture_is_inerrant`.

Não derivar B de uma interpretação de Tito usando, no mesmo passo e sem explicitação, o teorema que já depende de B. A leitura bíblica fundamenta documentalmente a escolha da premissa; sua aceitação dentro de um contexto de prova continua explícita.

## Organização e exemplos implementados

| Área | Responsabilidade |
|---|---|
| `TheoLib/Prolegomena/Scripture.lean` | Novo modelo, duas premissas e três consequências condicionais |
| `TheoLib/Prolegomena.lean` | Entrada do piloto |
| `TheoLib.lean` | Reexportação dos resultados condicionais; sem fornecer premissas globais |
| `tests/ProlegomenaModels.lean` | Modelos positivos, contramodelos e auditoria de dependências |
| `docs/prolegomenos/prolegomenos-resultados.md` | Fonte, escopo, interpretação, hipóteses, enunciado e validação para cada resultado público |

O caminho `TheoLib.Prolegomena.Scripture` foi reutilizado para a nova implementação. O material antigo continua exclusivamente em `TheoLib.Legacy.Prolegomena.Scripture`; o reaproveitamento do caminho não preserva a API ou o significado antigos. A documentação de migração e os testes de isolamento foram atualizados.

O primeiro exemplo verificável aplica as duas premissas a um modelo artificial habitado, explicitamente identificado, nos controles e no demonstrador. A discussão documental das passagens reais permanece ligada ao contrato; a implementação não alega que traduziu e verificou toda uma perícope. Essa separação mantém visível a revisão teológica que o kernel não realiza.

## Controles de aceitação

1. Modelo positivo com pelo menos uma afirmação efetivamente atribuída e as duas premissas satisfeitas, produzindo a prova de veracidade do modelo.
2. Modelo que satisfaz A, mas atribui uma proposição falsa: B é refutada e a conclusão de veracidade também. A é insuficiente isoladamente.
3. Modelo que satisfaz B, mas atribui à Escritura uma proposição falsa fora das afirmações divinas: A é refutada e a conclusão também. B é insuficiente isoladamente.
4. Modelo com A e B, mas com uma interpretação falsa que não é afirmada: as premissas não autorizam toda interpretação possível.
5. Controle que distingue registro de fala e endosso da fala, sem promover conteúdo citado a afirmação divina.
6. Exemplo de duas proposições incompatíveis e aplicação do terceiro resultado, com a prova de incompatibilidade explícita.
7. Auditoria executável dos três resultados e dos controles com `#print axioms` e `#guard_msgs`, além da inspeção das assinaturas e definições.
8. Provas completas, sem `sorry` ou `admit`, avisos tratados como erros e regressão dos oito arquivos atuais de testes e do demonstrador.
9. Build e verificações no WSL; inclusão do novo teste na CI e conferência remota após publicação autorizada.
10. Fichas documentais dos resultados públicos, com a classificação e os limites das premissas preservados.

A presença de zero axiomas adicionais na auditoria não significa ausência de hipóteses teológicas. A e B aparecerão como argumentos das provas e serão registradas nas fichas.

## Validação local realizada

No WSL, passaram `lake build --wfail TheoLib theolib`, os nove arquivos de testes listados no README e a execução de `./.lake/build/bin/theolib`. O build completo teve 52 tarefas, sem avisos. O novo arquivo contém nove controles e doze asserções de ausência de axiomas, incluindo os três teoremas públicos; todos passaram. Os oito arquivos anteriores continuaram passando, com as verificações de API e demonstração atualizadas para o piloto.

O primeiro teste foi escrito antes do módulo e falhou pela ausência de `TheoLib.Prolegomena`; passou após a implementação. A API pública expõe os resultados condicionais, o núcleo mínimo continua independente do piloto e o legado permanece sob importação explícita. As cinco provas da demonstração passaram nas auditorias de ausência de axiomas.

## Validação remota e encerramento

A [execução nº 8 da Lean Action CI](https://github.com/andreaspsb/TheoLib/actions/runs/48658679745), no commit `8c8a9d0aff77c63adc977364e2d841431e8d724e`, passou no build, nos nove arquivos de testes e na execução do demonstrador. Com essa conferência, a implementação, as fichas e as validações local e remota estão concluídas, encerrando a etapa 4. A classificação confessional universal das premissas continua em investigação, como previsto no recorte aprovado.

[TM]: https://www.bible.com/pt/bible/1840/2TI.3.16-17.NAA
[PE]: https://www.bible.com/pt/bible/1840/2PE.1.19-21.NAA
[TI]: https://www.bible.com/pt/bible/1840/TIT.1.1-3.NAA
[PS]: https://www.bible.com/pt/bible/1840/PSA.14.1.NAA
[R]: https://www.opc.org/wcf.html
[B]: https://bfm.sbc.net/bfm2000/
[P]: https://cdn1.acdn.io/sites/agorg/Constitution_Bylaws/2025/2025_AG_Constitution_and_Bylaws.pdf#page=11
[L]: https://bookofconcord.org/epitome/rule-and-norm/
[A]: https://www.churchofengland.org/liturgy/book-of-common-prayer/articles-religion
[M]: https://www.umc.org/en/content/confession-of-faith
