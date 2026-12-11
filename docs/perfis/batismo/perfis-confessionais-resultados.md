# Perfis confessionais: fichas do primeiro recorte

Data: 10 de dezembro de 2026.

O usuário aprovou o [contrato restrito](perfis-confessionais.md) de comparação entre Westminster e BFM 2000, sobre destinatários do batismo. As fontes são [Westminster, edição OPC, XXVIII.4][W], e [BFM 2000, publicação SBC, VII][B]. As leituras formais, a assimetria dos registros e os limites de admissibilidade foram aprovados nesse contrato.

**Validação local concluída em 10/12/2026:** build de 67 tarefas, dez arquivos de testes e demonstrador passaram no WSL, sem avisos. Os quatro resultados públicos e os quinze controles novos passaram em dezenove asserções de ausência de axiomas. As declarações estão verificadas formalmente sob os contratos e fatos explicitados. Nenhum resultado remoto é alegado; o GitHub não foi consultado e o usuário poderá acompanhar a CI no VS Code.

## API, escopo e maturidade

`import TheoLib.Profiles` expõe os dois perfis e a comparação, sem fornecer suas premissas. `TheoLib` e `TheoLib.Basic` reexportam essa API. `TheoLib.Core` continua independente, e o legado permanece sob importação explícita.

O contexto abaixo é vocabulário para comparação. As hipóteses são específicas dos recortes documentais, fornecidas em registros de provas. Os resultados são condicionais a esses registros e aos fatos declarados sobre a pessoa. Não são novas doutrinas do núcleo comum das seis famílias.

As assinaturas completas e as provas estão nos arquivos vinculados. Cada ficha distingue o conteúdo da fonte, sua interpretação formal e a consequência demonstrada.

## D1 — Contexto de fatos

**Declaração:** [`TheoLib.Profiles.BaptismContext`](../../../TheoLib/Profiles/Baptism.lean#L16).

**Conteúdo:** dado `O : Ontology`, fornece quatro predicados sobre `O.Person`: profissão de fé e obediência, condição de filho pequeno, existência de genitor crente e crença em Cristo. O critério `admissible : O.Person → Prop` é fornecido separadamente para cada perfil.

**Fonte e interpretação:** vocabulário escolhido para expressar os trechos documentais sem fundir condições diferentes. Os nomes designam julgamentos fornecidos pelo modelo, sem inferir idade, fé ou filiação a partir da identidade de uma pessoa.

**Limites:** não oferece um algoritmo de detecção de fé, um conceito completo de salvação ou uma regra de administração pastoral. Admissibilidade neste recorte não significa que o rito aconteceu ou produziu regeneração.

## P1 — Premissas Westminster

**Declaração:** [`TheoLib.Profiles.Westminster.BaptismRecipients`](../../../TheoLib/Profiles/Westminster/Baptism.lean#L18).

**Conteúdo formal:**

- `professors : ∀ p, C.professesFaithAndObedience p → admissible p`.
- `infantsOfBelievers : ∀ p, C.isInfant p → C.hasBelievingParent p → admissible p`.

**Fonte e interpretação:** [Westminster XXVIII.4][W] fundamenta as duas condições positivas. Traduzir a prescrição de batizar por admissibilidade é o enfraquecimento interpretativo aprovado para este recorte.

**Escopo e limites:** perfil parcial desse documento, não toda a família reformada. As conversas, a exaustividade dos destinatários, a crença pessoal dos filhos pequenos e a eficácia do rito não integram o registro. Um valor desse registro é uma prova fornecida pelo chamador, sem instância global.

## P2 — Premissa BFM 2000

**Declaração:** [`TheoLib.Profiles.Bfm2000.BaptismRecipients`](../../../TheoLib/Profiles/Bfm2000/Baptism.lean#L18).

**Conteúdo formal:** `requiresBelief : ∀ p, admissible p → C.believesInChrist p`.

**Fonte e interpretação:** a descrição do batismo de quem crê em [BFM VII][B] fundamenta a condição necessária de destinatário, conforme a leitura aprovada. O modo de imersão e outros temas desse artigo estão fora do registro.

**Escopo e limites:** perfil parcial da BFM 2000. O registro não fornece a conversa, não identifica profissão com crença e não nega automaticamente crença a toda criança. A ausência da conversa é um limite do contrato formal, não uma negação atribuída à declaração.

## R1 — Admissibilidade por profissão, no recorte Westminster

**Declaração e prova:** [`Westminster.admissible_of_profession`](../../../TheoLib/Profiles/Westminster/Baptism.lean#L23).

**Enunciado:** dados `C`, um critério `admissible`, a prova `hProfile : Westminster.BaptismRecipients C admissible`, uma pessoa `p` e `hProfession : C.professesFaithAndObedience p`, conclui-se `admissible p`.

**Justificativa:** aplica-se o campo `professors` de P1. Sua fonte é a primeira condição de XXVIII.4. O resultado não exige prova de crença pessoal, não identifica profissão com crença e não acrescenta uma conversa à condição textual.

## R2 — Admissibilidade do filho pequeno de genitor crente

**Declaração e prova:** [`Westminster.admissible_of_infant_and_believing_parent`](../../../TheoLib/Profiles/Westminster/Baptism.lean#L29).

**Enunciado:** dados P1, `hInfant : C.isInfant p` e `hParent : C.hasBelievingParent p`, conclui-se `admissible p`.

**Justificativa:** aplica-se o campo `infantsOfBelievers`, fundamentado na segunda condição de XXVIII.4. As duas hipóteses são necessárias para esta aplicação; a ausência de crença pessoal não é requisito nem conclusão deste teorema.

**Limite:** a conclusão é admissibilidade no recorte. Não demonstra regeneração, obrigação pastoral completa ou aptidão de qualquer pessoa apenas porque é criança.

## R3 — Não admissibilidade sob ausência de crença

**Declaração e prova:** [`Bfm2000.not_admissible_of_not_believing`](../../../TheoLib/Profiles/Bfm2000/Baptism.lean#L22).

**Enunciado:** dados P2 e `hNotBelieving : ¬ C.believesInChrist p`, conclui-se `¬ admissible p`.

**Justificativa:** uma prova de admissibilidade forneceria crença por `requiresBelief`, contradizendo `hNotBelieving`. A consequência é construtiva: não exige decidir se a pessoa crê.

**Limite:** o teorema exige uma prova explícita da ausência de crença. Não produz essa prova a partir de idade ou filiação e não estabelece suficiência da fé para admissibilidade.

## R4 — Comparação de critérios sobre os mesmos fatos

**Declaração e prova:** [`Comparison.admissibility_differs`](../../../TheoLib/Profiles/Comparison/BaptismRecipients.lean#L14).

**Enunciado:** sobre o mesmo contexto `C`, dados `admissibleW`, `admissibleB`, os registros P1 e P2 correspondentes, e uma pessoa que satisfaz `isInfant`, `hasBelievingParent` e `¬ believesInChrist`, conclui-se `admissibleW p ∧ ¬ admissibleB p`.

**Justificativa:** combina R2 e R3. Do registro Westminster usa a condição dos filhos pequenos; do registro BFM usa a condição necessária de crença. Os dois critérios continuam separados.

**Limites:** a divergência vale sob todos os fatos fornecidos, incluindo a ausência de crença pessoal, que não é universalizada para crianças. A conclusão não é uma contradição lógica e não demonstra que os registros sejam incompatíveis para todo contexto.

## Exemplos e contramodelos

O [arquivo de controles](../../../tests/ConfessionalProfiles.lean) fornece contextos e critérios artificiais. Os nomes dos indivíduos identificam papéis locais do exemplo.

| Pessoa no contexto principal | Professa fé e obediência | Filho pequeno | Genitor crente | Crê | Critério W | Critério B |
|---|---|---|---|---|---|---|
| `professor` | Sim | Não | Não | Sim | Admite | Admite |
| `child` | Não | Sim | Sim | Não | Admite | Não admite |
| `believerOnly` | Não | Não | Não | Sim | Não admite | Admite |
| `outsider` | Não | Sim | Não | Não | Não admite | Não admite |

Os valores são escolhidos para o modelo, não uma tabela completa das doutrinas. Na linha `believerOnly`, as duas decisões são escolhas locais compatíveis com os registros parciais; elas não são impostas por suas leis. Na linha `child`, a divergência é obtida pelo teorema R4 sob os fatos apresentados.

Outro contexto muda a crença de `child` e conserva os demais fatos. Nesse caso, o mesmo critério satisfaz simultaneamente os dois registros, com uma criança efetivamente admitida. Assim, a ausência de crença no cenário divergente permanece uma hipótese local.

Os contramodelos adicionais mostram que o registro BFM não fornece suficiência geral da fé e que o registro Westminster não fecha uma lista de destinatários. Também refutam registros para políticas inadequadas, distinguem os predicados e mostram que a condição de filho pequeno isolada não força admissibilidade. Esses limites se referem à representação restrita aprovada, sem atribuir novas negações às fontes.

## Classificação e reprodução

A classificação do [contrato](perfis-confessionais.md#compartilhado-específico-e-ainda-não-estabelecido) permanece: vocabulário compartilhado para comparação, hipóteses específicas dos documentos e consequências condicionais com limites identificados. Não foi acrescentada uma regra doutrinária nova ao núcleo comum nem uma teoria completa do batismo.

O novo arquivo contém quinze controles e dezenove asserções de dependências, incluindo os quatro resultados públicos. A inspeção das assinaturas e dos campos complementa `#print axioms`: a ausência de axiomas adicionais não elimina as premissas confessionais fornecidas como argumentos.

Os comandos do [README](../../../README.md#build) cobrem build, dez arquivos de testes e demonstrador no WSL. O workflow inclui o novo controle e preserva os filtros de caminhos. A CI poderá ser acompanhada pelo usuário no VS Code, sem consulta automática ao GitHub.

[W]: https://www.opc.org/wcf.html
[B]: https://bfm.sbc.net/bfm2000/
