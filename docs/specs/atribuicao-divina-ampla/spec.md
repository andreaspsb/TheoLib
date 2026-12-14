# Contrato aprovado: atribuição divina ampla com participação humana

Data: 13 de dezembro de 2026.

**Estado:** o usuário aprovou a candidata, quatro leituras bíblicas, seis pontes e usos delimitados, com os limites e o efeito de A+B da [consolidação](../../prolegomenos/consolidacao-atribuicao-divina-ampla.md), registrando a formulação como compartilhada. Autorizou o desenho, explicitando a participação humana. O usuário aprovou posteriormente este contrato, incluindo representação, API, quantificação e controles, e autorizou a implementação. Implementação e controles concluídos, com [fichas e validação](../../prolegomenos/atribuicao-divina-ampla-resultados.md) registradas em 14/12/2026: build de 179 tarefas, 44 arquivos de testes, demonstração e 86 auditorias sem dependência de axiomas, com avisos Lean tratados como erros. Sem consulta ao GitHub.

## 1. Objetivo e decisões propostas

Representar a formulação **“O que as Escrituras efetivamente afirmam é comunicado por Deus por meio de autores humanos”**, derivando a A existente e expondo uma testemunha humana para cada afirmação coberta pela ponte.

O caminho proposto é: **premissa bíblica de inspiração + mediação humana interpretativa + correspondência de afirmações + fidelidade de significado + transporte de atribuição → A**. B permanece separada. Os resultados não serão apresentados como prova neutra da inspiração ou da interpretação bíblica.

| ID | Requisito |
|---|---|
| AA1 | Reutilizar `ScripturalAffirmationsAreDivine S D`; não criar outra lei alvo equivalente |
| AA2 | Distinguir texto escrito, conteúdo endossado e afirmação alvo; ocorrência textual não será endosso |
| AA3 | Assumir nominalmente a leitura de PB-A1 sobre inspiração; nomear separadamente a ponte sistemática de mediação |
| AA4 | Exigir mesma pessoa com natureza humana, participação na produção do mesmo texto e mediação divina do mesmo conteúdo |
| AA5 | Expor essa testemunha em resultado público, sem `Classical.choice` ou seleção global de autores |
| AA6 | Justificar a ligação e o significado de cada afirmação alvo; A não será campo oculto dos dados |
| AA7 | Preservar A/B, modelos, perfis e APIs; demonstrar a composição com B pela API antiga |

A decisão proposta é incluir participação humana no raciocínio formal, usando a ontologia existente. Será uma representação mínima e relacional de mediação, sem teoria completa de composição, estilo, ditado, redação, tradução ou identidade histórica dos autores. A posse e a classificação humana são condições do modelo, não autenticação biográfica.

## 2. Arquivos e dependências

| Módulo novo | Conteúdo e importações diretas |
|---|---|
| `TheoLib/Scripture/Inspiration.lean` | Contexto de textos/conteúdos, PB-A1, premissa bíblica e premissa interpretativa de mediação; importar `TheoLib.Core.Ontology` e `TheoLib.Core.Scripture` |
| `TheoLib/Prolegomena/BiblicalAuthorship.lean` | Correspondência, testemunha humana, atribuição selecionada e ponte até A; importar o módulo novo acima e `TheoLib.Prolegomena.Scripture` |

Reexportar nas entradas `TheoLib/Scripture.lean` e `TheoLib/Prolegomena.lean`; raiz e `Basic` continuarão expondo os agregadores. Não alterar campos ou assinaturas de `Ontology`, `Ontology.HasHumanNature`, `ScriptureModel`, A, B e resultados existentes.

Não criar um tipo primitivo de pessoa humana ou exigir natureza disjunta de toda natureza divina. `Ontology.HasHumanNature p` já significa que há natureza possuída e classificada humana. Preservar as possibilidades e os limites do núcleo.

O módulo de origem não importará Prolegômenos/ponte. A ponte não importará conhecimento, contextos trinitários/cristológicos, ponte de B, perfis, exemplos ou legado. O piloto e a rota de B isolados não passarão a depender da nova rota de A. Sem `axiom`, `sorry` ou instâncias globais que forneçam as novas leis.

## 3. Contexto de origem e leituras efetivamente usadas

Namespace `TheoLib.Scripture.Inspiration`:

```lean
universe u v w

structure ScripturalAuthorshipContext (O : Ontology.{u}) where
  Text : Type v
  Content : Type w
  isScripture : Text → Prop
  inspired : Text → Prop
  asserts : Text → Content → Prop
  meaning : Content → Prop
  contributed : O.Person → Text → Prop
  communicatesThrough : O.Person → Text → Content → Prop

inductive Claim where
  | scriptureInspiredSecondTim316
```

Interpretação dos campos:

- `Text` fornece unidades de texto escrito, sem pressupor que correspondam a um livro inteiro, autógrafo ou catálogo completo.
- `asserts t f` é julgamento fornecido de endosso do conteúdo pelo texto; não é uma relação de ocorrência ou de mera citação.
- `contributed p t` registra participação da pessoa na produção escrita de `t`, sem exigir autoria única ou redação de toda palavra por uma só pessoa.
- `communicatesThrough p t f` registra comunicação divina de `f` por meio dessa pessoa nesse texto. É dado livre, não conclusão automática do nome do campo.
- `meaning` fornece interpretação dos conteúdos; nenhum conteúdo é verdadeiro por construção.

Definir `scripture C : ScriptureModel`, com o identificador de PB-A1 atribuído à Escritura e significado:

```text
∀ text, C.isScripture text → C.inspired text
```

Atribuir o identificador pode ser `True`, como nos cadastros anteriores; seu significado não será `True` constante. Definir:

```lean
structure BiblicalScriptureInspiration {O : Ontology.{u}}
    (C : ScripturalAuthorshipContext.{u, v, w} O) : Prop where
  secondTim316 : (scripture C).meaning .scriptureInspiredSecondTim316

structure InspiredHumanMediation {O : Ontology.{u}}
    (C : ScripturalAuthorshipContext.{u, v, w} O) : Prop where
  mediates : ∀ text, C.isScripture text → C.inspired text →
    ∀ content, C.asserts text content →
      ∃ person, O.HasHumanNature person ∧ C.contributed person text ∧
        C.communicatesThrough person text content
```

**As duas premissas são distintas.** A primeira assume a leitura bíblica nominal de inspiração. A segunda é a ponte interpretativa sistemática de inspiração para comunicação por pessoa humana, restrita a textos escriturísticos e aos conteúdos por eles efetivamente endossados. Não se alega deduzir a segunda de PB-A1 ou do núcleo neutro.

A estrutura de mediação não menciona `S`, `D` ou A alvo; é uma condição substancial da origem. Sua generalidade não será escondida numa definição de inspirado. A testemunha é existencial em `Prop`; não se extrairá sem necessidade uma função global que selecione autores para todo conteúdo.

### Papéis das quatro leituras aprovadas

| Leitura | Uso neste primeiro incremento | Limite |
|---|---|---|
| PB-A1 — 2Timóteo 3:16 em 14–17, NAA 2017 | Premissa bíblica cadastrada sobre inspiração do domínio escriturístico fornecido | Não identifica sozinho cânon completo, autenticidade textual ou cada ato assertivo |
| PB-A2 — 2Pedro 1:20–21 em 16–21 | Apoio documental da mediação humana/divina; a extensão do domínio profético para a ponte geral é assumida expressamente em `InspiredHumanMediation` | Não cadastrar essa generalização como se fosse o quantificador literal do trecho |
| PB-A3 — Atos 4:25–26 em 23–31 | Apoio concreto à mesma mediação, com o testemunho litúrgico e Davi nos papéis delimitados da consolidação | Não generalizar um caso, provar autoria do Saltério ou declarar uso de uma premissa particular de Davi que o resultado não recebe |
| PB-A4 — Mateus 22:31–32 em 29–32 | Apoio documental à atribuição de leitura escriturística como comunicação divina, na justificação interpretativa do transporte | Não apresentar um caso particular como lei universal ou dependência formal independente de toda aplicação |

O cadastro Lean inicial conterá somente PB-A1. As outras três leituras aprovadas conservam seus papéis documentais na ponte interpretativa, sem quatro versões iguais de uma lei universal. As fichas declararão esse alcance: kernel depende de PB-A1, da mediação sistemática e das ligações fornecidas; não de quatro hipóteses bíblicas independentes. Esse é um recorte operacional proposto, não revogação das leituras aprovadas.

### Resultado público 1 — exposição da inspiração assumida

`biblical_scripture_inspiration_holds C hInspiration`

- Hipótese: `hInspiration : BiblicalScriptureInspiration C`.
- Conclusão: `(scripture C).meaning .scriptureInspiredSecondTim316`.
- Método: projetar `secondTim316`.
- Não demonstra exegese ou fornece mediação humana por si.

## 4. Correspondência alvo e condições de ligação

No módulo da ponte, namespace `TheoLib.Prolegomena`:

```lean
universe u v w x

structure ScripturalAuthorshipRepresentation {O : Ontology.{u}}
    (C : TheoLib.Scripture.Inspiration.ScripturalAuthorshipContext.{u, v, w} O)
    (S : ScriptureModel.{x}) where
  represents : S.Claim → C.Text → C.Content → Prop
```

Para `D : DivineAffirmationModel S` e `R` acima, fornecer separadamente:

```text
hRepresentation : ∀ c, S.affirmed c →
  ∃ text content, C.isScripture text ∧ C.asserts text content ∧
    R.represents c text content

hMeaning : ∀ c text content, R.represents c text content →
  (C.meaning content ↔ S.meaning c)

hTransport : ∀ c text content person,
  R.represents c text content →
  (C.meaning content ↔ S.meaning c) →
  O.HasHumanNature person → C.contributed person text →
  C.communicatesThrough person text content → D.affirms c
```

A correspondência abrange toda afirmação marcada por `S`, não só as previamente verdadeiras ou já atribuídas a Deus. Texto, conteúdo e pessoa são as mesmas testemunhas em cada passo. Não aceitar existência separada de um texto escriturístico e de um conteúdo endossado por outro texto, ou pessoas distintas para os três componentes da mediação.

`hMeaning` propõe equivalência de interpretação, sem afirmar que qualquer lado seja verdadeiro e sem convertê-la em igualdade via `propext`. Seu uso é efetivo: `hTransport` requer essa adequação semântica para transportar atribuição divina. O transporte não é uma lei sobre todas as afirmações alvo sem fundamento; é condicionado à origem, ao mesmo mediador humano e à correspondência de significado.

A primeira direção de atribuição é de `S` para origem escriturística; depois, comunicação divina nessa origem segue para `D`. A não será recebida como campo de `R`, da premissa bíblica ou da mediação. Não redefinir `D.affirms` como a conclusão desejada nas declarações de produção.

## 5. Testemunha humana e resultados até A

### Resultado público 2 — participação humana da afirmação selecionada

`human_mediation_of_scriptural_claim C S R hInspiration hMediation hRepresentation c hc`

- `hMediation : InspiredHumanMediation C`; `hc : S.affirmed c`.
- Conclusão:

```text
∃ text content person,
  C.isScripture text ∧ C.asserts text content ∧ R.represents c text content ∧
  O.HasHumanNature person ∧ C.contributed person text ∧
  C.communicatesThrough person text content
```

- Método: obter texto/conteúdo pela representação, aplicar R1 para inspiração e a premissa interpretativa para o mediador.
- Não depende de B, de `D`, de verdade do conteúdo ou do transporte ao alvo. A adequação do significado alvo será fornecida no passo seguinte.
- `HasHumanNature` permite expor também uma natureza possuída e classificada humana, sem criar novo vocabulário de humanidade.

A existência do mediador é uma conclusão **sob as premissas e `hc`**. Sem afirmações no domínio, não se produzirá existência de autores. Esse resultado assegura a participação no modelo, sem autenticar pessoas históricas, determinar seu nome ou demonstrar mecanismo de escrita.

### Resultado público 3 — atribuição divina selecionada

`scriptural_claim_is_divine_of_biblical_inspiration C S D R hInspiration hMediation hRepresentation hMeaning hTransport c hc`

- Hipóteses: as premissas de origem e as ligações das seções 3–4.
- Conclusão: `D.affirms c`.
- Método: extrair as testemunhas conjuntas de R2, obter a equivalência semântica e aplicar `hTransport` à mesma pessoa/texto/conteúdo.
- Não assume B ou A alvo, nem prova verdade do conteúdo só por essa rota.

### Resultado público 4 — ponte integrada para a A existente

`scriptural_affirmations_are_divine_of_biblical_inspiration C S D R hInspiration hMediation hRepresentation hMeaning hTransport`

- Conclusão: `ScripturalAffirmationsAreDivine S D`.
- Método: construir `toDivine` por R3 para cada afirmação marcada em `S`.
- A é produzida, não recebida explicitamente ou disfarçada nos dados. A mediação humana participa efetivamente da prova pelo resultado existencial e pelo transporte.

Sob B fornecida separadamente, aplicar os resultados antigos `scripture_truthfulness_of_divine_affirmations` e `scriptural_claim_holds`. Os controles deverão também compor a A nova com B **produzida pela ponte bíblica já existente**, para o mesmo `S` e `D`, com suas próprias fontes e ligações. Não criar um quinto resultado público apenas para repetir a composição.

Essa composição exprime o efeito aprovado de A+B: verdade do que o modelo representa fielmente como afirmado pela Escritura. Não esgota inerrância técnica, originais, traduções, autenticidade ou gêneros. As duas rotas não serão identificadas apenas por nomes; suas relações com o mesmo alvo devem ser verificadas.

## 6. Controles semânticos exigidos

Criar `tests/BiblicalAuthorship.lean`. Todos os modelos são sintéticos e construtivos, com testemunhas explícitas; não imputam erros a Deus, à Escritura ou a autores reais.

| Controle | Exigência |
|---|---|
| Cadastro e premissa | Atribuição de PB-A1 disponível sem inspiração automática; R1 expõe premissa fornecida. Preservar os papéis documentais distintos das outras três leituras |
| Positivo não vazio | Ao menos dois conteúdos verdadeiros distintos, candidato falso, dois textos e dois mediadores humanos distintos no exemplo; posse e classificação humana demonstradas |
| Participação efetiva | R2 produz testemunha da mesma pessoa humana que contribui no texto e por quem Deus comunica o mesmo conteúdo; expor sua natureza humana a partir de `HasHumanNature` |
| Aplicação e integração | Aplicar R3 e R4 separadamente; depois usar A pelo piloto. A não exige B para ser produzida |
| PB-A1 indispensável | Texto classificado escriturístico mas não inspirado: mediação só sob inspiração e demais ligações podem valer, enquanto A falha; refutar premissa bíblica |
| Mediação indispensável | Origem inspirada e representação/semântica válidas, mas não há mediador adequado; transporte condicionado pode valer e A falhar; refutar mediação |
| Cada componente humano | Em variantes, preservar os demais componentes e retirar natureza humana, contribuição na escrita ou comunicação pelo mesmo indivíduo; testemunhas enfraquecidas não fornecem a mediação completa ou A |
| Pessoa conjunta | Existem separadamente pessoa humana, contribuinte e mediador da comunicação, sem a mesma pessoa satisfazer a conjunção; não inferir o resultado |
| Texto/conteúdo conjuntos | Existências separadas de texto escriturístico, conteúdo endossado e correspondência não fornecem testemunha conjunta; não transportar inspiração de outro texto |
| Representação indispensável | Alvo adiciona afirmação sem fonte escriturística endossada correspondente; premissas de origem, semântica e transporte preservadas, mas representação e A falham |
| Semântica indispensável | Origem e alvo têm significados incompatíveis; demais condições e transporte condicionado à equivalência valem, mas sem `hMeaning` A pode falhar |
| Transporte indispensável | Origem, mediação, representação e significado adequados, mas `D` não atribui a afirmação; transporte e A falham |
| A não é B | Ponte para A válida pode coexistir com candidato falso afirmado em origem e alvo de significado equivalente, sem B; não concluir verdade só da inspiração/atribuição formal |
| B não é A | B derivada pela rota anterior pode valer, enquanto `S` acrescenta conteúdo não atribuído por `D`; refutar A e a veracidade escriturística global nesse modelo |
| A+B integrada | Produzir A nova e B pela ponte bíblica anterior para o mesmo `S`/`D`; usar APIs antigas de veracidade, verdade selecionada e incompatibilidade |
| Relato e endosso | Um quadro narrativo pode ser endossado e o conteúdo falso citado não; ocorrência textual isolada não satisfaz representação qualificada. Classificar equivocadamente a citação como ensino pode fazer a ligação falhar |
| Sem interpretação infalível | Os dados não autenticam rótulos escriturísticos ou de comunicação; ligações semânticas erradas não são corrigidas por nomeação. Preservar limites documentais de 1Coríntios 7, sem classificação automática de cada verso |
| Autoria não exclusiva | Exemplo com dois escritores distintos e possibilidade de contribuição múltipla, sem exigir autor único por texto/conteúdo ou mesma pessoa para todos os textos |
| Conhecimento e índices separados | Não deduzir conhecimento, divindade do escritor ou disjunção global de naturezas da participação humana; não criar transferência automática a índices cristológicos |
| Vacuidade e existência | Domínios vazios ou ausência de conteúdos endossados não fornecem existência de escritores. Com afirmação e todas as premissas, R2 fornece existência condicional; não certificar identidade histórica |
| Sem completude global | A regula o domínio fornecido; não obriga que todo texto, toda verdade ou toda comunicação divina seja representada em `S` |
| Universos independentes | Instanciar ontologia em `Type 0`, textos de origem em `Type 1`, conteúdos em `Type 2` e identificadores alvo em `Type 3` |

Auditar os quatro resultados públicos e todos os teoremas de controle com `#guard_msgs`/`#print axioms`, exigindo ausência de axiomas, inclusive `sorryAx`, `Classical.choice`, `propext` e `Quot.sound`. Não substituir contramodelos por falha de tática. Inspecionar dados e assinaturas para ausência de A/B alvo escondidas e de verdade por construção.

Os controles sobre natureza humana não introduzem novas leis do núcleo. A coexistência formal de classificações não é decisão de cristologia; participação no modelo não é uma prova de existência ou identidade dos autores reais. Controles de relato não autorizam excluir seletivamente passagens difíceis sem fundamentar o classificador.

## 7. Fronteiras, compatibilidade e workflow

Criar, além do teste semântico:

- `tests/InspirationScriptureImports.lean`: importar só origem; confirmar ontologia, `HasHumanNature`, contexto, premissas e R1; ausência de Prolegômenos/A/B, ponte alvo, conhecimento, contextos com nomes, perfis, exemplos e legado.
- `tests/BiblicalAuthorshipImports.lean`: importar só ponte nova; confirmar resultados e A/B existentes do piloto; ausência da rota bíblica de B, conhecimento, contextos com nomes, perfis, exemplos e legado.

Ampliar o teste existente `DivineTruthfulnessPilotImports` para confirmar que o piloto não importa a nova origem/ponte. Ampliar `DivineTruthfulnessScriptureImports` para manter a rota de origem de B isolada da nova dependência ontológica. Os controles antigos de fronteiras da ponte de B continuarão passando sem mudar seus resultados esperados.

Atualizar `PublicImports`, `BasicImports` e controles do núcleo escriturístico/vocabulário de conhecimento para exposições ou ausências pertinentes. Adicionar os três arquivos novos ao workflow, preservando todos os passos e filtros anteriores. Há 41 arquivos de testes neste desenho; a implementação proposta terá 44, sem reduzir a cobertura à contagem.

## 8. Fichas, validação e aceite

Criar `docs/prolegomenos/atribuicao-divina-ampla-resultados.md`, com enunciados, fonte/edição/contexto, leitura aprovada, premissa bíblica versus interpretativa, objetos, hipóteses efetivas, inferência e limites de cada resultado. Mapear controles e distinguir participação humana verificada no modelo de autenticação histórica ou teoria completa de produção textual.

A ficha da ponte deverá dizer que o cadastro formal usa PB-A1 e que a mediação é premissa sistemática fornecida, apoiada documentalmente pelas outras leituras nos papéis delimitados. Registrar o uso do mesmo alvo na composição com B e o efeito dessa composição sobre verdade, sem equiparação automática com os perfis técnicos de inerrância.

Após aprovação do contrato e implementação, validar no WSL:

- `lake build --wfail TheoLib theolib`.
- Todos os `tests/*.lean` com `lake env lean -DwarningAsError=true`, incluindo contramodelos, auditorias e fronteiras.
- Demonstração existente, links/referências alterados e `git diff --check`, incluindo arquivos novos.

O aceite exige os quatro resultados, testemunhas humanas efetivas, condições sobre as mesmas pessoas/textos/conteúdos, universos independentes e composição com B, com todas as APIs anteriores e controles preservados. Sem avisos Lean ou axiomas nas provas auditadas; não repetir validações bem-sucedidas sem mudança ou incerteza relevante.

Este contrato recebeu aprovação própria e foi implementado, reaproveitando as fontes aprovadas. Os quatro resultados, testemunhas humanas, contramodelos, fronteiras, composição com B e universos independentes foram validados. As fichas registram build de 179 tarefas, 44 testes, demonstração e 86 auditorias sem axiomas, com avisos como erros; referências e diff conferidos. Sem nova consulta primária, commit, push ou consulta ao GitHub. A sexta etapa permanece em andamento.
