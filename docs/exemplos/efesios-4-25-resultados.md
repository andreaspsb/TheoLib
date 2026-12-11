# Efésios 4:25: fichas do exemplo

Data: 10 de dezembro de 2026.

O [contrato interpretativo](contrato-efesios-4-25.md) foi aprovado pelo usuário antes da implementação. A fonte primária, a edição NAA/SBB de 2017, o contexto de 4:17–32 e as escolhas interpretativas estão nas seções 2–3 desse contrato. A implementação está em [Ephesians425.lean](../../TheoLib/Examples/Ephesians425.lean); os controles, em [tests/Ephesians425.lean](../../tests/Ephesians425.lean).

## Convenções e alcance

Todas as declarações pertencem a `TheoLib.Examples.Ephesians425` e exigem `import TheoLib.Examples.Ephesians425`. As entradas gerais, o núcleo e Prolegômenos não reexportam o exemplo. O módulo importa somente a API de autoridade normativa existente e não altera o legado, os contratos A/B ou a classificação do núcleo comum.

`C` é um contexto de fala fornecido; P abrevia `TruthfulSpeechRequired C`. A atribuição do recorte à Escritura e os vínculos de expressão e negação implementam as escolhas aprovadas no contrato. As provas Lean não fazem exegese nem certificam fidelidade textual ou consenso das seis famílias.

As quatro consequências aplicam C1 sob uma prova fornecida de autoridade normativa e, quando necessário, conformidade. Não demonstram essas premissas a partir do versículo. Não concluem comportamento real ou resolvem uma teoria geral da mentira.

## D1 — Contexto comunitário

**Declaração:** `CommunitySpeechContext`, estrutura de dados com `Person`, `member`, `neighbor`, `oughtSpeakTruthfullyTo` e `speaksTruthfullyTo`.

**Fonte e interpretação:** seções 3–5 do contrato, motivadas pelo dever de falar a verdade e pela fundamentação comunitária em Ef 4:25. Pessoas e relações são dados explícitos de uma aplicação selecionada.

**Premissas e limites:** dever, prática, participação e proximidade são independentes. Nenhuma relação é automaticamente universal, simétrica, reflexiva ou habitada. O modelo não define todo o conceito bíblico de próximo ou examina a verdade de enunciados concretos.

## D2 — Dever e prática

**Declarações:** `TruthfulSpeechRequired C` e `TruthfulSpeechPractice C`, definições em `Prop`.

**Conteúdo:** ambas quantificam sobre pares de membros relacionados por `neighbor`. A primeira exige `oughtSpeakTruthfullyTo`; a segunda, `speaksTruthfullyTo`.

**Fonte e interpretação:** quantificação proposta na seção 5 do contrato e aprovada antes da implementação. Representa o recorte comunitário selecionado da orientação; a prática é um recurso de controle, não uma afirmação de que os destinatários já obedecem.

**Limites:** P não é `True`, atribuição escriturística ou exigência de endosso. Pode ser falsa em modelos arbitrários e satisfeita por vacuidade quando não há relações abrangidas. A restrição não permite mentir a quem está fora dela.

## D3 — Identificador e atribuição escriturística

**Declarações:** `Claim` e `scripture C`.

**Conteúdo:** `Claim.truthfulSpeechDuty` identifica o dever selecionado. Seu significado é P; `affirmed` atribui explicitamente essa interpretação à Escritura.

**Fonte e interpretação:** Ef 4:25, conforme as seções 2–3 e 6 do contrato. O identificador não representa todo o versículo: a menção à mentira e a fundamentação no corpo permanecem documentadas, sem teoremas próprios.

**Limites:** a atribuição é uma entrada interpretativa aprovada e revisável. O uso de `True` em `affirmed` registra essa atribuição; não substitui o significado P por uma tautologia nem fornece sua verdade. Não há `ScriptureTruthfulness` automática.

## D4 — Ensinamentos e vínculos

**Declarações:** `Teaching` e `teachingContext C`.

**Conteúdo:** `requireTruthfulSpeech` significa P e tem vínculo de expressão; `denyRequirement` significa exatamente `¬ P` e tem vínculo de negação. `unlinkedCandidate` tem significado P, mas nenhum vínculo registrado. Os três candidatos estão no escopo de avaliação do contexto principal.

**Fonte e interpretação:** seções 3 e 6 do contrato. O positivo representa a paráfrase selecionada; o negativo nega a proposição quantificada. O terceiro é um controle técnico de proveniência, não uma posição atribuída a uma tradição.

**Limites:** vínculos são definidos por identificadores, separadamente dos significados. Equivalência lógica não cria proveniência. `¬ P` não significa que ninguém possui esse dever, que todos devem mentir ou que uma exceção particular é admissível.

## T1 — Exigência de acolher o dever

**Declaração:** `truthful_speech_endorsement_required`.

**Enunciado:** a política exige endosso de `requireTruthfulSpeech`, sob a autoridade normativa de C1 aplicada à atribuição e expressão documentadas.

**Hipóteses:** contexto `C`, política `N` e `hAuthority : ScriptureNormativeAuthority (scripture C) (teachingContext C) N`.

**Fonte e interpretação:** seções 6–7 do contrato; aplicação de `endorsement_required_of_scriptural_expression` à leitura de Ef 4:25.

**Conclusão e limite:** `N.requiresEndorsement .requireTruthfulSpeech`. Não demonstra P, prática efetiva ou endosso de uma posição particular.

## T2 — Proibição de endossar a negação

**Declaração:** `denial_endorsement_forbidden`.

**Enunciado:** sob a mesma autoridade, a política veda endosso de `denyRequirement`.

**Hipóteses:** `C`, `N` e `hAuthority`, como em T1. Atribuição, escopo e vínculo negativo são os construídos no exemplo.

**Fonte e interpretação:** seções 6–7 do contrato; aplicação de `endorsement_forbidden_of_scriptural_denial`.

**Conclusão e limite:** `N.forbidsEndorsement .denyRequirement`. Não obriga censura ativa, disciplina ou afirmação de uma teoria de exceções morais.

## T3 — Endosso por posição conforme

**Declaração:** `truthful_speech_endorsed_of_conformity`.

**Enunciado:** uma posição conforme à política endossa o ensinamento positivo.

**Hipóteses:** as de T1, uma posição `endorses` e `hConforms : ConformsToTeachingNorm (teachingContext C) N endorses`.

**Fonte e interpretação:** seção 7 do contrato; aplicação de `endorsed_of_scriptural_expression_of_conformity`.

**Conclusão e limite:** `endorses .requireTruthfulSpeech`. Não demonstra `TruthfulSpeechPractice C`, P ou a conformidade histórica de alguma igreja.

## T4 — Ausência de endosso da negação

**Declaração:** `denial_not_endorsed_of_conformity`.

**Enunciado:** uma posição conforme não endossa a negação exata do ensinamento.

**Hipóteses:** as de T2, a posição `endorses` e `hConforms`.

**Fonte e interpretação:** seção 7 do contrato; aplicação de `not_endorsed_of_scriptural_denial_of_conformity`.

**Conclusão e limite:** `¬ endorses .denyRequirement`. A conclusão trata endosso, não o comportamento de fala dos participantes.

## Controles de aceitação

| Critério do contrato | Controles principais |
|---|---|
| 1 — Caso habitado e conclusões normativas | `community_required`, `inhabited_application`, `authority`, `positive_required`, `denial_forbidden` |
| 2 — Posição conforme | `conformity`, `positive_endorsed`, `denial_not_endorsed` |
| 3 — Política desobedecida | `disobedience_refutes_conformity` |
| 4 — Endosso e prática separados | `endorsement_does_not_supply_practice` |
| 5 — Autoridade e conformidade sem significado demonstrado | `authority_does_not_supply_meaning` |
| 6 — Veracidade fornecida adicionalmente | `truthfulness_supplied_separately` |
| 7 — Limite comunitário | `community_scope_not_universal` |
| 8 — Escopo de ensino | `outside_scope_not_regulated` |
| 9 — Vínculo positivo retirado | `missing_link_not_regulated` |
| 10 — Equivalência sem proveniência | `equivalence_does_not_supply_provenance` |
| 11 — Significados positivo e negativo exatos | `meanings_are_exact` |
| 12 — Vacuidade identificada | `vacuity_identified`, em contraste com `inhabited_application` |
| 13 — Independência e regressão | Verificações de importação em `PublicImports`, `BasicImports`, `CoreModels` e `ProlegomenaModels`, mais a regressão dos onze testes anteriores |
| 14 — Auditorias | Asserções de dependências dos quatro teoremas públicos e dos dezoito resultados de controle |

Os modelos são artificiais. O caso com dever falso não é uma alegação de falsidade da passagem; o caso sem dever representado para alguém de fora não autoriza mentir a essa pessoa. As provas de autoridade de políticas de teste demonstram que essas políticas satisfazem as duas leis, sem provar C1 para toda interpretação.

As auditorias de ausência de axiomas não eliminam as premissas explícitas das assinaturas. A veracidade fornecida no controle semântico não integra as hipóteses dos quatro resultados normativos.

## Validação

**Validação local concluída em 10/12/2026:** passaram no WSL o build da biblioteca e do executável (72 tarefas), os doze arquivos de testes e a demonstração, com avisos tratados como erros. Os dezoito resultados de controle e os quatro teoremas públicos passaram em vinte e duas asserções de ausência de axiomas. As quatro entradas verificadas não expõem o exemplo implicitamente. O teste inicial, escrito antes da implementação, falhou pela ausência do módulo `TheoLib.Examples.Ephesians425`.

O workflow inclui `tests/Ephesians425.lean` e conserva os filtros de caminhos. Links locais e alterações foram conferidos; não foram acrescentados axiomas, instâncias de premissas ou provas incompletas. O GitHub e a CI remota não foram consultados; o usuário poderá acompanhar a CI no VS Code quando a alteração for publicada.

O recorte aprovado está implementado e validado sob as hipóteses declaradas. A sexta etapa permanece em andamento, incluindo suficiência, clareza e os demais temas do inventário. Esta validação não amplia o exemplo a todo o versículo, ao texto bíblico integral ou a um consenso exegético das seis famílias.
