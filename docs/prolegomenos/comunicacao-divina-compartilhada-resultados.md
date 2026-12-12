# Comunicação divina mínima: resultados e controles

Data: 11 de dezembro de 2026.

**Estado:** contrato formal aprovado pelo usuário e implementado em [Prolegomena/DivineCommunication.lean](../../TheoLib/Prolegomena/DivineCommunication.lean). Validação integral concluída no WSL: build de 114 tarefas, vinte arquivos de testes e demonstração, com avisos tratados como erros. O GitHub não foi consultado.

## Fontes, interpretação e escopo

A formulação **CD mínima**, as seis pontes e os usos complementares foram aprovados documentalmente na [consolidação das seis famílias](consolidacao-comunicacao-divina-seis-familias.md). Ela conserva os localizadores e as diferenças entre Palavra, revelação, autoria e testemunho. O [contrato formal](../specs/comunicacao-divina-compartilhada/spec.md) recebeu aprovação própria para a quantificação por testemunhas, a API e os controles aqui implementados.

O modelo cobre o ensino necessário à salvação no contexto fornecido; não certifica um catálogo real completo. Não descreve composição, transmissão ou todos os autores humanos. O recorte não promove A universal, B ou inerrância a doutrinas comuns adicionais.

## Dados e premissa pública

| Declaração | Conteúdo e limite |
|---|---|
| `ScripturalTeachingLink C S` | Relação fornecida entre identificadores de afirmação e de ensino. Sem correspondência total, injetividade ou lei embutida sobre significados |
| `ScripturallyExpressed S L t` | Existe uma afirmação atribuída à Escritura e ligada a `t`. Fundamento específico, sem equivalência automática às vias documentais dos perfis |
| `DivinelyCommunicated S D L t` | Uma mesma afirmação tem atribuição escriturística, ligação com `t` e atribuição divina |
| `SalvationDivineCommunication C S D L` | Premissa explícita que fornece essa testemunha para cada ensino julgado necessário. Não fornece a lei para outras afirmações ou modelos |

O módulo é exportado pelo agregador de Prolegômenos, sem importar perfis, exemplos ou legado. Os universos de ensino e afirmação são independentes. Nenhum registro ou importação fornece premissas teológicas automaticamente.

## Quatro fichas de resultados

| Resultado | Enunciado e hipóteses | Interpretação e limite |
|---|---|---|
| `divine_communication_witness_of_necessary` | Sob CD e necessidade de `t`, existe `c` com `S.affirmed c`, `L.expresses c t` e `D.affirms c` | Expõe a testemunha da premissa fornecida. Não certifica a interpretação nem conclui significado |
| `salvation_sufficiency_of_divine_communication` | Sob CD, fornece `SalvationContentSufficiency C (ScripturallyExpressed S L)` | Descarta a atribuição divina conservando a testemunha escriturística. Não fornece suficiência para qualquer fundamento ou preenche perfis |
| `salvation_divine_communication_of_sufficiency_and_attribution` | S1 para `ScripturallyExpressed S L` e A universal fornecidas permitem construir CD | A é condição suficiente adicional nessa ponte; CD não implica A. Não exige B |
| `necessary_teaching_holds_of_divine_truthfulness` | CD, B, necessidade de `t` e transporte explícito de `S.meaning c` para `C.meaning t` por `L.expresses c t` permitem concluir `C.meaning t` | Composição condicional de atribuição, veracidade e interpretação. B e transporte semântico não integram a definição de CD |

As quatro provas são construtivas e não dependem de axiomas, conforme auditoria no teste. Fontes e pontes justificam a modelagem; a prova Lean verifica somente as consequências dos julgamentos e premissas fornecidos.

## Controles e rastreabilidade

[SharedDivineCommunication.lean](../../tests/SharedDivineCommunication.lean) contém 28 declarações de controle e 32 asserções de ausência de axiomas, incluindo os quatro resultados públicos.

| Requisito do contrato | Evidência |
|---|---|
| CD1 — testemunha por necessário | `witness_contract`, `communication`, `alpha_witness`, `beta_witness`; testemunhas distintas para conteúdos distintos |
| CD2 — identidade e relações separadas | `no_single_claim_for_both`, `multiple_valid_witnesses`, `not_all_representations_divine`; um ensino pode ter várias representações, sem atribuição divina de todas elas |
| Três condições indispensáveis | `missing_scriptural_attribution`, `missing_link`, `missing_divine_attribution`; contextos existem, mas a lei é refutada quando falta a condição |
| Coincidência da testemunha | `separate_witnesses_exist` e `separate_witnesses_do_not_combine`; existências separadas não fornecem a tripla |
| CD3 — verdade separada | `communication_not_truth`, `truthfulness_is_separate`, `meaning_transport_is_separate`, `conditional_teaching_meaning`; cada dependência é isolada por contramodelo |
| CD4 — relação com S1 e A | `sufficiency_from_communication`, `existing_sufficiency_api`, `sufficiency_without_divine_attribution`, `unrelated_grounding_does_not_supply_link`, `bridge_from_sufficiency_and_attribution`, `communication_not_universal_attribution` |
| Escopo e vacuidade | `no_necessity_vacuity`, `empty_teaching_domain`, `claims_cannot_be_missing`; necessário real no modelo exige uma testemunha, ao contrário do domínio vazio |
| Recepção não fornecida | `communication_not_reception`; CD é compatível com ausência de leitores e de compreensão atual, e não fornece clareza por si só |
| CD5 — universos, imports e API | `independent_universes`, controles de importação direta e verificações das oito declarações novas em `PublicImports.lean` e `BasicImports.lean`; regressão da API antiga nos testes existentes |

No contramodelo sem B, o transporte de significado é efetivamente fornecido; no contramodelo sem transporte, B é fornecida. Assim, o teste não oculta a remoção simultânea das duas hipóteses. Testemunhos sintéticos não classificam doutrinas reais nem fazem juízos sobre a salvação de pessoas.

## Validação e compatibilidade

O controle inicial falhou pela ausência das declarações previstas, antes de acrescentar o módulo. Depois da implementação, passaram o arquivo novo, seus 28 controles e as 32 auditorias, com avisos tratados como erros. O workflow local inclui os vinte arquivos de testes e conserva os filtros de caminhos anteriores.

Passaram no WSL `lake build --wfail TheoLib theolib`, os vinte arquivos `tests/*.lean` com `-DwarningAsError=true` e o executável `theolib`. O build concluiu 114 tarefas. A suíte integral inclui o teste novo e os dezenove arquivos anteriores. Os 28 controles novos e as 32 auditorias de ausência de axiomas passaram. A conferência local também verificou a correspondência entre todos os testes e as entradas do workflow, sem mudar seus filtros.

As assinaturas e os arquivos existentes de Core, A, B, C1, S1, clareza e perfis foram preservados. Apenas o agregador público, os controles de exportação e a lista de testes do workflow receberam a integração necessária. A demonstração não foi alterada. Não houve commit, push ou consulta ao GitHub; a sexta etapa permanece em andamento.
