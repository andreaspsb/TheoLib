# Efésios 2:8–9: resultados do exemplo integrado

Implementação: 12 de dezembro de 2026. Conferência textual reaproveitada: 11/12/2026.

**Estado:** implementação autorizada pela solicitação de continuidade após apresentação da revisão e do contrato. Código em [Examples/Ephesians289.lean](../../TheoLib/Examples/Ephesians289.lean), com importação explícita. Validação local registrada abaixo, sem consulta ao GitHub.

## Fonte e interpretação

A [revisão interpretativa](revisao-efesios-2-8-9.md) identifica a NAA 2017, os localizadores conferidos e as escolhas operacionais. Não houve nova consulta às fontes nesta implementação. O [contrato](../specs/exemplo-efesios-2-8-9/spec.md) fixa o contexto, os dois componentes e os limites.

O modelo distingue salvação, recepção pela graça mediante a fé, obras como fundamento e prática de boas obras. Não identifica salvação com justificação. A afirmação formal é um recorte condicional sobre pessoas no domínio fornecido que sejam salvas; não representa toda a passagem nem certifica a salvação de seus leitores.

`scripture` atribui à Escritura o recorte interpretado, sem provar seu significado para todo contexto. `teachingContext` recebe `necessary` explicitamente. `teachingLink` registra os dois componentes positivos e exclui um controle técnico de mesmo significado, sem atribuir a ele falsidade teológica. O modelo de atribuição divina e as leis permanecem fornecidos nas aplicações.

## Cinco resultados

| Declaração | Hipóteses e conclusão | Limite |
|---|---|---|
| `interpretation_preserves_meaning` | Projeta a fórmula composta sobre os dois componentes ligados | Coerência formal entre fórmulas escolhidas, sem prova de exegese |
| `grounding_of_necessary_teaching` | S1 e necessidade fornecidas produzem fundamento escriturístico para o identificador | Não cria necessidade salvífica ou verdade |
| `communication_of_necessary_teaching` | CD e necessidade fornecidas produzem testemunha de atribuição escriturística e divina ligada ao ensino | Não afirma o significado da testemunha |
| `truthful_witness_of_necessary_teaching` | CD, verdade restrita e necessidade fornecidas produzem uma testemunha verdadeira | Não exige B universal nem certifica outras interpretações |
| `meaning_of_necessary_teaching` | Acrescenta fidelidade explícita às hipóteses anteriores para concluir o significado do ensino | O lema de projeção pode ser fornecido expressamente; não se afirma sua indispensabilidade lógica no modelo concreto |

As quatro aplicações reutilizam as APIs canônicas de Prolegômenos. Não houve alteração das APIs existentes ou do exemplo de Efésios 4:25.

## Controles e limites verificados

[Ephesians289.lean](../../tests/Ephesians289.lean) contém 28 declarações de controle e 33 auditorias de ausência de axiomas, incluindo os cinco resultados públicos.

- O caso positivo contém pessoa no recorte e salva, duas atribuições sintéticas de necessidade e as leis não vazias. Aplica S1, CD, verdade restrita e o lema de fidelidade, sem fornecer B universal.
- Os componentes de graça/fé e de exclusão de obras como fundamento são extraídos separadamente. Uma conclusão oposta é refutada em modelo não vazio.
- O controle com significado equivalente não ganha procedência. Sua necessidade só é excluída condicionalmente sob S1 para esse fundamento.
- Diferentes predicados de necessidade são aceitos pelo mesmo contexto. S1 pode valer sem CD; CD pode valer em contexto onde o significado é falso e a verdade restrita falha.
- Pessoas salvas podem praticar boas obras. A fórmula parcial também não exige sua prática; esses são limites lógicos do recorte, não uma conclusão exegética sobre todo o v. 10.
- Uma pessoa com recepção pela fé no modelo não é automaticamente salva; casos fora do escopo, ausência de salvos e domínio vazio não fornecem salvação ou conteúdo por vacuidade.
- Os universos genéricos e a ausência de importação implícita foram conferidos. Os contramodelos genéricos de fidelidade permanecem cobertos pelos testes existentes, sem duplicá-los no exemplo.

As provas verificam consequências dos dados e das hipóteses. As necessidades positivas dos testes são sintéticas; não constituem nova tese comum sobre quais conhecimentos são requisitos de salvação de pessoas reais.

## Validação

O controle inicial falhou pela ausência da API antes da implementação. Passaram no WSL o build completo de 119 tarefas, os 22 arquivos de testes e a demonstração, com avisos tratados como erros. O novo arquivo, executado primeiro na regressão, inclui 28 controles e 33 auditorias sem dependência de axiomas. Os 21 testes anteriores também passaram, incluindo os contramodelos genéricos de fidelidade e os controles de importação pública.

O workflow inclui o novo arquivo, conserva os filtros e cobre os 22 arquivos de teste. A raiz, `Basic`, Prolegômenos e perfis continuam sem importar o exemplo. A demonstração não foi alterada. Sem commit, push ou consulta ao GitHub; a sexta etapa permanece em andamento.
