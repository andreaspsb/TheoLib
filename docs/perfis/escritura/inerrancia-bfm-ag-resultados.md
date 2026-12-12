# Veracidade BFM I × AG 2015: resultados e controles

Data: 12 de dezembro de 2026.

## Escopo e aprovação

O usuário aprovou o recorte e, depois do desenho, as formulações operacionais, o alcance do transporte condicionado e o [contrato formal](../../specs/inerrancia-bfm-ag/spec.md). A [consolidação](consolidacao-inerrancia-bfm-ag.md) e a [revisão das seis famílias](revisao-inerrancia-infalibilidade.md) registram fontes, edição, localizadores, conferência de 12/12 e pendências.

Essa evidência foi reaproveitada nesta implementação; não houve nova consulta direta às fontes ou ao GitHub. O incremento representa dois perfis documentais parciais, não definição técnica comum às seis famílias ou prova de oposição entre os documentos. O uso pendente da conclusão da homilia anglicana não foi admitido por essa aprovação.

## Perfis e objetos

| Declaração | Conteúdo | Limite |
|---|---|---|
| [Bfm2000.ScriptureVeracity](../../../TheoLib/Profiles/Bfm2000/Scripture.lean) | Recebe `ScriptureTruthfulness S` para um modelo identificado | Não certifica o domínio, atribuições ou significados; não acrescenta cláusula textual de traduções à BFM I |
| [Ag2015.OriginalScriptureContext](../../../TheoLib/Profiles/Ag2015/Scripture.lean) | Textos, modelo de cada texto e classificação `isOriginal` fornecidos, com universos independentes | Não produz autógrafos ou autentica manuscritos; os catálogos de afirmações podem variar |
| `Ag2015.OriginalScriptureVeracity` | Recebe veracidade de cada texto classificado como original | Não fornece automaticamente veracidade de todo texto ou prova de originalidade |

A projeção BFM reutiliza a API antiga `affirmed_claim_holds`. O perfil AG não afirma que somente originais possam comunicar verdade: um destino fiel pode receber veracidade pela ponte, sem ser classificado como original. Os nomes dos dados não certificam sua interpretação documental.

## Fichas dos três resultados

| Resultado | Hipóteses e conclusão | Limite |
|---|---|---|
| `Prolegomena.represented_scriptural_claim_holds` | Veracidade de origem, ambas as atribuições, correspondência e direção semântica fornecidas permitem concluir o significado de um caso do destino | Não exige cobertura global e não fornece os demais casos |
| `Prolegomena.scripture_truthfulness_of_representation` | Veracidade de origem, cobertura de cada afirmação do destino e transporte semântico fornecem veracidade do destino | Não exige igualdade de tipos, unicidade ou função entre catálogos; não prova fidelidade da tradução ou interpretação |
| `Ag2015.original_scripture_truthfulness` | Perfil, texto e prova de sua classificação como original fornecem a lei de veracidade do modelo selecionado | Classificação é premissa; a lei não se estende automaticamente aos textos não originais |

A [ponte genérica](../../../TheoLib/Prolegomena/ScriptureRepresentation.lean) importa somente Core.Scripture. A relação `destino → origem` é dada separadamente da cobertura e da condição `significado de origem → significado de destino`, no domínio das atribuições e vínculos pertinentes.

Equivalência proposicional não autentica proveniência. Uma relação nominal não prova a condição semântica. O transporte aplicado à BFM é ponte lógica adicional da representação; a qualificação de tradução fiel da AG conserva seu fundamento documental, sem transformar a prova em auditoria textual.

## Controles

[ScriptureRepresentation.lean](../../../tests/ScriptureRepresentation.lean) contém 24 declarações de controle, 26 auditorias sem axiomas e cinco verificações de fronteira de importação. A extensão de [ConfessionalProfiles.lean](../../../tests/ConfessionalProfiles.lean) acrescenta 18 controles e 19 auditorias. Total: **42 controles e 45 auditorias novas**, incluindo os três resultados públicos.

| Critério | Evidência principal |
|---|---|
| Aplicação positiva e domínios distintos | `source_truth`, `coverage`, `meaning_transport`, `pointwise`, `target_truth`, `substantive` |
| Caso pontual não implica global | `partial_meaning_transport`, `pointwise_not_global` |
| Cobertura e condição semântica independentes | `no_link_semantics`, `coverage_indispensable`, `false_target_coverage`, `meaning_indispensable` |
| Direção e lei de origem | `wrong_direction_not_enough`, `source_truth_indispensable` |
| Relato e atribuição | `report_truth`, `reporting_not_endorsement`: conteúdo citado falso não é afirmado, embora o relato seja verdadeiro |
| Semântica não fornece proveniência | `same_meaning_not_provenance`; relação vazia com condição semântica vacuamente válida no controle de cobertura |
| Correspondências múltiplas e unilateralidade | `many_coverage`, `many_meaning`, `multiple_correspondences`, `transport_not_reversible` |
| Vacuidade genérica | `empty_domain`, `no_assertions_vacuity` |
| Perfil BFM e API antiga | `ScriptureVeracity.source_truth`, `bfm_profile`, `bfm_old_api`, `coverage`, `meaning_transport`, `bfm_additional_transport` |
| Perfil BFM não automático | `bfm_not_automatic`, `bfm_not_arbitrary_destination` |
| Perfil AG e seleção de original | `ag_profile`, `selected_original`, `original_claim` |
| Destino fiel e alcance restrito | `faithful_destination`, `ag_not_all_texts` |
| Classificação não prova veracidade | `classification_not_veracity` |
| Vacuidade nos perfis | `no_original_vacuity`, `empty_text_vacuity`, `no_assertions_bfm_vacuity` |
| Universos e compatibilidade | `independent_universes`, `generic_original`; verificações das seis declarações novas em `PublicImports` e `BasicImports` |

As linhas sobre BFM, AG, classificação e vacuidade nos perfis referem-se ao namespace `TheoLib.Tests.ConfessionalProfiles.ScriptureVeracity`; `generic_original` também está nesse arquivo. Os demais controles ficam em `TheoLib.Tests.ScriptureRepresentation`. As declarações antigas do arquivo de perfis foram preservadas.

Os contramodelos são sintéticos. Destino falso sem condições suficientes de transporte não refuta a BFM ou a AG e não afirma erro na Bíblia real ou em uma tradução identificada. O resultado positivo também não certifica a fidelidade de um texto real apenas por representar origem e destino com proposições verdadeiras.

## Validação e integração

O controle inicial, anterior à implementação, falhou pela ausência do objeto compilado do módulo previsto. Depois passaram no WSL:

- `lake build --wfail TheoLib theolib`: 137 tarefas.
- Os 26 arquivos de testes com avisos tratados como erros; o teste novo e o arquivo de perfis alterado foram executados antes dos demais testes após o build.
- Os 42 controles novos e as 45 auditorias sem dependência de axiomas.
- A execução da demonstração.

Os agregadores exportam os módulos adequados; o workflow inclui o teste novo e mantém os filtros. As declarações antigas de Core, Prolegômenos e perfis, os exemplos e o legado não foram alterados. A conferência local confirmou os destinos das referências alteradas e a cobertura dos 26 arquivos pelo workflow.

Sem commit, push ou consulta ao GitHub. As pendências das demais famílias e a sexta etapa permanecem em andamento.
