# Fé e imputação — resultados da comparação

O usuário aprovou a [leitura receptiva e a compatibilidade condicionada](revisao-imputacao.md) e, em seguida, o [contrato](../specs/imputacao/spec.md) com a exclusão expressa de Westminster em campo próprio. Recorte concluído e validado localmente na main.

## Pergunta e evidência

Atribuir à fé o reconhecimento de justiça em Augsburgo IV.3 implica creditar o próprio ato de crer como justiça? A revisão registra o texto de cada artigo e a inferência contextual. A [formalização de Augsburgo](../../TheoLib/Profiles/Augsburg/Imputation.lean) separa a atribuição textual das duas regras de leitura. A Apologia IV.56 e a Declaração Sólida III.9–10,30–31 fundamentam a leitura receptiva escolhida. O [perfil de Westminster](../../TheoLib/Profiles/Westminster/Imputation.lean) separa a negativa relativa ao ato de crer, os conteúdos creditados e a recepção instrumental. A negativa formal abrange apenas o ato estudado.

## Continuidade e comparação

A [comparação](../../TheoLib/Profiles/Comparison/Imputation.lean) usa o [vocabulário comum](../../TheoLib/Profiles/Imputation.lean) e os resultados da [Justificação](justificacao-resultados.md).

- `receptive_acceptance_of_justification` aplica `justification_of_atonement_and_faith`. Com a atribuição de IV.3, a confiança, a recepção e o fundamento obtidos na confissão anterior, a leitura receptiva permite concluir aceitação, recepção de Cristo e sua justiça e crédito da obediência de Cristo. A prova dispensa o perfil de Westminster.
- `receptive_profiles_coexist` constrói, para cada confissão de Justificação dada, uma extensão que satisfaz os dois perfis e a leitura receptiva, com exclusão do ato. Preserva a pessoa, Cristo, o modelo anterior e o instante da morte.
- `substitutive_reading_conflicts_with_westminster` deriva a imputação do ato sob a hipótese substitutiva e usa a negativa de XI.1 para refutar Westminster no mesmo juízo.
- `westminster_excludes_substitutive_reading` usa a atribuição afirmada e os antecedentes da fé para excluir a regra substitutiva quando ambos os perfis valem.

## Testemunhas e critérios de fechamento

Nos [testes semânticos](../../tests/Imputation.lean), cada testemunha usa a mesma condição adicional trivial explicitada no exemplo. A hipótese sobre condições de recepção não caracteriza integralmente os dois documentos.

| Grupo | Provas e resultado |
|---|---|
| 1. Continuidade | `base` parte das leituras da Expiação e do estado de morte. `continuity`, `coexistence`, `integral_substitution` e `exclusion` exercitam os quatro resultados com um crente distinto de Cristo. |
| 2. Mérito | `no_merit_both_ways` mantém a mesma justificação sem mérito e a atribuição positiva em duas instâncias com resultados opostos sobre o ato. `integral_substitution` admite ainda a ausência da obediência creditada. |
| 3. Negativa de XI.1 | `only_negative_changes` satisfaz Augsburgo, a leitura receptiva e todos os campos positivos exigidos de Westminster. Apenas a exclusão do ato falha. |
| 4. Alcance da leitura | `missing_satisfaction` e `missing_exclusivity` retiram separadamente a satisfação e a exclusividade instrumental. `vacuous_substitution` preserva Westminster e mostra que sem a atribuição de IV.3 a implicação substitutiva pode valer por antecedente falso. |
| 5. Independência | `integral_substitution` preserva Augsburgo enquanto refuta a leitura receptiva e Westminster. `exclusion` preserva ambos os perfis e refuta a leitura substitutiva. |
| 6. Identidade | `two_people` realiza a hipótese substitutiva e Westminster para pessoas diferentes na mesma instância. A contradição exige o mesmo sujeito e juízo. |

A coexistência é condicional à interpretação. O contramodelo que admite a imputação simultânea da obediência e do ato testa a força das hipóteses escolhidas. A questão histórica continua dependente da leitura das fontes. O alcance deixa em aberto a equivalência integral das tradições, a exegese independente de Rm 4 e as demais cláusulas de XI.1–2.

## Validação no WSL

- Build dirigido dos quatro módulos e build integral de TheoLib e theolib com --wfail concluídos. Demonstração executada com sucesso.
- Passaram os 84 arquivos Lean com -DwarningAsError=true, incluindo a regressão de Justificação. O teste semântico passou depois de explicitar a pessoa e a instância em duas aplicações de teoremas.
- As 23 auditorias com `#print axioms` confirmaram zero dependências de axiomas nos quatro resultados públicos e nas 19 provas nomeadas de teste.
- Os controles de [vocabulário comum](../../tests/ImputationImports.lean), [Augsburgo](../../tests/AugsburgImputationImports.lean), [Westminster](../../tests/WestminsterImputationImports.lean) e [comparação](../../tests/ImputationComparisonImports.lean) verificaram os nomes públicos e o isolamento contratado.
- Agregador de perfis, workflow de CI, índice e plano atualizados. A validação ocorreu localmente no WSL.
