# Plano de implementação dos contratos

Este documento acompanha a execução técnica dos contratos propostos e aprovados. A sequência geral e o estado das etapas permanecem no [plano de longo prazo](plano-longo-prazo.md).

## Suficiência mínima compartilhada

**Estado em 11/12/2026:** formulação documental, pontes e [contrato formal](specs/suficiencia-compartilhada/spec.md) aprovados. Implementação concluída e validada localmente; ver [fichas](prolegomenos/suficiencia-compartilhada-resultados.md).

Sequência autorizada pelo usuário e executada conforme o contrato:

1. Acrescentar controles de suficiência compartilhada e de compatibilidade, conforme os critérios de aceite da spec. Confirmar que a API comum ainda está ausente e que as novas falhas se devem às declarações previstas.
2. Mover contexto, lei e os dois resultados genéricos para `Prolegomena/Sufficiency.lean`, mantendo aliases compatíveis em `Profiles/Salvation.lean`; exportar o módulo pelo agregador de Prolegômenos.
3. Acrescentar o teorema de transporte por inclusão de fundamentos, exigindo suficiência e inclusão explícitas. Implementar os contramodelos, sem inferir suficiência a partir de norma de imposição ou de objetos de fundamento.
4. Verificar imports, construtores, projeções, universo e API anterior. Preservar significado e disponibilidade dos perfis existentes; não criar registros novos por família.
5. Incluir o novo teste no workflow, preservando filtros. Rodar no WSL o novo teste, os quinze testes existentes e build de biblioteca e demonstração com avisos como erros; auditar axiomas conforme a spec.
6. Publicar fichas dos resultados e atualizar índice, balanço e plano com a validação realmente obtida. Não marcar a API comum como implementada antes dessas verificações.

As seis atividades foram concluídas. Passaram no WSL o build de 93 tarefas, os dezesseis arquivos de testes e a demonstração, com avisos tratados como erros. Os vinte e um controles novos e as vinte e quatro auditorias de ausência de axiomas passaram. Os nomes antigos de contexto, lei, construtores, projeções e resultados mantêm compatibilidade sem conversão de dados.

Não há consulta ao GitHub prevista. Commit e push dependem de solicitação própria do usuário. Os arquivos já alterados pela consolidação documental devem ser preservados durante essa execução.

## Clareza mínima compartilhada

**Estado em 11/12/2026:** formulação documental, pontes, seis complementos e [contrato formal](specs/clareza-compartilhada/spec.md) aprovados. Implementação concluída e validada localmente; ver [fichas](prolegomenos/clareza-compartilhada-resultados.md).

Sequência autorizada e executada conforme o contrato:

1. Acrescentar `tests/SharedScriptureClarity.lean` e controles de comparação e de imports; confirmar a ausência da API comum antes da implementação. Preservar os controles existentes de Westminster.
2. Implementar `Prolegomena/Clarity.lean` com contexto mínimo, possibilidade testemunhada, lei por conteúdo e dois resultados canônicos. Exportar por Prolegômenos sem importar perfis.
3. Implementar `Profiles/Comparison/ScriptureClarity.lean`, com adaptador de Westminster e teorema que exige existência explícita de leitor elegível com meios. Demonstrar por contramodelo que essa hipótese não é dispensável.
4. Verificar testemunhas distintas por conteúdo, ausência de compreensão atual ou universal, quatro condições indispensáveis, independência de S1 e preservação da API antiga e dos universos.
5. Incluir o novo teste na CI, conservando filtros. Rodar no WSL os dezesseis testes atuais e o novo arquivo, build de biblioteca e demonstração com avisos como erros; auditar os três resultados públicos e os controles novos.
6. Registrar fichas com fontes, quantificação, limites, controles e validação efetivamente obtida. Atualizar o acompanhamento com a aprovação formal e a implementação efetivamente verificadas.

As seis atividades foram concluídas. Passaram no WSL o build de 99 tarefas, os dezessete arquivos de testes e a demonstração, com avisos tratados como erros. Os trinta e um controles novos e as trinta e quatro auditorias passaram sem dependência de axiomas; a API dos perfis foi preservada. Sem consulta ao GitHub, commit, push ou delegação nesta execução.

## Reconhecimento canônico, autoridade e leitura

**Estado em 11/12/2026:** encaminhamento e [contrato formal comparativo](specs/canon-usos-comparados/spec.md) aprovados; implementação concluída, com validação nas [fichas](perfis/escritura/canon-usos-resultados.md). O recorte contempla Westminster I.3 e Artigos anglicanos VI, sem uma lista comum de 66 ou conclusão das demais famílias.

Sequência autorizada e executada conforme o contrato:

1. Criar os controles semânticos em `tests/CanonUses.lean` e a fronteira de importação em `tests/CanonVocabularyImports.lean`; confirmar que a API prevista ainda não existe. Preservar os dezessete testes atuais.
2. Implementar `Profiles/Canon.lean` com os três juízos independentes sobre unidades textuais fornecidas. Não embutir catálogo, equivalência de nomes ou classificação global de todo texto não canônico.
3. Implementar `Westminster/Canon.lean` e `Anglican/Canon.lean`, com categorias documentais e políticas explícitas. Manter a permissão humana ordinária separada e a leitura Westminster aberta quando as premissas não a determinarem.
4. Implementar `Comparison/CanonUses.lean` com as exclusões de ambos os perfis e leitura anglicana positiva, sem concluir uma proibição Westminster ou divergência necessária. Exportar os quatro módulos pelo agregador de perfis.
5. Verificar os modelos de leitura compatível e de subdeterminação, a hipótese negativa de permissão ordinária, classificações não exaustivas, livro/parte, vacuidade e universos genéricos. Preservar as APIs atuais e as fronteiras de Core e Prolegômenos.
6. Incluir os dois testes na CI, preservando os filtros. Rodar no WSL os dezessete arquivos existentes e os dois novos, build de biblioteca e demonstração com avisos tratados como erros; auditar os cinco teoremas públicos e os novos controles.
7. Publicar fichas com fontes, escolhas operacionais parciais, limites e validação efetiva; atualizar plano e índice com o estado real.

As sete atividades foram concluídas. Passaram no WSL o build de 111 tarefas, os dezenove arquivos de testes e a demonstração, com avisos tratados como erros. Os vinte e sete controles semânticos e as trinta e duas auditorias passaram sem dependência de axiomas; fronteiras de imports e API anterior foram preservadas. Sem consulta ao GitHub, commit, push ou delegação. A validação de conformidade prevista corresponde ao escopo de `$squad-quality`.

## Comunicação divina mínima compartilhada

**Estado em 11/12/2026:** CD mínima, seis pontes e usos complementares aprovados documentalmente como compartilhados. O [contrato formal](specs/comunicacao-divina-compartilhada/spec.md) recebeu aprovação própria; implementação e validação concluídas, com [fichas](prolegomenos/comunicacao-divina-compartilhada-resultados.md).

Sequência aprovada e executada:

1. Acrescentar `tests/SharedDivineCommunication.lean` com controles do contrato; confirmar a ausência da API prevista, sem confundir erros de ambiente com a falta das declarações.
2. Criar `Prolegomena/DivineCommunication.lean`: relação de expressão, dois predicados de testemunha e lei por ensino necessário, com universos independentes e sem significados embutidos.
3. Implementar os quatro resultados: testemunha; S1 para `ScripturallyExpressed`; ponte a partir dessa S1 e A; significado sob CD, B e transporte semântico explícitos. Não preencher premissas automaticamente ou alterar o piloto.
4. Verificar os contramodelos: testemunhas separadas, necessário sem testemunha, S1 sem atribuição, CD sem A, dependências separadas de B e da ponte semântica, vacuidade e múltiplas representações. Preservar as APIs e os perfis atuais.
5. Exportar pelo agregador de Prolegômenos e incluir o novo teste explicitamente no workflow, mantendo os filtros. Verificar exportações e fronteiras de importação.
6. Rodar no WSL o novo arquivo e os dezenove testes atuais, o build de biblioteca e demonstração com avisos como erros e o executável. Auditar os quatro resultados públicos e os controles novos quanto à ausência de axiomas.
7. Publicar fichas com fontes, escolha de quantificação, limites e resultados realmente obtidos; atualizar o acompanhamento. A revisão de conformidade e validação corresponde ao escopo de `$squad-quality`.

As sete atividades foram concluídas sob a aprovação formal. Passaram no WSL o build de 114 tarefas, os vinte arquivos de testes e a demonstração, com avisos tratados como erros. Os 28 controles novos e as 32 auditorias passaram sem dependência de axiomas. API anterior, fronteiras de importação e filtros do workflow foram preservados. O GitHub não foi consultado; não houve commit ou push. As alterações documentais anteriores do checkout foram preservadas.

## Verdade mínima do ensino salvífico

**Estado em 11/12/2026:** formulação, seis pontes e usos complementares aprovados documentalmente como compartilhados. O [contrato formal](specs/verdade-ensino-salvacao-compartilhada/spec.md) recebeu aprovação própria e foi implementado; ver [fichas](prolegomenos/verdade-ensino-salvacao-resultados.md).

Sequência aprovada e executada:

1. Criar `tests/SharedSalvationTruthfulness.lean`, confirmando a ausência da API prevista e preservando os vinte arquivos existentes.
2. Implementar `Prolegomena/SalvationTruthfulness.lean`: testemunha verdadeira e lei restrita condicionada à comunicação, sem incorporar CD ou fidelidade no registro.
3. Demonstrar os quatro resultados da spec, com ponte de B e conclusão sobre o ensino apenas sob CD, veracidade restrita e transporte semântico explícitos.
4. Implementar os contramodelos exigidos, especialmente coincidência das quatro condições, troca de testemunha, ausência isolada de veracidade ou fidelidade, vacuidade, escopo e não implicação de B universal.
5. Exportar pelo agregador, conferir a API antiga e atualizar o workflow preservando filtros. Rodar no WSL o novo teste, os vinte atuais, build e demonstração com avisos como erros; auditar axiomas.
6. Registrar fontes por referência à consolidação, limites e validação real nas fichas; atualizar tema, plano e índice. Não consultar o GitHub; commit e push não integram esse desenho.

As seis atividades foram concluídas. A validação integral e seus limites estão nas [fichas do recorte](prolegomenos/verdade-ensino-salvacao-resultados.md); API anterior e filtros do workflow foram preservados. Sem commit, push ou consulta ao GitHub.

## Exemplo salvífico integrado: Efésios 2:8–9

**Estado em 12/12/2026:** implementação autorizada pela solicitação de continuidade após apresentação da [revisão](exemplos/revisao-efesios-2-8-9.md) e do [contrato](specs/exemplo-efesios-2-8-9/spec.md). Código e controles implementados; validação nas [fichas](exemplos/efesios-2-8-9-resultados.md).

Sequência autorizada e executada:

1. Criar os controles de `tests/Ephesians289.lean` e confirmar a ausência da API do exemplo, preservando os 21 arquivos atuais.
2. Implementar `Examples/Ephesians289.lean` com contexto, fórmula composta, dois componentes de ensino e controle sem ligação; receber `necessary` e o modelo de atribuição divina separadamente.
3. Demonstrar o lema de coerência formal e as quatro aplicações, mantendo a fidelidade como argumento explícito e sem prover automaticamente leis ou necessidade salvífica.
4. Verificar os controles da spec, incluindo caso salvo não vazio, obras como fundamento versus prática, escopo, vacuidade, salvação pessoal e procedência diferente de equivalência de significado.
5. Incluir o novo teste no workflow preservando filtros e verificar que a raiz não importa o exemplo. Rodar no WSL build, os 22 testes e a demonstração com avisos como erros; auditar os cinco resultados e os controles novos.
6. Registrar fichas com a fonte, interpretação, hipóteses e validação obtida; atualizar tema, plano e índice. Sem consulta ao GitHub; commit e push não integram o desenho.

As seis atividades foram concluídas. A regressão prevista passou no WSL; fontes, hipóteses e resultados efetivos constam das fichas do exemplo. A API anterior, os filtros do workflow e a importação explícita foram preservados. Sem commit, push ou consulta ao GitHub.

## Limite à imposição de exigências religiosas meramente humanas

**Estado em 12/12/2026:** formulação mínima, seis pontes, uso complementar de Augsburgo XXVIII e [contrato formal](specs/limites-imposicao-compartilhados/spec.md) explicitamente aprovados; implementação autorizada. Evidência documental na [consolidação](perfis/escritura/consolidacao-limites-imposicao-seis-familias.md); validação nas [fichas](prolegomenos/limites-imposicao-compartilhados-resultados.md).

Sequência aprovada:

1. Acrescentar `tests/SharedSalvationImposition.lean` e controles de ponte no teste existente de imposição; confirmar a ausência da API prevista e preservar os 22 arquivos atuais.
2. Implementar `Prolegomena/SalvationImposition.lean` com a lei restrita por classificação e seus três resultados, recebendo proibição e conformidade como predicados/hipóteses explícitos.
3. Implementar `Profiles/Comparison/SalvationImposition.lean` com a ponte da lei ampla, exigindo `H → ¬ supported`. Não mover, substituir ou modificar os tipos antigos.
4. Verificar os contramodelos e a compatibilidade exigidos pela spec, exportar pelos agregadores correspondentes e incluir o novo teste no workflow preservando filtros.
5. Rodar no WSL build, os 23 arquivos de testes e a demonstração com avisos como erros; auditar os quatro resultados e os controles novos sem dependência de axiomas.
6. Registrar fichas por referência à consolidação e atualizar tema, plano e índice com resultados reais. Não consultar o GitHub; commit e push dependem de solicitação própria.

As seis atividades foram concluídas. Passaram no WSL o build de 125 tarefas, os 23 arquivos de testes e a demonstração, com avisos tratados como erros. Os 29 controles novos e as 33 auditorias passaram sem dependência de axiomas. A API anterior dos perfis, a separação entre regra mínima e lei ampla, as fronteiras de importação e os filtros do workflow foram preservados. Limites e evidência nas fichas. Sem commit, push ou consulta ao GitHub; a sexta etapa permanece em andamento.

## Autoridade sobre juízos de fé e conduta

**Estado em 12/12/2026:** formulação normativa, seis pontes e usos complementares da [consolidação](perfis/escritura/consolidacao-suficiencia-fe-vida-pratica.md) aprovados. O [contrato operacional](specs/autoridade-fe-conduta/spec.md) recebeu aprovação própria em resposta posterior; a implementação dos controles foi autorizada. Validação nas [fichas](prolegomenos/autoridade-fe-conduta-resultados.md). A completude material ampla segue em investigação.

Sequência aprovada:

1. Criar `tests/FaithConductAuthority.lean`, com modelo sintético que diferencie juízos de fé, juízos de dever e comportamento efetivo, importando diretamente a API de C1.
2. Aplicar os quatro resultados existentes aos dois domínios e verificar os contramodelos de autoridade, conformidade, verdade, prática, escopo, atribuição, vínculos, coerência e vacuidade. Não criar registros ou wrappers públicos redundantes.
3. Auditar os quatro resultados reutilizados e as novas declarações de controle sem dependência de axiomas; preservar API, exemplos e perfis. Como a API já existe, não se exige falha inicial de declaração ausente.
4. Incluir o novo teste no workflow conservando filtros; rodar no WSL o novo arquivo, build, os 23 testes atuais e demonstração, com avisos como erros. Total previsto: 24 arquivos.
5. Publicar fichas com fontes por referência, hipóteses, limites e validação real; atualizar o estado. Não consultar o GitHub; commit e push dependem de solicitação própria.

As cinco atividades foram concluídas. Passaram no WSL o novo arquivo, o build de 125 tarefas, os 23 testes anteriores e a demonstração, com avisos tratados como erros: total de 24 arquivos. Os 33 controles e as 37 auditorias novas passaram sem dependência de axiomas. A biblioteca, os exemplos e os perfis não foram editados; o workflow preservou seus filtros. Fontes e limites estão nas fichas. Sem commit, push ou consulta ao GitHub; a completude material ampla e a sexta etapa permanecem em andamento.

## Suficiência material para fé e vida

**Estado em 12/12/2026:** formulação material, seis pontes e usos complementares explicitamente aprovados como compartilhados na [consolidação](perfis/escritura/consolidacao-suficiencia-fe-vida-pratica.md#7-formulação-material-aprovada). O [contrato formal](specs/suficiencia-fe-vida/spec.md) recebeu aprovação própria em 12/12/2026, autorizando implementação. Resultados e validação nas [fichas](prolegomenos/suficiencia-fe-vida-resultados.md).

Sequência aprovada:

1. Acrescentar `tests/FaithLifeSufficiency.lean` com os controles previstos e confirmar a ausência da API, preservando os 24 arquivos atuais.
2. Implementar `Prolegomena/FaithLifeSufficiency.lean`: tipo de candidatos recebido, predicados explícitos e lei material sem novo contexto redundante; demonstrar os quatro resultados propostos.
3. Testar separadamente inclusão do domínio e inclusão de fundamento da ponte para S1; manter vias confessionais distintas e acrescentar controles de independência nos testes existentes apropriados.
4. Exportar pelo agregador de Prolegômenos, conferir entradas públicas e compatibilidade e incluir o teste no workflow preservando filtros.
5. Rodar no WSL teste novo, build, os 24 arquivos anteriores e demonstração, com avisos tratados como erros. Total previsto: 25 arquivos; auditar resultados e controles novos sem dependência de axiomas.
6. Publicar fichas com fontes por referência, domínio, hipóteses, limites e validação real; atualizar tema, índice e plano. Não consultar o GitHub; commit e push dependem de solicitação própria.

As seis atividades foram concluídas. Passaram no WSL o build de 128 tarefas, os 25 arquivos de testes e a demonstração, com avisos tratados como erros. Os 37 controles novos e as 41 auditorias passaram sem dependência de axiomas. O novo registro e os quatro resultados foram exportados, preservando S1, C1, perfis, exemplos e filtros da CI. Fontes, hipóteses e limites constam das fichas. Sem commit, push ou consulta ao GitHub; a sexta etapa permanece em andamento.

## Veracidade nos perfis BFM I e AG 2015

**Estado em 12/12/2026:** recorte comparativo aprovado e [consolidado](perfis/escritura/consolidacao-inerrancia-bfm-ag.md). As formulações operacionais, o alcance do transporte e o [contrato formal](specs/inerrancia-bfm-ag/spec.md) receberam aprovação própria, autorizando implementação. Resultados e validação nas [fichas](perfis/escritura/inerrancia-bfm-ag-resultados.md). Sem nova definição técnica comum das seis famílias.

Sequência aprovada:

1. Criar `tests/ScriptureRepresentation.lean` e os controles de perfil no arquivo existente, confirmando a ausência da API antes de implementá-la. Preservar os 25 arquivos atuais.
2. Implementar ponte genérica em `Prolegomena/ScriptureRepresentation.lean`, recebendo correspondência, cobertura e direção semântica separadamente, com dois resultados.
3. Implementar perfil BFM em modelo identificado e perfil AG em contexto de textos com originalidade fornecida, incluindo o único resultado específico de seleção de original. Não criar wrappers públicos redundantes para transporte.
4. Verificar os contramodelos de cobertura, direção semântica, veracidade, atribuição, relato, originalidade e vacuidade; preservar as APIs e os outros perfis. Auditar os três resultados e as novas declarações de controle sem dependência de axiomas.
5. Exportar pelos agregadores adequados e incluir o novo teste no workflow mantendo filtros. Rodar no WSL build, os 26 arquivos de testes previstos e demonstração, com avisos tratados como erros.
6. Publicar fichas com fonte, escopo, hipóteses e validação real; atualizar tema, plano e índice. Não consultar o GitHub; commit e push dependem de solicitação própria.

As seis atividades foram concluídas. Passaram no WSL o build de 137 tarefas, os 26 arquivos de testes e a demonstração, com avisos tratados como erros. Os 42 controles novos e as 45 auditorias passaram sem dependência de axiomas. Foram preservados os alcances BFM/AG, as APIs anteriores, os outros perfis e os filtros da CI. Fontes, hipóteses e limites constam das fichas. Sem commit, push ou consulta ao GitHub; as pendências das demais famílias e a sexta etapa permanecem em andamento.
