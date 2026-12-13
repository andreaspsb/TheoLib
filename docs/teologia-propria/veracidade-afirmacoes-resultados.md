# Veracidade assertiva: resultados da ligação bíblica até B

Data: 13 de dezembro de 2026.

**Estado:** formulação mínima, três leituras bíblicas, seis pontes e usos delimitados aprovados na [consolidação](consolidacao-veracidade-afirmacoes-divinas.md). O usuário aprovou separadamente o [contrato](../specs/veracidade-afirmacoes-divinas/spec.md), incluindo representação, API e controles, e autorizou a implementação. Dois módulos, três resultados e controles implementados e validados no WSL, sem avisos Lean ou axiomas nas provas auditadas.

## 1. Fontes, interpretações e dados

As conferências da [revisão](revisao-veracidade-afirmacoes-divinas.md) são reaproveitadas. Não houve nova consulta primária na implementação. As leituras aprovadas utilizam NAA © 2017 SBB, YouVersion, com os seguintes referentes e contextos:

| Identificador | Passagem e leitura efetiva | Limite |
|---|---|---|
| `truthfulnessNumbers2319` | PB-V1, Números 23:19 em 16–24: veracidade divina no oráculo delimitado de Balaão, com atribuição narrativa em v. 16 | Não validar todas as falas ou condutas de Balaão, nem provar imutabilidade completa |
| `truthfulnessTitus12` | PB-V2, Tito 1:2 em 1–4: caracterização do promissor, interpretada sistematicamente como apoio à verdade objetiva de suas asserções | A impossibilidade de mentira descrita no texto é mais forte que a consequência assertiva formalizada |
| `truthfulnessHebrews618` | PB-V3, Hebreus 6:18 em 13–20: confiabilidade divina no argumento de promessa e juramento | Não equiparar toda asserção a juramento, resolver temporalidade das promessas ou presumir autoria de Hebreus |

As seis pontes e os usos de Tillotson CXL, Gill 22 e Wesley 42 conservam os estatutos e os alcances delimitados na consolidação; não são campos ocultos da premissa Lean. As tensões de engano/juízo permanecem documentadas, sem harmonização comum incorporada.

`DivineTruthfulnessContext` contém candidatos a conteúdos, significados e atribuição divina como dados. Seu predicado `affirmedByGod` não é certificado por nomeação. `scripture C` atribui três identificadores à Escritura sem demonstrar seus significados. Cada identificador representa a mesma consequência mínima: todo conteúdo afirmado na origem tem significado válido. Não é a proposição constante `True`.

Os identificadores são distintos; as consequências mínimas são formalmente equivalentes. Isso não identifica os textos ou sua força inteira. `BiblicalDivineTruthfulness C sourceClaim` registra uma premissa escolhida por passagem, não três hipóteses independentes redundantes. Cada aplicação nomeia a proveniência efetivamente usada.

`DivineAffirmationRepresentation C S` contém somente correspondência entre afirmações alvo e conteúdos de origem. A justificação de toda atribuição em `D` e a preservação do significado são condições separadas. Não há novo tipo de lei alvo: a conclusão é a `DivineTruthfulness S D` já existente.

## 2. Ficha de R1: exposição da leitura escolhida

- **Declaração:** `TheoLib.Scripture.DivineTruthfulness.biblical_divine_truthfulness_holds`, em `TheoLib/Scripture/DivineTruthfulness.lean`.
- **Objeto:** o identificador `sourceClaim` e o contexto de conteúdos fornecido.
- **Fonte/significado:** a leitura correspondente da seção 1; todo conteúdo que `C.affirmedByGod` atribui a Deus satisfaz `C.meaning`.
- **Hipóteses:** contexto, identificador e `BiblicalDivineTruthfulness C sourceClaim`.
- **Conclusão:** `(scripture C).meaning sourceClaim`.
- **Inferência:** projeção de `holds`.
- **Limite:** expõe a premissa interpretada assumida, sem provar exegese, autenticidade dos dados ou toda a modalidade da fonte.

## 3. Ficha de R2: verdade de uma atribuição selecionada

- **Declaração:** `TheoLib.Prolegomena.divinely_affirmed_content_holds_of_biblical_premise`, em `TheoLib/Prolegomena/BiblicalDivineTruthfulness.lean`.
- **Objeto:** uma afirmação de `S` que `D` atribui a Deus.
- **Fonte/significado:** consequência assertiva da passagem indicada em `hSource`; não são usadas as outras duas como hipóteses adicionais.
- **Hipóteses:** origem `C`, identificador, `S`, `D`, correspondência `R`, verdade da leitura escolhida; cada atribuição de `D` tem conteúdo de origem afirmado e correspondente; a verdade dessa origem implica a do significado alvo; atribuição do conteúdo selecionado.
- **Conclusão:** `S.meaning targetClaim`.
- **Inferência:** obter a mesma testemunha que é afirmada e representada, aplicar a verdade assertiva da origem e preservar o significado.
- **Limite:** não recebe B alvo, A, marca escriturística da afirmação ou lei de conhecimento. Correspondência isolada e transporte de origem para alvo não fornecem essas condições.

## 4. Ficha de R3: B como conclusão e aplicação do piloto

- **Declaração:** `TheoLib.Prolegomena.divine_truthfulness_of_biblical_premise`, no módulo da ponte.
- **Objeto:** todas as afirmações atribuídas por `D` no domínio de `S`, incluindo eventuais atribuições adicionais fora de `S.affirmed`.
- **Fonte/significado:** uma `BiblicalDivineTruthfulness C sourceClaim` escolhida, com a leitura da seção 1.
- **Hipóteses:** premissa bíblica indexada; justificação de cada atribuição alvo por origem afirmada e representada; preservação semântica.
- **Conclusão:** a B existente, `DivineTruthfulness S D`.
- **Inferência:** expor R1 e aplicar R2 a cada atribuição, construindo o campo `sound`.
- **Limites:** B alvo não é hipótese ou campo escondido. A conclusão não autentica um `D` arbitrário, não certifica completude do domínio nem produz A. Não usa conhecimento ou novos índices pessoais/de natureza.

As aplicações positivas instanciam cada um dos três identificadores. A aplicação selecionada usa Números; a composição com o piloto utiliza B produzida a partir de Tito; a instância com múltiplas testemunhas utiliza Hebreus. Não se afirma que cada uma dessas provas use três premissas independentes.

Sob A fornecida separadamente, `scripture_truthfulness_of_divine_affirmations` e `scriptural_claim_holds` produzem veracidade escriturística e verdade de uma afirmação. O controle de incompatibilidade anterior também é aplicado. Não foi criado um quarto resultado público para repetir essas APIs.

## 5. Controles e auditorias

Arquivo: [BiblicalDivineTruthfulness.lean](../../tests/BiblicalDivineTruthfulness.lean). As relações inadequadas são sintéticas; não imputam erro a Deus ou às Escrituras.

| Controle do contrato | Teoremas/testemunhas |
|---|---|
| Identificadores e premissas | `identifiers_distinct`, `attributed`, `exposed`, `minimal_meanings`, `attributed_without_truth` |
| Positivo não vazio, dois verdadeiros distintos e verdadeiro não afirmado | `substantive`, `reflection`, `semantic` |
| R2 e R3 com proveniência explícita | `selected`, `integrated`, `from_numbers`, `from_titus`, `from_hebrews` |
| Composição e compatibilidade do piloto | `authorship`, `scriptural_truth`, `pilot_applied`, `pilot_incompatibility` |
| Origem indispensável | `corrupt_reflection`, `corrupt_semantic`, `attributed_without_truth`, `excessive_not_B` |
| Reflexão indispensável | `reflection_missing`, com premissa e semântica corretas preservadas |
| Semântica indispensável | `misleading_reflection`, `misleading_not_semantic`, com origem correta e B alvo falsa |
| Mesma testemunha | `split_witnesses` |
| Transporte e restrições fracas insuficientes | `forward_transport`, `reflection_only_true`, `reflection_only_scriptural`, `weaker_links_insufficient` |
| A separada e verdade escriturística distinta de B | `B_without_A`, `A_missing`, `scripture_truth_missing`, `scripture_truth_not_B` |
| Conhecimento não fornece fala | `knowledge_coverage`, `knowledge_soundness`, `knowledge_not_speech`; dependência cognitiva restrita ao teste |
| Sinceridade e intenção distintas de verdade | `sincerity_not_truth`, `intention_independent` |
| Modalidade não implementada | `selected_hypotheses`, `selected_not_all`: membro inadequado não certificado como situação teologicamente possível |
| Relato sem endosso | `report_without_endorsement` |
| Múltiplas testemunhas e ausência de requisitos de unicidade/cobertura total | `multiple_reflection`, `multiple_semantic`, `multiple_B`, `not_functional`, `not_injective`, `unrepresented_unspoken` |
| Vacuidade e existência | `silent_B`, `silent_no_existence`, `empty_B`, `empty_no_existence` |
| Universos independentes | `independent_universes`: origem em `Type 1`, alvo em `Type 2`, ontologia cognitiva em `Type 0` |

Os 52 teoremas de controle e os três resultados públicos têm 55 auditorias por `#guard_msgs`/`#print axioms`, exigindo ausência de axiomas. A correspondência tem somente um campo relacional; a premissa bíblica não contém B alvo. A reflexão cobre cada atribuição de `D`, enquanto a preservação é condicionada à verdade da origem.

## 6. Fronteiras e compatibilidade

Os testes [da origem](../../tests/DivineTruthfulnessScriptureImports.lean), [da ponte](../../tests/BiblicalDivineTruthfulnessImports.lean) e [do piloto isolado](../../tests/DivineTruthfulnessPilotImports.lean) conferem declarações positivas e ausências. A origem importa só o núcleo escriturístico. A ponte importa origem e piloto; não importa ontologia, conhecimento, contextos com nomes, perfis, exemplos ou legado. O piloto isolado permanece sem dependência do novo cadastro/ponte.

`PublicImports` e `BasicImports` conferem a API nova. Os controles do núcleo escriturístico e do vocabulário neutro de conhecimento confirmam ausência das novas premissas e ponte. Todos os passos anteriores da CI e seus filtros foram preservados; os quatro testes novos foram acrescentados.

## 7. Validação local

Validação concluída em 13/12/2026, no WSL Ubuntu:

- `lake build --wfail TheoLib theolib`: 173 tarefas, sem avisos.
- Quatro testes novos passaram com `lake env lean -DwarningAsError=true`; 52 teoremas de controle e 55 auditorias sem dependência de axiomas.
- Os 37 testes anteriores passaram com o mesmo tratamento de avisos: 41 arquivos ao todo.
- A demonstração existente executou com sucesso.
- Conferidos links/seções e referências locais, formatação inclusive dos arquivos novos, inclusão única dos 41 testes no workflow e `git diff --check`. Inspecionadas as estruturas para ausência de B alvo oculta, axiomas globais ou instâncias que forneçam premissas.

A primeira tentativa encontrou um problema de tipo no controle da família sintética: a projeção do tipo de conteúdo variava por situação. A família foi corrigida para conservar explicitamente seu domínio e variar a atribuição; os controles e a regressão então passaram. Os módulos de produção não mudaram após o build, que não foi repetido. Sem nova consulta primária, commit, push ou consulta ao GitHub/CI neste incremento.

## 8. Limites preservados

A entrega verifica uma implicação sob a leitura bíblica e as ligações fornecidas. Não prova que todo conteúdo de um catálogo corresponda a uma fala real, que toda afirmação seja divina, que qualquer intérprete seja fiel ou que todo verdadeiro seja enunciado. Não cria uma lei completa de intenção, impossibilidade modal ou cumprimento temporal de promessas. Não harmoniza 1Reis 22, 2Tessalonicenses 2 e Jeremias 20, nem altera os perfis de inerrância ampla. A sexta etapa continua em andamento.
