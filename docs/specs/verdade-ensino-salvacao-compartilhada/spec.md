# Contrato aprovado: verdade mínima do ensino salvífico

Data: 11 de dezembro de 2026.

**Estado:** contrato formal aprovado pelo usuário em 11/12/2026 e implementado em Prolegômenos. A aprovação documental da [consolidação](../../prolegomenos/consolidacao-verdade-ensino-salvacao-seis-familias.md) foi separada da aprovação da quantificação, API e controles. As [fichas](../../prolegomenos/verdade-ensino-salvacao-resultados.md) registram resultados e validação. Não houve consulta ao GitHub.

## 1. Objetivo e limites

Representar: **“O ensino necessário à salvação que Deus comunica por meio das Escrituras do Antigo e do Novo Testamento é verdadeiro.”**

Reutilizar `SalvationTeachingContext`, `ScriptureModel`, `DivineAffirmationModel` e `ScripturalTeachingLink`. A fidelidade entre o significado da afirmação e o do ensino permanece hipótese explícita, independente da atribuição e da nova veracidade restrita. Não alterar A, B, CD mínima, perfis ou significados existentes.

O contrato reaproveita as conferências da consolidação, com seus localizadores e limites, sem apresentar nova consulta direta às fontes. Não formaliza inerrância ampla, todos os atributos divinos, um catálogo de ensino ou uma certificação de interpretações.

## 2. Escolha de quantificação aprovada

Separar **disponibilidade da comunicação**, já representada em CD mínima, de **veracidade restrita**. Para um ensino necessário que disponha de comunicação, a nova premissa fornecerá uma testemunha que reúna atribuição escriturística, ligação ao ensino, atribuição divina e validade de seu significado.

Todas as condições pertencem à **mesma afirmação**. A testemunha verdadeira pode ser diferente da testemunha inicialmente fornecida por CD, mas deve representar o mesmo ensino. Não se garante a validade de toda representação ligada a ele.

Essa representação foi escolhida para preservar a API e a direção semântica existentes: primeiro obter `S.meaning c`; somente depois transportá-lo para `C.meaning t` por fidelidade explícita. O contrato não guarda `C.meaning t` como conclusão pronta no registro de veracidade. A formulação documental não escolheu automaticamente essa organização.

Alternativas não adotadas neste desenho: embutir verdade e disponibilidade na mesma lei duplicaria CD; exigir verdade de toda afirmação ligada ao ensino ampliaria a garantia para todas as representações; obter diretamente o significado do ensino no novo registro deixaria implícita a passagem interpretativa que o usuário pediu para separar.

## 3. API aprovada e implementada

Módulo implementado: `TheoLib/Prolegomena/SalvationTruthfulness.lean`, importando somente `TheoLib.Prolegomena.DivineCommunication`, no namespace `TheoLib.Prolegomena`.

```lean
namespace TheoLib.Prolegomena

universe u v

def TruthfullyDivinelyCommunicated {C : SalvationTeachingContext.{u}}
    (S : ScriptureModel.{v}) (D : DivineAffirmationModel S)
    (L : ScripturalTeachingLink C S) (t : C.Teaching) : Prop :=
  ∃ c, S.affirmed c ∧ L.expresses c t ∧ D.affirms c ∧ S.meaning c

structure SalvationCommunicationTruthfulness (C : SalvationTeachingContext.{u})
    (S : ScriptureModel.{v}) (D : DivineAffirmationModel S)
    (L : ScripturalTeachingLink C S) : Prop where
  soundNecessary : ∀ t, C.necessaryForSalvation t →
    DivinelyCommunicated S D L t →
    TruthfullyDivinelyCommunicated S D L t

end TheoLib.Prolegomena
```

Essas assinaturas foram aprovadas e implementadas no módulo. Nenhum novo dado representa leitores, textos ou autores. Não haverá axioma global ou instância que forneça o registro.

O antecedente de comunicação é intencional: a lei pode valer por vacuidade quando não há comunicação. Ela não fornece CD, S1 ou existência de uma afirmação por si só. Com CD fornecida e um ensino necessário, a vacuidade é eliminada pela testemunha já exigida. O domínio fornecido continua sem certificação de completude teológica real.

## 4. Quatro resultados implementados

Argumentos comuns explícitos: `C : SalvationTeachingContext.{u}`, `S : ScriptureModel.{v}`, `D : DivineAffirmationModel S` e `L : ScripturalTeachingLink C S`.

| Nome | Hipóteses adicionais | Conclusão |
|---|---|---|
| `divine_communication_of_truthful_communication` | `t` e `h : TruthfullyDivinelyCommunicated S D L t` | `DivinelyCommunicated S D L t`, descartando apenas a validade do significado |
| `truthful_communication_witness_of_necessary` | `hTruth : SalvationCommunicationTruthfulness C S D L`, `t`, necessidade de `t` e `hCommunicated : DivinelyCommunicated S D L t` | `∃ c, S.affirmed c ∧ L.expresses c t ∧ D.affirms c ∧ S.meaning c` |
| `salvation_communication_truthfulness_of_divine_truthfulness` | `hTruthfulness : DivineTruthfulness S D`, a B existente | `SalvationCommunicationTruthfulness C S D L` |
| `necessary_teaching_holds_of_salvation_communication_truthfulness` | `hCommunication : SalvationDivineCommunication C S D L`, `hTruth : SalvationCommunicationTruthfulness C S D L`, `hMeaning`, `t` e necessidade de `t` | `C.meaning t` |

Para o último resultado, manter a assinatura da ponte usada em CD:

```lean
hMeaning : ∀ c t, L.expresses c t → S.meaning c → C.meaning t
```

Primeiro aplicar CD, depois a veracidade restrita ao mesmo ensino e, finalmente, `hMeaning` à testemunha verdadeira obtida. Não exigir B universal nesse resultado. Na ponte que recebe B, aplicá-la à atribuição divina da testemunha comunicada; essa ponte não exige A, CD ou fidelidade interpretativa.

O uso de B como hipótese suficiente não a promove a doutrina comum. A nova lei não implica B universal, `ScriptureTruthfulness S` ou verdade de todos os identificadores. Tampouco se inverte `hMeaning`: a verdade de `C.meaning t` não fornece automaticamente `S.meaning c`.

## 5. Controles obrigatórios

Controles implementados em `tests/SharedSalvationTruthfulness.lean`. As limitações serão demonstradas com contramodelos construtivos, e não apenas pela falha de uma tática.

| Grupo | Critério de aceite |
|---|---|
| Aplicação e separação | Sob CD e veracidade restrita, obter testemunha com as quatro condições; o significado do ensino só decorre com `hMeaning` |
| Testemunha única no enunciado | Atribuição, ligação, atribuição divina e significado verdadeiros em afirmações distintas não fornecem uma testemunha conjunta. Refutar `TruthfullyDivinelyCommunicated` ao retirar cada condição separadamente, sem confundir isso com refutar a lei quando seu antecedente é falso |
| Troca de testemunha | Um ensino com uma representação falsa e outra verdadeira pode satisfazer a lei; ela não torna verdadeira a representação falsa nem exige unicidade |
| Hipótese de veracidade | Construir CD e transporte de significado com ensino/afirmações falsos, refutando a nova lei e a conclusão; comunicação sozinha não fornece verdade |
| Hipótese de fidelidade | Construir CD e nova lei válidas, com significado da testemunha verdadeiro e do ensino falso; refutar a ponte semântica e a conclusão sobre o ensino |
| Relação com B | Construir a nova lei a partir de B; inversamente, fornecer CD e nova lei com uma afirmação divina falsa fora das testemunhas salvíficas, refutando B e a veracidade escriturística universal |
| Escopo necessário | Um ensino não necessário pode ser comunicado sem testemunha verdadeira; isso não refuta a lei restrita |
| Disponibilidade distinta | Com necessário mas sem nenhuma comunicação, a lei restrita pode valer e CD falhar. Em sentido contrário, CD pode valer enquanto a lei restrita falha |
| Domínios vazios | Lei em contexto sem necessários ou sem ensinos não fornece existência; domínio de afirmações vazio com necessário refuta CD, embora permita vacuidade da nova lei |
| Direção semântica | Significado do ensino verdadeiro e da afirmação falso podem coexistir com a ponte `S → C`; não deduzir `C → S` |
| Recepção independente | As novas premissas e uma conclusão verdadeira não fornecem compreensão atual, fé ou salvação efetiva de leitores |
| Compatibilidade | Preservar assinaturas antigas e universos independentes; conferir o import direto e a exportação pública, sem imports de perfis, exemplos ou legado |

O teste negativo da veracidade deve fornecer efetivamente o transporte semântico; o teste negativo da fidelidade deve fornecer efetivamente a nova lei e CD. Não remover as duas hipóteses simultaneamente e atribuir a falha a uma só.

## 6. Critérios de integração e validação

- Exportar o novo módulo por `TheoLib/Prolegomena.lean`, mantendo o núcleo e os perfis existentes. Acrescentar controles de exportação às entradas públicas; não migrar ou substituir os resultados antigos.
- Incluir o novo arquivo explicitamente no workflow, conservando seus filtros. Não consultar o GitHub ou a CI remota.
- Auditar os quatro resultados públicos e os controles novos quanto à ausência de axiomas; sem `sorry`, `admit` ou premissas teológicas globais.
- Executar no WSL o build de `TheoLib` e `theolib`, os vinte arquivos de testes atuais e o novo, com avisos como erros, e a demonstração. Registrar apenas os resultados obtidos.
- Produzir uma ficha do recorte com fontes por referência à consolidação, hipóteses, limites e validação. Atualizar o documento do tema, o plano e o índice; outros acompanhamentos apenas se houver mudança efetiva de estado.

## 7. Execução e estado

O [plano de implementação](../../implementation_plan.md) registra a sequência aprovada. A implementação e seus controles seguem este contrato; as fichas são o registro da validação efetiva. A verificação de conformidade corresponde ao escopo de `$squad-quality`.

As assinaturas foram compiladas e os controles novos passaram no WSL, com avisos tratados como erros e auditorias sem dependência de axiomas; a validação integral consta das fichas. Sem commit, push ou consulta ao GitHub. A sexta etapa permanece em andamento.
