# Contrato aprovado: alcance mínimo do conhecimento divino

Data: 12 de dezembro de 2026.

**Estado:** a formulação “Nenhuma verdade está oculta ao conhecimento de Deus”, as seis pontes e os quatro usos complementares da [consolidação](../../teologia-propria/consolidacao-conhecimento-divino.md) foram aprovados pelo usuário como compartilhados. O usuário aprovou o contrato em decisão posterior própria, incluindo quantificação, representação por pessoa/natureza, API e controles, e autorizou a implementação. Implementação e validação concluídas no WSL; resultados e limites estão nas [fichas](../../teologia-propria/conhecimento-divino-resultados.md).

## 1. Objetivo e escopo

Representar o alcance aprovado como premissa explícita sobre um modelo de conteúdos interpretados e conhecimento atribuído. Não provar a onisciência real a partir da lógica, da existência de uma estrutura Lean ou de um catálogo finito.

| ID | Requisito |
|---|---|
| K1 | Separar identificadores de conteúdo, interpretação como proposição e relação de conhecimento |
| K2 | Aplicar a lei ao conhecimento atribuído a uma pessoa segundo uma natureza que ela possui e que o modelo classifica como divina |
| K3 | Exigir a verdade do conteúdo, a relação pessoa/natureza, a classificação divina e a lei como premissas separadas na aplicação |
| K4 | Não concluir verdade apenas do registro de conhecimento, nem vontade, causalidade, decreto ou aquisição temporal |
| K5 | Preservar identidades distintas, pessoas/naturezas do núcleo e todas as APIs atuais; sem axiomas teológicos globais |
| K6 | Distinguir uma instância formal limitada da adequação ao referente e da abrangência do domínio real |

As fontes, as seis pontes e os qualificadores continuam na consolidação aprovada. A aprovação deste recorte não amplia B em Prolegômenos a uma teoria de todos os conhecimentos ou afirmações divinas.

## 2. Escolha operacional aprovada

Uma relação `knows person nature content` registrará conhecimento atribuído **à pessoa segundo a natureza indicada**. Naturezas não serão tratadas como pessoas ou sujeitos independentes. O índice não é um tempo, estado mental, ato discursivo ou nova identidade pessoal.

A lei quantificará todas as pessoas e naturezas do modelo, mas só se aplicará quando `hasNature person nature` e `isDivineNature nature` forem fornecidos. Essa operacionalização evita que o conhecimento atribuído segundo natureza divina seja automaticamente transferido ao índice humano da mesma pessoa. Não formaliza por inteiro conhecimento humano/divino em Cristo, consciência, vontades ou comunicação de propriedades.

São três escolhas do contrato, distintas da frase natural aprovada: quantificação por todas as atribuições qualificadas do modelo, indexação por natureza e uso de proposições interpretadas para verdade. Não foram deduzidas automaticamente dos textos confessionais.

Não haverá dados de conhecimento por natureza isolada, constante `God`, existência automática de pessoa divina, unicidade divina ou escolha padrão de conteúdo. A lei não classifica uma natureza como divina nem certifica a interpretação ou o domínio escolhidos.

## 3. Vocabulário e premissa

Criar `TheoLib/Core/Knowledge.lean`, importando somente `TheoLib.Core.Ontology`, no namespace `TheoLib`, e expô-lo por `TheoLib/Core.lean`.

```lean
universe u v

structure KnowledgeModel (O : Ontology.{u}) where
  Content : Type v
  meaning : Content → Prop
  knows : O.Person → O.Nature → Content → Prop
```

`meaning c` expressa a verdade de um conteúdo na interpretação fornecida. `knows` é uma relação fornecida, sem lei embutida de completude ou correção. O uso desse nome não autentica um modelo como descrição adequada do conhecimento divino.

Criar `TheoLib/TheologyProper/Knowledge.lean`, importando somente o novo vocabulário, no namespace `TheoLib.TheologyProper`:

```lean
universe u v

structure DivineKnowledgeCoverage {O : Ontology.{u}}
    (K : KnowledgeModel.{u, v} O) : Prop where
  covers : ∀ (person : O.Person) (nature : O.Nature),
    O.hasNature person nature → O.isDivineNature nature →
    ∀ content : K.Content, K.meaning content →
      K.knows person nature content
```

Criar a entrada `TheoLib/TheologyProper.lean` e importá-la na raiz `TheoLib.lean`. Não alterar campos de `Ontology`, contextos com nomes, modelos temporais ou escriturísticos. Não importar `Legacy`, perfis confessionais ou Prolegômenos no vocabulário/atributo.

Um modelo pode registrar conhecimento em pares sem relação ontológica; a estrutura de dados não o proíbe. A lei teológica só regula os pares qualificados. Não é necessário que existam pessoas, naturezas divinas ou conteúdos para que uma quantificação universal seja formalmente satisfeita; controles de vacuidade serão separados dos exemplos positivos substantivos.

## 4. Dois resultados públicos aprovados

Argumentos comuns: `{O : Ontology.{u}}`, `K : KnowledgeModel.{u, v} O`, `hCoverage : DivineKnowledgeCoverage K`, `person : O.Person`, `nature : O.Nature`, `hHasNature : O.hasNature person nature`, `hDivine : O.isDivineNature nature`, `content : K.Content`.

### 4.1. Conhecimento do conteúdo verdadeiro

`known_of_true_of_divine_nature K hCoverage person nature hHasNature hDivine content hTrue`

- Hipótese adicional: `hTrue : K.meaning content`.
- Conclusão: `K.knows person nature content`.
- Método: aplicar a lei fornecida ao mesmo sujeito, natureza e conteúdo.

Não concluir esse conhecimento de `IsDivinePerson person` sem identificar uma natureza testemunha. Não transferir uma testemunha existencial para uma natureza arbitrária. A natureza concreta e suas duas condições estão explícitas na API.

### 4.2. Consequência de ausência de conhecimento

`not_true_of_not_known_of_divine_nature K hCoverage person nature hHasNature hDivine content hNotKnown`

- Hipótese adicional: `hNotKnown : ¬ K.knows person nature content`.
- Conclusão: `¬ K.meaning content`.
- Método: supor a verdade, aplicar o primeiro resultado e obter contradição.

É uma consequência condicional da lei e da ausência **efetiva** de conhecimento naquele par. Uma lista humana incompleta, a falta de prova de conhecimento ou nossa ignorância não fornecem `hNotKnown`. A prova será construtiva, sem terceiro excluído ou contraposição clássica.

Não haverá resultado público que infira `meaning` de `knows`, nem equivalência entre essas relações, eliminação de diferenças entre sujeitos/naturezas ou relação com vontade/decreto.

## 5. Controles semânticos exigidos

Criar `tests/DivineKnowledge.lean`. Para cada limite de consequência abaixo, fornecer modelo e testemunha construtivos; falha de uma tática isolada não conta como contramodelo.

| Controle | Situação | Resultado esperado |
|---|---|---|
| Aplicação positiva | Conteúdo verdadeiro e par pessoa/natureza divina relacionados, com lei fornecida | Obter conhecimento pelo primeiro resultado |
| Alcance por conteúdo | Dois identificadores distintos com significados verdadeiros | Ambos conhecidos, sem identificar conteúdos |
| Dois sujeitos | Pessoas distintas que possuem natureza divina, com a lei | Conhecimento dos conteúdos verdadeiros para ambas, sem identificar pessoas ou seus registros completos |
| Testemunha ontológica correta | Pessoa tem uma natureza divina, mas o índice consultado é outra natureza | A existência de uma natureza divina não garante conhecimento naquele índice arbitrário |
| Ausência da lei | Par qualificado e conteúdo verdadeiro que não é registrado como conhecido | Refutar `DivineKnowledgeCoverage` desse modelo |
| Ausência de relação | Natureza classificada divina, mas não possuída pela pessoa; outra atribuição divina relacionada satisfaz a lei | A lei não fornece conhecimento no par sem relação |
| Ausência de classificação | Pessoa possui natureza não divina; outro par qualificado satisfaz a lei | A lei não fornece conhecimento apenas pela posse de uma natureza |
| Pessoa com duas naturezas | Mesma pessoa possui natureza divina e humana distintas; conteúdo verdadeiro conhecido no primeiro índice, desconhecido no segundo | Satisfazer a lei sem transferência automática ao índice humano |
| Naturezas sem disjunção global | Um índice é classificado simultaneamente divino e humano | A lei se aplica pela classificação divina. Ser humano não cancela a lei nem prova disjunção no núcleo |
| Consequência negativa | Lei e par qualificado, conteúdo falso e não conhecido | Aplicar o segundo resultado e manter o caso positivo verdadeiro no mesmo modelo |
| Alcance não fornece correção | Modelo com conteúdos verdadeiros conhecidos e um conteúdo falso também registrado pela relação | Satisfazer a lei de alcance e refutar a implicação genérica `knows → meaning`; o modelo evidencia insuficiência da condição isolada, não a atribuição teológica de erro a Deus |
| Verdade não basta em geral | Conteúdo verdadeiro não conhecido por um par não qualificado, junto de par divino positivo | Refutar a implicação irrestrita `meaning → knows` para todo par, sem refutar a lei divina |
| Independência de vontade/causa/decreto | Mesmo modelo positivo, com três predicados auxiliares sempre falsos | Refutar as três implicações de conhecimento para os predicados; estes ficarão apenas nos controles, fora da API |
| Domínio de conteúdos vazio | Lei satisfeita sem conteúdos | Não obter habitante de `Content`; não contar como evidência teológica de onisciência |
| Nenhuma atribuição divina | Conteúdo verdadeiro e nenhum par com ambas as qualificações | Lei formalmente satisfeita sem fornecer existência divina ou testemunha de conhecimento |
| Independência de universos | Ontologia pequena e conteúdos em universo maior | Instanciar modelo e lei sem impor igualdade de níveis |

O contramodelo de correção é controle sobre a força lógica da lei escolhida. Uma aplicação que pretenda representar conhecimento perfeito terá de justificar outras propriedades; a ausência de factividade aqui não é tese compartilhada de que Deus conhece falsidades.

Auditar os dois teoremas públicos e os controles demonstrados com o mecanismo efetivo do projeto: `#guard_msgs` sobre `#print axioms`, exigindo a mensagem de ausência de axiomas. A indicação anterior de `#assert_no_axioms` foi corrigida para o comando existente, sem alterar a exigência. A expectativa é ausência de axiomas, inclusive `sorryAx`, `Classical.choice`, `propext` e `Quot.sound`; preferir definições construtivas dos modelos de teste.

## 6. Fronteiras e compatibilidade

Criar `tests/KnowledgeVocabularyImports.lean`, importando só `TheoLib.Core.Knowledge`:

- o vocabulário e `Ontology` devem estar disponíveis;
- `DivineKnowledgeCoverage`, contextos trinitário/cristológico, `ScriptureModel`, Prolegômenos, perfis e legado devem continuar indisponíveis nesse import isolado;
- usar controles de identificadores ausentes conforme o padrão atual do projeto.

Atualizar `tests/PublicImports.lean` e `tests/BasicImports.lean` para expor o modelo, a premissa e os dois resultados pela API atual, conservando seus controles de ausência de legado. Não alterar os testes históricos para exigir essa nova API quando o import não a inclui.

Adicionar os dois novos arquivos de testes ao workflow existente, conservando os filtros de caminhos e as demais verificações. Nenhuma consulta remota de CI será feita.

## 7. Documentação, validação e aceite

Na implementação autorizada, criar fichas em `docs/teologia-propria/conhecimento-divino-resultados.md`, com fonte/ponte aprovada, interpretação, objeto, enunciado, hipóteses, consequência e limites de cada resultado. Referenciar os registros atuais, sem duplicar seis conferências. Atualizar índice, plano e estado do contrato para refletir apenas o que tiver sido executado.

A validação exigida será no WSL:

1. `lake build --wfail TheoLib theolib`.
2. Todos os arquivos `tests/*.lean`, incluindo os dois novos e os atuais, com `lake env lean -DwarningAsError=true`.
3. Execução da demonstração existente em `.lake/build/bin/theolib`.
4. Conferência das auditorias, das fronteiras de importação, dos links alterados e `git diff --check`.

Build/testes só serão executados após implementação. Sua aprovação formal verificará os modelos e consequências condicionais; não certificará por si os textos, as pontes confessionais, a identidade divina ou a abrangência real de um catálogo.

O aceite exige os dois resultados, todos os controles semânticos e de fronteiras, independência de universos e regressão integral, sem avisos nem axiomas novos. Preservar as APIs e os módulos legados. Não há obrigação de reproduzir o placeholder `divine_omniscience` ou demonstrar os demais atributos.

## 8. Registro desta entrega

Contrato documental aprovado após aprovação própria da consolidação; implementação autorizada e concluída, com validação no WSL. Foram inspecionados a ontologia, o padrão dos modelos escriturísticos, as entradas públicas, testes de fronteiras e o workflow local. As fontes aprovadas foram reaproveitadas, sem nova pesquisa. O desenho original foi documental; a implementação posterior altera o vocabulário, o módulo de atributo, as entradas públicas, os testes e o workflow. Passaram no WSL o build de 146 tarefas, os 28 arquivos de testes e a demonstração; as 26 auditorias dos dois resultados e 24 controles confirmaram ausência de axiomas. Resultados completos nas fichas; sem commit, push ou consulta ao GitHub.

## 9. Rastreabilidade bíblica: revisão posterior

A [revisão bíblica autorizada](../../teologia-propria/revisao-base-biblica-conhecimento-divino.md) identifica a ligação ainda pendente: este contrato recebe a lei de alcance como hipótese e não cadastra nem combina proposições de passagens para produzi-la. Fontes confessionais e auditorias Lean não substituem esse percurso. As leituras de PB-K1–PB-K4 e o primeiro incremento receberam aprovação própria posterior. O [novo contrato](../base-biblica-conhecimento-divino/spec.md) foi aprovado e implementado com premissas nomeadas e transporte para um par indicado; sua generalização a todos os pares ainda está pendente. A nova implementação não altera a API ou as condições de aceite já satisfeitas deste contrato.
