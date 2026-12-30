# Justificação — contrato Lean proposto

Portão 2 aprovado pelo usuário, incluindo a ligação com a Expiação e o tratamento das condições confessionais. A [revisão das seis famílias](../../soteriologia/revisao-justificacao.md) registra o Portão 1 aprovado, as fontes, as inferências e os limites.

> Por sua graça, Deus justifica o pecador mediante a fé em Jesus Cristo, que morreu na cruz pelos nossos pecados.

## 1. Pergunta e recorte

Como passar da morte de Cristo pelos nossos pecados à justificação de uma pessoa? Que hipótese permite fazer essa passagem quando um perfil também requer arrependimento? A fé como recepção permite decidir entre imputar a fé e imputar a justiça de Cristo?

Proponho representar uma aplicação individual condicionada. A morte é o acontecimento já formalizado. A obra de Cristo fundamenta o benefício. A fé da pessoa nesse Cristo é a via de recepção, sem conferir mérito. O sujeito que justifica é Deus, fixado no significado dos predicados. O instante da morte identifica o fundamento histórico e deixa livre o momento da aplicação.

## 2. Cadastro bíblico e limites da interpretação

TheoLib/Scripture/Justification.lean importa exclusivamente TheoLib.Core.Scripture. Namespace TheoLib.Scripture.Justification. Usar o [padrão da Expiação](../../../TheoLib/Scripture/Atonement.lean), com autoImplicit false em ambos os módulos.

JustificationBiblicalContext (Subject : Type u) fornece christ e três predicados independentes sobre o sujeito da obra. Cada Claim é afirmada no ScriptureModel, com meaning aplicado a B.christ. JustificationPremises B reúne os três sentidos como premissas. A atribuição de uma afirmação não prova sua verdade.

| Claim | Predicado | Interpretação reaproveitada da revisão |
|---|---|---|
| rom32128Grace | graciousJustificationThroughRedemption | Rm 3.21–28 associa a justificação gratuita à redenção em Cristo. |
| rom51To10Blood | justificationByBloodThroughFaith | Rm 5.1,8–9 relaciona justificação pela fé e pelo sangue do Cristo morto pelos pecadores. |
| gal21521Faith | faithDirectedToChristForJustification | Gl 2.15–16,20–21 explicita a direção da fé e exclui as obras da lei como fundamento. |

At 10.39–43 fica como evidência contextual para o perdão. A identidade entre perdão e justificação permanece aberta. Cada leitura acima trata do ensino da passagem. A fé de uma pessoa concreta será fornecida separadamente.

## 3. Domínio e premissas de aplicação

TheoLib/Soteriology/Justification.lean importa somente TheoLib.Scripture.Justification e TheoLib.Soteriology.Atonement. Namespace TheoLib.Soteriology. Reutilizar O, TM, C, SM, R, A e tDead com os universos e tipos da [Expiação](../../../TheoLib/Soteriology/Atonement.lean). Assinaturas esquemáticas:

```lean
structure JustificationModel (TM : TemporalModel O) where
  sinner : O.Person → Prop
  trusts : O.Person → O.Person → Prop
  groundedInWork : O.Person → O.Person → TM.Moment → Prop
  receivesByFaith : O.Person → O.Person → Prop
  believingEarnsJustification : O.Person → Prop
  godJustifiesByGrace : O.Person → Prop
```

Em groundedInWork p x t, a obra de x que inclui sua morte em t fundamenta a justificação de p. Em receivesByFaith p x, a confiança em x é o meio de recepção do benefício por p. Esses dois predicados constituem as razões interpretativas da conclusão. O primeiro preserva a contribuição de toda a obra de Cristo. O segundo explicita mais do que a classificação de p como crente.

`ApplicationConditions O` fornece `additional : O.Person → Prop`. Exigir prova de additional p, com significado declarado por quem instancia o modelo. Restringir esse campo a condições de recepção. Excluir a própria justificação, a confissão final e equivalentes como condições. Essa restrição é responsabilidade da revisão da instância, pois Lean aceita predicados arbitrários. Usar arrependimento nos exemplos batista e pentecostal. Uma condição trivial representa a hipótese adicional de dispensar outras exigências naquele modelo.

`JustificationBridge B C SM R A J K tDead : Prop` recebe B sobre O.Person, J como modelo e K como condições. Campos obrigatórios, todos condicionais salvo a identidade:

1. `sameChrist` identifica B.christ com C.christ. Transportar as leituras uma vez. Nas regras seguintes x é C.christ e p varia sobre O.Person.
2. `ground` usa o sentido de Romanos 3 e de Romanos 5 sobre x, `AtonementConfession C SM R A tDead`, sinner p e K.additional p para estabelecer groundedInWork p x tDead. O fundamento em favor de p não afirma por si que p recebeu o benefício.
3. `reception` usa os sentidos de Romanos 5 e Gálatas 2, sinner p e trusts p x para estabelecer receivesByFaith p x e a negação de believingEarnsJustification p. A leitura conjunta sustenta o sentido aprovado de fé receptiva. A negação do mérito é uma interpretação explícita da gratuidade e da exclusão da vanglória. Incluir também o sentido de Romanos 3 nesta regra.
4. `applyGrace` exige para a mesma pessoa o fundamento em x no instante tDead, a recepção pela fé em x, a ausência de mérito do ato de crer e K.additional p. Conclui godJustifiesByGrace p. Essa é a premissa teológica de aplicação. A seleção das condições pertence a cada instância.

`JustificationConfession C J tDead p : Prop` reúne sinner p, trusts p C.christ, groundedInWork p C.christ tDead, receivesByFaith p C.christ, ¬ believingEarnsJustification p e godJustifiesByGrace p. A conclusão preserva a distinção entre a confiança e seu papel na recepção.

## 4. Resultados exigidos

1. `justification_claim_holds` extrai de JustificationPremises o sentido de qualquer Claim.
2. `justification_of_atonement_and_faith` recebe a confissão da Expiação, as premissas bíblicas da Justificação, a ponte, sinner p, trusts p C.christ e K.additional p. Aplicar as três regras e concluir JustificationConfession para p.
3. `atonement_and_justification_of_scripture` recebe os dados originais da Expiação (premissas, ponte e estado de morte), as hipóteses do resultado 2 exceto a confissão da Expiação e nenhuma conclusão pronta. Usar `atonement_confession_of_scripture` seguido do resultado 2. Entregar a conjunção das duas confissões no mesmo C e tDead. Os contextos bíblicos distintos devem identificar seus sujeitos com C.christ pelas respectivas pontes. Nenhuma nova prova da ressurreição é necessária.

## 5. Controles em tests/Justification.lean

Construir testemunhas concretas e provar as hipóteses mantidas e a negação da conclusão afetada. A retirada testa a dependência do argumento escolhido.

1. Caso positivo com a ponte real da Expiação e duas pessoas pecadoras distintas, uma crente e outra sem fé. Exercitar os três resultados e demonstrar que a segunda pode permanecer sem justificação no mesmo modelo.
2. Manter a Expiação e a fé e retirar apenas applyGrace. Satisfazer fundamento e recepção com godJustifiesByGrace falso. Repetir para ground e reception separadamente, tornando falso o predicado correspondente. No controle de reception, manter a confiança e demonstrar que a identificação do crente sozinha é insuficiente.
3. Omitir uma leitura bíblica de cada vez, preservando as outras, a ponte e os dados pessoais. Demonstrar também um caso com atribuição textual verdadeira e sentido falso.
4. Trocar o objeto da fé, o sujeito bíblico da Justificação e o momento do fundamento em casos separados. Para o último, fornecer Expiação somente em outro instante e mostrar que a instância requerida falha. Manter os demais dados relevantes e refutar a confissão pretendida.
5. Retirar a Expiação com fé verdadeira e condições satisfeitas. Mostrar ainda que a presença da finalidade salvífica isolada, sem cruz, impede obter a confissão da Expiação.
6. Variar o arrependimento como condição adicional com fé e Expiação constantes. Exibir a instância positiva e um contramodelo sem arrependimento. Comparar com uma instância de condição trivial e registrar precisamente qual aplicação muda. Essa experiência verifica hipóteses locais. A equivalência entre tradições e a controvérsia da imputação exigem semântica própria e permanecem abertas.
7. Provar por projeção que atribuir mérito ao próprio ato de crer contradiz a confissão. Verificar que o resultado sobre uma pessoa não implica a justificação de todas.

## 6. Aceite e parada

Auditar os três resultados e cada prova nomeada dos controles com `#print axioms`, exigindo zero dependências de axiomas. Proibir sorry, admit e postulados novos. Em tests/JustificationScriptureImports.lean testar a API bíblica com sujeito simples e ausência de Soteriologia e Cristologia. Em tests/JustificationImports.lean verificar a API pública, a disponibilidade de Expiação e o isolamento de legado, perfis e agregadores por nomes conhecidos. Preservar módulos anteriores e Core.

No WSL, executar na raiz:

```bash
lake build --wfail TheoLib.Scripture.Justification TheoLib.Soteriology.Justification
lake env lean -DwarningAsError=true tests/Justification.lean
lake env lean -DwarningAsError=true tests/JustificationScriptureImports.lean
lake env lean -DwarningAsError=true tests/JustificationImports.lean
lake env lean -DwarningAsError=true tests/Atonement.lean
```

Ao integrar, atualizar agregadores, workflow, plano e índice. Executar build integral com avisos fatais, todos os testes e demonstração no WSL. Registrar continuidade, pergunta comparativa, hipóteses, controles, validações e limites em docs/soteriologia/justificacao-resultados.md. Aplicar o isolamento de AGENTS.md se houver trabalho paralelo.

Implementação concluída. Ver [resultados e limites](../../soteriologia/justificacao-resultados.md).
