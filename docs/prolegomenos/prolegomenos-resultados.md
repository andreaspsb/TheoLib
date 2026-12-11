# Prolegômenos: fichas dos resultados públicos

Data: 10 de dezembro de 2026.

O usuário aprovou o [contrato do piloto](piloto-prolegomenos.md), incluindo o sentido assertivo de autoria e o uso condicional das duas premissas. As fontes, edições, localizadores e escolhas interpretativas estão nesse contrato. C1–C5 conservam sua aprovação documental anterior; nenhuma hipótese adicional é promovida automaticamente ao núcleo comum.

**Validação local e remota concluída em 10/12/2026:** build completo de 52 tarefas, nove arquivos de testes e demonstração passaram no WSL, com avisos tratados como erros. As mesmas verificações passaram na [execução nº 8 da CI](https://github.com/andreaspsb/TheoLib/actions/runs/48658679745), no commit `8c8a9d0aff77c63adc977364e2d841431e8d724e`. Os três teoremas públicos e os nove controles do piloto passaram em doze asserções de ausência de axiomas. As definições estão implementadas e seus usos foram verificados; as consequências estão verificadas formalmente sob as hipóteses declaradas.

## Convenções e classificação

Todas as declarações deste módulo pertencem a `TheoLib.Prolegomena` e estão disponíveis por `import TheoLib.Prolegomena` ou `import TheoLib`. `S` é um `ScriptureModel`; `D` atribui afirmações divinas aos mesmos identificadores de `S`. O módulo mínimo `TheoLib.Core` permanece independente do piloto.

O vocabulário é reutilizável para raciocínio condicional. As formulações de A e B foram aprovadas para esse uso; sua classificação confessional universal permanece em investigação. Um registro de prova de A ou B precisa ser fornecido para cada aplicação. Os teoremas não estabelecem essas premissas para a Bíblia real.

Em cada ficha, o código vinculado fornece a assinatura integral e a definição ou prova. Os enunciados abaixo explicitam seu conteúdo em português; os identificadores de hipóteses correspondem aos do código.

## D1 — Atribuição divina

**Declaração:** [`DivineAffirmationModel`](../../TheoLib/Prolegomena/Scripture.lean#L17).

**Conteúdo formal:** dado `S : ScriptureModel`, o campo `affirms : S.Claim → Prop` representa a atribuição de uma afirmação a Deus. Os identificadores e significados são os de `S`; não se cria uma segunda interpretação formal silenciosamente.

**Fonte e interpretação:** escolha de modelagem aprovada no contrato, motivada pela distinção entre autoria, afirmação e verdade. O campo é dado fornecido pelo modelo; a referência bíblica ou confessional não o preenche automaticamente.

**Premissas e limites:** a construção de `D` não exige veracidade, relação com a Escritura ou uma teoria completa de Deus. Atribuir uma afirmação não demonstra sua autenticidade ou a fidelidade da interpretação.

## P1 — Ponte de autoria em sentido assertivo

**Declaração:** [`ScripturalAffirmationsAreDivine`](../../TheoLib/Prolegomena/Scripture.lean#L22).

**Conteúdo formal:** `toDivine : ∀ c, S.affirmed c → D.affirms c`.

**Fonte e interpretação:** a motivação documental reúne [2Timóteo 3:16–17, NAA][TM], [2Pedro 1:19–21, NAA][PE] e as fontes confessionais localizadas no contrato, especialmente [Westminster I.2, I.4–5][R], [BFM I][B] e [declaração assembleiana de 2025, art. V, §1][P]. A ponte é uma formulação interpretativa explícita; esses textos não apresentam literalmente um quantificador sobre identificadores Lean.

**Escopo e limites:** premissa A aprovada para aplicações condicionais. A classificação como posição comum às seis famílias permanece aberta. Não descreve composição, transmissão, tradução ou inspiração em toda sua extensão. Não confunde relato de uma fala com endosso de seu conteúdo.

**Estatuto lógico:** registro em `Prop`, com campo de prova fornecido pelo chamador. Não há prova global ou instância padrão desse registro.

## P2 — Veracidade das afirmações divinas

**Declaração:** [`DivineTruthfulness`](../../TheoLib/Prolegomena/Scripture.lean#L28).

**Conteúdo formal:** `sound : ∀ c, D.affirms c → S.meaning c`.

**Fonte e interpretação:** [Tito 1:1–3, especialmente v. 2, NAA][TI] motiva a leitura de veracidade divina. A relação confessional entre autoria e verdade é registrada no contrato. O alcance formal escolhido é o domínio de afirmações de `S`.

**Escopo e limites:** premissa B aprovada para aplicações condicionais; sua classificação confessional universal permanece em investigação. Não é uma definição completa da veracidade divina nem uma prova da inspiração. A interpretação da passagem não é derivada por um teorema que já pressupõe B.

**Estatuto lógico:** registro em `Prop`, fornecido explicitamente. Sua declaração define o tipo de uma hipótese; não demonstra que ela está satisfeita em qualquer modelo.

## R1 — Veracidade escriturística sob A e B

**Declaração e prova:** [`scripture_truthfulness_of_divine_affirmations`](../../TheoLib/Prolegomena/Scripture.lean#L34).

**Enunciado:** dados `S`, `D`, `hAuthorship : ScripturalAffirmationsAreDivine S D` e `hTruthfulness : DivineTruthfulness S D`, o modelo satisfaz `ScriptureTruthfulness S`.

**Passo formal:** para cada `c` e `hc : S.affirmed c`, aplica-se primeiro `hAuthorship.toDivine c hc` e depois `hTruthfulness.sound c`. O resultado é `S.meaning c`, preenchendo o campo `sound` da conclusão.

**Fontes e justificativa:** a composição é uma consequência lógica das premissas P1 e P2, cuja fundamentação e alcance estão nas fichas anteriores. Não é atribuída como frase literal a uma fonte bíblica ou confessional.

**Escopo e limites:** resultado condicional, sem inclusão automática de A ou B no núcleo doutrinário. A conclusão não foi inserida como campo das hipóteses. Os controles positivos e os dois contramodelos de insuficiência estão em [ProlegomenaModels](../../tests/ProlegomenaModels.lean).

## R2 — Aplicação a uma afirmação atribuída

**Declaração e prova:** [`scriptural_claim_holds`](../../TheoLib/Prolegomena/Scripture.lean#L41).

**Enunciado:** sob as mesmas hipóteses de R1, para `c : S.Claim` e `hc : S.affirmed c`, conclui-se `S.meaning c`.

**Passo formal:** obtém-se `ScriptureTruthfulness S` por R1 e aplica-se `TheoLib.affirmed_claim_holds`, a função já existente no núcleo.

**Fontes e justificativa:** consequência lógica de P1, P2 e da atribuição particular `hc`. A justificação documental de `hc`, quando houver uma passagem real, deve acompanhar a aplicação; ela não é produzida por esta prova.

**Escopo e limites:** não autoriza uma interpretação falsa não afirmada e não fornece `hc` automaticamente. Os controles de interpretação não afirmada e de relato sem endosso verificam esse limite. O demonstrador apresenta uma afirmação sintética em um modelo artificial, sem atribuição a uma passagem bíblica real.

## R3 — Incompatibilidade de interpretações afirmadas

**Declaração e prova:** [`incompatible_scriptural_claims_not_both_affirmed`](../../TheoLib/Prolegomena/Scripture.lean#L50).

**Enunciado:** sob A e B, para `c d : S.Claim`, dada `hIncompatible : S.meaning c → S.meaning d → False`, conclui-se `¬ (S.affirmed c ∧ S.affirmed d)`.

**Passo formal:** se ambas as atribuições forem fornecidas, R2 produz seus dois significados; `hIncompatible` produz a contradição. A prova é construtiva e não pede igualdade decidível ou terceiro excluído.

**Fontes e justificativa:** consequência lógica das premissas documentadas e da prova adicional de incompatibilidade. Essa prova adicional deve ser justificada para as interpretações comparadas; não é inferida apenas da presença de duas passagens ou dois identificadores.

**Escopo e limites:** trata um mesmo modelo e significados fixos. Não prova consistência global da Bíblia nem resolve divergências exegéticas por si só. O controle usa proposições `p` e `¬ p`, com a incompatibilidade explicitamente dada por aplicação da segunda à primeira.

## Exemplos, inspeção e reprodução

O [demonstrador](../../Main.lean) fornece separadamente A e B para uma afirmação sobre a distinção entre dois indivíduos de um modelo artificial. Sua veracidade escriturística é obtida por R1, e a afirmação particular por R2. As cinco provas do demonstrador são auditadas em [DemoImports](../../tests/DemoImports.lean).

Os nove controles de [ProlegomenaModels](../../tests/ProlegomenaModels.lean) incluem aplicações positivas, os dois contramodelos de insuficiência, interpretação falsa não afirmada, relato sem endosso e incompatibilidade explícita. O arquivo contém doze asserções de ausência de axiomas: nove controles e três teoremas públicos.

Além das asserções de `#print axioms`, inspecionar as assinaturas: A e B são hipóteses ordinárias, mesmo quando a lista de axiomas adicionais é vazia. Seus campos e os significados dos modelos foram revisados, evitando esconder a conclusão nas definições das premissas.

Os comandos de build, os nove arquivos de testes e a execução do demonstrador estão no [README](../../README.md#build). Lean e Mathlib permanecem fixados em `v4.36.0`. A [execução nº 8 da CI](https://github.com/andreaspsb/TheoLib/actions/runs/48658679745) verifica este piloto; os resultados da etapa 3 permanecem registros históricos separados.

[TM]: https://www.bible.com/pt/bible/1840/2TI.3.16-17.NAA
[PE]: https://www.bible.com/pt/bible/1840/2PE.1.19-21.NAA
[TI]: https://www.bible.com/pt/bible/1840/TIT.1.1-3.NAA
[R]: https://www.opc.org/wcf.html
[B]: https://bfm.sbc.net/bfm2000/
[P]: https://cdn1.acdn.io/sites/agorg/Constitution_Bylaws/2025/2025_AG_Constitution_and_Bylaws.pdf#page=11
