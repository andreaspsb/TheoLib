# C1: fichas da autoridade normativa

Data: 10 de dezembro de 2026.

O usuário aprovou o [recorte operacional de C1](contrato-autoridade-normativa.md). Esta entrega implementa esse recorte, com premissas explícitas, em [Authority.lean](../../TheoLib/Prolegomena/Authority.lean). As fontes, localizadores e limites documentais estão na seção 2 do contrato: Fórmula de Concórdia, Westminster, Trinta e Nove Artigos, BFM 2000, Confissão EUB e Constituição das Assemblies of God de 2025. A classificação das premissas A e B do piloto permanece inalterada.

## Convenções

As oito declarações abaixo pertencem a `TheoLib.Prolegomena`, disponíveis por `import TheoLib.Prolegomena.Authority`, `import TheoLib.Prolegomena`, `import TheoLib` ou `import TheoLib.Basic`. O novo módulo importa somente `TheoLib.Core.Scripture`; o núcleo permanece independente dele. Não há axiomas globais nem instâncias que forneçam autoridade, interpretação, conformidade ou veracidade automaticamente.

`S` representa afirmações escriturísticas interpretadas; `T`, ensinamentos candidatos; `N`, uma política normativa; `endorses`, uma posição efetivamente adotada. Os identificadores de afirmações e ensinamentos têm universos independentes. A documentação de cada aplicação deve justificar a atribuição, o escopo e os vínculos interpretativos fornecidos.

## D1 — Contexto de ensinamentos

**Declaração:** `TeachingContext S`, estrutura de dados.

**Conteúdo:** fornece `Teaching`, `meaning`, `inScope`, `expresses` e `denies`. As duas últimas relações registram juízos interpretativos explícitos de expressão ou negação do conteúdo de uma afirmação de `S`.

**Fonte e interpretação:** escolha de modelagem aprovada nas seções 3–4 do contrato, para representar a avaliação de ensinamentos pela Escritura nas seis fontes documentais.

**Premissas e limites:** não requer autoridade ou veracidade para construir o contexto. Os vínculos não são definidos por equivalência de proposições nem inferidos de `meaning`. Uma prova de equivalência não demonstra proveniência textual ou fidelidade exegética. O escopo deve identificar o recorte de fé e ensino adotado.

## D2 — Política normativa

**Declaração:** `TeachingNorm T`, estrutura de dados.

**Conteúdo:** `requiresEndorsement t` representa exigência de acolher o ensinamento; `forbidsEndorsement t`, proibição de endossá-lo como conteúdo de fé ou ensino.

**Fonte e interpretação:** escolha operacional aprovada na seção 5 do contrato, motivada pelo papel de regra e critério de avaliação da Escritura nas fontes de C1.

**Premissas e limites:** os campos representam exigências, não fatos sobre conduta ou verdade. Proibição de endosso não exige censura ativa, disciplina ou um ato de rejeição. A estrutura não impõe coerência ou completude da política; a existência de uma posição conforme também não é garantida.

## H1 — Autoridade normativa

**Declaração:** `ScriptureNormativeAuthority S T N`, registro de provas em `Prop`.

**Conteúdo:** para uma afirmação `c` atribuída à Escritura e um ensinamento `t` no escopo, `requiresExpression` exige acolhimento quando `t` expressa `c`; `forbidsDenial` proíbe endosso quando `t` nega `c`.

**Fonte e interpretação:** tradução operacional aprovada na seção 5 do contrato, apoiada pelas seis fontes documentais de C1. As leis constituem uma premissa fornecida em cada aplicação; as referências não preenchem o registro automaticamente.

**Premissas e limites:** requer `S`, `T` e `N` explícitos e provas das duas leis. Não demonstra autoria divina, veracidade, suficiência, exclusividade de fontes, fechamento sob consequências ou avaliação de todas as controvérsias. Não impõe restrições automáticas a ensinamentos sem vínculos ou fora do escopo.

## D3 — Conformidade da posição

**Declaração:** `ConformsToTeachingNorm T N endorses`, definição em `Prop`.

**Conteúdo:** para cada ensinamento no escopo, a posição endossa o que a norma exige e não endossa o que ela proíbe.

**Fonte e interpretação:** distinção operacional aprovada na seção 6 do contrato entre norma e prática. Não é uma nova afirmação confessional de que toda comunidade sempre segue a norma.

**Premissas e limites:** a posição é fornecida separadamente. Autoridade normativa não produz sua conformidade. Conformidade não produz verdade sem hipóteses adicionais.

## T1 — Exigência de acolhimento

**Declaração:** `endorsement_required_of_scriptural_expression`.

**Enunciado:** dados autoridade normativa, afirmação escriturística, escopo e vínculo de expressão, a política exige endosso do ensinamento.

**Fonte e interpretação:** lei positiva aprovada nas seções 5 e 7 do contrato, motivada pelo papel normativo de C1 nas seis fontes.

**Hipóteses:** `hAuthority`, `hc : S.affirmed c`, `hScope : T.inScope t`, `hLink : T.expresses t c`.

**Conclusão e limite:** `N.requiresEndorsement t`. Aplica `requiresExpression`; não conclui endosso efetivo nem `T.meaning t`.

## T2 — Proibição de endosso

**Declaração:** `endorsement_forbidden_of_scriptural_denial`.

**Enunciado:** dados autoridade normativa, afirmação escriturística, escopo e vínculo de negação, a política proíbe endosso do ensinamento.

**Fonte e interpretação:** lei negativa aprovada nas seções 5 e 7 do contrato, motivada pelo papel avaliativo de C1 nas seis fontes.

**Hipóteses:** `hAuthority`, `hc : S.affirmed c`, `hScope : T.inScope t`, `hLink : T.denies t c`.

**Conclusão e limite:** `N.forbidsEndorsement t`. Aplica `forbidsDenial`; silêncio ou falta de apoio não fornecem `hLink`. Não conclui censura ativa nem comportamento observado.

## T3 — Endosso por uma posição conforme

**Declaração:** `endorsed_of_scriptural_expression_of_conformity`.

**Enunciado:** uma posição conforme à política endossa um ensinamento cuja expressão de uma afirmação escriturística exige acolhimento no escopo.

**Fonte e interpretação:** composição da lei positiva com a conformidade, conforme seções 6–7 do contrato. Não acrescenta uma afirmação histórica sobre igrejas ou pessoas.

**Hipóteses:** as de T1, `endorses` e `hConforms : ConformsToTeachingNorm T N endorses`.

**Conclusão e limite:** `endorses t`. Sem a premissa adicional de conformidade, T1 fornece apenas a exigência. O resultado não prova a verdade do conteúdo endossado.

## T4 — Ausência de endosso por uma posição conforme

**Declaração:** `not_endorsed_of_scriptural_denial_of_conformity`.

**Enunciado:** uma posição conforme à política não endossa um ensinamento cuja negação de uma afirmação escriturística veda endosso no escopo.

**Fonte e interpretação:** composição da lei negativa com a conformidade, conforme seções 6–7 do contrato.

**Hipóteses:** as de T2, `endorses` e `hConforms : ConformsToTeachingNorm T N endorses`.

**Conclusão e limite:** `¬ endorses t`. Requer conformidade explicitamente e não representa um ato adicional de censura ou disciplina.

## Controles e validação

[ScriptureAuthority.lean](../../tests/ScriptureAuthority.lean) contém quinze resultados de controle e dezenove asserções de ausência de axiomas: quatro teoremas públicos e quinze controles. Os modelos são sintéticos; não atribuem afirmações falsas à Bíblia real.

| Controle | Evidência formal |
|---|---|
| Exigências positivas e negativas efetivas | `authority`, `endorsement_required`, `denial_forbidden` |
| Posição conforme e suas consequências | `conformity`, `compliant_endorsement`, `compliant_denial_not_endorsed` |
| Norma pode ser desobedecida | `disobedience_refutes_conformity` |
| Equivalência proposicional não cria vínculos | `equivalence_does_not_supply_links` |
| Silêncio não gera proibição ou exigência | `silence_not_regulated` |
| Vínculo fora do escopo não basta | `outside_not_regulated` |
| Autoridade e conformidade não demonstram verdade | `authority_does_not_supply_truth`, `compliance_does_not_supply_truth` |
| Veracidade não fornece autoridade | `truth_does_not_supply_authority` |
| Relato de fala não endossa seu conteúdo | `quoted_content_not_required` |
| Verdade de um ensinamento exige ponte semântica apropriada | `aligned_truth_with_extra_premises` usa veracidade e alinhamento fornecidos separadamente |

As auditorias de ausência de axiomas não eliminam as hipóteses explícitas das assinaturas. A autoridade normativa e a conformidade continuam sendo premissas, mesmo quando as provas dos teoremas não dependem de axiomas globais.

O workflow inclui o novo arquivo, mantendo os filtros de caminhos. O registro da execução local desta entrega está ao final do [contrato](contrato-autoridade-normativa.md#10-organização-e-validação). A sexta etapa permanece em andamento: aplicação a passagens reais, suficiência, clareza e outros temas do inventário não são resolvidos por este recorte.
