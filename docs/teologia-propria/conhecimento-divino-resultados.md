# Conhecimento divino mínimo: resultados e controles

Data: 12 de dezembro de 2026.

**Estado:** formulação e [consolidação](consolidacao-conhecimento-divino.md) aprovadas em decisão própria; [contrato](../specs/conhecimento-divino-minimo/spec.md) posteriormente aprovado, com implementação autorizada. Código, controles e validação concluídos no WSL, sem avisos Lean e sem axiomas nas provas auditadas.

## 1. Fonte, interpretação e objeto

A formulação compartilhada é **“Nenhuma verdade está oculta ao conhecimento de Deus”**. A consolidação registra as seis fontes/ponte interpretativas e os quatro usos complementares aprovados, com edição/localizador, funções documentais e limites. Essa evidência é reaproveitada; não houve nova pesquisa primária na implementação.

`KnowledgeModel O` separa conteúdos, sua interpretação `meaning` e a relação `knows person nature content`. O conhecimento é atribuído à pessoa segundo a natureza indicada; a natureza não vira pessoa. `DivineKnowledgeCoverage K` é uma lei fornecida separadamente, regulando os pares em que a pessoa possui uma natureza classificada divina.

A lei não fornece existência divina, classificação, autenticidade da interpretação, abrangência real do domínio, correção do conhecer ou teoria modal/temporal. Possuir também uma natureza humana não transporta a conclusão para outro índice. A sobreposição de classificações não é proibida pelo núcleo; a condição divina continua suficiente para aplicar a lei no índice sobreposto.

**Ligação bíblica em revisão posterior:** a [conferência das passagens de apoio](revisao-base-biblica-conhecimento-divino.md) distingue as leituras textuais e as pontes ainda necessárias. Os dois resultados abaixo recebem `DivineKnowledgeCoverage` como hipótese; não constituem uma derivação dessa lei a partir de proposições bíblicas já formalizadas. As quatro leituras iniciais receberam aprovação posterior própria, e o [contrato da ligação bíblica](../specs/base-biblica-conhecimento-divino/spec.md) foi aprovado e implementado, com [fichas próprias](base-biblica-conhecimento-resultados.md) para o alcance no par indicado. A [ponte trinitária posterior](conhecimento-trinitario-resultados.md) agora constrói a lei condicionalmente a premissas bíblicas pessoais, representação, três transportes, exaustividade e índice canônico explícitos, preservando a API deste módulo. A aprovação confessional e a validação Lean anteriores permanecem no seu alcance.

## 2. Ficha: conhecimento do conteúdo verdadeiro

- **Declaração:** `TheoLib.TheologyProper.known_of_true_of_divine_nature`, em `TheoLib/TheologyProper/Knowledge.lean`.
- **Fonte e ponte:** formulação e seis pontes aprovadas na consolidação; operacionalização pessoa/natureza aprovada no contrato.
- **Objeto:** mesma pessoa, natureza e conteúdo no modelo fornecido.
- **Hipóteses:** `DivineKnowledgeCoverage K`, `O.hasNature person nature`, `O.isDivineNature nature` e `K.meaning content`.
- **Enunciado/consequência:** `K.knows person nature content`.
- **Prova:** aplicação de `covers` às quatro condições identificadas.
- **Limites:** não classifica a natureza, não autentica Deus, não escolhe uma natureza a partir de mera existência e não transfere conhecimento ao índice humano. A premissa não certifica que o catálogo represente todas as verdades reais.

## 3. Ficha: ausência de conhecimento e verdade

- **Declaração:** `TheoLib.TheologyProper.not_true_of_not_known_of_divine_nature`, no mesmo módulo.
- **Fonte e ponte:** a mesma formulação de alcance; consequência lógica condicional da lei operacional aprovada, sem nova afirmação confessional independente.
- **Objeto:** mesma pessoa, natureza e conteúdo no modelo fornecido.
- **Hipóteses:** a mesma lei, posse da natureza, classificação divina e `¬ K.knows person nature content`.
- **Enunciado/consequência:** `¬ K.meaning content`.
- **Prova:** supor verdade, aplicar o primeiro resultado e contradizer a ausência de conhecimento. Não usa contraposição clássica.
- **Limites:** ausência efetiva de conhecimento é uma hipótese forte. Ignorância humana, falta de prova ou ausência num inventário não a estabelecem. A lei de alcance não autoriza a direção `knows → meaning`.

## 4. Correspondência dos controles com o contrato

Em `tests/DivineKnowledge.lean`, os 24 teoremas de controle cobrem:

| Exigência | Controles |
|---|---|
| Caso positivo e conteúdos distintos | `coverage`, `positive`, `distinct_contents` |
| Pessoas distintas e testemunha ontológica | `distinct_people`, `divine_witness_not_arbitrary_index` |
| Lei, relação e classificação indispensáveis | `coverage_indispensable`, `relation_indispensable`, `classification_indispensable` |
| Duas naturezas e classificação sobreposta | `two_natures_no_transfer`, `overlap_coverage`, `overlap_not_disjoint` |
| Consequência negativa | `negative_consequence`, mantendo um conteúdo verdadeiro conhecido no mesmo modelo |
| Alcance separado de correção e de lei irrestrita | `extra_coverage`, `coverage_not_factivity`, `truth_not_universal_knowledge` |
| Vontade, causa e decreto | `knowledge_not_willing`, `knowledge_not_causing`, `knowledge_not_decreeing` |
| Conteúdos vazios | `empty_coverage`, `empty_not_inhabited` |
| Ausência de atribuições divinas | `no_divine_coverage`, `no_divine_existence`, `no_divine_no_knowledge` |
| Universos independentes | `independent_universes`, com ontologia em `Type` e conteúdos em `Type 1` |

Os contramodelos com relação incorreta mostram insuficiência de uma condição isolada, sem atribuir teologicamente falsidade ao conhecimento de Deus. Os predicados de vontade, causa e decreto aparecem apenas nos controles.

As 26 auditorias exigem ausência de axiomas nos 24 controles e nos dois resultados públicos, pelo padrão `#guard_msgs`/`#print axioms`. O contrato corrige a referência anterior a um comando inexistente, mantendo a mesma exigência de auditoria.

`tests/KnowledgeVocabularyImports.lean` exige sete ausências no import isolado do vocabulário: lei teológica, contextos trinitário/cristológico, Escritura, Prolegômenos, perfis e legado. `PublicImports` e `BasicImports` verificam as quatro declarações novas sem eliminar os controles históricos. O workflow inclui os dois arquivos novos e preserva filtros de caminhos e verificações anteriores.

## 5. Validação e limites

Validação executada no WSL Ubuntu com Lean v4.36.0 e o Lake fornecido pelo toolchain:

- `lake build --wfail TheoLib theolib`: sucesso, 146 tarefas.
- Os dois arquivos novos passaram com `lake env lean -DwarningAsError=true`: 24 controles, 26 auditorias de ausência de axiomas e sete verificações negativas de fronteira.
- Os outros 26 arquivos de testes passaram com a mesma opção: 28 arquivos validados no total. Os dois novos não foram repetidos na regressão, pois já haviam passado e não foram modificados depois.
- A demonstração existente executou com sucesso.
- Conferência local de referências documentais, cobertura dos 28 arquivos pelo workflow e `git diff --check`: sem falhas.

Não houve nova consulta primária, consulta ao GitHub ou verificação remota de CI. Sem commit ou push. A verificação formal é das consequências condicionais e dos contramodelos fornecidos, não certificação dos referentes teológicos ou das interpretações documentais.
