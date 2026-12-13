# Correção do conhecimento divino: resultados e controles

Implementação: 13 de dezembro de 2026.

**Estado:** contrato aprovado pelo usuário após a aprovação separada da formulação, pontes e usos. Seis resultados implementados e validados no WSL, sem avisos Lean e sem axiomas nas provas auditadas. Fontes reaproveitadas da [revisão](revisao-correcao-conhecimento-divino.md) e da [consolidação aprovada](consolidacao-correcao-conhecimento-divino.md), sem nova consulta primária. O [contrato](../specs/correcao-conhecimento-divino/spec.md) conserva as assinaturas e os critérios de aceite.

## 1. Fonte, interpretação e objetos

PB-K9 é Jó 37:16, no contexto de 37:14–16, NAA © 2017 SBB, conferida no YouVersion conforme a revisão. Eliú é o interlocutor identificado em 36:1. A leitura aprovada interpreta a perfeição do conhecimento divino como ausência de erro: todo conteúdo conhecido como verdadeiro é verdadeiro. Isso não valida todos os discursos de Eliú. PB-K10, Isaías 40:13–14, permanece apoio contextual sobre a ausência de instrutor, sem uma segunda premissa formal de correção.

As seis pontes confessionais e os complementos delimitados de Lutero, Tillotson e Edgar R. Lee estão na consolidação, com fonte, edição disponível, localizador, interpretação e limites. Preservam-se as diferenças entre padrões confessionais, sermões e artigos de autor; a resolução ETS mencionada por Lee não é tratada como resolução AG.

`KnowledgeSoundnessContext` fornece candidatos a fatos, `holds` e `knownByGod` como dados. O cadastro atribui um identificador à Escritura, sem demonstrar seu significado. `BiblicalKnowledgeSoundness.job3716` assume nominalmente a correção da relação de origem. O nome dessa relação não autentica Deus nem sua correção.

`DivineKnowledgeSoundness K` regula conhecimento por uma pessoa segundo uma natureza possuída e classificada divina. Alcance continua em `DivineKnowledgeCoverage K`, sem mudança de campos ou API. A correspondência `KnowledgeSoundnessRepresentation` não contém correção: cada reflexão e a preservação semântica são fornecidas separadamente.

## 2. Fichas dos resultados

Namespace de R1: `TheoLib.Scripture.KnowledgeSoundness`, módulo `TheoLib/Scripture/KnowledgeSoundness.lean`. R2–R3: `TheoLib.TheologyProper`, módulo `TheoLib/TheologyProper/KnowledgeSoundness.lean`. R4–R6: mesmo namespace teológico, módulo `TheoLib/TheologyProper/BiblicalKnowledgeSoundness.lean`.

| Resultado | Objeto, significado e hipóteses efetivas | Conclusão e inferência | Limite |
|---|---|---|---|
| R1 `biblical_knowledge_soundness_holds` | Contexto `C`; premissa `BiblicalKnowledgeSoundness C`; significado de PB-K9: todo fato conhecido na origem vale | Expõe `job3716` como significado do identificador | Projeta a leitura assumida; não prova exegese |
| R2 `known_content_holds_of_divine_nature` | Mesmo `K`, pessoa, natureza e conteúdo; correção, posse, classificação divina e conhecimento desse conteúdo | `K.meaning content`, por aplicação do campo `sound` | Não regula outros pares ou outras atitudes |
| R3 `known_iff_true_of_divine_nature` | Mesmo `K`, par qualificado e conteúdo; correção e alcance separados | Conhecido se e somente se verdadeiro: R2 na ida, API antiga de alcance na volta | Consequência condicional local; sem igualdade de proposições, redefinição do conhecimento ou identidade pessoal |
| R4 `content_true_of_biblical_knowledge` | Fonte PB-K9 interpretada; conhecimento alvo; reflexão em fato conhecido e representado; verdade desse fato implica significado do conteúdo | Extrai a mesma testemunha, aplica correção da origem e preservação semântica | A correspondência e os transportes antigos de ida não fornecem essas condições |
| R5 `divine_knowledge_soundness_of_named_soundness` | Correção para cada nome no índice indicado; exaustividade pessoal e canonicidade dos índices divinos possuídos | Fecha todos os pares qualificados, localizando pessoa e natureza | Passo estrutural, sem nova passagem ou premissa bíblica independente |
| R6 `divine_knowledge_soundness_of_scripture` | PB-K9 nominal; três reflexões pessoais; preservação semântica, exaustividade e canonicidade | Produz três aplicações de R4 e fecha por R5, obtendo a lei de correção | Não recebe lei alvo nem correções pessoais como hipóteses; a adequação dos referentes e das ligações continua explícita |

R2–R3 são consequências da lei recebida, não novas derivações bíblicas independentes. R5 é estrutural. R4 e R6 dependem efetivamente de **uma premissa bíblica de correção**, e R6 de **três condições pessoais de ligação**; não se anunciam três novas passagens. A fidelidade das interpretações e dos modelos permanece responsabilidade da aplicação, com C2/C3 e os limites cristológicos preservados.

As aplicações positivas demonstram `Distinct` e `ShareDivineNature`. Esses controles asseguram a forma trinitária do exemplo sem argumentos redundantes nas provas. O índice canônico é convenção de representação para naturezas divinas possuídas; não é versículo nem unicidade global de todos os índices.

## 3. Controles semânticos

Arquivo: `tests/KnowledgeSoundness.lean`. Os modelos inadequados são sintéticos e testam dependências lógicas, sem atribuir erro a Deus ou às Escrituras.

| Exigência do contrato | Testemunhas e contramodelos |
|---|---|
| Cadastro, exposição e aplicação selecionada | `attributed`, `exposed`, `selected`, `attributed_without_truth` |
| Positivo não vazio, nomes distintos e natureza compartilhada | `distinct`, `shared`, `substantive`, `reflection`, `semantic` |
| Fechamento estrutural, integrado e aplicação | `structural`, `integrated`, `applied` |
| Origem indispensável | `corrupt_reflection`, `corrupt_semantic`, `attributed_without_truth`, `excessive_not_sound` |
| Cada reflexão indispensável, outras duas preservadas | `father_missing`, `son_missing`, `spirit_missing`; `other_reflection`, `added_semantic`, premissa e condições estruturais comuns preservadas |
| Preservação semântica indispensável | `misleading_reflection`, `misleading_not_semantic`, `excessive_not_sound`; origem correta |
| Mesma testemunha | `split_witnesses`: fato conhecido e fato representado existem separadamente, sem testemunha conjunta |
| Transporte antigo insuficiente | `old_transport_insufficient`: mantém ida e representação dos verdadeiros, mas conhecimento falso extra impede reflexão e correção |
| Independência das leis | `coverage_without_soundness`; `sound_without_coverage`, com um verdadeiro conhecido e outro desconhecido |
| Ambas as leis e API antiga | `coverage`, `equivalence`, `old_coverage_api`, `substantive` |
| Pessoa adicional | `fourth_named`, `fourth_canonical`, `fourth_not_exhaustive`, `fourth_not_sound` |
| Natureza adicional possuída | `extra_named`, `extra_exhaustive`, `extra_not_canonical`, `extra_not_sound` |
| Índice divino sem portador | `unowned_allowed` |
| Humanidade e sobreposição de classificações | `human_sound`, `human_not_automatically_correct`, `overlap_allowed` |
| Crença e fala independentes | `belief_and_speech_separate`: auxiliares sintéticos registram conteúdo falso apesar de conhecimento correto |
| Vacuidade e ausência de autenticação | `no_qualified_pairs`, `empty_no_existence` |
| Universos independentes | `independent_universes`: fatos em `Type 1`, ontologia em `Type 0`, conteúdos em `Type 2` |

Os 51 teoremas de controle e os seis resultados públicos têm 57 auditorias por `#guard_msgs` e `#print axioms`, exigindo ausência de axiomas. A prova integrada foi conferida para não esconder a lei alvo em representação, reflexão ou semântica. Não se usa `propext` para converter bicondicional em igualdade.

## 4. Fronteiras e compatibilidade

Os testes `KnowledgeSoundnessScriptureImports`, `KnowledgeSoundnessLawImports` e `KnowledgeSoundnessBridgeImports` importam isoladamente cadastro, lei e ponte. Conferem declarações positivas e ausências dos módulos externos previstos. A fonte não importa conhecimento, nomes, lei ou ponte; a lei não importa novo cadastro, nomes ou ponte. A ponte não importa Prolegômenos, perfis, exemplos ou legado.

As entradas pública e `Basic` expõem a API nova. Os controles do vocabulário neutro e dos módulos bíblicos antigos verificam que não passaram a depender dela. Os quatro testes novos foram acrescentados ao workflow, preservando filtros e testes anteriores. Os campos e assinaturas antigos não foram alterados.

## 5. Validação local

Validação concluída em 13/12/2026, no WSL Ubuntu:

- `lake build --wfail TheoLib theolib`: 167 tarefas, sem avisos.
- Os quatro testes novos passaram com `lake env lean -DwarningAsError=true`; 51 teoremas de controle e 57 auditorias de ausência de axiomas.
- Os 33 testes anteriores passaram com o mesmo tratamento de avisos: 37 arquivos ao todo. Os controles antigos de alcance isolado foram preservados.
- A demonstração existente executou com sucesso.
- Conferidos os destinos e fragmentos dos links locais, referências documentais alteradas, inclusão única dos 37 testes no workflow e ausência de espaços finais, inclusive nos arquivos novos. `git diff --check` passou.

A primeira execução focada apontou apenas a declaração de uma premissa proposicional de teste como `def`; foi corrigida para `theorem`, auditada e a suíte focada passou. O build não precisou ser repetido, pois não houve alteração posterior nos módulos compilados. Nenhum resultado da CI foi consultado; sem commit ou push neste incremento.

## 6. Limites preservados

A entrega verifica uma implicação sob as premissas nomeadas e ligações fornecidas. Não comprova que o catálogo cobre todas as verdades reais, que nomes de pessoas ou relações autenticam referentes, que toda fala ou crença é verdadeira, ou que erro é modalmente impossível. A correção num índice divino não se transfere automaticamente para outro índice humano. A sobreposição de classificações continua possível no núcleo. Isso não harmoniza Marcos 13:32 nem afirma erro na cognição humana de Cristo.

A veracidade escriturística universal, a adequação de toda interpretação e outras propriedades da onisciência permanecem distintas. A sexta etapa continua em andamento.
