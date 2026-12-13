# Contrato aprovado: correção do conhecimento divino

Data: 12 de dezembro de 2026.

**Estado:** formulação, leituras, pontes e complementos aprovados na [consolidação](../../teologia-propria/consolidacao-correcao-conhecimento-divino.md). O usuário aprovou posteriormente este contrato, incluindo API, quantificação e controles, e autorizou a implementação. Implementação e controles concluídos em 13/12/2026, com [fichas e validação](../../teologia-propria/correcao-conhecimento-resultados.md): build de 167 tarefas, 37 arquivos de testes, demonstração e 57 auditorias sem dependência de axiomas.

## 1. Objetivo e requisitos

Representar **“O conhecimento divino é isento de erro”**, no sentido mínimo aprovado de que todo conteúdo conhecido por Deus como verdadeiro é verdadeiro. Produzir a lei de correção mediante uma premissa bíblica de origem, justificação dos conhecimentos alvo, preservação semântica e fechamento dos pares qualificados.

| ID | Requisito |
|---|---|
| KS1 | Preservar `KnowledgeModel` como dados livres, sem verdade embutida em `knows` |
| KS2 | Distinguir correção de alcance, fala, crença, intenção e necessidade modal |
| KS3 | Registrar PB-K9 como premissa bíblica nomeada; conservar PB-K10 como apoio contextual |
| KS4 | Justificar cada registro de conhecimento alvo, incluindo os adicionais, com a mesma testemunha conhecida e semanticamente correspondente na origem |
| KS5 | Não derivar a direção inversa dos transportes antigos nem assumir a correção alvo como campo oculto |
| KS6 | Fechar os pares por exaustividade pessoal e índice canônico, reutilizando os recursos aprovados |
| KS7 | Preservar todas as APIs, premissas de alcance e contramodelos anteriores |

As fontes e pontes são reaproveitadas da consolidação aprovada e de sua revisão. Não há nova pesquisa neste desenho. A seleção formal de uma fonte de correção não significa que as outras fontes foram desconsideradas: são a justificação interpretativa e comparativa do recorte, com funções documentais distintas.

## 2. Arquivos e fronteiras

| Módulo novo | Conteúdo e importações diretas |
|---|---|
| `TheoLib/Scripture/KnowledgeSoundness.lean` | Contexto de fatos, proposição PB-K9 e premissa nomeada; importar somente `TheoLib.Core.Scripture` |
| `TheoLib/TheologyProper/KnowledgeSoundness.lean` | Lei de correção e consequências lógicas; importar `TheoLib.Core.Knowledge` e `TheoLib.TheologyProper.Knowledge` |
| `TheoLib/TheologyProper/BiblicalKnowledgeSoundness.lean` | Correspondência, justificação dos conhecimentos e ponte até a lei; importar os dois módulos acima e `TheoLib.TheologyProper.TrinitarianKnowledge` para os nomes e a canonicidade já existentes |

Expor os módulos nas entradas `Scripture.lean` e `TheologyProper.lean`; raiz e `Basic` continuarão reexportando as entradas. Não alterar campos ou assinaturas de `Ontology`, `TrinityContext`, `KnowledgeModel`, `DivineKnowledgeCoverage` ou dos cadastros bíblicos anteriores. Não introduzir axiomas ou instâncias globais que forneçam as novas premissas.

Não importar Prolegômenos, perfis, exemplos ou legado nesses módulos. O cadastro bíblico novo não importará o atributo, a ponte, o vocabulário de conhecimento ou os contextos com nomes. A lei isolada não importará o novo cadastro/ponte. A dependência da ponte em recursos trinitários não será invertida para os módulos antigos.

## 3. Fonte bíblica de correção

Namespace `TheoLib.Scripture.KnowledgeSoundness`:

```lean
universe u

structure KnowledgeSoundnessContext where
  Fact : Type u
  holds : Fact → Prop
  knownByGod : Fact → Prop

inductive Claim where
  | perfectKnowledgeJob3716
```

Definir `scripture C : ScriptureModel`, com esse identificador afirmado e significado:

```text
∀ fact, C.knownByGod fact → C.holds fact
```

```lean
structure BiblicalKnowledgeSoundness (C : KnowledgeSoundnessContext) : Prop where
  job3716 : (scripture C).meaning .perfectKnowledgeJob3716
```

O significado formal assume a leitura aprovada de perfeição como correção em Jó 37:16, no contexto de 14–16 e com Eliú identificado em 36:1. É uma interpretação de uma fala no relato, não validação de todos os discursos de Eliú ou prova dessa leitura pelo Lean.

Os candidatos a fatos não são verdadeiros por construção. A relação de origem não recebe correção apenas por chamar-se `knownByGod`; a lei é fornecida em `BiblicalKnowledgeSoundness`. Não fornecer B universal ou `ScriptureTruthfulness` como requisito adicional desta rota: a verdade da proposição selecionada já é assumida nominalmente.

Isaías 40:13–14/PB-K10 continuará na documentação como apoio contextual. Não criar um segundo axioma de correção a partir da ausência de instrutor, nem contar PB-K10 como dependência formal que não foi usada. Os três complementos confessionais/autoriais aprovados justificam o recorte comparativo, não se tornam campos adicionais da premissa bíblica.

### Resultado público 1 — exposição da premissa

`biblical_knowledge_soundness_holds C hPremise`

- Hipótese: `hPremise : BiblicalKnowledgeSoundness C`.
- Conclusão: `(scripture C).meaning .perfectKnowledgeJob3716`.
- Método: projetar `job3716`. Expor a hipótese não demonstra perfeição de forma independente.

## 4. Lei de correção e duas consequências

Namespace `TheoLib.TheologyProper`:

```lean
universe u v

structure DivineKnowledgeSoundness {O : Ontology.{u}}
    (K : KnowledgeModel.{u, v} O) : Prop where
  sound : ∀ person nature, O.hasNature person nature → O.isDivineNature nature →
    ∀ content, K.knows person nature content → K.meaning content
```

A lei regula somente atribuições à pessoa segundo uma natureza possuída e classificada divina. Não fornece existência, autenticidade dos referentes, correção de todas as relações de crença ou fala, nem semântica de impossibilidade modal. Não muda o significado ou as hipóteses da lei de alcance.

### Resultado público 2 — conteúdo conhecido verdadeiro

`known_content_holds_of_divine_nature K hSoundness person nature hHasNature hDivine content hKnown`

- `hSoundness : DivineKnowledgeSoundness K`.
- `hHasNature : O.hasNature person nature`; `hDivine : O.isDivineNature nature`.
- `hKnown : K.knows person nature content`.
- Conclusão: `K.meaning content`.
- Método: aplicar a lei ao mesmo par/conteúdo.

### Resultado público 3 — equivalência local com alcance

`known_iff_true_of_divine_nature K hSoundness hCoverage person nature hHasNature hDivine content`

- `hCoverage : DivineKnowledgeCoverage K`, além das condições pertinentes do resultado 2.
- Conclusão: `K.knows person nature content ↔ K.meaning content`.
- Método: correção na ida e aplicação da API antiga de alcance na volta.

As duas leis devem referir-se ao mesmo modelo, par e interpretação. O bicondicional é uma consequência condicional local, não uma redefinição global de conhecimento ou identidade entre pessoas. Não usar `propext` para converter o resultado em igualdade de proposições ou funções.

## 5. Correspondência, justificação e ligação semântica

No módulo da ponte, namespace `TheoLib.TheologyProper`, definir:

```lean
universe u v w

structure KnowledgeSoundnessRepresentation
    (C : TheoLib.Scripture.KnowledgeSoundness.KnowledgeSoundnessContext.{u})
    {O : Ontology.{v}} (K : KnowledgeModel.{v, w} O) where
  represents : K.Content → C.Fact → Prop
```

Esse registro contém somente correspondência. Argumentos comuns: `C`, `{O}`, `K`, `R` e, quando necessário, `T : TrinityContext O`. `scripture C` nas assinaturas abaixo designa o novo cadastro de PB-K9.

Para um par indicado, fornecer separadamente:

- `hReflection : ∀ c, K.knows person nature c → ∃ f, C.knownByGod f ∧ R.represents c f`.
- `hMeaning : ∀ c f, R.represents c f → C.holds f → K.meaning c`.

`hReflection` exige fundamento para **cada** conhecimento alvo, não somente para conteúdos que já foram provados verdadeiros. Conhecimento adicional sem fundamento viola essa condição. A relação pessoal com o referente bíblico integra sua justificação semântica e não é autenticada por nomes.

`hMeaning` preserva a verdade do fato representado; não fornece a verdade da origem, não precisa pressupor conhecimento alvo e não contém a conclusão de correção como campo. Conhecimento de um fato e representação por outro não satisfazem as condições: a testemunha é a mesma.

### Resultado público 4 — verdade por correção bíblica de origem

`content_true_of_biblical_knowledge C K R person nature hSource hReflection hMeaning content hKnown`

- `hSource : (scripture C).meaning .perfectKnowledgeJob3716`.
- Reflexão e ligação semântica nas direções acima.
- `hKnown : K.knows person nature content`.
- Conclusão: `K.meaning content`.
- Método: obter a testemunha conhecida e representada, aplicar correção da origem e transportar a verdade da mesma testemunha.

Não usar os antigos transportes de conhecimento de origem para alvo como se fossem `hReflection`. Não precisar da lei de alcance para esse resultado.

## 6. Fechamento trinitário e ponte integrada

### Resultado público 5 — correção a partir dos três nomes

`divine_knowledge_soundness_of_named_soundness K T hFatherSound hSonSound hSpiritSound hExhaustive hCanonical`

- Cada `h…Sound : ∀ c, K.knows T.<nome> T.divineNature c → K.meaning c`.
- `hExhaustive : T.Exhaustive`.
- `hCanonical : CanonicalPossessedDivineNature T`, reutilizado da ponte anterior.
- Conclusão: `DivineKnowledgeSoundness K`.
- Método: localizar a pessoa entre os nomes e o índice de natureza no canônico, e aplicar a correção pessoal correspondente.

Esse é um resultado estrutural com correções pessoais recebidas explicitamente. Não o apresentar como o caminho bíblico integrado.

### Resultado público 6 — ponte bíblica integrada

`divine_knowledge_soundness_of_scripture C K R T hPremise hFatherReflection hSonReflection hSpiritReflection hMeaning hExhaustive hCanonical`

- `hPremise : BiblicalKnowledgeSoundness C`.
- `hFatherReflection : ∀ c, K.knows T.father T.divineNature c → ∃ f, C.knownByGod f ∧ R.represents c f`.
- `hSonReflection` e `hSpiritReflection`: mesma forma para cada nome.
- `hMeaning`, exaustividade e canonicidade conforme as seções anteriores.
- Conclusão: `DivineKnowledgeSoundness K`.

Método: expor a premissa bíblica, produzir as três correções com o resultado 4 e fechar os pares pelo resultado 5. Não receber `DivineKnowledgeSoundness`, correções pessoais ou a verdade de todos os conteúdos alvo como hipóteses do resultado integrado.

Há **uma premissa bíblica efetiva de correção**, com três condições pessoais de ligação ao conhecimento de Deus. Não se alegará uso formal de três novas passagens ou três premissas bíblicas independentes. A aplicação às três pessoas depende das reflexões fornecidas e do sentido de conhecimento divino segundo a natureza indicada, com C2/C3 e os referentes justificados; não decorre apenas de compartilhar um nome de natureza.

As aplicações que se apresentem como contextos trinitários deverão demonstrar `T.Distinct` e `T.ShareDivineNature`. Essas condições constarão das instâncias positivas e das fichas, sem argumentos redundantes nos resultados 4–6. O fechamento não autentica os designadores ou harmoniza Marcos 13:32.

## 7. Controles semânticos exigidos

Criar `tests/KnowledgeSoundness.lean`, com modelos construtivos e testemunhas explícitas:

| Controle | Resultado exigido |
|---|---|
| Cadastro e premissa | Atribuição de PB-K9 disponível sem sua verdade automática; expor a premissa fornecida; conservar Isaías apenas como apoio documental |
| Positivo não vazio | Três pessoas distintas, natureza compartilhada, dois conteúdos/fatos verdadeiros distintos e um candidato falso; reflexões e ligação semântica explícitas |
| Aplicação selecionada | Aplicar o resultado 4 com o mesmo conteúdo/fato, obtendo verdade sem receber correção alvo |
| Fechamento e integração | Aplicar resultados 5 e 6 separadamente, depois usar a lei pelo resultado 2; preservar API antiga de alcance |
| Correção de origem indispensável | Reflexões e significado satisfeitos, origem conhece candidato falso e alvo o registra; refutar premissa bíblica e lei alvo |
| Reflexões pessoais indispensáveis | Em três modelos, alvo adiciona conhecimento falso apenas no Pai, Filho ou Espírito sem testemunha de origem; outras reflexões, premissa, semântica e fechamento preservados; refutar reflexão faltante e lei |
| Semântica indispensável | Origem correta, reflexões satisfeitas e fato verdadeiro ligado a conteúdo falso conhecido; refutar `hMeaning` e correção alvo |
| Mesma testemunha | Existência de um fato conhecido e de outro representado não fornece a testemunha conjunta; mostrar conteúdo falso alvo sem origem conhecida correspondente |
| Transporte antigo insuficiente | Manter uma condição de origem conhecida para alvo conhecido e representação dos conteúdos verdadeiros, permitindo conhecimento falso adicional no alvo; refutar reflexão e correção apesar dessas condições de ida |
| Alcance sem correção | Todos os conteúdos verdadeiros conhecidos e algum falso também; lei de alcance vale, correção falha |
| Correção sem alcance | Conteúdo verdadeiro desconhecido, com correção válida e alcance falso; não contar a vacuidade do conhecer como exemplo positivo suficiente |
| União das leis | Mesmo modelo com ambas as leis, dois verdadeiros conhecidos e falso não conhecido; aplicar bicondicional, mantendo pessoas distintas |
| Pessoa divina adicional | Três correções pessoais e índice canônico, mas quarto portador qualificado conhece falso; exaustividade e lei falham |
| Natureza adicional possuída | Pessoas exaustivas e três correções no índice indicado, com conhecimento falso em outro índice divino possuído; canonicidade e lei falham |
| Natureza divina sem portador | Índice adicional classificado divino sem posse não viola a condição canônica ou a lei; não exigir unicidade global |
| Humanidade e classificações | Índice humano distinto não recebe correção por classificação humana; sobreposição no canônico continua possível e não representa harmonização cristológica |
| Crença e fala separadas | Correção do conhecimento pode coexistir com predicados auxiliares sintéticos que registram crença falsa ou afirmação falsa; não derivar ausência dessas atitudes nem B universal por nomeação |
| Vacuidade e autenticidade | Domínios vazios ou ausência de pares qualificados não fornecem existência divina, domínio real completo ou adequação de referentes |
| Universos | Instanciar fatos, ontologia e conteúdos em níveis independentes |

Relações deliberadamente inadequadas em contramodelos testam limites formais, sem atribuir erro à Bíblia ou a Deus. A possibilidade formal de erro num índice humano não será afirmada como doutrina sobre Cristo; sua cognição não foi modelada integralmente.

Auditar os seis resultados e todos os teoremas de controle com `#guard_msgs`/`#print axioms`, exigindo ausência de axiomas, inclusive `sorryAx`, `Classical.choice`, `propext` e `Quot.sound`. Conferir definições para ausência de lei alvo ou verdade alvo embutidas nas premissas integradas. Não substituir contramodelos por falha de tática.

## 8. Fronteiras, compatibilidade e validação

Criar três controles de importação:

- `tests/KnowledgeSoundnessScriptureImports.lean`: só o cadastro novo; verificar ausência de `KnowledgeModel`, contextos com nomes, lei de correção, ponte, Prolegômenos, perfis e legado.
- `tests/KnowledgeSoundnessLawImports.lean`: só o módulo da lei; verificar acesso à API antiga de alcance e ausência do novo cadastro, contextos com nomes, ponte, Prolegômenos, perfis e legado.
- `tests/KnowledgeSoundnessBridgeImports.lean`: só a ponte integrada; verificar suas declarações e ausência de Prolegômenos, perfis, exemplos e legado.

Atualizar `PublicImports` e `BasicImports` para os novos dados e seis resultados, mantendo verificações existentes. Ampliar `KnowledgeVocabularyImports` para confirmar que núcleo neutro não importa correção ou cadastro; confirmar também que os módulos bíblicos antigos não passaram a importar a nova ponte. Adicionar os quatro arquivos novos ao workflow, conservando filtros e todos os testes anteriores.

Criar fichas em `docs/teologia-propria/correcao-conhecimento-resultados.md`, com passagem/edição/contexto, leitura aprovada, objeto, significado assumido, hipóteses efetivas, inferência e limites de cada resultado. Referenciar a consolidação para as seis pontes e os complementos; não apresentar as consultas reaproveitadas como novas. Distinguir uma fonte bíblica de três reflexões e a condição semântica da tese teológica.

Validação exigida após implementação autorizada, no WSL: `lake build --wfail TheoLib theolib`; todos os `tests/*.lean` com `lake env lean -DwarningAsError=true`; demonstração existente; auditorias, fronteiras, links e `git diff --check`. Preservar os contramodelos anteriores de alcance isolado. Nenhuma consulta ao GitHub ou à CI.

## 9. Aceite e registro do desenho

O aceite exige seis resultados, todos os controles semânticos e de fronteiras, universos independentes, compatibilidade da API e regressão integral sem avisos ou axiomas nas provas auditadas. Não alterar o núcleo neutro para exigir correção por construção.

A entrega verificará **premissa bíblica de correção + justificação do conhecimento alvo + ligação semântica + exaustividade/canonicidade → lei de correção**. Sua união com alcance fornecerá um bicondicional local; não prova toda cognição divina, veracidade da fala ou impossibilidade modal de erro por si.

O contrato foi aprovado separadamente da consolidação e sua implementação foi autorizada. Fontes e leituras aprovadas são reaproveitadas, sem nova consulta primária. Os seis resultados e todos os controles previstos foram implementados. As fichas registram o build de 167 tarefas, os 37 testes, a demonstração, as auditorias e os limites; todos passaram, com avisos Lean tratados como erros. Referências e diff conferidos. Não houve commit, push ou consulta ao GitHub neste incremento.
