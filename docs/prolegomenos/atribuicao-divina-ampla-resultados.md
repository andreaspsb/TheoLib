# Atribuição divina ampla: resultados com participação humana

Implementação e validação concluídas: 14 de dezembro de 2026.

**Estado:** formulação, quatro leituras, seis pontes e usos delimitados aprovados na [consolidação](consolidacao-atribuicao-divina-ampla.md), com limites e efeito de A+B. O usuário aprovou separadamente o [contrato](../specs/atribuicao-divina-ampla/spec.md), incluindo representação e controles. Dois módulos, quatro resultados e controles implementados e validados no WSL, sem avisos Lean e sem axiomas nas provas auditadas.

## 1. Fontes, interpretação e participação humana

As conferências da [revisão](revisao-atribuicao-divina-ampla.md) são reaproveitadas. Não houve nova consulta primária na implementação. A edição bíblica é NAA © 2017 SBB, YouVersion, com os contextos e limites aprovados:

| Leitura | Função efetiva | Limite |
|---|---|---|
| PB-A1, 2Timóteo 3:16 em 14–17 | Premissa bíblica formal cadastrada: todo texto classificado escriturístico no domínio é inspirado | Exegese, identificação de texto/cânon e adequação do classificador não são demonstradas pelo kernel |
| PB-A2, 2Pedro 1:20–21 em 16–21 | Apoio documental à comunicação divina mediante pessoas humanas; a generalização além do domínio profético é assumida na premissa interpretativa | Não cadastrar a generalização como quantificador literal da passagem |
| PB-A3, Atos 4:25–26 em 23–31 | Apoio particular à mesma mediação, com acolhimento do testemunho litúrgico sobre Deus, Espírito e Davi | Não afirmar que os resultados recebem uma premissa formal de Davi ou que um caso fornece universalidade |
| PB-A4, Mateus 22:31–32 em 29–32 | Apoio à leitura escriturística como comunicação divina na justificação do transporte | Não contar o caso como hipótese formal independente de cada prova |

As seis pontes, o novo uso de Tillotson CXL e as Notes de Wesley conservam os estatutos e os usos da consolidação. Não se criaram quatro leis universais equivalentes. Gênesis 3 e 1Coríntios 7 permanecem limites documentais de relato/endosso, conselho e mandamento, sem harmonização integral incorporada.

`ScripturalAuthorshipContext O` contém textos, conteúdos, seus significados e relações fornecidas de classificação, inspiração, endosso, contribuição escrita e comunicação divina por pessoa. `BiblicalScriptureInspiration` assume PB-A1. `InspiredHumanMediation` é uma **premissa interpretativa sistemática distinta**, não derivada só de PB-A1 ou da palavra inspirado.

A mediação exige a mesma pessoa com `Ontology.HasHumanNature`, contribuição na produção do mesmo texto e comunicação do mesmo conteúdo por meio dela. `HasHumanNature` exige posse e classificação humana de uma natureza. A prova não seleciona autores globalmente e não usa `Classical.choice`.

A participação humana aparece nas hipóteses e na conclusão de R2, e é consumida no transporte que produz A. A representação não é apenas metadado documental. Ainda assim, são testemunhas condicionais no modelo: não se autenticam pessoas históricas, nomes, mecanismo de escrita ou a classificação de qualquer texto por um usuário.

## 2. Ficha de R1: inspiração assumida

- **Declaração:** `TheoLib.Scripture.Inspiration.biblical_scripture_inspiration_holds`, em `TheoLib/Scripture/Inspiration.lean`.
- **Objeto:** identificador `scriptureInspiredSecondTim316`, contexto e domínio de textos fornecidos.
- **Fonte e significado:** PB-A1; `∀ text, C.isScripture text → C.inspired text`.
- **Hipótese:** `BiblicalScriptureInspiration C`.
- **Conclusão/inferência:** expor o campo `secondTim316` como significado do identificador.
- **Limite:** a atribuição do identificador à Escritura é cadastro, não prova dessa leitura. R1 não produz mediação humana sozinho, nem verdade dos conteúdos.

## 3. Ficha de R2: testemunha humana da afirmação

- **Declaração:** `TheoLib.Prolegomena.human_mediation_of_scriptural_claim`, em `TheoLib/Prolegomena/BiblicalAuthorship.lean`.
- **Objeto:** uma afirmação `c` marcada em `S`, sua origem textual e seu mediador.
- **Hipóteses:** contexto, alvo e correspondência; PB-A1; `InspiredHumanMediation`; cada afirmação de `S` tem um texto escriturístico que endossa o conteúdo correspondente; `S.affirmed c`.
- **Conclusão:** existem o mesmo texto, conteúdo e pessoa com classificação escriturística, endosso e correspondência; a pessoa tem natureza humana, contribui no texto e medeia a comunicação divina desse conteúdo.
- **Inferência:** obter a testemunha textual, aplicar R1 para inspiração e a premissa interpretativa para o mediador humano conjunto.
- **Limites:** não recebe B, `D`, verdade do conteúdo ou transporte ao alvo. A equivalência semântica será aplicada em R3. Sem afirmação e hipóteses pertinentes não se infere existência de escritores.

A estrutura de humanidade permite expor uma natureza possuída e classificada humana. O exemplo demonstra duas pessoas distintas e suas participações; a lei não impõe autor único, a mesma pessoa para todos os textos ou exclusividade de classificação divina/humana.

## 4. Ficha de R3: atribuição divina selecionada

- **Declaração:** `TheoLib.Prolegomena.scriptural_claim_is_divine_of_biblical_inspiration`, no módulo da ponte.
- **Objeto:** a mesma afirmação marcada em `S`, agora em relação a `D : DivineAffirmationModel S`.
- **Hipóteses:** as de R2; significados equivalentes para cada correspondência; transporte condicionado à correspondência, equivalência, humanidade, contribuição e comunicação das mesmas testemunhas.
- **Conclusão:** `D.affirms c`.
- **Inferência:** obter R2, fornecer a equivalência de significado e transportar a comunicação pela mesma pessoa/texto/conteúdo.
- **Limites:** atribuição não é verdade; não recebe A alvo ou B e não corrige uma classificação interpretativa arbitrária. A equivalência não é convertida em igualdade de proposições por `propext`.

## 5. Ficha de R4: A como conclusão e composição com B

- **Declaração:** `TheoLib.Prolegomena.scriptural_affirmations_are_divine_of_biblical_inspiration`, no módulo da ponte.
- **Objeto:** todas as afirmações que `S` marca no domínio fornecido.
- **Hipóteses:** inspiração bíblica, mediação interpretativa, representação de cada afirmação, equivalência semântica e transporte de atribuição.
- **Conclusão:** a `ScripturalAffirmationsAreDivine S D` já existente.
- **Inferência:** construir `toDivine` com R3. A não é campo da origem, representação ou premissa integrada.
- **Limites:** a lei não autentica `S`, `D` ou o catálogo real de textos. Não determina toda a produção histórica ou o que está fora do domínio representado.

Os controles produzem também B pela ponte bíblica anterior, com Tito 1:2, sua origem e suas ligações separadas, para o **mesmo S e D**. Com A e B derivadas, aplicam as APIs antigas de veracidade escriturística, verdade selecionada e incompatibilidade. Não foi criado outro teorema público para repetir essa composição.

A verdade do que a Escritura efetivamente afirma é o efeito aprovado de A+B sob as ligações fiéis. Não é ocultado nem identificado automaticamente com todas as qualificações técnicas de inerrância, originais, transmissão, traduções ou interpretação dos perfis BFM/AG.

## 6. Controles e auditorias

Arquivo: [BiblicalAuthorship.lean](../../tests/BiblicalAuthorship.lean). Os modelos inadequados são sintéticos, não afirmações de erros divinos ou de autores reais.

| Controle | Teoremas e testemunhas |
|---|---|
| Cadastro e premissa | `attributed`, `exposed`, `inspiration_missing` |
| Positivo não vazio e natureza humana | `human`, `substantive`, `inspiration`, `mediation`, `represented`, `semantic`, `transport` |
| Participação formal e resultados | `witness`, `human_nature_exposed`, `selected`, `integrated_A`, `conditional_writer_exists` |
| PB-A1 indispensável | `inspiration_missing`, `mediation_without_inspiration`, `no_communication_transport`, `small_represented`, `small_semantic`, `denied_not_A` |
| Mediação e seus componentes indispensáveis | `missing_component`, `human_indispensable`, `contribution_indispensable`, `communication_indispensable`, com as demais condições preservadas pelos controles pequenos |
| Pessoa conjunta | `split_people`, `split_mediation_missing`, `split_inspiration`, `split_representation`, `split_semantic`, `split_transport` |
| Texto e conteúdo conjuntos | `split_texts`, `outside_not_inspired`, `separated_inspiration`, `separated_mediation`, `separated_semantic`, `separated_transport`; `split_contents`, `content_inspiration`, `content_mediation`, `content_semantic`, `content_transport` |
| Representação indispensável | `representation_missing`, `enlarged_not_A`, com origem, semântica e transporte válidos |
| Semântica indispensável | `mismatch_representation`, `mismatch_transport`, `meaning_missing`, `mismatch_not_A` |
| Transporte indispensável | `small_inspiration`, `small_mediation`, `small_represented`, `small_semantic`, `transport_missing`, `denied_not_A` |
| A distinta de B | `A_without_B`, `false_B_missing`; `enlarged_B`, `B_not_A` |
| A e B derivadas para o mesmo alvo | `integrated_A`, `truthPremise`, `biblical_B`, `scriptural_truth`, `pilot_applied`, `pilot_incompatibility` |
| Relato/endosso e interpretação não automática | `report_not_endorsement`, `false_quote_misclassification`, `meaning_missing` |
| Autoria não exclusiva ou única | `multiple_mediation`, `multiple_transport`, `multiple_A`, `multiple_not_unique`, `no_single_writer` |
| Conhecimento, divindade e classificações separados | `human_not_divine_or_knowing`, `classifications_can_overlap` |
| Vacuidade, existência e completude | `silent_A`, `silent_no_writers`, `empty_A`, `empty_no_existence`; `no_complete_domain`, `wider_A`, `unrepresented_communication` |
| Universos independentes | `independent_universes`: ontologia em `Type 0`, textos em `Type 1`, conteúdos em `Type 2`, afirmações alvo em `Type 3` |

Os 82 teoremas de controle e os quatro resultados públicos têm 86 auditorias por `#guard_msgs`/`#print axioms`, exigindo ausência de axiomas. Não foi criada função global de seleção de autores. Dados, mediação e representação foram inspecionados para preservar a separação entre premissas de origem, A alvo e B.

## 7. Fronteiras e compatibilidade

Os testes isolados [da origem](../../tests/InspirationScriptureImports.lean) e [da ponte](../../tests/BiblicalAuthorshipImports.lean) conferem exposições e ausências. A origem importa ontologia e núcleo escriturístico. A ponte importa origem e piloto, sem conhecimento, contextos com nomes, rota de B, perfis, exemplos ou legado.

As fronteiras anteriores do piloto e da origem de B foram ampliadas para confirmar a ausência da nova rota de A. As verificações antigas da ponte de B, inclusive a ausência de dependência ontológica, foram preservadas. Agregadores, `PublicImports` e `BasicImports` expõem a API nova; núcleo escriturístico e vocabulário neutro de conhecimento permanecem sem premissas importadas automaticamente.

Os três testes novos foram acrescentados ao workflow, preservando filtros e todos os passos anteriores. Não houve alteração das assinaturas ou dos campos da API antiga.

## 8. Validação local

Validação concluída no WSL Ubuntu, registrada em 14/12/2026:

- `lake build --wfail TheoLib theolib`: 179 tarefas, sem avisos.
- Os três arquivos novos passaram; o teste semântico final verifica 82 teoremas de controle e 86 auditorias sem dependência de axiomas.
- Todos os testes foram executados com `lake env lean -DwarningAsError=true`: 44 arquivos ao todo, incluindo os 41 anteriores. As duas fronteiras novas passaram e permaneceram inalteradas; após completar os contramodelos, foram executados o teste semântico final e os 41 anteriores.
- A demonstração existente executou com sucesso.
- Conferidos links/seções e referências locais, formatação inclusive dos arquivos novos, inclusão única dos 44 testes no workflow e `git diff --check`. Inspecionados os novos módulos para ausência de axiomas globais, instâncias de premissas, `sorry` e A/B alvo ocultas.

Os três arquivos novos passaram inicialmente. O contramodelo adicional de comunicação fora do domínio necessitou corrigir a ordem dos subobjetivos da prova, usando argumentos explícitos para mediação e transporte; em seguida o teste semântico final e a regressão passaram. Os módulos de produção não mudaram após o build, que não foi repetido. Sem nova consulta primária, commit, push ou consulta ao GitHub/CI neste incremento.

## 9. Limites preservados

A inspiração bíblica e a mediação sistemática são premissas distintas fornecidas. A prova verifica sua composição com as ligações interpretativas, sem demonstrar exegese ou inspiração a partir de pressupostos neutros. A existência humana é condicional no modelo, sem autenticação histórica, ditado mecânico ou exclusividade de autor.

A formulação ampla não elimina a necessidade de fundamentar endosso e gênero; não permite excluir arbitrariamente passagens difíceis nem endossar toda citação. Não produz conhecimento ou novas leis cristológicas por classificar uma pessoa como humana. A+B conserva o efeito assertivo registrado e seus limites de domínio; não completa as investigações de cânon, versões e inerrância técnica. A sexta etapa continua em andamento.
