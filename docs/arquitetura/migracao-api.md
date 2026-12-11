# Migração para o núcleo de modelos explícitos

Data: 10 de dezembro de 2026. Migração autorizada pelo usuário como continuação da etapa 3 e do [desenho aprovado](nucleo-conceitual.md).

## Entradas e material histórico

`import TheoLib`, `import TheoLib.Basic` e `import TheoLib.Core` expõem ontologia, tempo, afirmações interpretadas e contextos com nomes. Essas entradas não importam o legado nem suas premissas teológicas globais.

**Continuação na etapa 4:** `TheoLib` e `TheoLib.Basic` agregam também `TheoLib.Prolegomena`; `TheoLib.Core` mantém apenas o vocabulário mínimo da etapa 3. O novo piloto reutiliza o caminho `TheoLib.Prolegomena.Scripture` com uma API e significado novos, documentados no [contrato](../prolegomenos/piloto-prolegomenos.md) e nas [fichas dos resultados](../prolegomenos/prolegomenos-resultados.md). O antigo módulo continua em `TheoLib.Legacy.Prolegomena.Scripture`. O reaproveitamento do caminho não constitui compatibilidade com a API antiga.

**Continuação na etapa 5:** as duas entradas públicas agregam também `TheoLib.Profiles`, com os contratos parciais de Westminster e BFM 2000. Os fatos e critérios de admissibilidade são fornecidos separadamente; importar os módulos não fornece instâncias de suas premissas. `TheoLib.Core` permanece independente dos perfis, e o legado continua sob importação explícita. Ver [contrato](../perfis/batismo/perfis-confessionais.md) e [fichas dos resultados](../perfis/batismo/perfis-confessionais-resultados.md).

**Continuação na etapa 6:** `TheoLib.Prolegomena.Authority` acrescenta o recorte operacional aprovado de C1, também reexportado por Prolegômenos e pelas duas entradas públicas. Autoridade normativa, vínculos interpretativos e conformidade são explícitos e independentes de veracidade. Não há recuperação do antigo significado tautológico de `scripture_authority`. O núcleo e o legado permanecem independentes deste módulo. Ver [contrato](../prolegomenos/contrato-autoridade-normativa.md) e [fichas](../prolegomenos/autoridade-normativa-resultados.md), incluindo a validação atual de onze arquivos de testes.

Os nove módulos anteriores foram movidos para `TheoLib/Legacy/`, conservando sua hierarquia. Para consulta histórica, use `import TheoLib.Legacy` ou uma importação específica, como `import TheoLib.Legacy.Prolegomena.Scripture`. Suas declarações agora pertencem ao namespace `TheoLib.Legacy`.

**Perfis de imposição salvífica na etapa 6:** `TheoLib.Profiles` e as duas entradas públicas agregam o vocabulário de `Profiles.Salvation` e os registros parciais `Anglican.SalvationImposition`, `MethodistArticles.SalvationImposition` e `Eub.SalvationImposition`. Os fundamentos e as provas das leis e da conformidade são explícitos. O núcleo e Prolegômenos não dependem desses registros. O [contrato](../perfis/escritura/contrato-limites-imposicao-salvacao.md) e as [fichas](../perfis/escritura/limites-imposicao-salvacao-resultados.md) registram as assinaturas, os limites e a validação atual de treze arquivos de testes.

Não há arquivos de compatibilidade nos caminhos antigos. Um uso de `TheoLib.Prolegomena.Types`, por exemplo, precisa escolher entre a nova modelagem e a importação histórica explícita. Importar o legado admite os axiomas antigos naquele ambiente; isso não muda as premissas dos teoremas do núcleo.

Os corpos das declarações dos nove arquivos foram comparados ao commit anterior e preservados integralmente, normalizando apenas quebras de linha para a comparação. As alterações nesses arquivos são caminhos de importação, namespace e aviso documental de material histórico. Os placeholders e limitações continuam existentes. Na etapa 6, servem de inventário para desenvolver os conteúdos selecionados nos módulos atuais; não há obrigação de corrigir o arquivo histórico. A migração não os transforma em premissas válidas para todo modelo novo.

## Mudanças de API e significado

**Clareza parcial de Westminster:** os agregados públicos passam a expor `Profiles.Clarity.ClarityContext`, a definição de possibilidade e `Westminster.ScriptureClarity`, com duas consequências condicionais. Iluminação e entendimento pertencem à situação possível testemunhada; a aquisição atual continua separada. O núcleo e Prolegômenos não importam esses módulos. Ver [contrato](../perfis/escritura/contrato-clareza-westminster.md) e [fichas](../perfis/escritura/clareza-westminster-resultados.md). Os contratos anteriores permanecem válidos sem novas premissas.

**Suficiência do conteúdo nos Artigos:** os mesmos agregados de perfis disponibilizam `SalvationContentSufficiency` e os novos registros `Anglican.SalvationSufficiency` e `MethodistArticles.SalvationSufficiency`. Os registros de imposição anteriores não exigem campos novos. A EUB permanece somente em cotejo documental neste incremento. Ver [contrato](../perfis/escritura/contrato-suficiencia-conteudo-salvacao.md) e [fichas](../perfis/escritura/suficiencia-conteudo-salvacao-resultados.md), incluindo a validação atual de quatorze arquivos de testes. A navegação documental passou a usar o [índice por assunto](../README.md).

| API anterior | Uso atual |
|---|---|
| `TheoLib.Person` | `O.Person`, para uma ontologia `O` fornecida |
| `TheoLib.Time` | `T.Moment`, para um modelo temporal `T` fornecido |
| `God` e `HumanNature` | Domínio `O.Nature`, classificações e relações fornecidas pelo modelo; não são aliases dos tipos antigos |
| `DivinePerson` com três construtores | Pessoas do domínio e `TrinityContext`; distinção, atribuição e exaustividade precisam ser fornecidas |
| `HypostaticUnion` | Contexto cristológico com designadores e premissas; a união hipostática completa ainda não está formalizada |
| `ScriptureAffirms` e `TheologicallyTrue` | `S.affirmed c` e `S.meaning c`, conceitos distintos em `ScriptureModel` |
| Passagem global de afirmação para verdade | `affirmed_claim_holds S h c hc`, com `h : ScriptureTruthfulness S` explícita |
| `ForensicStatus` e placeholders soteriológicos | Somente no legado; não há substituto doutrinário concluído no núcleo |
| `TheoLib.scripture_affirmed_is_true` e outros resultados antigos | Nomes históricos sob `TheoLib.Legacy`; os novos resultados têm seus próprios enunciados e hipóteses |

Não fazer substituição textual indiscriminada: os contratos e significados mudaram. Em particular, uma enumeração de nomes não prova exaustividade do predicado de pessoa divina, e aprovação documental de C1 não fornece automaticamente `ScriptureTruthfulness`.

## Demonstração e testes

[Main.lean](../../Main.lean) importa a entrada pública. Seu modelo artificial possui duas pessoas distintas e uma afirmação sintética cujo significado é essa distinção. A prova de veracidade é construída com a prova de distinção e fornecida ao teorema condicional. Não há atribuição dessa afirmação a uma passagem bíblica real.

As mensagens do executável descrevem esse escopo. O demonstrador não anuncia Trindade, expiação, justificação ou outras doutrinas como provadas por placeholders.

| Teste | Verificação |
|---|---|
| [PublicImports](../../tests/PublicImports.lean) | A raiz expõe o núcleo e rejeita nomes antigos e uma declaração do legado |
| [BasicImports](../../tests/BasicImports.lean) | A entrada de conveniência expõe o núcleo sem importar o legado |
| [LegacyImports](../../tests/LegacyImports.lean) | Importação explícita do legado, nomes qualificados e coexistência com o núcleo |
| [DemoImports](../../tests/DemoImports.lean) | Ausência de axiomas nas três provas do demonstrador e ausência de importação do legado |
| Quatro arquivos de modelos | Os 45 controles estruturais anteriores e as auditorias dos cinco teoremas gerais do núcleo |

As asserções de nomes ausentes são verificações de isolamento da API. Diferem dos contramodelos teológicos: não são apresentadas como provas de impossibilidade de uma doutrina.

O Lake mantém `globs = ["TheoLib.*"]`, compilando a raiz e todos os módulos do núcleo e do legado. O workflow executa os oito arquivos de testes e o demonstrador após o build. Os comandos completos estão no [README](../../README.md#build).

## Validação

**Validação local concluída em 10/12/2026.** Após `lake clean TheoLib`, passaram a reconstrução completa da biblioteca e do executável (46 tarefas), os oito arquivos de testes e a execução do novo demonstrador, com avisos tratados como erros. A limpeza removeu artefatos dos caminhos antigos sem limpar as dependências.

Os 45 controles de modelos e as auditorias dos cinco teoremas gerais continuaram passando. As três provas do demonstrador também passaram nas asserções de ausência de axiomas. Os testes de entrada pública, conveniência e demonstração confirmaram que o legado não é importado implicitamente; o teste de importação histórica confirmou coexistência e qualificação dos nomes.

Antes da migração, o novo teste da raiz falhou porque o núcleo não estava exposto e os nomes antigos ainda estavam disponíveis. Depois da migração e da reconstrução, as mesmas verificações passaram.

**Validação remota concluída em 10/12/2026:** a [execução nº 6 da Lean Action CI](https://github.com/andreaspsb/TheoLib/actions/runs/48623943323), no commit `11aa96b9a055fa249a32e1e12719505b53e1e165`, passou no build, nos oito arquivos de testes e na execução do demonstrador. A implementação e a migração da etapa 3 estão concluídas e verificadas localmente e no GitHub. Os resultados de CI da etapa 2 permanecem registros históricos distintos.
