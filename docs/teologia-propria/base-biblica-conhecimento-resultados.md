# Base bíblica do conhecimento divino: resultados e controles

Data: 12 de dezembro de 2026.

**Estado:** as quatro leituras e o recorte inicial receberam aprovação própria; o [contrato](../specs/base-biblica-conhecimento-divino/spec.md) foi aprovado posteriormente, autorizando a implementação. Cadastro, premissas e ponte implementados e validados no WSL, sem avisos Lean ou axiomas nas provas auditadas.

## 1. Fonte e escolhas interpretativas

As quatro fontes são **1João 3:19–24, especialmente 3:20; Salmo 139:1–6; Salmo 147:4–5; Hebreus 4:12–13**, na NAA © 2017 Sociedade Bíblica do Brasil, consultadas no YouVersion. A [revisão bíblica](revisao-base-biblica-conhecimento-divino.md) contém URLs, contextos, data, sínteses e limites; essa conferência é reaproveitada, sem nova consulta primária nesta implementação.

A interpretação admitida de 1João é representada por conhecimento de todos os candidatos a fatos que valem no contexto. Salmos e Hebreus conservam domínios selecionados. O Salmo 147 também assume a incomensurabilidade do entendimento como proposição fornecida, sem defini-la globalmente como `True` ou deduzi-la de alcance. Valores triviais em instâncias sintéticas de testes não certificam o atributo real.

PB-K5–PB-K7, sobre Isaías 46, 1Coríntios 2 e Marcos 13, permanecem questões documentadas, sem implementação ou harmonização nesta entrega.

## 2. Cadastro e admissão como premissa

Arquivo: `TheoLib/Scripture/DivineKnowledge.lean`, namespace `TheoLib.Scripture.DivineKnowledge`.

| Leitura | Identificador | Conteúdo formal assumido |
|---|---|---|
| PB-K1 — 1João 3:20 | `Claim.firstJohn320` | Todos os fatos que valem no contexto são conhecidos por Deus |
| PB-K2 — Salmo 139:1–6 | `Claim.psalm139` | Os fatos que valem no domínio do salmista são conhecidos |
| PB-K3 — Salmo 147:4–5 | `Claim.psalm147` | Os fatos que valem no domínio das estrelas são conhecidos, e o entendimento é incomensurável |
| PB-K4 — Hebreus 4:12–13 | `Claim.hebrews413` | Os fatos que valem no domínio das criaturas são conhecidos |

`scripture C` registra a atribuição à Escritura dessas quatro leituras. `BiblicalKnowledgePremises C` assume os quatro significados por campos nomeados, preservando suas proveniências. Construir o cadastro não fornece o registro de premissas; as referências não são provas exegéticas.

Não foram introduzidos axiomas globais, instâncias de premissas ou dependência de B universal. A primeira premissa pode implicar o conhecimento nos domínios restritos, sem fornecer a incomensurabilidade; não se apresenta redundância de apoio como independência lógica.

## 3. Ficha: exposição da premissa selecionada

- **Declaração:** `biblical_knowledge_claim_holds`.
- **Fonte/objeto:** uma das quatro leituras acima, conforme o identificador selecionado.
- **Interpretação:** o significado definido pelo cadastro, não o conteúdo integral da passagem.
- **Hipóteses:** `C`, `BiblicalKnowledgePremises C` e `claim`.
- **Conclusão:** `(scripture C).meaning claim`.
- **Método:** análise dos quatro casos e exposição do campo correspondente.
- **Limites:** o significado foi assumido; o resultado não demonstra inspiração, fidelidade interpretativa ou verdade bíblica a partir de premissas neutras.

## 4. Ficha: conhecimento de um conteúdo representado

- **Declaração:** `selected_content_known_of_first_john`.
- **Fonte:** PB-K1, leitura aprovada de 1João 3:20. As outras três passagens não são dependências necessárias da prova.
- **Objeto:** um conteúdo do modelo de conhecimento e um par pessoa/natureza indicado.
- **Hipóteses:** significado de `firstJohn320`; representação de cada conteúdo verdadeiro por um fato que vale; transporte do conhecimento do mesmo fato para o mesmo conteúdo no par indicado; verdade do conteúdo selecionado.
- **Conclusão:** `K.knows person nature content`.
- **Método:** obter uma testemunha pela representação, aplicar a premissa bíblica abrangente e transportar seu conhecimento pela relação fornecida.
- **Limites:** a abrangência vem da leitura assumida. Correspondência e transporte têm conteúdo interpretativo adicional e não certificam por si o referente divino, a adequação da indexação por natureza ou a abrangência real dos domínios.

## 5. Ficha: alcance para o par indicado

- **Declaração:** `selected_knowledge_coverage_of_first_john`.
- **Fonte e interpretação:** a mesma leitura de 1João e as mesmas pontes da ficha anterior.
- **Hipóteses:** premissa bíblica abrangente, cobertura de representação e transporte, para os modelos e o par indicados.
- **Conclusão:** `∀ content, K.meaning content → K.knows person nature content`.
- **Método:** introduzir um conteúdo verdadeiro e aplicar o resultado pontual.
- **Limites:** a conclusão não é `DivineKnowledgeCoverage K`. Outros pares classificados divinos e o índice humano da mesma pessoa não recebem essa conclusão automaticamente. A lei de `TheologyProper` permanece premissa independente em suas aplicações anteriores.

## 6. Controles e auditorias

`tests/BiblicalDivineKnowledge.lean` contém 38 teoremas de controle e 41 auditorias de ausência de axiomas, incluindo os três resultados públicos.

| Exigência | Controles principais |
|---|---|
| Cadastro e significados | `distinct_claims`, `all_attributed`, quatro controles de significado, `premises` |
| Atribuição sem verdade | `attribution_not_truth` |
| Ponte positiva | `represented`, `transport`, `pointwise`, `selected_coverage`, `distinct_positive_contents` |
| Premissa de 1João indispensável | `unknown_represented`, `unknown_transport`, `first_john_indispensable` |
| Representação indispensável | `missing_transport`, `representation_indispensable` |
| Transporte indispensável | `untransported_represented`, `transport_indispensable` |
| Mesma testemunha | `same_witness_required` |
| Apoios restritos não fornecem totalidade | `restricted_psalmist`, `restricted_stars`, `restricted_creatures`, `restricted_not_comprehensive` |
| Domínio de criaturas não é toda verdade | `creatures_do_not_cover_every_fact` |
| Alcance não fornece incomensurabilidade | `comprehensive_not_unmeasurable` |
| Par indicado não é todos os divinos | `selected_not_all_divine` |
| Sem transferência automática ao humano | `no_human_transfer` |
| Sem factividade automática | `extra_represented`, `extra_transport`, `extra_selected_coverage`, `bridge_not_factivity` |
| Domínios vazios não fornecem existência/cobertura real | `empty_premises`, `empty_represented`, `empty_domains_not_existence`, `empty_facts_not_cover_true_content` |
| Universos independentes | `independent_universes`: fatos em `Type 1`, ontologia em `Type`, conteúdos em `Type 2` |

Os contramodelos com atribuições ou relações incorretas avaliam a força das condições formais; não afirmam erro nas Escrituras ou no conhecimento divino real. O resultado para o par selecionado é demonstrado sem receber a própria conclusão ou `DivineKnowledgeCoverage` como hipótese. O transporte continua explicitamente documentado como premissa substancial.

`tests/BiblicalKnowledgeImports.lean` verifica o acesso ao cadastro/ponte e quatro ausências: lei teológica universal, Prolegômenos, perfis e legado. O teste anterior `KnowledgeVocabularyImports` ganhou cinco verificações de ausência do novo cadastro no vocabulário neutro. Entradas públicas e de conveniência verificam as oito declarações novas e preservam os controles anteriores.

## 7. Validação e pendência remanescente

Validação concluída no WSL Ubuntu com Lean v4.36.0:

- `lake build --wfail TheoLib theolib`: sucesso, 152 tarefas.
- Os dois testes novos passaram com `lake env lean -DwarningAsError=true`: 38 controles, 41 auditorias de ausência de axiomas e quatro verificações negativas na fronteira do módulo bíblico.
- Os outros 28 arquivos passaram com a mesma opção, incluindo os testes de entradas públicas e as cinco novas ausências em `KnowledgeVocabularyImports`: 30 arquivos validados no total. Os dois novos, já aprovados e sem mudanças posteriores, não foram repetidos na regressão.
- A demonstração existente executou com sucesso.
- Links, seções e rótulos locais alterados, cobertura de todos os testes pelo workflow e `git diff --check`: sem falhas. Os arquivos novos também foram conferidos quanto a espaços finais.

O workflow conserva filtros e verificações anteriores. Sem nova consulta primária, consulta ao GitHub ou à CI, commit ou push.

A cadeia recuperável agora é **passagem → leitura → premissa nomeada assumida → representação/transporte → alcance para o par indicado**. A reconstrução da base bíblica dos demais módulos permanece pendente. A lei sobre todos os pares divinos recebeu posteriormente uma ponte trinitária condicional, com condições de fechamento explícitas. A [revisão posterior de atribuição trinitária e cobertura](revisao-atribuicao-trinitaria-conhecimento.md), autorizada pelo usuário, foi seguida da consolidação aprovada das pontes e do índice canônico. O [contrato da cobertura trinitária](../specs/conhecimento-trinitario-compartilhado/spec.md) foi aprovado e implementado; as [fichas](conhecimento-trinitario-resultados.md) registram os resultados e a validação. A extensão não altera os resultados deste cadastro e da ponte selecionada. Compilação e auditorias não certificam exegese, interpretação das naturezas ou abrangência real de um catálogo.
