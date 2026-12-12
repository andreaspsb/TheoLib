# Contrato aprovado: base bíblica do conhecimento divino

Data: 12 de dezembro de 2026.

**Estado:** o usuário aprovou as leituras de PB-K1–PB-K4 e o recorte inicial da [revisão bíblica](../../teologia-propria/revisao-base-biblica-conhecimento-divino.md), autorizando o desenho deste contrato. O contrato recebeu aprovação posterior própria, incluindo representação, quantificação, API, pontes e controles, com autorização para implementar. Implementação e validação concluídas no WSL; resultados e limites estão nas [fichas](../../teologia-propria/base-biblica-conhecimento-resultados.md). PB-K5–PB-K7 permanecem questões registradas, sem formalização ou harmonização autorizadas por esta aprovação.

## 1. Objetivo e alcance da entrega

Registrar quatro proposições bíblicas interpretadas como premissas nomeadas e permitir acompanhar sua ligação com consequências sobre conhecimento. As fontes são as quatro passagens na NAA 2017, com contextos e limites aprovados na revisão; não houve nova consulta primária neste desenho.

A primeira conclusão de alcance será **para um par pessoa/natureza indicado**, mediante correspondência e transporte explícitos. Não produzir `DivineKnowledgeCoverage` para todos os pares classificados divinos neste incremento. A correspondência entre o referente bíblico e a atribuição escolhida faz parte da justificação do transporte; nomes e rótulos não a certificam.

A abrangência virá da interpretação admitida de 1João 3:20, não de generalização dos três apoios restantes. Sua passagem entre representações será chamada de ponte condicional, sem anunciar descoberta independente da universalidade. O módulo atual de atributos e sua API permanecerão preservados.

## 2. Arquivos e fronteira

Criar `TheoLib/Scripture/DivineKnowledge.lean`, importando somente `TheoLib.Core.Scripture` e `TheoLib.Core.Knowledge`, no namespace `TheoLib.Scripture.DivineKnowledge`. Criar `TheoLib/Scripture.lean` e expor a nova entrada pela raiz `TheoLib.lean`; `TheoLib.Basic` continuará reexportando a raiz.

O módulo bíblico não importará Prolegômenos, perfis, exemplos ou `TheologyProper.Knowledge`. Assim, o cadastro das premissas e sua ponte não dependerão da lei que se deseja futuramente fundamentar. Não alterar os modelos existentes, introduzir axiomas globais ou preencher premissas por instâncias padrão.

## 3. Contexto e quatro significados aprovados

Assinaturas de dados no namespace indicado:

```lean
universe u

structure BiblicalKnowledgeContext where
  Fact : Type u
  holds : Fact → Prop
  knownByGod : Fact → Prop
  psalmistCase : Fact → Prop
  starCase : Fact → Prop
  creatureCase : Fact → Prop
  understandingUnmeasurable : Prop

inductive Claim where
  | firstJohn320
  | psalm139
  | psalm147
  | hebrews413
```

`Fact` contém candidatos a fatos, não somente fatos verdadeiros. A condição `holds` distingue os que valem; `knownByGod` é uma relação fornecida, sem completude ou correção embutidas. Os três predicados de caso delimitam os apoios, sem inclusão, cobertura ou equivalência automáticas.

`understandingUnmeasurable` é uma proposição fornecida sobre a incomensurabilidade do entendimento divino. Não será definida como `True`, ausência de um instrumento humano escolhido ou cardinalidade infinita. Sua interpretação precisa ser justificada na instância; não há teoria de medição neste recorte.

Definir `scripture (C : BiblicalKnowledgeContext) : ScriptureModel`, com os quatro identificadores afirmados e os seguintes significados:

| Identificador | Significado aprovado |
|---|---|
| `firstJohn320` | `∀ f, C.holds f → C.knownByGod f` |
| `psalm139` | `∀ f, C.psalmistCase f → C.holds f → C.knownByGod f` |
| `psalm147` | `(∀ f, C.starCase f → C.holds f → C.knownByGod f) ∧ C.understandingUnmeasurable` |
| `hebrews413` | `∀ f, C.creatureCase f → C.holds f → C.knownByGod f` |

Registrar `affirmed` como verdadeiro para esses quatro identificadores é a admissão documental da atribuição, não a prova de seus significados. As paráfrases são recortes; não esgotam as passagens.

**Escolhas adicionais aprovadas neste contrato:** representar “todas as coisas” como todos os candidatos a fatos que valem; representar os apoios por domínios de fatos; selecionar o conhecimento associado às estrelas e a incomensurabilidade no Salmo 147. Nenhuma dessas escolhas é extraída automaticamente da sintaxe do texto bíblico.

No Salmo 139, o contexto pode incluir fatos verdadeiros sobre pensamentos e palavras ainda não proferidas. `holds` de uma descrição futura não afirma que o evento já ocorreu. Este incremento não modela anterioridade, tempos ou toda a extensão do testemunho em primeira pessoa.

## 4. Premissas bíblicas nomeadas

```lean
structure BiblicalKnowledgePremises (C : BiblicalKnowledgeContext) : Prop where
  firstJohn320 : (scripture C).meaning .firstJohn320
  psalm139 : (scripture C).meaning .psalm139
  psalm147 : (scripture C).meaning .psalm147
  hebrews413 : (scripture C).meaning .hebrews413
```

Esse registro assume explicitamente os quatro significados interpretados. Construir `C` ou `scripture C` não o fornece. Não se apresenta o registro como teorema demonstrado pela autoridade C1, pela pesquisa confessional ou pela mera existência das referências.

Não usar `ScriptureTruthfulness` ou B universal como requisito adicional neste caminho: a verdade das proposições selecionadas já é assumida nos campos nomeados. Outra rota de admissão por atribuição divina e veracidade poderá ser estudada em contrato próprio. Nenhuma premissa deste registro será promovida a lei global sobre todas as Escrituras.

Embora a primeira premissa implique os componentes de conhecimento das três seguintes no domínio proposto, os quatro campos manterão proveniência textual separada. Não inventar independência lógica entre eles nem tratar a reiteração como quatro provas independentes. A incomensurabilidade do Salmo 147 não resulta dessa lei de alcance.

## 5. Representação e transporte para um par indicado

Criar um registro de dados separado, sem leis:

```lean
universe u v w

structure KnowledgeRepresentation (C : BiblicalKnowledgeContext.{u})
    {O : Ontology.{v}} (K : KnowledgeModel.{v, w} O) where
  represents : K.Content → C.Fact → Prop
```

As duas premissas formais da ponte serão fornecidas separadamente:

- `hRepresentation : ∀ c, K.meaning c → ∃ f, C.holds f ∧ R.represents c f`.
- `hTransport : ∀ c f, R.represents c f → C.knownByGod f → K.knows person nature c`.

A primeira relaciona todo conteúdo verdadeiro **do modelo alvo** a um fato que vale. Não inclui conhecimento nem comprova que o catálogo capture todas as verdades reais. A segunda transporta o conhecimento do mesmo fato representado para o mesmo conteúdo no par escolhido; não produz verdade ou conhecimento sem a correspondência e o conhecimento de origem.

O uso teológico requer justificar esse transporte como atribuição adequada ao referente bíblico segundo a natureza indicada. `person` e `nature` são parâmetros, não certificados de identidade divina; o transporte não decorre automaticamente de `hasNature` ou `isDivineNature`. A ponte formal poderá funcionar para qualquer par que satisfaça as hipóteses; isso não autentica Deus por uma instância sintética.

Não incluir `DivineKnowledgeCoverage` ou a conclusão `∀ c, K.meaning c → K.knows person nature c` como campo de `KnowledgeRepresentation`, de `BiblicalKnowledgeContext` ou como premissa oculta de um construtor padrão. A premissa de transporte é substancial e precisa constar da ficha, mesmo quando uma instância a satisfizer por definição.

## 6. Três resultados públicos aprovados

### 6.1. Exposição de uma premissa bíblica

`biblical_knowledge_claim_holds C hPremises claim`

- `hPremises : BiblicalKnowledgePremises C`; `claim : Claim`.
- Conclusão: `(scripture C).meaning claim`.
- Método: casos sobre o identificador e uso do campo correspondente. É exposição de premissa, não prova exegética ou descoberta de seu conteúdo.

### 6.2. Conhecimento de um conteúdo pela leitura de 1João

`selected_content_known_of_first_john C K R person nature hFirstJohn hRepresentation hTransport content hTrue`

- `hFirstJohn : (scripture C).meaning .firstJohn320`.
- `hRepresentation` e `hTransport`: condições exatas da seção 5.
- `hTrue : K.meaning content`.
- Conclusão: `K.knows person nature content`.
- Método: obter a testemunha pela representação, usar `hFirstJohn` sobre o fato que vale e transportar seu conhecimento.

Receber a premissa específica em vez do registro inteiro torna a dependência efetiva explícita: a prova não usa as outras três passagens. Sua extração do registro pode usar o resultado 6.1.

### 6.3. Alcance para o par indicado

`selected_knowledge_coverage_of_first_john C K R person nature hFirstJohn hRepresentation hTransport`

- Mesmas hipóteses de 6.2, sem conteúdo particular ou prova individual de verdade.
- Conclusão: `∀ content, K.meaning content → K.knows person nature content`.
- Método: introduzir conteúdo e verdade e aplicar 6.2.

Não devolver `DivineKnowledgeCoverage K`. A quantificação sobre outros pares, a aplicação ao Espírito/Filho e a harmonização de Marcos 13:32 permanecem questões próprias. Uma ponte universal futura exigirá justificação adicional, sem assumir a lei inteira para anunciá-la como conclusão bíblica.

## 7. Controles semânticos exigidos

Criar `tests/BiblicalDivineKnowledge.lean`, com modelos e testemunhas construtivas:

| Controle | Resultado exigido |
|---|---|
| Cadastro | Quatro identificadores distintos e atribuições escriturísticas disponíveis, sem atribuição de sentido integral às passagens |
| Significados selecionados | Expor cada um dos quatro significados a partir do campo nomeado correspondente, incluindo a incomensurabilidade |
| Atribuição sem verdade | Modelo que afirma os quatro identificadores, mas não satisfaz a premissa de 1João; refutar a obtenção automática de `BiblicalKnowledgePremises` |
| Ponte positiva | Dois fatos e dois conteúdos distintos que valem, com correspondências identificadas; aplicar os resultados pontual e universal selecionado |
| Primeira premissa indispensável | Representação e transporte satisfeitos, mas fato verdadeiro desconhecido na origem e no alvo; refutar alcance sem `hFirstJohn` |
| Cobertura de representação indispensável | Premissa de 1João e transporte satisfeitos; conteúdo verdadeiro sem correspondente conhecido no alvo |
| Transporte indispensável | Fato verdadeiro conhecido e representação satisfeita; conteúdo correspondente não conhecido no alvo |
| Mesma testemunha | Um fato verdadeiro conhecido, mas ligado a outro conteúdo; refutar transporte/aplicação quando a correspondência ao conteúdo desejado falta |
| Casos particulares sem totalidade | Apoios de Salmos/Hebreus verdadeiros e não vazios, incomensurabilidade fornecida, com outro fato verdadeiro desconhecido; refutar a premissa de 1João nesse modelo |
| Criaturas não cobrem todo fato | Fatos do domínio de criaturas conhecidos e fato verdadeiro externo desconhecido, sem negar o apoio restrito de Hebreus |
| Alcance não implica incomensurabilidade | Premissa de 1João satisfeita, `understandingUnmeasurable` falsa; refutar o significado conjuntivo do Salmo 147 |
| Portador indicado não é todos | Par escolhido satisfaz a conclusão, outro par relacionado a natureza classificada divina desconhece conteúdo verdadeiro; refutar `DivineKnowledgeCoverage` no teste sem importá-la no módulo bíblico |
| Índice humano separado | Par escolhido segundo natureza divina conhecido, índice humano da mesma pessoa desconhecido; a ponte escolhida não transfere automaticamente |
| Relação separada da verdade | Conteúdo verdadeiro não conhecido quando faltam premissas e conteúdo falso registrado como conhecido em modelo com alcance; não inferir factividade do recorte |
| Domínios vazios | Satisfação formal sem fatos/conteúdos não fornece habitantes, existência divina ou evidência positiva da abrangência real |
| Universos | Instanciar fatos, ontologia e conteúdos em níveis independentes |

Os exemplos com relações incorretas evidenciam limites das condições isoladas; não são teses sobre erro de Deus ou das Escrituras reais. Não substituir contramodelos por falha de tática.

Auditar os três resultados e os teoremas dos controles com `#guard_msgs`/`#print axioms`, exigindo ausência de axiomas, inclusive `sorryAx`, `Classical.choice`, `propext` e `Quot.sound`. Testes de fronteira não exigem criar instâncias teológicas globais.

## 8. Importações, documentação e validação

Criar `tests/BiblicalKnowledgeImports.lean`, importando apenas `TheoLib.Scripture.DivineKnowledge`: contexto, cadastro e ponte devem estar disponíveis; `DivineKnowledgeCoverage`, Prolegômenos, perfis e legado devem estar ausentes. Acrescentar verificações das novas declarações em `PublicImports` e `BasicImports`, preservando controles existentes.

Adicionar os dois testes ao workflow local, conservando todos os controles e filtros atuais. A importação antiga `Core.Knowledge` continuará restrita ao vocabulário ontológico, sem cadastro bíblico ou atributo.

Na implementação autorizada, criar `docs/teologia-propria/base-biblica-conhecimento-resultados.md`, com ficha de cada resultado: passagem/edição/contexto, leitura aprovada, significado assumido, hipóteses, ponte, conclusão e limites. Distinguir exposição da premissa, transporte de representação e inferência efetiva. Atualizar índice, plano e estado dos registros, sem repetir integralmente as conferências.

Validação exigida no WSL: `lake build --wfail TheoLib theolib`; todos os `tests/*.lean` com `lake env lean -DwarningAsError=true`; demonstração existente; auditorias, fronteiras, links e `git diff --check`. Nenhuma consulta remota de CI. Verificações aprovam consequências formais condicionais, sem certificar exegese, adequação do referente ou totalidade real dos domínios.

## 9. Aceite e pendências

O aceite exige o cadastro das quatro proposições com premissas nomeadas, os três resultados, todos os controles, universos independentes e regressão integral sem avisos nem axiomas nas provas auditadas. Nenhuma alteração incompatível das APIs atuais.

Essa entrega tornará recuperável a cadeia **passagem → leitura → premissa bíblica assumida → representação/transporte → alcance no par escolhido**. A lei universal de `TheologyProper` continuará recebida como premissa independente em suas aplicações anteriores, até que uma ponte que cubra todos os pares seja justificada e aprovada. Não declarar esse trabalho como reconstrução completa da base bíblica da biblioteca.

**Verificação do desenho original:** inspeção dos modelos e registros locais, reaproveitamento das fontes já conferidas, conferência das referências alteradas e do diff. Sem alterações Lean, build, testes, commit, push ou consulta ao GitHub. A aprovação inicial das leituras e a aprovação posterior deste contrato foram registradas separadamente. A implementação foi autorizada e concluída: passaram no WSL o build de 152 tarefas, os 30 arquivos de testes e a demonstração. Os 38 controles e três resultados passaram nas 41 auditorias sem axiomas. As fichas registram resultados e limites; nenhuma consulta ao GitHub, commit ou push.
