# Contrato Lean proposto — Expiação

Portão 2 aprovado pelo usuário, incluindo o uso conjunto de 1Co 15.3 e Hb 9.26–28. O Portão 1 abrange a [formulação A, seu sentido e seus limites](../../soteriologia/revisao-expiacao.md).

> Jesus Cristo morreu na cruz pelos nossos pecados.

## 1. Objeto

Reutilizar a morte real de [C4](../../../TheoLib/Christology/Resurrection.lean). Acrescentar duas propriedades da morte identificada pela pessoa e pelo momento. A primeira localiza a morte na cruz. A segunda atribui a essa mesma morte a finalidade de nos salvar do pecado. “Nossos” conserva a voz apostólica, sem quantificar beneficiários. A identificação pelo par pessoa e momento é uma convenção local, sem lei de unicidade de eventos.

## 2. Evidência interpretada

TheoLib/Scripture/Atonement.lean importa somente TheoLib.Core.Scripture. Namespace TheoLib.Scripture.Atonement. Seguir o [padrão bíblico de C4](../../../TheoLib/Scripture/Resurrection.lean), com autoImplicit false nos dois módulos.

`AtonementBiblicalContext (Subject : Type u)` fornece `christ : Subject` e três predicados independentes `Subject → Prop`. Para cada entrada de `Claim`, `scripture B : ScriptureModel.{0}` registra affirmed verdadeiro e o sentido abaixo aplicado a B.christ.

| Claim | Predicado | Leitura |
|---|---|---|
| john1917To30CrossDeath | deathOnCross | [Jo 19.17–18,30](https://www.bible.com/pt/bible/1840/JHN.19.NAA), NAA 2017 SBB, conferência direta nesta etapa. Jesus crucificado entrega o espírito. A sequência identifica a morte na cruz. As marcas em C4 sustentam continuidade corporal. |
| firstCor153ForOurSins | diedForOurSins | 1Co 15.3, qualificação da morte distinguida em PB-RES1. |
| heb92628Removal | offeredToTakeAwaySins | Hb 9.26–28, finalidade da oferta. Preservar a distinção entre “muitos” e “nossos”. |

Reaproveitar a revisão vinculada para as duas últimas entradas. `AtonementPremises B : Prop` reúne os três sentidos como hipóteses explícitas, independentes da atribuição textual e sem veracidade universal.

## 3. Domínio e ponte

TheoLib/Soteriology/Atonement.lean importa somente TheoLib.Scripture.Atonement e TheoLib.Christology.Resurrection. Namespace TheoLib.Soteriology. Reutilizar parâmetros e universos de ResurrectionConfession. Assinaturas esquemáticas, omitindo os parâmetros ambientais de ontologia e universos:

```lean
structure AtonementModel (TM : TemporalModel O) where
  deathOnCrossAt : O.Person → TM.Moment → Prop
  deathToSaveUsFromSinAt : O.Person → TM.Moment → Prop

structure AtonementConfession (C : ChristologyContext O)
    (SM : StateModel TM) (R : ResurrectionModel TM SM)
    (A : AtonementModel TM) (tDead : TM.Moment) : Prop where
  deadAt : SM.stateAt C.christ tDead R.deadBuriedState
  cross : A.deathOnCrossAt C.christ tDead
  purpose : A.deathToSaveUsFromSinAt C.christ tDead
```

O estado herdado inclui sepultamento. A localização na cruz qualifica somente a morte. A confissão isolada dispensa um momento de ressurreição.

`AtonementBridge B C SM R A tDead : Prop`, com `B : AtonementBiblicalContext O.Person`, exige três campos:

- `sameChrist : B.christ = C.christ`.
- `locateCross` recebe para qualquer pessoa x a leitura de João sobre x e o estado morto e sepultado de x em tDead, concluindo `A.deathOnCrossAt x tDead`.
- `interpretPurpose` recebe para o mesmo x a morte na cruz em tDead e as leituras de Paulo e Hebreus sobre x, concluindo `A.deathToSaveUsFromSinAt x tDead`. A regra assume que a oferta de Hebreus interpreta a morte paulina. Exigir ambas as leituras documenta o argumento escolhido, sem afirmar que Paulo sozinho seja insuficiente.

## 4. Resultados públicos

1. `atonement_claim_holds` no módulo bíblico extrai o sentido de qualquer entrada a partir das premissas.
2. `atonement_confession_of_scripture` recebe premissas, ponte e o estado de morte de C4. Transporta os sentidos pela igualdade pessoal e aplica as duas regras para concluir `AtonementConfession C SM R A tDead`.
3. `son_died_on_cross_for_our_sins_and_rose_bodily` recebe `ResurrectionConfession M T C TM SM R tDead tRisen`, premissas e ponte. Aplicar o resultado 2 com hRes.deadAt e usar `son_died_and_rose_bodily` de C4. Transportar cruz e finalidade pela identidade pessoal da encarnação. Concluir:

```lean
SM.stateAt T.son tDead R.deadBuriedState ∧
A.deathOnCrossAt T.son tDead ∧
A.deathToSaveUsFromSinAt T.son tDead ∧
SM.stateAt T.son tRisen R.bodilyRisenState ∧
R.sameBodyAcross T.son tDead tRisen
```

## 5. Controles semânticos

Em tests/Atonement.lean, construir testemunhas concretas. Para cada retirada provar as demais hipóteses pertinentes e a negação da conclusão afetada.

1. Modelo positivo com C4, momentos distintos, premissas e ponte, exercitando os três resultados. Exercitar também o dado bíblico isolado com sujeito simples.
2. C4 e cruz verdadeiras com finalidade falsa, omitindo apenas a leitura paulina. Repetir retirando apenas Hebreus.
3. Retirar apenas João com morte real e cruz falsa. Separadamente retirar o estado de morte com dados bíblicos verdadeiros e regras condicionais satisfeitas.
4. Retirar separadamente cada regra mantendo os dados, com cruz falsa no primeiro caso e finalidade falsa no segundo.
5. Dois sujeitos distintos com leituras para um e morte de C4 para outro, sem igualdade e sem confissão para o segundo. Em outro modelo retirar a regra de finalidade e situar a finalidade apenas no instante da ressurreição. Refutar a confissão em tDead.
6. Pergunta comparativa: o que o núcleo exige sobre pena, alcance e aplicação? Testar com os mesmos dados comuns valores opostos para proposições externas de substituição penal, alcance universal e aplicação individual, uma por vez. O teste mede apenas liberdade de parâmetros externos. A compatibilidade de perfis confessionais requer definições e premissas próprias e permanece aberta.

## 6. Validação e aceite

Auditar os três resultados e controles nomeados com `#print axioms`, exigindo zero axiomas, sem sorry, admit ou postulados novos. Em tests/AtonementScriptureImports.lean verificar importação isolada sem Cristologia ou Soteriologia. Em tests/AtonementImports.lean verificar API e ausência de legado, perfis e agregadores por controles negativos de nomes existentes. Preservar Core e módulos anteriores.

No WSL, na raiz do checkout de implementação, executar:

```bash
lake build --wfail TheoLib.Scripture.Atonement TheoLib.Soteriology.Atonement
lake env lean -DwarningAsError=true tests/Atonement.lean
lake env lean -DwarningAsError=true tests/AtonementScriptureImports.lean
lake env lean -DwarningAsError=true tests/AtonementImports.lean
lake env lean -DwarningAsError=true tests/Resurrection.lean
```

Registrar execução, continuidade, alcance comparativo e limites em docs/soteriologia/expiacao-resultados.md. Na integração incluir agregadores, CI, índice e plano, executar build integral com avisos como erros, todos os testes e demonstração no WSL. Em trabalho paralelo usar worktree e cache dedicados conforme AGENTS.md.

Implementação e validação local registradas na [ficha de resultados](../../soteriologia/expiacao-resultados.md).
