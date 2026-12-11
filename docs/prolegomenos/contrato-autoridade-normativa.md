# Contrato aprovado: autoridade normativa da Escritura em C1

Data: 10 de dezembro de 2026.

**Estado:** recorte operacional aprovado pelo usuário, implementado e validado localmente em 10/12/2026, sem consultar o GitHub. Esta entrega integra a sexta etapa, conforme a [revisão de Escritura e fundamentos](revisao-escritura-fundamentos.md) e o [plano](../plano-longo-prazo.md#6-desenvolver-o-conteúdo-teológico-dos-módulos-atuais). As [fichas dos resultados](autoridade-normativa-resultados.md) documentam as oito declarações públicas. Nenhum módulo legado foi alterado para implementar este contrato.

## 1. Formulação recebida e recorte

> As Escrituras do Antigo e do Novo Testamento constituem norma para a fé e o ensino cristãos.

Essa é a redação de C1 na [revisão aprovada](../fundamentos/revisao-nucleo-comum.md#c1--autoridade-das-escrituras). Este contrato estabelece um primeiro recorte operacional: como uma afirmação atribuída à Escritura fundamenta exigência de acolhimento ou proibição de endosso de um ensinamento que está no âmbito da fé e do ensino cristãos.

O recorte distingue:

- A afirmação que um modelo atribui à Escritura.
- A interpretação que relaciona um ensinamento a essa afirmação.
- A exigência normativa resultante.
- A posição efetivamente adotada por uma pessoa, comunidade ou avaliação representada no exemplo.
- A prova do significado proposicional, quando houver hipóteses de veracidade e alinhamento suficientes.

A aplicação ao Antigo e ao Novo Testamento exige documentar que o modelo e as interpretações fornecidos representam as fontes pertinentes. O contrato não fixa uma lista de livros, uma tradução global ou um algoritmo exegético. Um modelo artificial servirá para controlar a lógica; sua existência não demonstra que o modelo representa corretamente a Bíblia real.

## 2. Fundamentação documental do recorte

Os trechos foram conferidos diretamente em 10/12/2026 durante o desenho do contrato. As sínteses são paráfrases. A aprovação documental de C1 já foi fundamentada nessas famílias; as duas regras formais abaixo constituem uma escolha interpretativa adicional, cujo recorte foi aprovado pelo usuário antes da implementação.

| Família e fonte aprovada | Apoio ao papel normativo | Limite conservado |
|---|---|---|
| Luterana: [Fórmula de Concórdia, Epítome, Regra e Norma, §§1–2][L] | As Escrituras são critério de avaliação de doutrinas e mestres; outros escritos lhes são submetidos | O contrato não formaliza toda a teoria de autoridade ou recepção das confissões |
| Reformada/presbiteriana: [Westminster, edição OPC, I.10][R] | Controvérsias e doutrinas são submetidas ao juízo do Espírito falando na Escritura | A redação não vira uma premissa global que resolva automaticamente cada controvérsia |
| Anglicana: [Trinta e Nove Artigos, edição Church of England, XX][A] | A atividade normativa e interpretativa da Igreja está sujeita à Palavra escrita | O primeiro contrato não representa todos os poderes e limites da Igreja |
| Batista: [Baptist Faith and Message 2000, publicação SBC, I][B] | A Escritura é o padrão para avaliar conduta, credos e opiniões religiosas | Os enunciados adicionais sobre inspiração e verdade da mesma seção não são incorporados por esse motivo |
| Wesleyana/metodista: [Confissão EUB, edição UMC identificada como 2016, IV][M] | A Bíblia é recebida como regra e guia para fé e prática | O alcance relativo à salvação e os critérios para artigos de fé exigem tratamento próprio |
| Pentecostal trinitária: [Constituição das Assemblies of God de 2025, art. V, introdução e §1, p. impressa 9/PDF 11][P] | A Bíblia é apresentada como regra de fé e conduta | Suficiência, inspiração verbal e infalibilidade não são tomadas como definições equivalentes de normatividade |

Os limites completos de C1, inclusive os Artigos anglicanos VI e os documentos metodistas já examinados, permanecem na revisão aprovada. Este recorte não institui uma norma documental única para as seis famílias nem acrescenta exclusividade de autoridade a todas as formulações apenas porque algumas fontes usam termos mais fortes.

## 3. Escolha arquitetural aprovada

| Alternativa | Benefício | Limite | Encaminhamento |
|---|---|---|---|
| Separar ensinamentos, política normativa e hipótese de autoridade | Explicita o que a norma exige acolher ou proíbe endossar, preservando a diferença entre dever, prática e verdade | Exige vínculos interpretativos e premissas fornecidos explicitamente | Aprovada e implementada |
| Representar apenas proibição do que contraria uma afirmação | Oferece um controle negativo pequeno | Deixa sem representação a força positiva de receber um ensinamento atribuído à norma | Possível recorte mais fraco, não recomendado como entrega completa deste contrato |
| Definir autoridade como `S.affirmed c → S.meaning c` ou como sinônimo de afirmação | Reutiliza uma assinatura curta | Confunde normatividade com o problema de veracidade já separado no piloto, ou repete a tautologia histórica | Rejeitada |

São usados dados de modelos e registros de hipóteses em `Prop`, sem axiomas globais ou instâncias que imponham a autoridade a qualquer interpretação arbitrária. O módulo de veracidade conserva seu significado e contratos.

## 4. Dados e vínculos interpretativos

Reutilizar `S : ScriptureModel`, com `S.Claim`, `S.meaning` e `S.affirmed` inalterados. `TeachingContext S` fornece os seguintes campos:

| Campo proposto | Significado |
|---|---|
| `Teaching : Type v` | Identificadores dos ensinamentos candidatos considerados no contexto |
| `meaning : Teaching → Prop` | Significado formal de cada ensinamento |
| `inScope : Teaching → Prop` | O ensinamento está no recorte de fé e ensino cristãos que será avaliado |
| `expresses : Teaching → S.Claim → Prop` | Vínculo interpretativo explícito: o ensinamento apresenta afirmativamente o conteúdo daquela afirmação |
| `denies : Teaching → S.Claim → Prop` | Vínculo interpretativo explícito: o ensinamento nega o conteúdo daquela afirmação |

Os identificadores de ensinamentos e de afirmações são domínios distintos, com universos independentes. Isso permite avaliar uma formulação humana sem declará-la automaticamente uma afirmação escriturística.

Os vínculos são fornecidos e justificados na documentação do exemplo. Não serão definidos apenas por igualdade ou equivalência lógica dos valores em `Prop`: uma equivalência demonstrável não fornece, sozinha, proveniência textual ou identidade de sentido exegético.

Quando for necessário demonstrar o significado de um ensinamento, exigir adicionalmente uma prova de alinhamento semântico apropriada, como `T.meaning t ↔ S.meaning c`, e as hipóteses de veracidade utilizadas. Essa prova não será inferida automaticamente do nome `expresses`. A verificação proposicional e a fidelidade interpretativa permanecem distinguíveis.

## 5. Exigências normativas e hipótese C1

`TeachingNorm T` fornece dois campos de dados:

- `requiresEndorsement : T.Teaching → Prop`: há uma exigência normativa de acolher a proposição ensinada no contexto de fé e ensino.
- `forbidsEndorsement : T.Teaching → Prop`: há uma proibição normativa de endossá-la como conteúdo de fé ou ensino nesse contexto.

Esses campos não são a aceitação efetiva de alguém, a verdade da proposição ou sua ocorrência em uma pregação. A regra negativa trata não admissão como conteúdo de fé ou ensino; não exige representar um ato explícito de rejeição, censura ou disciplina. A primeira versão também não constitui uma teoria geral de obrigação ou uma regra que resolva automaticamente todos os casos possíveis.

`ScriptureNormativeAuthority S T N` é um registro de hipóteses com duas leis. Usando `c : S.Claim` e `t : T.Teaching`:

| Lei aprovada | Entradas exigidas | Saída |
|---|---|---|
| `requiresExpression` | `S.affirmed c`, `T.inScope t`, `T.expresses t c` | `N.requiresEndorsement t` |
| `forbidsDenial` | `S.affirmed c`, `T.inScope t`, `T.denies t c` | `N.forbidsEndorsement t` |

As duas leis são a interpretação operacional aprovada para este recorte de C1. Não resultam apenas de escolher o nome de uma estrutura. A aplicação fiel dos vínculos precisa ser justificada em cada exemplo.

O registro não fornece `ScriptureTruthfulness S`, autoria divina, A ou B do piloto, nem a conclusão `T.meaning t`. Também não obriga a rejeitar todo ensinamento sem vínculo escriturístico registrado: falta de apoio no modelo não é prova de negação ou proibição.

A primeira versão cobre expressão afirmativa e negação identificadas. Fechamento sob consequências, avaliação de todas as controvérsias, relações completas entre fontes de autoridade e critérios de suficiência exigiriam contratos adicionais.

## 6. Conformidade efetiva como hipótese separada

Uma posição observada será representada por um predicado fornecido `endorses : T.Teaching → Prop`. O contexto ou a documentação identificará a quem essa posição corresponde; não se assume que todas as igrejas ou pessoas ajam do mesmo modo.

A propriedade `ConformsToTeachingNorm T N endorses` estabelece que, para cada `t` no escopo, a posição acolhe o que a norma exige e não endossa o que ela proíbe. Isso significa fornecer as duas implicações `N.requiresEndorsement t → endorses t` e `N.forbidsEndorsement t → ¬ endorses t`. Essa propriedade também é uma hipótese explícita, sem instância automática. A conformidade deste recorte não exige representar ações adicionais de censura ou disciplina.

Ter uma norma não demonstra que ela foi seguida. Uma posição que endossa uma negação vedada pelo modelo poderá ser usada para refutar a alegação de conformidade, mantendo intacta a diferença entre norma e prática.

```mermaid
flowchart LR
  S["Afirmação e vínculo interpretativo"] -->|"C1 e escopo"| N["Exigência ou proibição normativa"]
  N -->|"Conformidade explícita"| E["Posição adotada"]
  S -->|"Veracidade e alinhamento explícitos"| V["Significado demonstrado"]
```

## 7. Quatro consequências públicas implementadas

| Resultado | Hipóteses utilizadas | Conclusão |
|---|---|---|
| `endorsement_required_of_scriptural_expression` | Autoridade normativa, afirmação escriturística, escopo e vínculo de expressão | Exigência de acolhimento |
| `endorsement_forbidden_of_scriptural_denial` | Autoridade normativa, afirmação escriturística, escopo e vínculo de negação | Proibição de endosso |
| `endorsed_of_scriptural_expression_of_conformity` | Hipóteses do primeiro resultado e conformidade da posição | A posição endossa o ensinamento |
| `not_endorsed_of_scriptural_denial_of_conformity` | Hipóteses do segundo resultado e conformidade da posição | A posição não endossa o ensinamento |

Os nomes foram preservados na implementação. Os dois últimos resultados exigem a prova adicional de conformidade; não a obtêm da própria autoridade.

O módulo não precisa acrescentar um teorema público de verdade apenas para repetir o piloto. Um controle poderá mostrar, separadamente, que `S.meaning c` e o alinhamento formal permitem obter `T.meaning t` usando as APIs existentes. A hipótese normativa não será incluída como dependência dessa prova se não for usada.

## 8. Relação com C1, veracidade e suficiência

| Noção | Estado no contrato |
|---|---|
| C1 documental | Formulação comum já aprovada, com suas fontes e limites preservados |
| Contexto e política normativa | Vocabulário aprovado e implementado para formalizar a avaliação de ensinamentos |
| Duas leis de autoridade | Tradução operacional aprovada; o código as recebe como hipóteses explícitas |
| Conformidade de uma posição | Hipótese adicional sobre a prática ou política representada, não um fato garantido por C1 |
| Veracidade | Contrato existente, independente da autoridade normativa; sua aceitação no piloto continua explícita |
| Suficiência, clareza e inerrância | Não são conclusões destas duas leis; mantêm suas análises e classificações próprias |

Nem a validade da norma nem o fato de uma posição seguir a norma produzirão automaticamente uma prova de qualquer proposição do modelo. Também não serão impostos um catálogo completo de dogmas, completude de toda interpretação ou exclusividade de todas as fontes de conhecimento.

## 9. Controles previstos

1. Modelo positivo habitado, com uma afirmação efetivamente atribuída à Escritura e vínculos justificados no exemplo, produzindo exigência de acolhimento e proibição de endosso para ensinamentos distintos.
2. Posição conforme à política, verificando os dois resultados sobre endosso efetivo.
3. Posição que desobedece a uma exigência, refutando conformidade sem confundir essa falha com ausência de norma.
4. Contramodelo da passagem automática de autoridade para veracidade: uma afirmação sintética de significado falso, com sua exigência normativa representada e sem `ScriptureTruthfulness` satisfeita. O exemplo não é atribuído à Bíblia real.
5. Contramodelo da passagem de verdade para autoridade: significados verdadeiros e prova de veracidade do modelo, mas política que viola uma das exigências propostas. Isso deve refutar a hipótese normativa correspondente.
6. Dois ensinamentos de valores proposicionais equivalentes, com apenas um vínculo interpretativo registrado, mostrando que a equivalência não preenche automaticamente `expresses` ou `denies`.
7. Ensinamento fora do escopo, mostrando que as regras não abrangem todo conteúdo humano apenas por estar no domínio de dados.
8. Ausência de vínculo, sem exigência automática de acolhimento nem proibição automática de endosso; não usar silêncio como negação.
9. Diferença entre fala citada e conteúdo ensinado, preservando o limite já documentado no piloto.
10. Controle de verdade com hipóteses explícitas de veracidade e alinhamento; nenhuma dessas hipóteses será disfarçada de consequência normativa.
11. Ausência de instâncias globais, isolamento do núcleo e do legado, auditorias de definições, assinaturas e dependências, e regressão dos dez arquivos atuais de testes.
12. Fichas de cada resultado com fonte, interpretação, escopo, hipóteses e limites; build e testes no WSL, com avisos tratados como erros. Incluir o novo teste no workflow, preservando os filtros de caminhos. O usuário poderá acompanhar a CI no VS Code, sem consulta automática ao GitHub.

Os exemplos deverão ser construídos com dados explícitos e provas das propriedades alegadas. Uma tentativa de prova que falhou não substituirá um contramodelo. A primeira entrega não alegará que formalizou a aplicação de C1 a todo o texto bíblico.

## 10. Organização e validação

- `TheoLib/Prolegomena/Authority.lean`: contexto, política, hipótese de autoridade, propriedade de conformidade e quatro consequências condicionais.
- `TheoLib/Prolegomena.lean`: reexportação do novo módulo ao lado do piloto existente.
- `tests/ScriptureAuthority.lean`: controles positivos, negativos e auditorias.
- [Fichas documentais próprias](autoridade-normativa-resultados.md), seguindo o padrão do piloto e dos perfis.

O módulo depende apenas de `TheoLib.Core.Scripture`, sem tornar o núcleo dependente do novo contrato nem alterar os significados de A e B. O legado permanece apenas como referência histórica.

**Decisão registrada:** o usuário aprovou o recorte operacional e autorizou sua implementação e os controles previstos, sem consultar o GitHub.

**Validação local concluída em 10/12/2026:** passaram o build de 70 tarefas da biblioteca e do executável, os onze arquivos de testes e a demonstração no WSL, com avisos tratados como erros. Os quinze controles novos e os quatro teoremas públicos passaram em dezenove asserções de ausência de axiomas. As verificações de importação confirmaram exposição pública, coexistência com o legado explícito e isolamento do núcleo. O workflow inclui o novo teste e conserva os filtros de caminhos. A CI remota não foi consultada; o usuário poderá acompanhar seu resultado no VS Code quando a alteração for publicada.

Essa validação cobre modelos sintéticos e consequências condicionais. A sexta etapa permanece em andamento; esta entrega não formaliza a aplicação de C1 a todo o texto bíblico ou os outros temas pendentes do inventário.

[L]: https://bookofconcord.org/epitome/rule-and-norm/
[R]: https://www.opc.org/wcf.html
[A]: https://www.churchofengland.org/liturgy/book-of-common-prayer/articles-religion
[B]: https://bfm.sbc.net/bfm2000/
[M]: https://www.umc.org/en/content/confession-of-faith
[P]: https://cdn1.acdn.io/sites/agorg/Constitution_Bylaws/2025/2025_AG_Constitution_and_Bylaws.pdf#page=11
