# Suficiência do conteúdo salvífico: fichas dos resultados

Data: 10 de dezembro de 2026.

O usuário aprovou o [contrato detalhado](contrato-suficiencia-conteudo-salvacao.md), mantendo a EUB apenas em cotejo documental neste incremento. Fontes e localizadores: Artigos anglicanos VI, publicação Church of England, e Artigos metodistas V, página UMC identificada como Book of Discipline 2020/2024. A interpretação de “contém” por fundamento de leitura/prova está explicitada no contrato; não é uma equivalência certificada pelo Lean.

## Convenções e alcance

O vocabulário reutilizado e os resultados genéricos estão em [Profiles/Salvation.lean](../../../TheoLib/Profiles/Salvation.lean), namespace `TheoLib.Profiles.Salvation`. Os dois registros documentais estão nos namespaces `TheoLib.Profiles.Anglican` e `TheoLib.Profiles.MethodistArticles`. São reexportados por `TheoLib.Profiles`, `TheoLib` e `TheoLib.Basic`, sem instâncias de premissas.

`C` fornece candidatos, significados e juízos de necessidade; `supported` é o predicado explícito de fundamento. Nos perfis dos Artigos, corresponde a `G.readInScripture t ∨ G.provableFromScripture t`. A lei não comprova que o domínio escolhido cobre todos os ensinamentos reais necessários à salvação.

O núcleo, Prolegômenos, a API de imposição e o registro EUB permanecem preservados. O exemplo de Efésios continua sob importação explícita. S1 não passa automaticamente a integrar o núcleo comum das seis famílias.

## H1 — Premissa de suficiência

**Declaração:** `SalvationContentSufficiency C supported`, estrutura em `Prop`.

**Conteúdo:** `supportsNecessary : ∀ t, C.necessaryForSalvation t → supported t`.

**Fonte e interpretação:** seções 2 e 4–5 do contrato. Os Artigos afirmam conteúdo suficiente para a salvação; o recorte operacional associa o conteúdo necessário ao fundamento por leitura ou prova.

**Hipóteses e limites:** o registro exige prova explícita para o contexto considerado. Não fornece verdade, norma de imposição ou prática conforme. Não identifica fundamento e necessidade, nem certifica um catálogo completo da Bíblia real. Uma satisfação por vacuidade não substitui um exemplo com candidatos necessários.

## P1 — Perfil dos Artigos anglicanos

**Declaração:** `Anglican.SalvationSufficiency C G`, em [Anglican/Salvation.lean](../../../TheoLib/Profiles/Anglican/Salvation.lean).

**Conteúdo:** campo `sufficiency : SalvationContentSufficiency C G.supported`, para `G : ArticlesGrounding C`.

**Fonte e interpretação:** Artigos VI, conforme o contrato. O registro é parcial e condicional, não a doutrina completa de Escritura dos Artigos ou do anglicanismo.

**Limites:** não altera `Anglican.SalvationImposition` nem fornece sua lei. Importar o perfil não produz uma prova de suficiência para dados arbitrários.

## P2 — Perfil dos Artigos metodistas

**Declaração:** `MethodistArticles.SalvationSufficiency C G`, em [MethodistArticles/Salvation.lean](../../../TheoLib/Profiles/MethodistArticles/Salvation.lean).

**Conteúdo:** mesmo formato selecionado, com campo `sufficiency` e atribuição documental própria.

**Fonte e interpretação:** Artigos V, publicação UMC identificada no contrato. A partilha da forma lógica não demonstra identidade integral entre documentos ou tradições.

**Limites:** o registro de imposição anterior permanece independente e pode ser construído sem fornecer o novo campo de suficiência.

## T1 — Fundamento do necessário

**Declaração:** `supported_of_necessary_for_salvation`.

**Enunciado:** sob a premissa explícita de suficiência, um candidato classificado como necessário à salvação possui fundamento.

**Hipóteses:** `C`, `supported`, `hSufficiency : SalvationContentSufficiency C supported`, candidato `t` e `hNecessary : C.necessaryForSalvation t`.

**Fonte e interpretação:** aplicação da lei aprovada, seção 7 do contrato; os registros documentais fornecem a hipótese pelo campo `sufficiency`.

**Conclusão e limite:** `supported t`. Não exige que as duas vias de fundamento sejam satisfeitas, não prova a verdade do candidato e não autoriza sua imposição.

## T2 — Não necessidade por ausência de fundamento

**Declaração:** `not_necessary_for_salvation_of_unsupported`.

**Enunciado:** sob a mesma suficiência, um candidato comprovadamente sem fundamento não é necessário à salvação.

**Hipóteses:** `C`, `supported`, `hSufficiency`, `t` e `hUnsupported : ¬ supported t`.

**Fonte e interpretação:** seção 7 do contrato. A prova é construtiva e refuta a alegação de necessidade aplicando H1.

**Conclusão e limite:** `¬ C.necessaryForSalvation t`. Ausência de referência em uma lista ou busca não fornece `hUnsupported`. A conclusão não implica, por si, proibição ou ausência de imposição efetiva.

## Controles

[SalvationSufficiency.lean](../../../tests/SalvationSufficiency.lean) importa `TheoLib.Profiles` e contém vinte e três resultados de controle e vinte e cinco auditorias de dependências, contando os dois teoremas públicos. Os modelos são sintéticos e não classificam doutrinas reais como necessárias, infundadas ou falsas.

| Grupos do contrato | Evidências principais |
|---|---|
| 1 — Caso habitado | `sufficiency`, `inhabited_necessity` |
| 2 e 5 — Dois perfis, duas consequências | `anglican`, `methodist`, `unsupported_absent`, `anglican_supports`, `anglican_not_necessary`, `methodist_supports`, `methodist_not_necessary` |
| 3 — Leitura e prova | `two_routes` |
| 4 — Direção não reversível | `supported_not_always_necessary` |
| 6 — Registro incompleto | `missing_record_not_missing_support` |
| 7 — Limite sem suficiência | `broken_limit`, `limit_without_sufficiency` |
| 8 — Suficiência sem limite | `sufficiency_without_limit` |
| 9 — Uso conjunto | `limit`, `conformity`, `joint_conclusions` |
| 10 — Verdade independente | `truth_not_supplied` |
| 11 — Prática independente | `practice_not_supplied` |
| 12 — Vacuidade | `vacuity_identified` |
| 13 — Sem fornecimento automático | `profiles_not_automatic` |
| 14 — Compatibilidade | `old_profiles_unchanged`, verificações de entradas, regressão e ausência do novo registro EUB |
| 15 — Auditoria | Asserções dos vinte e três controles e dos dois teoremas públicos |

A independência entre as leis é demonstrada em ambas as direções com testemunhas habitadas. Não atribui aos documentos reais rejeição de qualquer cláusula. O caso de significado falso delimita o papel do campo `meaning`, sem aprovar interpretações falsas em aplicações reais.

## Validação

**Validação local concluída em 10/12/2026:** passaram no WSL o build da biblioteca e do executável (84 tarefas), os quatorze arquivos de testes e a demonstração, com avisos tratados como erros. Os vinte e três controles novos e os dois teoremas públicos passaram em vinte e cinco asserções de ausência de axiomas. O teste inicial falhou pela ausência das declarações de suficiência, antes da implementação.

Os registros de imposição anteriores permaneceram válidos sem novos campos. Os testes confirmaram a exposição dos dois novos perfis nas entradas públicas, o isolamento do núcleo/Prolegômenos, a importação explícita de Efésios e a ausência de `Eub.SalvationSufficiency`.

A documentação foi organizada por assunto, com [índice de navegação](../../README.md). Foram atualizados caminhos entre documentos, referências ao código e caminhos nos comentários Lean. A regressão foi executada após esses ajustes. O workflow inclui o novo teste e conserva os filtros de caminhos.

O GitHub e a CI remota não foram consultados. O recorte aprovado está implementado e validado sob as hipóteses declaradas; a sexta etapa permanece em andamento. A EUB continua em cotejo documental para S1, e a classificação comum às seis famílias permanece em investigação.
