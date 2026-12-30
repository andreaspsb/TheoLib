# Fé e imputação — contrato Lean comparativo

Portão 2 aprovado pelo usuário, preservando a distinção entre recepção e exclusão expressa do ato de crer. O usuário aprovou a [leitura receptiva de Augsburgo IV.3 e a compatibilidade condicionada com Westminster XI.1–2](../../soteriologia/revisao-imputacao.md). As referências, edições, paráfrases e limites seguem a revisão. Este contrato recorta apenas a questão da imputação em um juízo individual.

## 1. Pergunta e alternativas

Quando Augsburgo diz que Deus conta esta fé como justiça, isso implica que o próprio ato de crer é a justiça creditada ao pecador? O que a ausência de mérito permite concluir?

A comparação admite coexistência, divergência sob hipótese adicional ou incompatibilidade no mesmo juízo. Examinar duas interpretações da mesma atribuição textual. Manter a frase de Augsburgo como dado próprio nas duas. A leitura receptiva é a adotada no Portão 1. A leitura substitutiva funciona como hipótese de contraste.

## 2. Organização e identidade

Criar quatro arquivos sob TheoLib/Profiles, cada um no namespace correspondente ao caminho, com autoImplicit desativado.

| Arquivo | Importações diretas |
|---|---|
| Imputation.lean | TheoLib.Soteriology.Justification |
| Augsburg/Imputation.lean | TheoLib.Profiles.Imputation |
| Westminster/Imputation.lean | TheoLib.Profiles.Imputation |
| Comparison/Imputation.lean | TheoLib.Profiles.Augsburg.Imputation e TheoLib.Profiles.Westminster.Imputation |

Reutilizar [JustificationConfession C J tDead p](../../../TheoLib/Soteriology/Justification.lean) com os mesmos universos de O e TM. Um só argumento de contexto para cada comparação, com C, J, tDead e p compartilhados. O momento identifica a morte de Cristo. Cada instância representa um juízo individual sobre p. Os resultados referem-se ao mesmo juízo por construção. Os controles devem exercitar a troca de pessoa ou de instância.

## 3. Vocabulário comum

Assinaturas esquemáticas. Os predicados falam do juízo de Deus e recebem primeiro o pecador e depois, quando pertinente, o Cristo em quem ele confia.

```lean
structure ImputationModel (O : Ontology) where
  faithCountedAsRighteousness : O.Person → O.Person → Prop
  actCreditedAsRighteousness : O.Person → Prop
  obedienceCredited : O.Person → O.Person → Prop
  satisfactionCredited : O.Person → O.Person → Prop
  acceptedAsRighteous : O.Person → Prop
  receivesChristAndRighteousness : O.Person → O.Person → Prop
  faithSoleInstrument : O.Person → O.Person → Prop
```

- `faithCountedAsRighteousness p x` representa a atribuição de IV.3 à fé de p em x, ainda sem decidir o referente da justiça. `actCreditedAsRighteousness p` diz que o próprio crer de p é contado como sua justiça nesse juízo. São proposições independentes até a introdução de uma regra de leitura.
- `obedienceCredited` e `satisfactionCredited` identificam conteúdos distintos. `acceptedAsRighteous` registra o veredito, separado da descrição do que foi imputado.
- `receivesChristAndRighteousness` especifica o objeto recebido pela fé. `faithSoleInstrument` expressa a exclusividade instrumental local de XI.2 como predicado interpretado, sem quantificação sobre uma teoria geral de instrumentos. Exigir também a recepção efetiva.
- A confiança, o fundamento na obra de Cristo, a recepção, a ausência de mérito e a graça vêm da confissão anterior. Manter distintos `J.believingEarnsJustification p` e `actCreditedAsRighteousness p`. Nenhuma regra global de equivalência ou exclusão entre eles.

## 4. Perfis e premissas semânticas

Em todas as cláusulas abaixo, x designa C.christ. Todas as estruturas confessionais e pontes são proposições.

**AugsburgIVProfile.** Exigir a confiança em x e a justificação graciosa fundada na obra de x por meio da confissão comum, além de `faithCountedAsRighteousness p x`. O campo de atribuição conserva o demonstrativo de IV.3. A base recebida do projeto inclui a ausência de mérito. A identificação da obediência como justiça creditada entra na interpretação contextual posterior.

**ReceptiveReading.** Formular uma implicação de mão única. Dadas a atribuição de IV.3, a confiança em x, a recepção pela fé e o fundamento na obra de x em tDead, concluir conjuntamente a aceitação de p como justo, a recepção de Cristo e de sua justiça e a imputação da obediência de x a p. A Apologia IV.56 fundamenta a recepção e a Fórmula, Declaração Sólida III.9–10,30–31, sustenta a identificação da obediência. A regra deixa em aberto se o ato é creditado, a satisfação como componente separado e a exclusividade instrumental. Essas distinções permitem testar o que Westminster acrescenta.

**SubstitutiveReading.** Sob a mesma atribuição e as mesmas condições pessoais, inferir `actCreditedAsRighteousness p`. Essa é a premissa adicional de contraste. A negação de mérito continua valendo. Para explicitar o caso de substituição integral, testar uma testemunha em que falta também a imputação da obediência. A contradição com XI.1 já ocorre pela afirmação positiva sobre o ato.

**WestminsterXIProfile.** Exigir a mesma confissão comum, aceitação como justo, obediência e satisfação de x creditadas a p, exclusão do ato de crer como justiça e recepção de Cristo e sua justiça pela fé como único instrumento. Distinguir em campos a negativa e os conteúdos positivos de XI.1 e a função de XI.2. Restringir a negativa formal ao ato de crer em discussão. A revisão registra a exclusão mais ampla da própria fé e das demais obediências evangélicas. Preservar a distinção entre escopo representado e artigo integral.

## 5. Resultados públicos exigidos

1. `receptive_acceptance_of_justification` usa o resultado `justification_of_atonement_and_faith` com Expiação, leituras, ponte, condição de pecador, confiança e condições adicionais. Acrescenta a atribuição de IV.3 e a regra receptiva. Produz o perfil de Augsburgo e os três resultados da leitura receptiva. Extrair fundamento e recepção da prova anterior. Dispensar Westminster nessa prova.
2. `receptive_profiles_coexist` recebe qualquer confissão comum efetiva e constrói uma extensão concreta de seus dados em que valem os dois perfis e a regra receptiva. Exigir uma prova existencial que preserve C, J, tDead e p, com o ato excluído. Uma testemunha fechada nos testes deve realizar também a base. Proibir assumir a conjunção dos perfis como premissa.
3. `substitutive_reading_conflicts_with_westminster` usa o perfil de Augsburgo e a regra substitutiva para derivar a imputação do ato e refutar o perfil de Westminster pelo campo negativo de XI.1. Mesma instância, pessoa e Cristo. A prova deve dispensar a negativa de mérito como razão da contradição.
4. `westminster_excludes_substitutive_reading` deriva, sob os dois perfis, a negação da regra substitutiva. Usar a atribuição positiva e as condições da confissão comum para evitar uma implicação vazia.

## 6. Controles semânticos obrigatórios

Em tests/Imputation.lean, fornecer modelos construtivos, provas das hipóteses preservadas e negação das conclusões afetadas.

1. Instanciar a continuidade desde a Expiação com as condições de aplicação explícitas. Exibir um crente concreto distinto de Cristo, com todos os antecedentes receptivos verdadeiros. Exercitar os quatro resultados.
2. Sobre a mesma base sem mérito, realizar em modelos distintos o ato creditado e o ato excluído, mantendo a atribuição de IV.3 verdadeira. Exibir também o caso de ato sem mérito creditado com obediência ausente. Isso testa a insuficiência do resultado anterior.
3. Preservar a leitura receptiva e todos os campos positivos de Westminster com ato creditado. Refutar Westminster apenas pela negativa. Mostrar assim que a leitura receptiva isolada deixa a negativa em aberto.
4. Retirar separadamente a satisfação e a exclusividade instrumental, mantendo o restante e a leitura receptiva. Refutar o perfil completo em cada caso. Retirar a atribuição de IV.3 com Westminster satisfeito e demonstrar que a regra substitutiva pode então valer por vacuidade.
5. Retirar a regra receptiva mantendo Augsburgo e a confissão comum, com obediência creditada falsa. Exibir a regra substitutiva com Augsburgo em uma testemunha consistente sem Westminster. Exibir Westminster com a mesma atribuição em uma testemunha consistente sem a regra substitutiva.
6. Usar dois pecadores distintos em um único modelo. Para um, realizar Augsburgo e a leitura substitutiva. Para o outro, realizar Westminster. Mostrar que transportar o resultado negativo exige identificar as pessoas. Variar também a instância de imputação para a mesma pessoa nos controles do item 2.

Cada controle deve explicitar a hipótese alterada. Casos sintéticos verificam independência lógica das premissas modeladas. A escolha da leitura histórica permanece fundamentada na revisão.

## 7. Validação e fechamento

Auditar os quatro resultados e todas as provas nomeadas de controle com `#print axioms`. Exigir zero dependências de axiomas, sem sorry, admit ou postulados novos. Preservar Core, Justificação, Expiação e perfis anteriores.

Criar tests/ImputationImports.lean, tests/AugsburgImputationImports.lean, tests/WestminsterImputationImports.lean e tests/ImputationComparisonImports.lean. Conferir acesso à API própria e isolamento por nomes conhecidos. O módulo comum exclui ambos os perfis. Cada perfil individual exclui o outro e a comparação. A comparação exclui legado, exemplos e perfis alheios ao recorte.

No WSL, executar na raiz do checkout:

```bash
lake build --wfail TheoLib.Profiles.Imputation TheoLib.Profiles.Augsburg.Imputation TheoLib.Profiles.Westminster.Imputation TheoLib.Profiles.Comparison.Imputation
lake env lean -DwarningAsError=true tests/Imputation.lean
lake env lean -DwarningAsError=true tests/ImputationImports.lean
lake env lean -DwarningAsError=true tests/AugsburgImputationImports.lean
lake env lean -DwarningAsError=true tests/WestminsterImputationImports.lean
lake env lean -DwarningAsError=true tests/ImputationComparisonImports.lean
lake env lean -DwarningAsError=true tests/Justification.lean
```

Na integração, atualizar agregadores pertinentes, workflow, índice e plano. Executar build integral de TheoLib e theolib com --wfail, todos os testes com avisos fatais e demonstração no WSL. Registrar fonte, inferência, continuidade, comparação, testemunhas e limites em docs/soteriologia/imputacao-resultados.md. Aplicar o isolamento de AGENTS.md em trabalho paralelo.

O alcance é a compatibilidade condicionada das duas formulações sobre fé e imputação. Permanecem abertas a equivalência dos sistemas, a intenção histórica integral, a exegese independente de Romanos 4 e a comparação de outras doutrinas de XI.1–2. [Implementação e validações locais concluídas](../../soteriologia/imputacao-resultados.md).
