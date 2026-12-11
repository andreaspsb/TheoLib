# Contrato aprovado: clareza mínima compartilhada

Data: 11 de dezembro de 2026.

**Estado:** contrato formal aprovado pelo usuário em 11/12/2026 e implementado em Prolegômenos, com ponte explícita de Westminster. A formulação documental, as pontes e os seis complementos da [consolidação](../../perfis/escritura/consolidacao-clareza-seis-familias.md) tiveram aprovação separada. As [fichas dos resultados](../../prolegomenos/clareza-compartilhada-resultados.md) registram a validação local: 99 tarefas de build, dezessete arquivos de testes, demonstração e trinta e quatro auditorias novas sem dependência de axiomas. O GitHub não foi consultado.

## 1. Objetivo e fontes

Representar em Prolegômenos a formulação compartilhada: **“O ensino das Escrituras necessário à salvação pode ser compreendido suficientemente, sob a ação do Espírito e com meios apropriados de recepção.”**

As fontes, edições, funções institucionais e pontes aprovadas estão na consolidação e na [matriz confessional](../../fundamentos/matriz-confessional.md). A admissão de uma fonte autoriza seu uso identificado; não aprova automaticamente todas as suas afirmações ou equipara sermão, homilia, confissão e posição oficial.

O público, a documentação em português, os nomes e comentários Lean em inglês e a validação pelo WSL seguem os [fundamentos](../../fundamentos/fundamentos.md). Sem serviço, dados pessoais, nova dependência ou alteração de toolchain. O núcleo, o legado, C1, S1 e os perfis existentes conservam seu significado.

## 2. Escolha operacional aprovada

**Para cada ensinamento classificado como necessário à salvação, exigir algum destinatário humano e alguma situação possível de compreensão suficiente**, com meios apropriados e iluminação nessa situação.

Ordem dos quantificadores: `∀ t, necessary t → ∃ r, ∃ s, ...`. O leitor e a situação podem variar com o conteúdo. Não se exige um leitor que compreenda todo o necessário simultaneamente, nem compreensão possível por todo candidato a leitor.

Essa é uma tradução deliberadamente mínima da possibilidade de recepção humana. Sua aprovação formal foi uma decisão adicional à aprovação da frase documental. Não se copia a regra universal condicionada de Westminster e não se define clareza como sucesso de leitura de palavras.

Uma lei apenas do tipo “se houver condições, então haverá compreensão”, com condições nunca satisfeitas, poderia ser vacuamente verdadeira. A proposta exige testemunhas possíveis para cada conteúdo necessário. As condições ficam dentro da testemunha, não como antecedentes que possam permanecer sempre falsos. Isso não afirma que a situação ocorreu ou que a iluminação é causada pelo emprego dos meios.

O domínio de conteúdos será o `SalvationTeachingContext` canônico de [Prolegomena/Sufficiency.lean](../../../TheoLib/Prolegomena/Sufficiency.lean). A documentação da aplicação deve justificar que esse domínio e a classificação de necessidade representam o recorte didático salvífico. Um catálogo finito usado em testes não certifica todos os ensinamentos reais necessários.

## 3. Modelo de recepção

Criar `TheoLib/Prolegomena/Clarity.lean`, namespace `TheoLib.Prolegomena`, importando somente `TheoLib.Prolegomena.Sufficiency`. O módulo não dependerá de perfis. O agregador de Prolegômenos o exportará.

`ScriptureReceptionContext C` terá universos independentes para leitores e situações:

| Campo | Tipo | Significado fornecido pela aplicação |
|---|---|---|
| `Reader` | `Type v` | Destinatários humanos representados, inclusive ouvintes; não apenas leitores alfabetizados |
| `Situation` | `Type w` | Situações possíveis de recepção, sem identificação automática com o presente |
| `attainable` | `Reader → Situation → Prop` | Situação admissível e alcançável para esse destinatário no recorte |
| `appropriateMeansAt` | `Reader → C.Teaching → Situation → Prop` | Meios de recepção pertinentes ao conteúdo, destinatário e situação |
| `illuminatedAt` | `Reader → Situation → Prop` | Ação iluminadora do Espírito representada nessa situação |
| `sufficientlyUnderstandsAt` | `Reader → C.Teaching → Situation → Prop` | Entendimento suficiente do conteúdo nessa situação |
| `actuallyUnderstands` | `Reader → C.Teaching → Prop` | Entendimento atual, separado dos fatos situados possíveis |

Os juízos devem ter critérios documentados e independentes. Não definir meios apropriados, possibilidade ou iluminação como sinônimos de entendimento; não classificar a situação como alcançável somente por conter a conclusão desejada.

O contexto mínimo não inclui categorias de instruídos/não instruídos, uma lista universal de meios ou um tipo de passagens com uma lei de exposição clara. Esses elementos pertencem à interpretação mais detalhada dos documentos. Não lhes retirar importância nas respectivas fontes; apenas não os tornar campos obrigatórios de toda representação mínima.

A referência a Escritura depende do domínio e da interpretação da aplicação. Não há parser bíblico, inferência exegética automática ou ligação formal nova com `ScriptureModel`. A compreensão de um conteúdo não prova seu significado proposicional nem seu endosso.

## 4. Possibilidade e lei compartilhada

Esboço de referência do contrato; a implementação compilada está em [Prolegomena/Clarity.lean](../../../TheoLib/Prolegomena/Clarity.lean):

```lean
namespace TheoLib.Prolegomena

universe u v w

structure ScriptureReceptionContext (C : SalvationTeachingContext.{u}) where
  Reader : Type v
  Situation : Type w
  attainable : Reader → Situation → Prop
  appropriateMeansAt : Reader → C.Teaching → Situation → Prop
  illuminatedAt : Reader → Situation → Prop
  sufficientlyUnderstandsAt : Reader → C.Teaching → Situation → Prop
  actuallyUnderstands : Reader → C.Teaching → Prop

def CanReceiveSufficientUnderstanding {C : SalvationTeachingContext.{u}}
    (K : ScriptureReceptionContext.{u, v, w} C) (r : K.Reader) (t : C.Teaching) : Prop :=
  ∃ s, K.attainable r s ∧ K.appropriateMeansAt r t s ∧
    K.illuminatedAt r s ∧ K.sufficientlyUnderstandsAt r t s

structure ScriptureClarity (C : SalvationTeachingContext.{u})
    (K : ScriptureReceptionContext.{u, v, w} C) : Prop where
  understandingPossible : ∀ t, C.necessaryForSalvation t →
    ∃ r, CanReceiveSufficientUnderstanding K r t

end TheoLib.Prolegomena
```

`ScriptureClarity` é uma premissa explícita para o modelo, não um axioma global ou uma instância padrão. A existência de um objeto de contexto não fornece a lei. O modelo admite refutá-la quando houver um necessário sem testemunha de recepção.

Propor dois resultados canônicos com argumentos explícitos `C`, `K`, `hClarity`, `t`, `hNecessary`:

| Resultado | Conclusão |
|---|---|
| `possible_understanding_of_necessary` | `∃ r, CanReceiveSufficientUnderstanding K r t` |
| `reception_witness_of_necessary` | `∃ r s, K.attainable r s ∧ K.appropriateMeansAt r t s ∧ K.illuminatedAt r s ∧ K.sufficientlyUnderstandsAt r t s` |

As provas aplicam a lei fornecida e abrem a testemunha. Nenhuma promete entendimento atual, luz atual, exposição uniforme, concordância, fé ou salvação de uma pessoa. Não se exige lógica modal geral, teoria temporal ou graus numéricos de clareza.

## 5. Relação explícita com o perfil Westminster

Preservar `Profiles.Clarity.ClarityContext`, `CanAttainSufficientUnderstanding`, `Westminster.ScriptureClarity` e os dois teoremas do perfil. A API mínima nova tem alcance diferente; não substituir o tipo anterior por um alias ou mudar sua assinatura.

Criar um adaptador em `TheoLib/Profiles/Comparison/ScriptureClarity.lean`, namespace `TheoLib.Profiles.Comparison`, importando Prolegômenos/Clarity e o perfil de Westminster. O agregador de perfis o exportará. Prolegômenos permanece independente desse adaptador.

`westminsterReceptionContext C K` reutilizará os leitores, situações, possibilidade, iluminação e entendimentos do contexto antigo. O campo de meios será:

```lean
appropriateMeansAt r _ _ :=
  (K.learned r ∨ K.unlearned r) ∧ K.dueUseOrdinaryMeans r
```

Isso é uma interpretação identificada dos meios para esse adaptador, não a definição universal de meios apropriados. A passagem e sua exposição clara continuam no modelo Westminster e em sua testemunha original; não são exigidas como lei extra da API mínima.

O terceiro resultado público, `shared_clarity_of_westminster`, receberá `C`, `K`, a premissa do perfil e **uma prova explícita de existência de leitor elegível com uso dos meios**:

```lean
hReader : ∃ r, (K.learned r ∨ K.unlearned r) ∧ K.dueUseOrdinaryMeans r
```

Sua conclusão será `TheoLib.Prolegomena.ScriptureClarity C (westminsterReceptionContext C K)`. Para cada necessário, escolher o leitor de `hReader`, aplicar a lei de Westminster e aproveitar a situação resultante.

Essa premissa adicional é necessária: a lei universal condicionada antiga pode ser verdadeira sem leitores elegíveis. Nesse caso, não produz as testemunhas positivas exigidas pela tradução mínima proposta. Não apresentar uma implicação incondicional entre as duas representações ou a inclusão documental de uma formulação mais detalhada como prova automática da não vacuidade de qualquer modelo artificial.

Não acrescentar um perfil de 1689 ou dos demais complementos neste incremento. A admissão documental já foi aprovada; a criação de APIs específicas continua exigindo desenho próprio.

## 6. Critérios de aceite e controles

| Dado / quando | Resultado esperado |
|---|---|
| Dois ensinamentos necessários distintos e testemunhas documentadas no modelo sintético | Os resultados públicos obtêm destinatário e situação para ambos; o exemplo principal não é vazio |
| Cada conteúdo tem leitor/situação próprios, sem um leitor que compreenda ambos | Lei mínima aceita; não inverter `∀ t ∃ r` para `∃ r ∀ t` |
| Um leitor adicional não possui testemunha para um conteúdo necessário | Lei mínima ainda pode valer; não obter possibilidade para todo candidato a leitor |
| Uma condição da testemunha é falsa — alcançabilidade, meios, iluminação ou entendimento suficiente | Em quatro controles separados, refutar a possibilidade naquele cenário, sem outra testemunha alternativa |
| Testemunhas possíveis existem, mas entendimento atual é sempre falso | Lei mínima aceita; compreensão efetiva não decorre da possibilidade |
| Uma situação contém entendimento mas é inalcançável | Não serve como testemunha de possibilidade |
| Há meios apropriados, sem iluminação ou entendimento | Não inferir automaticamente os demais campos |
| Significado falso e endosso ausente em um candidato sintético compreendido | Compreensão não prova verdade ou assentimento; não classificar doutrina real com o exemplo |
| Suficiência com fundamento fornecido, mas sem situação de recepção possível | S1 pode valer e clareza mínima ser refutada |
| Clareza mínima com um necessário sem fundamento no predicado fornecido | Clareza pode valer e S1 ser refutada; as duas premissas são independentes |
| Lei mínima e nenhum conteúdo classificado como necessário | Vacuidade possível identificada; não derivar existência de necessidade |
| Algum conteúdo é necessário e não há destinatários ou situações possíveis | Lei mínima refutada; contexto e nome da doutrina não fornecem a premissa |
| Perfil Westminster e `hReader` explícitos | Adaptador e terceiro teorema produzem a lei mínima |
| Perfil Westminster, necessário habitado e nenhum leitor elegível | Construir perfil vacuamente válido quanto aos leitores e refutar a lei mínima do adaptador; `hReader` não pode ser omitido |
| Lei mínima sem lei de exposição clara do modelo Westminster | Contramodelo à conclusão inversa; CL mínima não fornece CL1 |
| Imports de Prolegômenos, da raiz e da conveniência | Nova API pública disponível; importação apenas de Prolegômenos não expõe perfis ou adaptador |
| Uso das APIs antigas e dos contextos em universos genéricos | Assinaturas e modelos existentes continuam compilando sem conversões ou novos avisos |

Os contramodelos devem ser construtivos. Falhas de nomes verificam fronteiras de importação, mas não substituem as provas das independências semânticas.

Auditar com `#print axioms` os dois resultados canônicos, o resultado de comparação e os novos controles. Não acrescentar `axiom`, `sorry`, `sorryAx` ou instâncias teológicas globais. Registrar qualquer dependência de axiomas padrão do Lean se surgir, sem confundi-la com as hipóteses explícitas.

## 7. Execução e acompanhamento

Após aprovação do contrato, criar `tests/SharedScriptureClarity.lean` com importação somente de Prolegômenos para controles da lei mínima e da fronteira de imports. Os controles do adaptador podem ampliar `tests/ScriptureClarity.lean`, mantendo os vinte e cinco controles anteriores e suas auditorias. Atualizar os testes públicos da raiz e da conveniência.

Incluir o novo teste no workflow preservando os filtros. Validar pelo WSL os dezesseis testes existentes, o novo arquivo e build de biblioteca e demonstração, com avisos tratados como erros. Registrar os resultados reais em fichas próprias; o desenho inicial não executou build; a implementação posterior exige as verificações e fichas aqui previstas.

O [plano de implementação](../../implementation_plan.md) acompanha a sequência. A implementação e os controles seguem o escopo de validação de `$squad-quality`, sem delegação nesta execução.

**Conclusão:** CL mínima, fontes, pontes e este contrato foram aprovados. Contexto, possibilidade, lei mínima, dois teoremas canônicos e ponte condicionada de Westminster estão implementados; a validação local está concluída e documentada nas fichas. Dependências e legado não foram alterados; sem commit, push ou consulta ao GitHub.
