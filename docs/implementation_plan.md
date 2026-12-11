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
