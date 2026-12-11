# Perfis confessionais: primeiro contrato de comparação

Data: 10 de dezembro de 2026.

**Estado:** contrato restrito aprovado pelo usuário em 10/12/2026, implementado e validado no WSL. Os perfis Westminster e BFM 2000, a comparação e os controles estão disponíveis, com [fichas dos resultados](perfis-confessionais-resultados.md). Não houve consulta ao GitHub. As seis famílias e o corpus geral do projeto permanecem os aprovados nos [fundamentos](../../fundamentos/fundamentos.md) e na [matriz](../../fundamentos/matriz-confessional.md).

## Objetivo e fronteira

Demonstrar como premissas documentais diferentes produzem consequências distintas, mantendo separados os fatos sobre as pessoas e os critérios confessionais de admissibilidade. Os primeiros perfis são parciais e identificados pelos documentos consultados, sem representar todas as posições de uma família.

A comparação usa a Confissão de Westminster, texto publicado pela OPC, XXVIII.4, e a BFM 2000, texto publicado pela SBC, VII. Batismo infantil, modo, eficácia, ocorrência do rito e regeneração são questões distintas. Este incremento trata apenas do recorte de destinatários; não altera C1–C5 nem transforma C6 em nova doutrina comum.

Permanecem as condições operacionais aprovadas: biblioteca pública, manutenção pelo usuário, Lean e Mathlib fixados, validação local pelo WSL, documentação em português e nomes e comentários de código em inglês. Não há nova interface, serviço ou requisito de escala.

## Fontes e interpretação aprovada

As sínteses são paráfrases de trabalho, conferidas diretamente em 10/12/2026.

| Fonte e localizador | Conteúdo relevante | Passagem proposta ao modelo |
|---|---|---|
| [Westminster, edição OPC, XXVIII.4][W] | O texto inclui os que professam fé e obediência a Cristo e também filhos pequenos de um ou de ambos os pais crentes | Duas condições positivas suficientes para o critério de destinatário deste recorte |
| [BFM 2000, publicação SBC, VII][B] | O texto descreve o batismo cristão como imersão de quem crê e relaciona o ato à fé no Salvador | A crença é condição necessária para o critério de destinatário deste recorte |

Em Westminster, a passagem de uma prescrição de batizar para admissibilidade é um enfraquecimento interpretativo explícito. A formalização inicial não representa obrigação ou deliberação pastoral completas. Na BFM, a passagem da descrição do batismo para uma condição de admissibilidade também é uma leitura formal, aprovada neste contrato restrito e revisável conforme as regras editoriais.

O requisito de imersão da BFM e as demais condições sacramentais de Westminster ficam documentados nas fontes e fora deste recorte. Nenhum dos perfis formais pretende resumir integralmente seu artigo ou documento.

## Escolha arquitetural aprovada

| Opção | Benefício | Custo ou limite | Encaminhamento |
|---|---|---|---|
| Mesmo contexto de fatos e critérios de admissibilidade separados | Compara a mesma pessoa sob hipóteses documentais diferentes | Exige fornecer cada critério e suas provas explicitamente | Adotada, conforme aprovação do usuário |
| Um único critério e todas as leis confessionais ativadas globalmente | Uso aparente mais curto | Mistura hipóteses alternativas e pode esconder o ponto exato de divergência | Rejeitada |
| Uma ontologia independente para cada tradição | Permite interpretações muito diferentes dos fatos | Dificulta identificar se o resultado mudou pela regra ou pelos dados | Adiar para casos que exijam essa distinção |

Os perfis são registros em `Prop`, sem axiomas globais ou instâncias que selecionem uma confissão automaticamente. Importar dois módulos permite mencionar os dois contratos; não fornece provas de nenhum deles.

## Vocabulário comum à comparação

`BaptismContext`, parametrizado por uma ontologia `O`, fornece os seguintes predicados sobre `O.Person`:

| Campo | Significado no recorte |
|---|---|
| `professesFaithAndObedience` | Profissão de fé e obediência a Cristo, conforme a condição textual de Westminster |
| `isInfant` | Filho pequeno, no sentido da categoria infants usada pela fonte |
| `hasBelievingParent` | Há pelo menos um genitor crente, abrangendo os casos de um ou ambos |
| `believesInChrist` | Crença em Cristo no sentido utilizado para o requisito do perfil BFM |

O critério `admissible : O.Person → Prop` é fornecido separadamente. Significa admissibilidade quanto ao destinatário, no recorte estudado, sem afirmar ocorrência do rito, salvação ou prontidão pastoral completa. Para comparar políticas, fornecer `admissibleW` e `admissibleB` sobre o mesmo contexto.

Os dados não são preenchidos a partir de um rótulo confessional. Em particular:

- Profissão de fé e crença não serão identificadas automaticamente.
- Ser filho pequeno não implicará automaticamente crer nem deixar de crer.
- Ter genitor crente não implicará automaticamente crença pessoal.
- Admissibilidade não será sinônimo de ter sido batizado, regenerado ou salvo.

Esses predicados são fornecidos e documentados pelo modelo; não são um algoritmo para detectar infalivelmente a fé ou os vínculos familiares de uma pessoa.

## Premissas dos dois perfis

### Recorte Westminster

Registro implementado `Westminster.BaptismRecipients C admissible`, no namespace `TheoLib.Profiles`, com duas leis:

1. `professesFaithAndObedience p → admissible p`.
2. `isInfant p → hasBelievingParent p → admissible p`.

As duas implicações são hipóteses do perfil parcial. O contrato não acrescenta as conversas nem uma enumeração exaustiva de todos os destinatários possíveis. A proveniência é Westminster XXVIII.4, não uma alegação genérica sobre todas as igrejas reformadas.

### Recorte BFM 2000

Registro implementado `Bfm2000.BaptismRecipients C admissible`, no namespace `TheoLib.Profiles`, com a lei:

`admissible p → believesInChrist p`.

A consequência por negação será `¬ believesInChrist p → ¬ admissible p`. O registro inicial não acrescenta `believesInChrist p → admissible p`: a suficiência isolada da fé para toda decisão de admissão não é estabelecida por este contrato restrito.

A assimetria entre os registros é intencional: uma fonte oferece condições positivas de destinatários no trecho escolhido; da outra será extraído inicialmente um requisito necessário. Isso não atribui à BFM a negação de qualquer condição que o registro não incluiu.

## Resultados condicionais implementados

| Resultado | Hipóteses efetivamente necessárias | Conclusão |
|---|---|---|
| Admissão da pessoa que professa fé e obediência, no recorte Westminster | Perfil Westminster e profissão de fé e obediência | `admissibleW p` |
| Admissão do filho pequeno de genitor crente, no recorte Westminster | Perfil Westminster, condição de filho pequeno e genitor crente | `admissibleW p` |
| Exclusão de quem não crê, no recorte BFM | Perfil BFM e `¬ believesInChrist p` | `¬ admissibleB p` |
| Divergência no caso de teste | Dois perfis, mesmo contexto, pessoa que é filho pequeno de genitor crente e hipótese explícita de ausência de crença pessoal | `admissibleW p ∧ ¬ admissibleB p` |

O quarto resultado compara critérios diferentes e não produz uma contradição lógica. Se alguém também exigir a equivalência dos dois critérios naquele caso, essa hipótese adicional entra em tensão com o resultado. O controle de equivalência identifica precisamente os pressupostos envolvidos.

A hipótese de ausência de crença no caso de teste é uma escolha local do exemplo, não uma proposição geral sobre crianças. Também há um controle em que uma criança satisfaz o predicado de crença e os dois contratos são simultaneamente satisfeitos por um critério comum. Isso impede apresentar os perfis parciais como conjuntos universalmente incompatíveis.

## Compartilhado, específico e ainda não estabelecido

| Classificação | Resultado do primeiro recorte |
|---|---|
| Compartilhado como vocabulário | Pessoas, fatos fornecidos e critério de destinatário permitem formular os dois perfis; isso dá continuidade ao tratamento de C6 |
| Específico de Westminster no contrato | As duas condições positivas de admissibilidade extraídas de XXVIII.4 |
| Específico da BFM no contrato | A crença como condição necessária extraída de VII |
| Consequência formal da comparação | Os critérios divergem para o caso de teste somente com os fatos adicionais explicitados |
| Não estabelecido por estes contratos | Uma regra doutrinária nova comum às seis famílias, equivalência entre profissão e crença, universalidade da ausência de fé infantil, suficiência geral da fé para admissão, lista exaustiva de destinatários e eficácia do rito |

Uma condição não derivável do registro parcial não é automaticamente rejeitada pelo documento confessional. Um modelo positivo em que os dois critérios concordam também não estabelece, sozinho, consenso doutrinário universal.

## Organização implementada

- `TheoLib/Profiles/Baptism.lean`: contexto de fatos usado na comparação.
- `TheoLib/Profiles/Westminster/Baptism.lean`: premissas e consequências do recorte Westminster.
- `TheoLib/Profiles/Bfm2000/Baptism.lean`: premissa e consequência do recorte BFM.
- `TheoLib/Profiles/Comparison/BaptismRecipients.lean`: consequências de comparar critérios no mesmo contexto.
- `TheoLib/Profiles.lean`: entrada que reúne definições e teoremas condicionais, sem instanciar perfis.
- `tests/ConfessionalProfiles.lean`: modelos testemunha, contramodelos e auditorias.
- `docs/perfis/batismo/perfis-confessionais-resultados.md`: fonte, interpretação, escopo, assinatura, premissas, prova e validação de cada declaração pública.

Os contratos são reexportados pela entrada principal e por `TheoLib.Basic`, mantendo `TheoLib.Core` independente, conforme os testes de API. O legado e suas antigas posições globais continuam fora das importações públicas. Não há uma estrutura que pressuponha todos os temas de uma tradição para usar um único resultado sobre batismo.

## Controles de aceitação

1. Um modelo com pelo menos um destinatário efetivamente admitido para cada perfil parcial, evitando validações apenas vacuamente verdadeiras.
2. As duas condições positivas de Westminster aplicadas separadamente, sem exigir crença pessoal como hipótese adicional na regra dos filhos pequenos.
3. O requisito BFM aplicado para refutar admissibilidade quando há prova de ausência de crença.
4. Duas políticas sobre os mesmos fatos, demonstrando a divergência no caso de teste com todas as hipóteses visíveis.
5. Um caso com filho pequeno crente e critério comum satisfazendo os dois registros, para limitar a alegação de incompatibilidade.
6. Um contraexemplo que mostre que os predicados de filiação, profissão e crença não foram fundidos pela definição.
7. Controles das conversas ausentes: não concluir suficiência geral da fé no registro BFM nem exaustividade do registro Westminster a partir das leis escolhidas. Esses limites se referem ao formalismo, sem atribuir negações às fontes.
8. Importar os dois perfis sem obter instâncias globais de suas premissas; conferir a coexistência de vocabulário e contratos.
9. Provas completas, avisos tratados como erros, inspeção de assinaturas e definições, auditoria executável com `#print axioms` e regressão dos nove arquivos atuais de testes.
10. Documentação de cada resultado e comandos locais reproduzíveis; inclusão dos novos controles no workflow existente, preservando seus filtros de caminhos.

A verificação local foi feita no WSL. O resultado da CI poderá ser acompanhado pelo usuário no VS Code, conforme sua preferência; não houve consulta automática ao GitHub.

## Decisões registradas e validação

- Confirmado pelo usuário: par Westminster × BFM 2000 e tema dos destinatários do batismo.
- Preservado dos fundamentos: perfis documentais, hipóteses explícitas e ausência de inclusão por silêncio ou maioria no núcleo comum.
- Aprovado e implementado: vocabulário, sentido restrito de admissibilidade, duas leis Westminster, requisito necessário BFM e controles acima.

Passaram no WSL `lake build --wfail TheoLib theolib`, os dez arquivos de testes listados no README e a execução do demonstrador. O build completo teve 67 tarefas, com avisos tratados como erros. Os quinze controles novos e os quatro resultados públicos passaram em dezenove asserções de ausência de axiomas. As hipóteses confessionais permanecem explícitas nas assinaturas; a auditoria não as elimina.

O novo teste foi escrito antes da implementação e falhou pela ausência de `TheoLib.Profiles`; passou após a implementação. Os nove arquivos anteriores continuaram passando, com as verificações de exposição da API, coexistência do legado e independência do núcleo atualizadas para os perfis.

As [fichas dos resultados](perfis-confessionais-resultados.md) documentam o que é compartilhado como vocabulário, o que pertence a cada perfil parcial e o que não é estabelecido pelos contratos. A entrega aprovada da etapa 5 está implementada e validada localmente. O workflow inclui os novos controles e conserva os filtros de caminhos; nenhum resultado remoto foi consultado ou alegado.

[W]: https://www.opc.org/wcf.html
[B]: https://bfm.sbc.net/bfm2000/
