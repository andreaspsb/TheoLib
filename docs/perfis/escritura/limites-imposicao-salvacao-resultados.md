# Limites à imposição salvífica: fichas dos resultados

Data: 10 de dezembro de 2026.

O usuário aprovou o [contrato detalhado](contrato-limites-imposicao-salvacao.md) e autorizou a implementação dos perfis e dos controles. As fontes, edições, localizadores e escolhas interpretativas estão nas seções 1–2 daquele contrato: Artigos anglicanos VI, Artigos metodistas V (página UMC 2020/2024) e Confissão EUB IV (página UMC 2016). A [revisão documental](revisao-suficiencia-escrituras.md) preserva a distinção entre conteúdo necessário, imposição e alcance sobre fé/prática.

## Convenções

O vocabulário e os dois teoremas genéricos estão em [Profiles/Salvation.lean](../../../TheoLib/Profiles/Salvation.lean), namespace `TheoLib.Profiles.Salvation`. Os três registros documentais têm namespaces próprios em `TheoLib.Profiles.Anglican`, `TheoLib.Profiles.MethodistArticles` e `TheoLib.Profiles.Eub`.

`import TheoLib.Profiles`, `import TheoLib` e `import TheoLib.Basic` disponibilizam essas declarações. Importá-las não fornece provas de leis ou conformidade. O núcleo, Prolegômenos e o legado permanecem independentes dos novos perfis; o exemplo de Efésios continua sob importação explícita.

`C` representa os ensinamentos candidatos; `supported`, um juízo de fundamento; `N`, uma política normativa; `imposesAsNecessary`, a prática de apresentar conteúdo como requisito salvífico. A regra não avalia automaticamente uma comunidade real ou o destino eterno de pessoas.

## D1 — Conteúdo e necessidade

**Declaração:** `SalvationTeachingContext`, estrutura de dados.

**Conteúdo:** `Teaching` fornece identificadores; `meaning`, significados proposicionais; `necessaryForSalvation`, juízos de necessidade salvífica.

**Fonte e interpretação:** seção 4 do contrato, para distinguir o objeto do ensino de sua classificação como necessário. Os campos não são automaticamente preenchidos pelas fontes confessionais.

**Limites:** verdade, necessidade e imposição não são identificadas. Nenhuma das duas consequências normativas depende de provar `meaning` ou `necessaryForSalvation`.

## D2 — Fundamentos dos Artigos

**Declarações:** `ArticlesGrounding C` e `ArticlesGrounding.supported`.

**Conteúdo:** dados separados `readInScripture` e `provableFromScripture`; `supported t` é a disjunção dos dois.

**Fonte e interpretação:** Artigos anglicanos VI e metodistas V, conforme seções 2 e 4–5 do contrato. Cada aplicação deve justificar o conteúdo lido ou a possibilidade de prova pela Escritura.

**Limites:** ausência de leitura não basta para negar fundamento quando há prova. Os campos não são resultados de busca nem um sistema de dedução automática. Equivalência de significados não preenche nenhum deles.

## D3 — Fundamentos da EUB

**Declarações:** `EubGrounding C` e `EubGrounding.supported`.

**Conteúdo:** dados separados `revealedInScripture` e `establishedByScripture`; `supported t` é a disjunção dos dois.

**Fonte e interpretação:** Confissão EUB IV, conforme as mesmas seções do contrato. Preserva a redação de revelação/estabelecimento sem a identificar automaticamente com leitura/prova.

**Limites:** nenhuma via isolada é obrigatória quando a outra satisfaz o fundamento. Não há conversão global entre os dois registros de fundamento; qualquer ponte exige premissas documentadas.

## D4 — Proibição normativa

**Declaração:** `SalvationImpositionNorm C`, estrutura de dados.

**Conteúdo:** `forbidsAsNecessary t` registra que não se deve apresentar o ensinamento como necessário à salvação.

**Fonte e interpretação:** recorte salvífico das três fontes, seção 5 do contrato. Não formaliza neste incremento a cláusula paralela sobre artigos de fé.

**Limites:** não é falsidade, ausência de necessidade efetiva, proibição de mencionar um assunto ou proibição de toda obrigação organizacional. Não representa autorização positiva de impor ensinamentos fundamentados.

## H1 — Lei condicional

**Declaração:** `SalvationImpositionLimit C supported N`, registro de provas em `Prop`.

**Conteúdo:** `forbidsUnsupported : ∀ t, ¬ supported t → N.forbidsAsNecessary t`.

**Fonte e interpretação:** forma lógica reutilizável proposta na seção 5 do contrato, adotada separadamente nos três registros documentais. A forma genérica não é uma nova doutrina comum das seis famílias.

**Hipóteses e limites:** é necessário fornecer a lei e provar ausência de fundamento para cada aplicação. Falta de registro não fornece essa negação. A lei não é suficiência material S1 nem garante a conduta de quem ensina.

## D5 — Conformidade efetiva

**Declaração:** `ConformsToSalvationImpositionNorm C N imposesAsNecessary`, definição em `Prop`.

**Conteúdo:** para todo candidato, se a política veda sua imposição salvífica, a prática não o impõe como necessário.

**Fonte e interpretação:** seção 7 do contrato; separação entre dever e prática, não uma alegação histórica sobre as igrejas.

**Limites:** é uma hipótese adicional. Não representa assentimento privado, salvação ou conformidade automaticamente garantida pela existência da norma.

## P1–P3 — Registros documentais

| Declaração | Arquivo e fonte | Prova fornecida explicitamente |
|---|---|---|
| `Anglican.SalvationImposition C G N` | [Anglican/Salvation.lean](../../../TheoLib/Profiles/Anglican/Salvation.lean), Artigos VI | `limit : SalvationImpositionLimit C G.supported N`, para `ArticlesGrounding` |
| `MethodistArticles.SalvationImposition C G N` | [MethodistArticles/Salvation.lean](../../../TheoLib/Profiles/MethodistArticles/Salvation.lean), Artigos V | Mesmo formato selecionado, com registro documental próprio e `ArticlesGrounding` |
| `Eub.SalvationImposition C G N` | [Eub/Salvation.lean](../../../TheoLib/Profiles/Eub/Salvation.lean), EUB IV | `limit : SalvationImpositionLimit C G.supported N`, para `EubGrounding` |

Os três registros são estruturas em `Prop`, sem instâncias globais. O campo `limit` não demonstra a premissa a partir do texto: recebe sua prova para o modelo considerado. Igualdade do formato de uma restrição não estabelece identidade completa de tradições ou documentos. Nenhum registro acrescenta suficiência material, autorização positiva ou o conjunto inteiro da doutrina de Escritura.

## T1 — Proibição sem fundamento

**Declaração:** `forbidden_as_necessary_of_no_grounding`.

**Enunciado:** sob o limite normativo fornecido, um candidato comprovadamente sem fundamento tem sua apresentação como necessário à salvação proibida pela política.

**Hipóteses:** `C`, `supported`, `N`, `hLimit : SalvationImpositionLimit C supported N`, candidato `t` e `hUnsupported : ¬ supported t`.

**Fonte e interpretação:** aplicação da lei aprovada na seção 7 do contrato; os registros documentais fornecem `hLimit` pelo campo `limit`.

**Conclusão e limite:** `N.forbidsAsNecessary t`. Não conclui falsidade, ausência de necessidade, não imposição efetiva ou salvação de alguém.

## T2 — Não imposição por prática conforme

**Declaração:** `not_imposed_as_necessary_of_conformity`.

**Enunciado:** a prática conforme não impõe como necessário à salvação um candidato sem fundamento, sob a mesma lei.

**Hipóteses:** as de T1, `imposesAsNecessary` e `hConforms : ConformsToSalvationImpositionNorm C N imposesAsNecessary`.

**Fonte e interpretação:** seção 7 do contrato; composição da lei com a conformidade fornecida.

**Conclusão e limite:** `¬ imposesAsNecessary t`. A prova não transforma uma norma em descrição factual sem a hipótese adicional de conformidade.

## Controles e correspondência com o contrato

[SalvationImposition.lean](../../../tests/SalvationImposition.lean) importa `TheoLib.Profiles`, verificando a exposição agregada. Os modelos são sintéticos e não identificam os candidatos com doutrinas religiosas reais.

| Grupos do contrato | Evidências principais |
|---|---|
| 1 e 5 — Domínio habitado e ausência das duas vias | `inhabited`, `unsupported_absent`, `eub_unsupported_absent`, `articles_limit`, `eub_limit` |
| 2 e 9 — Três perfis e aplicação dos dois resultados | `anglican`, `methodist`, `eub`, `conforms` e as seis aplicações `*_forbids`/`*_not_imposed` |
| 3–4 — Duas vias de cada redação | `articles_two_routes`, `eub_two_routes` |
| 6 — Registro incompleto | `missing_record_is_not_missing_grounding` |
| 7 — Fundamento não basta | `strict_limit`, `grounding_not_sufficient_for_requirement`: duas políticas com limites provados discordam sobre candidato fundamentado |
| 8 — Desobediência | `norm_not_practice` |
| 10 — Independência da necessidade | `norm_not_material_sufficiency` |
| 11 — Independência da verdade | `norm_not_truthfulness` |
| 12 — Regra ordinária | `ordinary_rule_not_excluded` |
| 13 — Fundamentos distintos | `different_eub_profile`, `grounding_not_automatically_equivalent` |
| 14 — Sem premissa automática | `profiles_not_automatic`, assinaturas e inspeção de declarações |
| 15 — Auditoria e regressão | Auditorias dos dois teoremas e dos vinte e sete controles; testes de entradas públicas, conveniência, legado explícito e isolamento |

O caso artificial com juízo de necessidade verdadeiro e fundamento ausente refuta a inferência automática de S1 a partir da regra normativa. Não atribui esse juízo a qualquer confissão. A variação artificial dos fundamentos não demonstra uma divergência histórica entre os documentos.

As auditorias de ausência de axiomas não eliminam as premissas explícitas das assinaturas. Nenhuma instância escolhe um perfil, preenche fundamentos ou fornece conformidade.

## Validação

**Validação local concluída em 10/12/2026:** passaram no WSL o build da biblioteca e do executável (84 tarefas), os treze arquivos de testes e a demonstração, com avisos tratados como erros. Os vinte e sete controles novos e os dois teoremas genéricos passaram em vinte e nove asserções de ausência de axiomas. O teste inicial, anterior à implementação, falhou pela ausência do namespace e das declarações de `TheoLib.Profiles.Salvation`.

Os testes confirmaram exposição pela raiz, pela entrada de conveniência e pelo agregado de perfis, coexistência com o legado explícito e isolamento do núcleo e de Prolegômenos. As verificações existentes de importação do exemplo de Efésios continuaram passando.

O workflow inclui o novo teste e mantém os filtros de caminhos. Não foram acrescentados axiomas, instâncias de premissas ou provas incompletas. O GitHub e a CI remota não foram consultados; o usuário poderá acompanhar a CI no VS Code quando a alteração for publicada.

O recorte salvífico aprovado está implementado e validado sob as hipóteses declaradas. A sexta etapa permanece em andamento. A cláusula sobre artigos de fé, a suficiência material S1, a formulação ampla S3 e a clareza não foram formalizadas por esta entrega.
