# Contrato implementado: exemplo integrado de Efésios 2:8–9

Data: 11 de dezembro de 2026.

**Estado em 12/12/2026:** após apresentação da revisão e deste desenho, o usuário solicitou continuidade, autorizando a implementação. O exemplo e seus controles foram implementados conforme as escolhas da [revisão interpretativa](../../exemplos/revisao-efesios-2-8-9.md); as [fichas](../../exemplos/efesios-2-8-9-resultados.md) registram limites e validação. Não houve consulta ao GitHub.

## 1. Objetivo

Aplicar S1, CD mínima e verdade mínima a uma representação delimitada da passagem, com necessidade salvífica, atribuição divina, veracidade e fidelidade explícitas. Nenhuma aplicação preencherá automaticamente essas hipóteses para a Bíblia real.

Manter Core e Prolegômenos independentes do exemplo: módulo implementado `TheoLib/Examples/Ephesians289.lean`, namespace `TheoLib.Examples.Ephesians289`, importando apenas os módulos necessários de Prolegômenos. Importação explícita pelo usuário; não exportar o exemplo pela raiz, `Basic`, Prolegômenos ou perfis. Preservar todas as APIs atuais e a demonstração existente.

## 2. Contexto e proposições implementados

Assinaturas implementadas e compiladas:

```lean
universe u

structure SalvationContext where
  Person : Type u
  inScope : Person → Prop
  saved : Person → Prop
  receivedByGrace : Person → Prop
  receivedThroughFaith : Person → Prop
  worksAsGroundOfSalvation : Person → Prop
  performsGoodWorks : Person → Prop

def GraceFaithNotWorks (C : SalvationContext.{u}) : Prop :=
  ∀ p, C.inScope p → C.saved p →
    C.receivedByGrace p ∧ C.receivedThroughFaith p ∧
      ¬ C.worksAsGroundOfSalvation p

def GraceThroughFaith (C : SalvationContext.{u}) : Prop :=
  ∀ p, C.inScope p → C.saved p →
    C.receivedByGrace p ∧ C.receivedThroughFaith p

def NotWorksAsGround (C : SalvationContext.{u}) : Prop :=
  ∀ p, C.inScope p → C.saved p → ¬ C.worksAsGroundOfSalvation p
```

Os campos são julgamentos fornecidos. `receivedThroughFaith` qualifica a recepção no modelo; não gera uma implicação de fé para salvação. `performsGoodWorks` não participa das três fórmulas: sua independência é necessária aos controles sobre a exclusão indevida de boas obras. O domínio não é automaticamente identificado com os destinatários históricos da carta.

## 3. Representação da afirmação e dos ensinos

- `Claim`: um identificador `graceFaithNotWorks`, representando o recorte interpretado, não toda a passagem.
- `scripture C : ScriptureModel`: significado desse identificador é `GraceFaithNotWorks C`; `affirmed` é `True` para ele. A atribuição é a entrada interpretativa documentada que se propõe aprovar, sem assumir a verdade da fórmula para todo `C`.
- `Teaching`: três identificadores, `graceThroughFaith`, `notWorksAsGround` e `unlinkedControl`.
- `teachingContext C necessary : SalvationTeachingContext`, com `necessary : Teaching → Prop` recebido explicitamente. Significados: `GraceThroughFaith C`, `NotWorksAsGround C` e, no controle sem ligação, `GraceThroughFaith C` novamente.
- `teachingLink C necessary : ScripturalTeachingLink (teachingContext C necessary) (scripture C)`: relaciona a afirmação aos dois componentes positivos; não a relaciona ao controle sem procedência registrada.
- `D : DivineAffirmationModel (scripture C)` permanece fornecido a cada aplicação; não fixar `D.affirms` ou criar uma lei de comunicação por padrão.

O controle com mesmo significado não recebe automaticamente a mesma procedência. Não rotular globalmente esse identificador como teologicamente falso, desnecessário ou proibido: trata-se de controle técnico sem ligação registrada. Sob S1 para esse fundamento, sua falta de ligação permite inferir condicionalmente que ele não recebe necessidade; isso não classifica um conteúdo bíblico real.

O lema público `interpretation_preserves_meaning C necessary` demonstra:

```lean
∀ c t, (teachingLink C necessary).expresses c t →
  (scripture C).meaning c → (teachingContext C necessary).meaning t
```

A prova abre o identificador e projeta os componentes da fórmula composta. Essa prova estabelece coerência entre representações escolhidas, não a fidelidade exegética do texto. O resultado integrado receberá a mesma ponte como argumento explícito, permitindo ao leitor inspecionar a dependência e fornecer esse lema expressamente.

## 4. Quatro aplicações integradas

Argumentos comuns: `C`, `necessary`, ensino `t` e `hNecessary : necessary t`. Quando usados, `D`, as leis e a ponte de significado serão argumentos explícitos.

| Resultado implementado | Hipóteses adicionais | Conclusão e API reutilizada |
|---|---|---|
| `grounding_of_necessary_teaching` | `hSufficiency : SalvationContentSufficiency (teachingContext C necessary) (ScripturallyExpressed (scripture C) (teachingLink C necessary))` | `ScripturallyExpressed (scripture C) (teachingLink C necessary) t`, pela aplicação canônica de S1 |
| `communication_of_necessary_teaching` | `D` e `hCommunication : SalvationDivineCommunication ...` | Testemunha com atribuição escriturística, ligação a `t` e atribuição divina, pela API de CD |
| `truthful_witness_of_necessary_teaching` | `D`, `hCommunication` e `hTruth : SalvationCommunicationTruthfulness ...` | Testemunha com as três condições anteriores e `(scripture C).meaning c`, pela API de verdade restrita |
| `meaning_of_necessary_teaching` | `D`, `hCommunication`, `hTruth` e `hFidelity` com a assinatura da seção 3 | `(teachingContext C necessary).meaning t`, pelo teorema canônico integrado de verdade mínima |

As reticências na tabela denotam os mesmos quatro argumentos fixados: `teachingContext C necessary`, `scripture C`, `D` e `teachingLink C necessary`. Não constituem campos omitidos a preencher com `True`.

O exemplo terá cinco resultados públicos: o lema de coerência formal e as quatro aplicações. As aplicações de comunicação e verdade não precisam receber S1 como hipótese redundante: CD já fornece disponibilidade; o primeiro resultado demonstra o uso independente de S1. A conclusão do último poderá ser aplicada nos testes a uma pessoa, com provas adicionais de `inScope` e `saved`, para extrair graça/fé ou a exclusão de obras como fundamento. Não haverá resultado de salvação pessoal sem essas hipóteses.

Por serem fórmulas projetadas de uma única afirmação composta, a verdade dessa afirmação pode sustentar ambos os componentes, inclusive por projeção direta. O contrato não afirma independência lógica dos componentes ou indispensabilidade absoluta de cada hipótese na representação concreta. Preserva as dependências das APIs utilizadas e a visibilidade das escolhas.

## 5. Necessidade salvífica: condição de aplicação

`necessary` não terá definição positiva global ou instância padrão. C5, relevância salvífica e verdade de um conteúdo não são provas automáticas de que seu conhecimento seja requisito de salvação. O contrato não propõe essa nova classificação confessional.

Em aplicações reais, o juízo fornecido deverá indicar seu fundamento e seu sentido; se se pretender adotá-lo como nova tese comum, será necessária análise e aprovação próprias. Neste incremento, a integração é condicional a esse juízo, e as atribuições positivas dos testes são sintéticas.

É permitido fornecer leis consistentes com um contexto sem ensinos necessários, mas isso não será apresentado como realização substantiva do exemplo. Os testes positivos devem conter pessoa no recorte salva e pelo menos um componente julgado necessário, com testemunhas e leis não vazias.

## 6. Controles obrigatórios

Controles implementados em `tests/Ephesians289.lean`, com contramodelos construtivos e auditoria das provas.

| Critério | Verificação exigida |
|---|---|
| Aplicação substantiva | Instanciar pessoa no recorte e salva, com graça/fé verdadeiras, obras como fundamento falsas e necessidade positiva; aplicar os quatro resultados e o lema, sem B universal |
| Componentes e fidelidade | Verificar separadamente as duas projeções, a inexistência de ligação do controle técnico e a coerência formal do lema; refutar a passagem do mesmo recorte para uma conclusão oposta em modelo não vazio |
| Procedência distinta de equivalência | `unlinkedControl` tem mesmo significado de um componente positivo, mas não é `ScripturallyExpressed`; significado igual não cria ligação |
| Necessidade fornecida | O mesmo contexto, afirmação e ligação admitem diferentes predicados `necessary`. Não obter um juízo positivo apenas de C5 ou dos nomes dos construtores |
| Camadas distintas | S1 pode valer sem atribuição divina; CD pode valer em contexto onde o significado composto é falso e a verdade restrita falha. Nenhuma dessas camadas fornece sozinha a conclusão semântica |
| Transporte interpretativo | Aplicar `interpretation_preserves_meaning` explicitamente; não alegar que sua ausência refuta uma fórmula cuja projeção já é demonstrável. Reaproveitar por referência os contramodelos genéricos de fidelidade da biblioteca, preservados na regressão |
| Salvação pessoal | Fórmulas condicionais compatíveis com pessoa não salva e até com ausência de salvos; não concluir salvação de todo leitor ou que recepção pela fé implique, sozinha, `saved` |
| Obras | Modelo com pessoa salva praticando boas obras e sem obras como fundamento satisfaz o recorte; outro modelo sem prática também satisfaz a fórmula selecionada. Não obter conclusão normativa ou universal sobre o v. 10 |
| Escopo | Pessoa fora de `inScope` não é automaticamente coberta pelo resultado; domínio vazio ou ausência de salvos permitem vacuidade e não substituem o teste positivo |
| Compatibilidade e universos | Pessoa em universo genérico, import explícito, ausência do exemplo pela raiz e preservação de todos os testes anteriores |

Os modelos negativos sobre obra/fé/escopo não são novas teses exegéticas. Mostram limites das fórmulas escolhidas. O teste com sentido oposto deve usar caso salvo não vazio; uma implicação vazia não demonstraria esse limite.

## 7. Integração, aceite e execução futura

- Implementação autorizada pela solicitação de continuidade após apresentação deste contrato e da interpretação operacional. Sem alteração dos módulos genéricos, dos perfis ou do exemplo de Efésios 4:25.
- Acrescentar o novo teste ao workflow, preservando filtros; atualizar controles de importação pública para rejeitar importação implícita do exemplo. A demonstração permanece inalterada.
- Verificar os cinco resultados públicos e os controles novos sem dependência de axiomas; sem `sorry`, `admit` ou leis teológicas globais.
- Executar no WSL o build de `TheoLib` e `theolib`, os 21 arquivos de testes atuais e o novo, com avisos como erros, e a demonstração. Registrar a validação efetivamente obtida em uma ficha do exemplo.
- Manter fonte, interpretação, hipótese de necessidade, atribuição divina, lei restrita e fidelidade distinguíveis nas fichas. A verificação formal não será apresentada como prova da exegese.

O [plano de implementação](../../implementation_plan.md) registra a sequência executada. A verificação de conformidade corresponde ao escopo de `$squad-quality`; resultados efetivos nas fichas. Não houve commit, push ou consulta ao GitHub.
