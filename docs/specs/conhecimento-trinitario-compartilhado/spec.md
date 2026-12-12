# Contrato aprovado: da atribuição bíblica trinitária à cobertura divina

Data: 12 de dezembro de 2026.

**Estado:** o usuário aprovou a formulação compartilhada, as pontes pessoais e confessionais, os usos delimitados e a opção de índice canônico da [consolidação](../../teologia-propria/consolidacao-atribuicao-trinitaria-conhecimento.md). A aprovação distingue atribuição teológica e convenção de representação. O contrato recebeu aprovação posterior própria, incluindo organização dos dados, quantificação operacional, API e controles, e a implementação foi autorizada. Implementação e validação integral concluídas no WSL. As [fichas](../../teologia-propria/conhecimento-trinitario-resultados.md) registram os resultados e limites.

## 1. Objetivo e requisitos

Construir `DivineKnowledgeCoverage K` a partir de premissas bíblicas pessoais, representação e transportes explícitos, exaustividade pessoal e índice canônico para naturezas divinas possuídas. A lei alvo não será hipótese ou campo de uma premissa do caminho integrado.

| ID | Requisito |
|---|---|
| TK1 | Manter proveniência e significados próprios para Pai, Filho e Espírito |
| TK2 | Separar atribuição bíblica, verdade assumida, representação de conteúdos e transporte de conhecimento |
| TK3 | Obter alcance nos três nomes antes de fechar a cobertura de pares arbitrários |
| TK4 | Reutilizar `TrinityContext.Exhaustive` e acrescentar a condição canônica apenas no módulo da ponte |
| TK5 | Preservar pessoas distintas, natureza compartilhada e humanidade separada nas aplicações e controles de fidelidade |
| TK6 | Preservar o cadastro PB-K1–PB-K4, a ponte selecionada e todas as APIs atuais |
| TK7 | Não incorporar solução de Marcos 13:32, factividade, transmissão de atributos à humanidade ou teorias de tempo/consciência |

Fontes, edição e interpretações são reaproveitadas da consolidação aprovada e de sua revisão. Não há nova pesquisa documental neste desenho.

## 2. Organização e importações

Criar dois módulos:

| Arquivo | Responsabilidade e importações diretas |
|---|---|
| `TheoLib/Scripture/TrinitarianKnowledge.lean` | Cadastro pessoal, premissas e exposição de significado; importar somente `TheoLib.Core.Scripture` e `TheoLib.Core.Knowledge` |
| `TheoLib/TheologyProper/TrinitarianKnowledge.lean` | Representação, transportes e fechamento da lei; importar `TheoLib.Scripture.TrinitarianKnowledge`, `TheoLib.Core.Contexts` e `TheoLib.TheologyProper.Knowledge` |

Expor os novos módulos nas entradas `TheoLib/Scripture.lean` e `TheoLib/TheologyProper.lean`; a raiz e `Basic` continuarão reexportando as entradas existentes. Não mudar os campos de `Ontology`, `TrinityContext` ou `KnowledgeModel` nem as assinaturas anteriores.

O cadastro bíblico não importará o módulo da ponte, a lei alvo, Prolegômenos, perfis, exemplos ou legado. O novo módulo de ponte não importará esses quatro últimos grupos. Não ampliar o núcleo neutro com a convenção canônica ou com premissas teológicas globais.

## 3. Dados bíblicos pessoais e significados

Namespace: `TheoLib.Scripture.TrinitarianKnowledge`.

```lean
universe u

structure PersonalKnowledgeContext where
  Fact : Type u
  holds : Fact → Prop
  knownByFather : Fact → Prop
  knownBySon : Fact → Prop
  knownBySpirit : Fact → Prop

inductive Claim where
  | fatherFirstJohn320
  | sonJohn2117
  | spiritFirstCor21011
```

Esse é um contexto novo, sem modificar o significado genérico de `knownByGod` do cadastro anterior. O domínio de candidatos a fatos e a condição `holds` são compartilhados entre as três leituras nesta representação; justificar a adequação desse domínio na instância. Os três predicados de conhecimento são independentes como dados, sem atribuição, igualdade ou leis embutidas.

Definir `scripture C : ScriptureModel`, com os três identificadores afirmados e os significados:

| Identificador | Significado assumível | Proveniência e ponte |
|---|---|---|
| `fatherFirstJohn320` | `∀ f, C.holds f → C.knownByFather f` | PB-K1, 1João 3:20, com identificação contextual do Pai aprovada |
| `sonJohn2117` | `∀ f, C.holds f → C.knownBySon f` | PB-K8, João 21:17; acolhimento interpretativo da fala de Pedro e identificação de Jesus com o Filho aprovados |
| `spiritFirstCor21011` | `∀ f, C.holds f → C.knownBySpirit f` | PB-K6, 1Coríntios 2:10–11; leitura de alcance com plena divindade aprovada |

Os significados formalizam as leituras pessoais e suas pontes sistemáticas, não apenas o conteúdo literal dos versículos. Uma lei abrangente de conhecimento é assumida em cada premissa; a prova futura não descobrirá essa abrangência a partir de casos particulares. Atribuir os três identificadores à Escritura registra a interpretação admitida, sem provar seus significados.

```lean
structure PersonalKnowledgePremises (C : PersonalKnowledgeContext) : Prop where
  fatherFirstJohn320 : (scripture C).meaning .fatherFirstJohn320
  sonJohn2117 : (scripture C).meaning .sonJohn2117
  spiritFirstCor21011 : (scripture C).meaning .spiritFirstCor21011
```

Não fornecer esse registro automaticamente. Não acrescentar B universal ou `ScriptureTruthfulness` como requisito desta rota: os três significados já são assumidos nominalmente. Manter PB-K7/Marcos como limite documental obrigatório, sem novo campo de desconhecimento humano/divino ou harmonização. Não definir os predicados pessoais como cópias de uma relação onisciente padrão.

### Resultado público 1 — exposição da premissa

`personal_knowledge_claim_holds C hPremises claim : (scripture C).meaning claim`

Argumentos explícitos: contexto, registro de premissas e identificador. Prova por casos e projeção do campo correspondente. Expor a hipótese não prova exegese nem inspiração.

## 4. Correspondência e três transportes

No namespace `TheoLib.TheologyProper`:

```lean
universe u v w

structure PersonalKnowledgeRepresentation
    (C : TheoLib.Scripture.TrinitarianKnowledge.PersonalKnowledgeContext.{u})
    {O : Ontology.{v}} (K : KnowledgeModel.{v, w} O) where
  represents : K.Content → C.Fact → Prop
```

Argumentos comuns da ponte: `C`, `{O}`, `K`, `R : PersonalKnowledgeRepresentation C K` e `T : TrinityContext O`. Representação e transportes serão hipóteses separadas, sem campos de conhecimento alvo embutidos na correspondência:

- `hRepresentation : ∀ c, K.meaning c → ∃ f, C.holds f ∧ R.represents c f`.
- `hFatherTransport : ∀ c f, R.represents c f → C.knownByFather f → K.knows T.father T.divineNature c`.
- `hSonTransport : ∀ c f, R.represents c f → C.knownBySon f → K.knows T.son T.divineNature c`.
- `hSpiritTransport : ∀ c f, R.represents c f → C.knownBySpirit f → K.knows T.spirit T.divineNature c`.

Essa representação comum é escolha operacional aprovada neste contrato. Cada conteúdo verdadeiro deve corresponder a um fato que vale no domínio pessoal comum; o mesmo identificador e a mesma testemunha serão usados no transporte. Não exige bijeção, unicidade da testemunha ou que o domínio capture todas as verdades reais.

Cada transporte faz uma identificação semântica e pessoal substancial, justificada documentalmente. Nomes de campos e classificações não autenticam o referente. A igualdade de natureza não fornece os transportes nem autoriza trocar os portadores pessoais.

### Resultados públicos 2–4 — aplicação por pessoa

Assinaturas nomeadas, com argumentos nesta ordem:

| Resultado | Hipóteses após `C K R T` | Argumentos finais e conclusão |
|---|---|---|
| `father_knows_of_biblical_premise` | `hFather : (scripture C).meaning .fatherFirstJohn320`, `hRepresentation`, `hFatherTransport` | `content`, `hTrue : K.meaning content`; concluir `K.knows T.father T.divineNature content` |
| `son_knows_of_biblical_premise` | `hSon : (scripture C).meaning .sonJohn2117`, `hRepresentation`, `hSonTransport` | Mesmos argumentos; concluir o conhecimento em `T.son`, `T.divineNature` |
| `spirit_knows_of_biblical_premise` | `hSpirit : (scripture C).meaning .spiritFirstCor21011`, `hRepresentation`, `hSpiritTransport` | Mesmos argumentos; concluir o conhecimento em `T.spirit`, `T.divineNature` |

Cada prova obtém um fato por representação, aplica a premissa pessoal correspondente e transporta seu conhecimento. Não receber o registro completo quando apenas uma premissa é necessária. Não aplicar o teorema antigo de 1João a Filho/Espírito mediante renomeação que esconda a mudança de sujeito ou proveniência.

## 5. Índice canônico e fechamento estrutural

Definir, no módulo da ponte e no namespace `TheoLib.TheologyProper`:

```lean
def CanonicalPossessedDivineNature {O : Ontology} (T : TrinityContext O) : Prop :=
  ∀ person nature, O.hasNature person nature → O.isDivineNature nature →
    nature = T.divineNature
```

Essa definição não menciona `knows` ou a lei alvo. Regula apenas os índices de naturezas possuídas e classificadas divinas. Não impõe igualdade de uma natureza divina sem portador, unicidade global do tipo ou disjunção global humano/divino. Sua adoção é convenção de representação aprovada, distinta da admissão teológica da fórmula compartilhada.

### Resultado público 5 — cobertura a partir dos três alcances

`divine_knowledge_coverage_of_named_coverage K T hFatherCoverage hSonCoverage hSpiritCoverage hExhaustive hCanonical`

- Cada `h…Coverage : ∀ c, K.meaning c → K.knows T.<nome> T.divineNature c`.
- `hExhaustive : T.Exhaustive`.
- `hCanonical : CanonicalPossessedDivineNature T`.
- Conclusão: `DivineKnowledgeCoverage K`.

Método: para um par com posse e classificação divina, obter `O.IsDivinePerson person`, localizar o portador entre os nomes por exaustividade, identificar a natureza pelo índice canônico e usar o alcance do nome correspondente. Não identificar as três pessoas entre si.

Esse resultado é o passo estrutural e recebe os três alcances como hipóteses explícitas. Será apresentado como tal, não como a derivação bíblica integrada ou uma prova autônoma de conhecimento.

### Resultado público 6 — ponte integrada da base bíblica à lei

`divine_knowledge_coverage_of_trinitarian_scripture C K R T hPremises hRepresentation hFatherTransport hSonTransport hSpiritTransport hExhaustive hCanonical`

- `hPremises : PersonalKnowledgePremises C`.
- Demais hipóteses: exatamente as seções 4 e 5, sem `DivineKnowledgeCoverage` ou alcances nomeados como argumentos.
- Conclusão: `DivineKnowledgeCoverage K`.

Método: extrair as três premissas, obter os três alcances pelos resultados 2–4 e aplicar o resultado 5. A ficha deverá indicar o papel efetivo de PB-K1, PB-K8 e PB-K6 e de todos os transportes.

## 6. Fidelidade do contexto e hipóteses efetivas

Uma aplicação que se apresente como representação da Trindade deverá fornecer também `T.Distinct` e `T.ShareDivineNature`: três pessoas distintas, natureza indicada classificada divina e possuída pelos três. Essas condições terão provas explícitas nas instâncias positivas dos controles e ficarão identificadas nas fichas.

Não serão parâmetros redundantes dos resultados 2–6, pois o argumento de cobertura usa apenas os nomes, as leis de conhecimento e o fechamento dos pares. A conclusão lógica pode ser vacuamente satisfeita num contexto inadequado; essa limitação não será omitida ou confundida com certificação teológica. C2/C3, identidade dos referentes e adequação dos domínios não são provadas por rótulos.

O índice humano distinto de Cristo não recebe conhecimento automaticamente. Se uma natureza possuída é distinta do índice canônico, sua classificação adicional como divina conflita com `hCanonical`; isso é consequência local do fechamento. Sobreposição de classificações no próprio índice canônico continua possível sem uma premissa de disjunção. Não harmonizar Marcos 13:32 por nenhuma dessas consequências do modelo.

## 7. Controles semânticos exigidos

Criar `tests/TrinitarianKnowledge.lean`. Usar modelos construtivos, com ao menos três pessoas distintas, dois conteúdos verdadeiros distintos e vínculos de natureza explícitos nos casos positivos. A fidelidade positiva deve ser demonstrada, não apenas presumida por nomes.

| Controle | Resultado esperado |
|---|---|
| Cadastro pessoal | Três identificadores distintos e atribuições, sem obtenção automática de seus significados |
| Exposição dos significados | Aplicar o resultado 1 a cada premissa com a relação pessoal correta |
| Aplicações pessoais | Aplicar os resultados 2–4 a conteúdos verdadeiros com correspondências identificadas; manter pessoas e conteúdos distintos |
| Fechamento estrutural e integração | Aplicar separadamente os resultados 5 e 6 e depois a API antiga de `DivineKnowledgeCoverage` ao mesmo modelo |
| Premissas pessoais indispensáveis | Em três modelos, retirar conhecimento abrangente de origem apenas do Pai, Filho ou Espírito, mantendo representação, transportes, outras premissas e fechamento; refutar a lei alvo |
| Transportes indispensáveis | Em três modelos com todas as premissas bíblicas, retirar conhecimento alvo apenas do portador correspondente, mantendo os demais transportes e condições; refutar a ponte faltante e a lei |
| Representação indispensável | Todas as premissas pessoais e transportes satisfeitos, mas conteúdo verdadeiro sem representante e desconhecido no alvo; refutar representação e lei |
| Mesma testemunha | Conhecimento de fato ligado a outro conteúdo não fornece o conhecimento desejado sem a correspondência correta |
| Pessoa adicional | Alcances nos três nomes, natureza canônica e compartilhada, com quarta pessoa qualificada desconhecedora; exaustividade e lei falham |
| Natureza adicional possuída | Pessoas exaustivas e alcances no índice indicado, mas outro índice divino possuído é desconhecedor; canonicidade e lei falham |
| Natureza divina sem portador | Índice adicional distinto e classificado divino sem posse, com canonicidade e lei válidas; refutar a inferência de unicidade global dos índices divinos |
| Posse e classificação não fornecem saber | Contexto distinto, compartilhado, exaustivo e canônico com conteúdo verdadeiro desconhecido; refutar a lei sem premissas/transportes de conhecimento |
| Humanidade separada | Mesma pessoa possui natureza divina e humana distintas; a lei vale e o conteúdo verdadeiro pode ser desconhecido no índice humano não divino |
| Classificação sobreposta no canônico | Índice canônico classificado humano e divino; a condição canônica isolada não força disjunção e a lei aplica-se pela classificação divina |
| Índice distinto possuído | Se classificado divino, refutar canonicidade; com canonicidade, demonstrar que esse índice não pode ser divino, sem promover isso a disjunção global |
| Sem identidade pessoal/epistêmica automática | Conhecimento dos conteúdos verdadeiros nos três nomes não identifica pessoas; registros de conteúdos falsos podem diferir sem violar alcance |
| Sem factividade ou causa | A lei obtida não fornece `knows → meaning` ou uma regra automática de vontade/causa/decreto; predicados auxiliares apenas nos testes |
| Vacuidade e autenticidade | Contextos sem pares qualificados ou sem conteúdos satisfazem condições universais sem certificar existência divina ou domínio real completo; não contar como evidência positiva |
| Universos e compatibilidade | Fatos, pessoas/naturezas e conteúdos em níveis independentes; preservar cadastro e ponte PB-K1–PB-K4 e entradas antigas |

Não substituir contramodelos por tentativas de tática que falharam. Exemplos com relações incorretas controlam a força lógica das condições isoladas, sem atribuir erro às Escrituras ou a Deus. A auditoria de definições deve confirmar que a lei integrada não entrou num campo ou hipótese.

Auditar os seis resultados públicos e todos os teoremas de controle com `#guard_msgs`/`#print axioms`, exigindo ausência de axiomas, incluindo `sorryAx`, `Classical.choice`, `propext` e `Quot.sound`. A alternativa por equivalência de índices não será implementada neste incremento.

## 8. Fronteiras, documentação e validação

Criar dois arquivos de fronteira:

- `tests/PersonalKnowledgeImports.lean`: importar só o novo módulo bíblico; verificar cadastro/premissas/exposição e ausência de `CanonicalPossessedDivineNature`, da lei alvo, de contextos trinitários, Prolegômenos, perfis e legado.
- `tests/TrinitarianKnowledgeImports.lean`: importar só a nova ponte; verificar suas declarações e ausência de Prolegômenos, perfis, exemplos e legado.

Atualizar `PublicImports` e `BasicImports` para os registros e seis resultados. Ampliar o controle de `KnowledgeVocabularyImports` para a ausência do novo cadastro e da convenção no núcleo neutro. Preservar as expectativas dos testes anteriores e adicionar os três arquivos novos ao workflow, mantendo filtros e verificações existentes. O cadastro bíblico anterior não deve passar a importar a ponte nova por dependência invertida.

Criar fichas em `docs/teologia-propria/conhecimento-trinitario-resultados.md`, com fonte/edição/localizador, leitura aprovada, objeto, significado assumido, hipóteses usadas, inferência e limites de cada resultado. Referenciar a consolidação para as pontes confessionais e a revisão para a conferência; não duplicar pesquisas. Atualizar plano, índice e acompanhamentos afetados apenas após ações efetivas.

Validação exigida após implementação autorizada, no WSL: `lake build --wfail TheoLib theolib`; todos os `tests/*.lean` com `lake env lean -DwarningAsError=true`; demonstração existente; auditorias, fronteiras, links e `git diff --check`. Sem consulta ao GitHub ou à CI.

## 9. Aceite e registro desta entrega

O aceite exigirá seis resultados, controles completos e fronteiras, três proveniências pessoais efetivas no caminho integrado, universos independentes, regressão integral sem avisos e ausência de axiomas nas provas auditadas. Sem quebras de API, alteração do núcleo neutro ou novos axiomas globais.

A entrega verificará uma consequência condicional: **premissas bíblicas pessoais + representação e transportes + exaustividade e canonicidade → lei de alcance**. A verificação não autentica os referentes, não demonstra exegese e não resolve Marcos ou a cognição humana de Cristo.

O contrato foi aprovado em decisão própria e a implementação foi autorizada. Passaram no WSL o build de 158 tarefas, os 33 arquivos de testes e a demonstração. Os 68 controles e seis resultados passaram nas 74 auditorias sem axiomas. As fichas registram a execução e os limites. Foram inspecionados os módulos existentes e os registros pertinentes; as fontes aprovadas foram reaproveitadas, sem nova consulta. O desenho original foi documental. A implementação posterior acrescenta cadastro pessoal, ponte, entradas, testes e workflow; a execução efetiva está registrada nas fichas. Sem commit, push ou consulta ao GitHub.
