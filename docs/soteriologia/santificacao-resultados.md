# Santificação — resultados e limites

O usuário aprovou a [formulação e os limites](revisao-santificacao.md) e o [contrato](../specs/santificacao/spec.md), incluindo a hipótese de fé viva e os três testes confessionais. Implementação local em 30/12/2026.

## Continuidade verificada

Em [Santificação](../../TheoLib/Soteriology/Sanctification.lean), justification_and_renewal_of_atonement chama [justification_of_atonement_and_faith](../../TheoLib/Soteriology/Justification.lean) com a mesma Expiação, pessoa, Cristo, fé e condição adicional. A data da morte pertence ao fundamento histórico. A regra renew aplica Tt 3 à graça recebida por esse fiel e fornece a renovação pelo Espírito. Rm 8 sustenta a capacidade de resistir ao pecado e Rm 6 a de viver para Deus. A prova compõe esses resultados para o mesmo indivíduo. A retirada da regra de renovação permite conservar a justificação sem essa conclusão.

A [camada bíblica](../../TheoLib/Scripture/Sanctification.lean) distingue atribuição e conteúdo das seis leituras. Gl 5 e Tg 2 sustentam a passagem ao serviço em amor sob hipótese explícita de fé viva. Ef 2, lido com o fundamento e a graça da Justificação, exclui o mérito das obras. O mérito do crer já é excluído pelo recorte anterior. As premissas de aplicação são parâmetros interpretativos. As provas não estabelecem uma cronologia nem resolvem a relação entre Tg 2.24 e Paulo.

Os [controles](../../tests/Sanctification.lean) incluem aplicação com condição adicional satisfeita e sua retirada, outro indivíduo, serviço sem justificação, capacidade sem exercício, contradição entre fé viva e falta de fruto sob a confissão, seis omissões de leituras com as regras preservadas, atribuição sem sentido verdadeiro e divergência de sujeito. Cinco casos retiram separadamente uma regra de aplicação com todas as leituras afirmadas e preservam as demais regras. Nos controles de mérito das obras mantém-se a negação do mérito do crer.

## Comparação verificada

Pergunta anterior aos testes. Em quais condições a corrupção remanescente em cada parte da pessoa excluiria a possibilidade de inteira santificação em amor nesta vida? A [base](../../TheoLib/Profiles/Sanctification.lean) separa estado atual, admissibilidade, amor, domínio do pecado, remanescente e risco futuro. [Westminster XIII](../../TheoLib/Profiles/Westminster/Sanctification.lean) e [Artigo XI](../../TheoLib/Profiles/Wesleyan/Sanctification.lean) são condições pessoais. A [comparação](../../TheoLib/Profiles/Comparison/Sanctification.lean) e suas [testemunhas](../../tests/SanctificationComparison.lean) dão os seguintes resultados.

1. Coexistência sob predicados distintos. Para o mesmo crente regenerado com a confissão comum, há dois estados admissíveis e duas partes distintas. O estado atual carece de amor perfeito. No outro, há amor integral a Deus e ao próximo, justiça, santidade, liberdade do domínio do pecado, luta e remanescente em ambas as partes. Fraqueza, ignorância, engano e risco posterior são possíveis ali. A testemunha demonstra consistência formal dessa interpretação.
2. Incompatibilidade condicionada. Se amor perfeito excluir todo remanescente, a testemunha exigida por XI contradiz Westminster aplicado a todos os estados admissíveis. Cada perfil isoladamente admite a exclusão em um modelo próprio. A hipótese adicional não é atribuída ao artigo metodista.
3. Alcance restrito. Mantendo a exclusão e exigindo imperfeição apenas agora, o outro estado é admissível e necessariamente distinto do atual. Nesse estado o risco posterior coexiste com ausência de remanescente. A restrição ao presente é um controle da interpretação modal, sem substituir a leitura documental de Westminster.

A admissibilidade expressa possibilidade para a pessoa nesta vida. A realização histórica e a legitimidade teológica de cada interpretação permanecem abertas. A revisão dá a cobertura das seis famílias. A comparação formal trata dos dois artigos selecionados.

## Validação local no WSL

- Lean 4.37.0. O build dirigido com lake build --wfail foi executado em duas etapas, primeiro TheoLib.Soteriology.Sanctification com a dependência TheoLib.Scripture.Sanctification e depois TheoLib.Profiles.Comparison.Sanctification com os perfis.
- Agregadores bíblico, soteriológico e confessional atualizados e cinco arquivos incluídos no [workflow](../../.github/workflows/lean_action_ci.yml). Build integral lake build --wfail TheoLib theolib concluído com 322 tarefas. Demonstração ./.lake/build/bin/theolib executada com saída de sucesso.
- Suíte de 89 arquivos tests/*.lean executada em ambiente lake env com lean -DwarningAsError=true por arquivo, incluindo Justification e Imputation. A comparação foi executada separadamente ao ser concluída. Após ajustes nos controles foram revalidados os arquivos afetados. Passaram as fronteiras [bíblica](../../tests/SanctificationScriptureImports.lean), [comum](../../tests/SanctificationImports.lean) e [comparativa](../../tests/SanctificationComparisonImports.lean).
- As 43 auditorias com #print axioms do recorte retornaram independência de axiomas, incluindo os sete teoremas de produção e as provas nomeadas dos controles. Validação local, sem execução remota da CI.
