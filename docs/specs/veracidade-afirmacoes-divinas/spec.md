# Contrato aprovado: veracidade das afirmações divinas

Data: 13 de dezembro de 2026.

**Estado:** o usuário aprovou a formulação mínima, as três leituras bíblicas, seis pontes e usos complementares delimitados da [consolidação](../../teologia-propria/consolidacao-veracidade-afirmacoes-divinas.md), registrando a formulação como compartilhada. Autorizou o desenho conforme o encaminhamento recomendado. O usuário aprovou posteriormente este contrato, incluindo representação, API, quantificação operacional e controles, autorizando a implementação. Implementação e controles concluídos, com [fichas e validação](../../teologia-propria/veracidade-afirmacoes-resultados.md): build de 173 tarefas, 41 arquivos de testes, demonstração e 55 auditorias sem dependência de axiomas, com avisos Lean tratados como erros.

## 1. Objetivo e limites do incremento

Ligar a formulação compartilhada **“Tudo o que Deus afirma é verdadeiro”** à premissa B do piloto por uma premissa bíblica nomeada, correspondência explícita, justificação das atribuições alvo e preservação semântica.

A entrega futura deverá expor sua dependência bíblica, sem alegar demonstrar a veracidade de modo independente da leitura assumida. O recorte opera sobre asserções interpretadas; não é uma teoria completa de fala, intenção, cumprimento temporal de promessas ou impossibilidade modal de mentir.

| ID | Requisito |
|---|---|
| VA1 | Reutilizar `DivineTruthfulness S D`; não criar outra lei alvo equivalente sob novo nome |
| VA2 | Cadastrar PB-V1–PB-V3 com proveniências distintas e leitura mínima explícita |
| VA3 | Manter conteúdos, significados e atribuições como dados livres, sem lei de verdade global |
| VA4 | Justificar toda atribuição divina alvo com uma mesma testemunha divina de origem e semanticamente correspondente |
| VA5 | Produzir B como conclusão da ponte integrada, sem recebê-la disfarçadamente como campo de representação |
| VA6 | Conservar A separada e aplicar as APIs antigas para suas consequências escriturísticas |
| VA7 | Preservar conhecimento, índices pessoais/de natureza, interpretação, modalidades e perfis com seus alcances anteriores |

As fontes e suas leituras são reaproveitadas da revisão e da consolidação aprovadas, sem nova pesquisa primária. Os três complementos confessionais/autorais apoiam a interpretação compartilhada; não se tornam premissas adicionais ocultas da prova Lean.

## 2. Arquivos e fronteiras

| Arquivo novo | Conteúdo e importações diretas |
|---|---|
| `TheoLib/Scripture/DivineTruthfulness.lean` | Contexto de conteúdos de origem, três identificadores e premissa bíblica indexada; importar somente `TheoLib.Core.Scripture` |
| `TheoLib/Prolegomena/BiblicalDivineTruthfulness.lean` | Correspondência e transporte até a B existente; importar o módulo novo acima e `TheoLib.Prolegomena.Scripture` |

Adicionar reexportações em `TheoLib/Scripture.lean` e `TheoLib/Prolegomena.lean`; raiz e `Basic` continuarão expondo os agregadores. Não mudar campos, nomes, assinaturas ou hipóteses de `ScriptureModel`, `DivineAffirmationModel`, `ScripturalAffirmationsAreDivine`, `DivineTruthfulness`, `ScriptureTruthfulness` e das APIs anteriores.

Não acrescentar módulos de ontologia, conhecimento ou fala pessoal a esta rota. O cadastro de origem não importará Prolegômenos ou a ponte. O piloto isolado não passará a importar o novo cadastro/ponte. Nenhum módulo novo importará perfis, exemplos ou legado. Sem comandos `axiom`, `sorry` ou instâncias globais fornecendo as premissas.

A localização da ponte em Prolegômenos decorre de sua conclusão B, já disponível nesse domínio. Não se anuncia novo modelo geral de fala por pessoa/natureza ou fechamento trinitário. As aprovações desses índices para conhecimento não constituem hipóteses para outros predicados.

## 3. Dados e premissa bíblica indexada

Namespace `TheoLib.Scripture.DivineTruthfulness`:

```lean
universe u

structure DivineTruthfulnessContext where
  Content : Type u
  meaning : Content → Prop
  affirmedByGod : Content → Prop

inductive Claim where
  | truthfulnessNumbers2319
  | truthfulnessTitus12
  | truthfulnessHebrews618
```

Definir `scripture C : ScriptureModel`, com `Claim` como identificadores e cada identificador atribuído à Escritura. Cada significado será a **mesma consequência assertiva mínima**:

```text
∀ content, C.affirmedByGod content → C.meaning content
```

Não há significado constante `True`. A atribuição do identificador no cadastro, por sua vez, pode ser `True`: isso registra proveniência interpretada, não prova a verdade do significado. O predicado `C.affirmedByGod` é dado livre e não recebe a lei apenas por seu nome.

```lean
structure BiblicalDivineTruthfulness
    (C : DivineTruthfulnessContext.{u}) (claim : Claim) : Prop where
  holds : (scripture C).meaning claim
```

A indexação obriga cada aplicação a identificar a passagem cuja leitura assume. Ela evita armazenar três campos redundantes como se a prova precisasse de três leis independentes. As leituras mínimas são formalmente equivalentes neste primeiro recorte; os textos, contextos e suas forças integrais não são identificados. Não usar `propext` para transformar essa equivalência em igualdade de proposições.

| Identificador | Proveniência e leitura aprovada | Limite preservado |
|---|---|---|
| `truthfulnessNumbers2319` | PB-V1, NAA 2017, Números 23:19 em 16–24: testemunho do oráculo de Balaão, com atribuição narrativa em v. 16, sobre veracidade divina | Não validar toda fala de Balaão ou provar imutabilidade completa |
| `truthfulnessTitus12` | PB-V2, NAA 2017, Tito 1:2 em 1–4: caracterização do promissor, interpretada sistematicamente como apoio à verdade objetiva das asserções | Não formalizar toda a impossibilidade de mentir por uma implicação ordinária |
| `truthfulnessHebrews618` | PB-V3, NAA 2017, Hebreus 6:18 em 13–20: confiabilidade divina no argumento de promessa e juramento | Não reduzir toda fala a juramento, completar a teoria de promessas ou presumir autoria de Hebreus |

A fonte, a edição, os contextos, seis pontes e limites de interpretação constarão das fichas futuras por referência à consolidação. Os identificadores designam leituras mínimas aprovadas, não transcrições integrais ou fórmulas descobertas pelo Lean a partir do texto bíblico.

### Resultado público 1 — exposição da premissa escolhida

`biblical_divine_truthfulness_holds C sourceClaim hPremise`

- `sourceClaim : Claim`.
- `hPremise : BiblicalDivineTruthfulness C sourceClaim`.
- Conclusão: `(scripture C).meaning sourceClaim`.
- Método: projetar `holds`.

Não requer a verdade dos outros dois identificadores, conhecimento, B alvo ou veracidade universal da Escritura. Expor a premissa não demonstra sua exegese.

## 4. Correspondência, justificação e semântica

No módulo da ponte, namespace `TheoLib.Prolegomena`:

```lean
universe u v

structure DivineAffirmationRepresentation
    (C : TheoLib.Scripture.DivineTruthfulness.DivineTruthfulnessContext.{u})
    (S : ScriptureModel.{v}) where
  represents : S.Claim → C.Content → Prop
```

A relação de correspondência não contém atribuição ou verdade alvo. Ela não precisa depender de `D`, porque os significados e os conteúdos relacionados são de `S` e `C`; as atribuições de `D : DivineAffirmationModel S` são controladas separadamente.

Hipóteses de ligação, com `R : DivineAffirmationRepresentation C S`:

```text
hReflection : ∀ c, D.affirms c →
  ∃ content, C.affirmedByGod content ∧ R.represents c content

hMeaning : ∀ c content, R.represents c content →
  C.meaning content → S.meaning c
```

Cada afirmação alvo atribuída a Deus precisa de uma origem afirmada e correspondente, incluindo atribuições adicionais ou potencialmente falsas. Não restringir `hReflection` aos conteúdos alvo que já se sabe verdadeiros ou às afirmações marcadas por `S.affirmed`. B regula todo `D.affirms` no domínio fornecido.

A testemunha é conjunta. Uma origem afirmada e outra origem representada, separadamente, não satisfazem a condição. `hMeaning` preserva a verdade dessa mesma origem, sem fornecer sua verdade por si e sem exigir diretamente `S.meaning c` como conclusão embutida nos dados.

Correspondência não precisa ser funcional, injetiva, bijetiva ou cobrir conteúdos nunca afirmados no alvo. Não impor esses requisitos como substitutos da direção correta da ligação. Tampouco uma condição antiga de origem para alvo controla atribuições alvo adicionais.

### Resultado público 2 — verdade de uma afirmação atribuída

`divinely_affirmed_content_holds_of_biblical_premise C sourceClaim S D R hSource hReflection hMeaning targetClaim hAffirmed`

- `hSource : (scripture C).meaning sourceClaim`.
- Reflexão e preservação semântica conforme acima.
- `targetClaim : S.Claim`; `hAffirmed : D.affirms targetClaim`.
- Conclusão: `S.meaning targetClaim`.
- Método: obter a testemunha conjunta; aplicar a correção assertiva da origem a seu conteúdo; transportar a verdade pela correspondência.

Não pressupõe B alvo, A, `S.affirmed targetClaim` ou qualquer lei de conhecimento. O identificador de origem aparece explicitamente na hipótese usada.

## 5. B como conclusão e composição com o piloto

### Resultado público 3 — ponte integrada para B

`divine_truthfulness_of_biblical_premise C sourceClaim S D R hPremise hReflection hMeaning`

- `hPremise : BiblicalDivineTruthfulness C sourceClaim`.
- Reflexão e preservação semântica conforme a seção 4.
- Conclusão: a **mesma** `DivineTruthfulness S D` já existente.
- Método: expor R1, aplicar R2 a cada atribuição de `D` e construir o campo `sound` da B.

Não recebe `DivineTruthfulness S D` nem a verdade de todos os conteúdos alvo como hipóteses adicionais. Não depende de `ScripturalAffirmationsAreDivine S D`. Cada aplicação usa uma passagem escolhida; as fichas deverão nomear essa dependência efetiva, sem dizer que usou as três como premissas independentes.

A lei B produzida poderá ser aplicada pelas APIs existentes:

- `scripture_truthfulness_of_divine_affirmations S D hA hB` produzirá `ScriptureTruthfulness S` **sob A separada**.
- `scriptural_claim_holds S D hA hB c hc` fornecerá verdade para uma afirmação marcada em `S`, com essa mesma A.
- Os controles de incompatibilidade do piloto continuarão disponíveis sob suas hipóteses originais.

Não criar um quarto teorema público apenas para repetir essa composição. Ela será demonstrada nos controles positivos e nas fichas. A é indispensável para sair de B e alcançar todas as afirmações de `S`; uma ponte para B não aprova atribuição bíblica universal, inspiração completa ou qualquer `D` arbitrário.

A conclusão formal tem o domínio de `S`, não certifica que esse domínio contenha todas as falas divinas reais e não autentica seus referentes. Fidelidade de identificação, atribuição e significado continua uma responsabilidade documentada da aplicação.

## 6. Controles semânticos exigidos

Criar `tests/BiblicalDivineTruthfulness.lean`, com modelos construtivos, conteúdos não triviais e testemunhas explícitas. Modelos inadequados são sintéticos, não atribuições de erro à Bíblia ou a Deus.

| Controle | Resultado exigido |
|---|---|
| Proveniência e premissa | Três identificadores distintos, atribuição cadastral disponível sem verdade automática e R1 aplicado a cada premissa indexada; documentar que os três significados mínimos coincidem sem identificar textos |
| Positivo não vazio | Dois conteúdos/afirmações verdadeiros distintos, um candidato falso e um verdadeiro não afirmado; atribuições, correspondências e semântica fornecidas explicitamente |
| Aplicação selecionada e integração | R2 e R3 aplicados separadamente; aplicações da ponte escolhendo cada um dos três identificadores; fonte efetiva identificável |
| Composição com o piloto | B derivada, A fornecida separadamente, lei escriturística e verdade de uma afirmação pela API antiga; preservar controle de incompatibilidade |
| Origem indispensável | Reflexão e semântica válidas, mas origem afirma falso e alvo correspondente também; refutar premissa bíblica e B alvo |
| Reflexão indispensável | Origem correta e semântica válida, mas alvo acrescenta falso sem origem afirmada correspondente; refutar reflexão e B |
| Semântica indispensável | Origem correta e reflexão válida; fato verdadeiro ligado a alvo falso; refutar `hMeaning` e B |
| Mesma testemunha | Origem afirmada e origem representada existem separadamente, sem testemunha conjunta; alvo falso pode ser atribuído apesar dessas existências |
| Direção e domínio da reflexão | Transporte de origem para alvo e cobertura apenas dos alvos verdadeiros não impedem atribuição falsa adicional; justificação restrita a `S.affirmed` também não basta para B |
| A separada | B derivada válida, mas `S` atribui uma afirmação falsa não atribuída por `D`; refutar A e `ScriptureTruthfulness S`, sem invalidar a ponte para B |
| Verdade escriturística não é B | `ScriptureTruthfulness S` pode valer sobre o subconjunto de `S.affirmed` enquanto `D` atribui outro conteúdo falso; refutar B |
| Conhecimento não fornece fala | Em controle que importa o conhecimento separadamente, alcance e correção válidos coexistem com predicado de fala que atribui falso; nenhum novo módulo de produção ganha essa dependência |
| Sinceridade não é verdade | Predicado auxiliar de crença admite falso e a fala o acompanha; a condição sintética de sinceridade vale, mas B falha, sem identificar crença com conhecimento |
| Intenção independente | B válida pode coexistir formalmente com predicado auxiliar de intenção, sem lei que o restrinja; não alegar daí uma doutrina de intenção divina ou solução de engano judicial |
| Força modal não implementada | Uma família sintética de modelos satisfaz as hipóteses no membro selecionado e falha em outro; a lei no primeiro não fornece sua validade em todos. O membro inadequado não é certificado como situação teologicamente possível |
| Relato e endosso | A verdade de uma afirmação de que alguém proferiu uma mentira pode coexistir com falsidade do conteúdo citado; não atribuir o conteúdo citado a Deus apenas por estar relatado |
| Correspondência sem unicidade global | Exemplo com mais de uma testemunha semanticamente adequada; a ponte funciona sem injetividade/bijeção ou representação de todo conteúdo não afirmado |
| Vacuidade, existência e completude | Conteúdos vazios ou nenhuma atribuição tornam leis vacuamente verdadeiras, sem fornecer existência de fala ou autenticação. Verdadeiro não afirmado impede inferir que todo verdadeiro seja dito; nenhum fechamento real de domínio é inferido |
| Universos independentes | Origem em `Type 1`, identificadores alvo em `Type 2`; ontologia do controle cognitivo em nível independente, sem unificação forçada ou dependência de produção |

Auditar os três resultados e todos os teoremas de controle com `#guard_msgs`/`#print axioms`, exigindo ausência de axiomas, inclusive `sorryAx`, `Classical.choice`, `propext` e `Quot.sound`. Demonstrar contramodelos, não substituir por falhas de tática. Inspecionar estruturas e assinaturas para que B não seja campo oculto da representação ou das premissas integradas.

Os controles de intenção e de família de modelos testam limites das hipóteses formais. Não fornecem uma semântica completa de intenção ou modalidade. As tensões de 1Reis 22, 2Tessalonicenses 2 e Jeremias 20 permanecem documentadas, sem harmonização incorporada.

## 7. Fronteiras e compatibilidade

Criar três testes isolados de importação, além do teste semântico:

1. `tests/DivineTruthfulnessScriptureImports.lean`: importar só o novo cadastro; conferir contexto, identificadores, premissa e R1. Confirmar ausência da B de Prolegômenos, representação/ponte, `Ontology`, `KnowledgeModel`, contextos com nomes, perfis, exemplos e legado.
2. `tests/BiblicalDivineTruthfulnessImports.lean`: importar só a nova ponte; conferir cadastro, B existente, representação e R2–R3. Confirmar ausência de ontologia, conhecimento, contextos com nomes, perfis, exemplos e legado.
3. `tests/DivineTruthfulnessPilotImports.lean`: importar só `TheoLib.Prolegomena.Scripture`; conferir API antiga e ausência do novo cadastro/ponte, impedindo inversão de dependência.

Atualizar `PublicImports` e `BasicImports` para contexto, identificadores, premissa indexada, representação e três resultados. Ampliar os controles do núcleo escriturístico e do vocabulário neutro de conhecimento para confirmar ausência das premissas bíblicas novas e da ponte. Manter todos os testes anteriores.

Adicionar os quatro novos arquivos ao workflow, conservando filtros e passos anteriores. No checkout deste desenho há 37 arquivos `tests/*.lean`; a implementação prevista elevará esse total a 41, sem usar a contagem como substituto da cobertura dos controles.

## 8. Fichas, validação e aceite

Criar `docs/teologia-propria/veracidade-afirmacoes-resultados.md`, com fonte, edição, contexto, leitura aprovada, significado formal, objetos, hipóteses efetivas, inferência e limites de cada resultado. Referenciar a consolidação para as seis pontes e os complementos; distinguir três proveniências cadastradas de uma premissa escolhida em cada aplicação.

A ficha de R3 deverá explicitar que B é produzida sob justificação de todas as atribuições de `D`, sem produzir A. Registrar também a composição com o piloto, o domínio do modelo, a ausência de lei de conhecimento usada na prova e as limitações de modalidade/intenção.

Após aprovação do contrato e implementação, executar no WSL:

- `lake build --wfail TheoLib theolib`.
- Todos os `tests/*.lean` com `lake env lean -DwarningAsError=true`, incluindo auditorias, contramodelos, fronteiras e compatibilidade.
- Demonstração existente; conferência dos links/referências alterados e `git diff --check`, incluindo formatação dos arquivos novos.

O aceite exige os três resultados, todos os controles previstos, universos independentes e APIs anteriores preservadas, com regressão integral sem avisos e sem axiomas nas provas auditadas. Não repetir validações bem-sucedidas sem alteração ou incerteza relevante.

A entrega verificará **premissa bíblica escolhida de veracidade + justificação de cada afirmação divina alvo + preservação semântica → B no modelo fornecido**. Com A separada, a API antiga fornecerá veracidade escriturística nesse domínio. Não se provará exegese, autoria divina de qualquer atribuição, inerrância ampla comum, intenção ou impossibilidade modal por essas implicações.

Este contrato foi aprovado separadamente da consolidação e implementado, reaproveitando fontes e leituras aprovadas. Os três resultados, contramodelos, auditorias, fronteiras, compatibilidade, universos e composição com o piloto foram validados. As fichas registram build de 173 tarefas, 41 testes, demonstração e 55 auditorias sem axiomas, com avisos como erros; referências e diff conferidos. Sem nova consulta primária, commit, push ou consulta ao GitHub. A sexta etapa permanece em andamento.
