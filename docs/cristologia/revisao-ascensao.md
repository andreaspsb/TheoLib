# Revisão bíblica e confessional: Cristologia — Ascensão

Data: 25 de dezembro de 2026.

**Estado:** recorte paralelo `recorte/ascensao` (worktree `..\TheoLib-ascensao`, base `ed24947`). Revisão bíblica e confessional aprovada no **Portão 1** e contrato [spec.md](../specs/ascensao/spec.md) aprovado no **Portão 2** em 25/12/2026. Implementação Lean e validação no WSL concluídas em [ascensao-resultados.md](ascensao-resultados.md). Sem alteração de arquivos compartilhados, sem atualização do Obsidian, sem commit ou push e sem consulta ao GitHub.

## 1. Pergunta, escopo e resultado

Como formular a doutrina compartilhada da ascensão corporal e da sessão/exaltação celestial de Jesus Cristo à direita de Deus — em continuidade com Encarnação (`C3`, [Incarnation.lean](../../TheoLib/Christology/Incarnation.lean)) e Ressurreição corporal (`C4`, [Resurrection.lean](../../TheoLib/Christology/Resurrection.lean)) — preservando a continuidade pessoal e corporal do mesmo Filho encarnado e ressuscitado, sem colapsar o evento com:

- **(a)** mediação, obra sacerdotal/intercessão e expiação/purificação dos pecados (recortes próprios futuros);
- **(b)** as divergências confessionais sobre presença e localização espacial do corpo glorificado de Cristo (respeitando integralmente os perfis de *communicatio idiomatum* já integrados em [revisao-communicatio-idiomatum.md](revisao-communicatio-idiomatum.md), sem reabri-los nem diluí-los);
- **(c)** retorno escatológico (*parousia*) e juízo final (recorte de Escatologia).

**Resultado:** há apoio bíblico e confessional positivo nas seis famílias do corpus (com notas textuais explícitas para Artigos anglicanos IV, Artigos metodistas III, Confissão EUB II e Constituição AG 2025 art. V §3.f) para uma candidata delimitada sobre a ascensão corporal ao céu e a sessão/exaltação à direita de Deus com domínio sobre poderes. Permanecem fora do núcleo comum:

- a localização espacial/circunscrição local vs. ubiquidade corporal do corpo glorificado (`PB-ASC6` / Atos 3:21 e `PB-ASC7` / Efésios 4:10);
- mediação única, intercessão sacerdotal, reconciliação e expiação/purificação dos pecados;
- eclesiologia (Cristo como cabeça dado à igreja em Efésios 1:22) e ação santificadora pelo Espírito Santo (Augsburgo III §5);
- retorno escatológico (*parousia*) e juízo final.

## 2. Fontes e procedimento

- **Passagens bíblicas conferidas diretamente na NAA © 2017 SBB (Bible.com / SBB):**
  - [Lucas 24:50–51][LUK24] (bênção em Betânia, retirada e elevação ao céu).
  - [Atos 1:9–11][ACT1] (elevação visível às alturas, nuvem e promessa de retorno).
  - [Efésios 1:20–22][EPH1] (sessão à direita de Deus nas regiões celestiais e sujeição de poderes).
  - [1Pedro 3:22][1PE3] (ida ao céu, posição à direita de Deus e subordinação de anjos, potestades e poderes).
  - [Hebreus 1:3][HEB1] (sessão à direita da Majestade nas alturas após a purificação dos pecados).
  - Passagens de nuance e tensão: [Atos 3:21][ACT3] (“é necessário que o céu receba até os tempos da restauração de todas as coisas”) e [Efésios 4:10][EPH4] (“subiu acima de todos os céus, para encher todas as coisas”).
- **Conferências confessionais:**
  - Reaproveitamento identificado das edições em [matriz-confessional.md](../fundamentos/matriz-confessional.md), [revisao-ressurreicao.md](revisao-ressurreicao.md), [revisao-communicatio-idiomatum.md](revisao-communicatio-idiomatum.md) e [conferencia-fonte-pentecostal.md](../fundamentos/conferencia-fonte-pentecostal.md).
  - Conferência direta dos localizadores de Ascensão:
    - **Luterana:** Confissão de Augsburgo art. III §§4–5 (BookOfConcord.org); referência contextual (sem reabertura) à Fórmula de Concórdia, Epítome VIII §§6–8 em [revisao-communicatio-idiomatum.md](revisao-communicatio-idiomatum.md), e menção apenas contextual à Declaração Sólida VIII §31 quanto à leitura não circunscrita da “direita de Deus” (sem propô-la como novo complemento normativo).
    - **Reformada/presbiteriana:** Confissão de Westminster VIII.4 (OPC).
    - **Anglicana:** Trinta e Nove Artigos IV (Church of England / BCP), com referência contextual ao Artigo VIII (Três Credos).
    - **Wesleyana/metodista:** Artigos de Religião III (UMC 2020/2024) e Confissão de Fé EUB II (UMC 2016).
    - **Batista:** Baptist Faith and Message 2000 II.B (SBC).
    - **Pentecostal trinitária:** Constituição AG 2025, art. V §3.f (p. impressa 11; PDF p. 13; citando Atos 1:9, 11; 2:33; Fp 2:9–11; Hb 1:3).
- **Limites metodológicos:** paráfrases de trabalho em português; citações confessionais em inglês conferidas diretamente nos textos consultados; sem análise crítica de grego ou variantes textuais nem colação integral de edições; sem consulta ao GitHub.

## 3. Passagens bíblicas e cadeia interpretativa

A tabela preserva a cadeia **passagem → interpretação → premissa formal proposta → ponte → conclusão e limites**, com identificadores novos `PB-ASC1`–`PB-ASC7` (sem declaração Lean existente ainda).

| ID e passagem | Evidência textual (NAA 2017) | Interpretação | Premissa formal proposta | Ponte | Conclusão e limites |
|---|---|---|---|---|---|
| **PB-ASC1** — [Lucas 24:50–51][LUK24] | “Então Jesus os levou para fora, até Betânia. E, erguendo as mãos, os abençoou. Aconteceu que, enquanto os abençoava, ia-se retirando deles, sendo elevado para o céu.” | Retirada real e elevação do Jesus ressuscitado para o céu diante dos discípulos. | Estado/evento distinto de ascensão ao céu atribuído ao mesmo sujeito `C.christ` em momento `tAscended`, posterior a `tRisen`. | Vincular a elevação ao céu ao mesmo Cristo corporalmente ressuscitado via `TemporalModel` / `StateModel` e `ResurrectionConfession`. | Apoia a ascensão histórica ao céu após a ressurreição. **Limite:** não especifica física espacial do trajeto nem teoria de presença pós-ascensão. |
| **PB-ASC2** — [Atos 1:9–11][ACT1] | “Depois de ter dito isso, Jesus foi elevado às alturas, à vista deles, e uma nuvem o encobriu dos seus olhos. E, estando eles com os olhos fixos no céu, enquanto Jesus subia, eis que dois homens vestidos de branco se puseram ao lado deles e lhes disseram: — Homens da Galileia, por que vocês estão olhando para as alturas? Esse Jesus que foi levado do meio de vocês para o céu virá do modo como vocês o viram subir.” | Ascensão visível e corporal (“à vista deles”, “levado do meio de vocês para o céu”) do mesmo Jesus ressuscitado. | Estado de ascensão ao céu preservando corporalidade (`R.isBodilyState`) e continuidade corporal (`R.sameBodyAcross C.christ tRisen tAscended`) no mesmo `C.christ`. | Conectar a partida visível do corpo ressurreto à continuidade pessoal e corporal já estabelecida em C4. | Exclui leituras meramente simbólicas ou desencarnadas da ascensão. **Limite:** separa a ascensão visível do retorno escatológico (*parousia*, “virá do modo como vocês o viram subir”), que fica fora deste recorte. |
| **PB-ASC3** — [Efésios 1:20–22][EPH1] | “Ele exerceu esse poder em Cristo, ressuscitando-o dentre os mortos e fazendo-o sentar à sua direita nas regiões celestiais, acima de todo principado, potestade, poder, domínio e de todo nome que se possa mencionar, não só no presente século, mas também no vindouro. E sujeitou todas as coisas debaixo dos pés de Cristo e, para ser o cabeça sobre todas as coisas, o deu à igreja.” | Exaltação e sessão celestial de Cristo à direita de Deus na sequência da ressurreição, com domínio sobre todos os poderes. | Predicado explícito de exaltação/sessão à direita de Deus (`isExaltedAtRightHand`) e predicado explícito de domínio universal (`hasCosmicDominion`) atribuídos a `C.christ` em `tAscended`. | Associar a sessão celestial posterior à ressurreição ao domínio de Cristo sobre principados, potestades e poderes. | Apoia sessão celestial e domínio universal como consequência da exaltação. **Limite:** separa a exaltação/sessão e o domínio universal da eclesiologia (“para ser o cabeça sobre todas as coisas, o deu à igreja”), bem como não decide se “direita de Deus” é lugar circunscrito ou poder onipresente. |
| **PB-ASC4** — [1Pedro 3:22][1PE3] | “que, depois de ir para o céu, está à direita de Deus, ficando-lhe subordinados anjos, potestades e poderes.” | Sequência explícita entre ida ao céu, posição à direita de Deus e subordinação de anjos, potestades e poderes. | Ligação entre ascensão ao céu, sessão/exaltação à direita de Deus e domínio sobre poderes no mesmo estado `ascendedExaltedState` de `C.christ`. | Unir no mesmo recorte a ida ao céu e a autoridade celestial subordinando poderes. | Confirma a relação estrutural entre ascensão, sessão à direita de Deus e domínio sobre poderes. **Limite:** não define modo espacial de estar “à direita de Deus” nem trata do batismo do versículo anterior (v. 21). |
| **PB-ASC5** — [Hebreus 1:3][HEB1] | “O Filho, que é o resplendor da glória de Deus e a expressão exata do seu Ser, sustentando todas as coisas pela sua palavra poderosa, depois de ter feito a purificação dos pecados, assentou-se à direita da Majestade, nas alturas.” | Sessão do Filho exaltado à direita da Majestade nas alturas. | Atribuição da sessão à direita da Majestade ao mesmo Filho eterno (`T.son`, identificado a `C.christ` via `SamePersonAsSon`). | Transportar a sessão à direita da Majestade para `isExaltedAtRightHand` em `C.christ` / `T.son`. | Apoia a sessão/exaltação celestial do Filho. **Limite:** separa explicitamente a sessão à direita da Majestade da expiação/purificação dos pecados (“depois de ter feito a purificação dos pecados”), que pertence a recorte próprio futuro de Soteriologia/Expiação. |

### Passagens de nuance e tensão preservadas sem harmonização forçada

| ID e passagem | Evidência textual (NAA 2017) | Nuance / tensão | Regra de preservação e limite |
|---|---|---|---|
| **PB-ASC6** — [Atos 3:21][ACT3] | “ao qual é necessário que o céu receba até os tempos da restauração de todas as coisas, de que Deus falou por boca dos seus santos profetas desde a antiguidade.” | Historicamente invocada na leitura reformada sobre permanência local do corpo glorificado de Cristo no céu até o retorno. | Preservar a tensão. O núcleo comum **não** impõe circunscrição local exclusiva do corpo glorificado no céu nem decide o debate sobre presença sacramental. |
| **PB-ASC7** — [Efésios 4:10][EPH4] | “Aquele que desceu é também o mesmo que subiu acima de todos os céus, para encher todas as coisas.” | Historicamente invocada na leitura luterana sobre preenchimento majestático de todas as coisas por Cristo exaltado. | Preservar a tensão. O núcleo comum **não** impõe ubiquidade corporal nem neutraliza os perfis divergentes já registrados em [revisao-communicatio-idiomatum.md](revisao-communicatio-idiomatum.md). |

## 4. Cotejo confessional das seis famílias e diferenças preservadas

| Família | Fonte e localizadores | Síntese do apoio relevante | Limite e nota textual |
|---|---|---|---|
| **Luterana** | [Confissão de Augsburgo, art. III §§4–5][L3] (BookOfConcord.org); contexto em [revisao-communicatio-idiomatum.md](revisao-communicatio-idiomatum.md) (Fórmula de Concórdia, Epítome VIII §§6–8) | “afterward He ascended into heaven that He might sit on the right hand of the Father, and forever reign and have dominion over all creatures”. | A ação santificadora pelo envio do Espírito Santo (final de §5) fica fora deste recorte. O sentido não circunscrito da “direita de Deus” (mencionado apenas contextualmente na Declaração Sólida VIII §31, sem propô-la como novo complemento normativo) pertence ao perfil luterano já mapeado, não ao núcleo comum. |
| **Reformada / presbiteriana** | [Confissão de Westminster VIII.4][R] (OPC) | “with which also he ascended into heaven, and there sitteth at the right hand of his Father, making intercession, and shall return, to judge men and angels, at the end of the world”. | Explicita continuidade corporal (“with which”, retomando “the same body in which he suffered”). Intercessão sacerdotal e juízo final permanecem eventos/ofícios distintos fora deste recorte. |
| **Anglicana** | [Trinta e Nove Artigos IV][A] (Church of England / BCP); referência contextual ao Artigo VIII | “wherewith he ascended into Heaven, and there sitteth, until he return to judge all Men at the last day”. | **Nota textual:** explicita ascensão corporal (“wherewith”) e sessão celestial (“there sitteth”), sem repetir literalmente a expressão “at the right hand of God” no Artigo IV (embora o Artigo VIII afirme os Três Credos, que confessam a sessão à direita de Deus). Juízo final fica fora deste recorte. |
| **Wesleyana / metodista** | [Artigos de Religião III][M1] (UMC 2020/2024); [Confissão de Fé EUB II][M2] (UMC 2016) | Artigos III: “wherewith he ascended into heaven, and there sitteth until he return to judge all men at the last day”. Confissão EUB II: “ascended into heaven to be with the Father, from whence he shall return”. | **Notas textuais:** preserva a nota de C4 sobre a omissão de “flesh, bones” em Artigos III ([revisao-ressurreicao.md](revisao-ressurreicao.md)). Artigos III traz “there sitteth” sem repetir literalmente “at the right hand of God”, e EUB II traz “to be with the Father”. Não equiparar automaticamente os dois documentos metodistas; retorno/juízo ficam fora. |
| **Batista** | [BFM 2000 II.B][B] (SBC) | “He ascended into heaven and is now exalted at the right hand of God where He is the One Mediator, fully God, fully man, in whose Person is effected the reconciliation between God and man”. | Apoia ascensão ao céu e exaltação à direita de Deus. Mediação única e reconciliação ficam para recortes próprios futuros. |
| **Pentecostal trinitária** | [Constituição AG 2025, art. V, §3.f][P] (p. impressa 11; PDF p. 13) | “His exaltation to the right hand of God” (citando Atos 1:9, 11; 2:33; Fp 2:9–11; Hb 1:3), imediatamente após §3.e (“His bodily resurrection from the dead”). | **Nota textual:** não emprega a palavra literal “ascended”, mas vincula a exaltação à direita de Deus diretamente às passagens da ascensão (Atos 1:9, 11) na sequência da ressurreição corporal. Perfil assembleiano trinitário; não representa todo o pentecostalismo. |

### Diferenças e pontos fora do núcleo comum (preservados)

1. **Presença e localização espacial do corpo glorificado de Cristo:** o núcleo comum preserva neutralidade entre a leitura luterana da “direita de Deus” (sem circunscrição local exclusiva) e a leitura reformada da sessão local do corpo no céu, respeitando integralmente os perfis já integrados em [revisao-communicatio-idiomatum.md](revisao-communicatio-idiomatum.md), sem reabri-los nem diluí-los.
2. **Mediação, obra sacerdotal/intercessão e expiação/reconciliação:** presentes em Westminster VIII.4 (“making intercession”), BFM 2000 II.B (“One Mediator”, “reconciliation”) e Hebreus 1:3 (“purificação dos pecados”), mas mantidas em recortes próprios futuros de Soteriologia / Obra de Cristo.
3. **Retorno escatológico (*parousia*) e juízo final:** presentes em Atos 1:11, Westminster VIII.4, Artigos anglicanos IV, Artigos metodistas III e Confissão EUB II, mas pertencentes a Escatologia.
4. **Assimetrias textuais documentadas:** Artigos anglicanos IV e Artigos metodistas III afirmam “there sitteth” sem repetir literalmente “at the right hand of God”; Confissão EUB II afirma “to be with the Father”; AG 2025 art. V §3.f afirma “exaltation to the right hand of God” (remetendo a Atos 1:9, 11) sem a palavra literal “ascended”. Essas assimetrias ficam explícitas nas pontes confessionais, sem alegar identidade verbal inexistente.

## 5. Formulação candidata e novos usos submetidos à aprovação

Propõe-se para avaliação documental (em continuidade com C3 e C4, sem renumerar C1–C6):

> **Jesus Cristo, o mesmo Filho encarnado e corporalmente ressuscitado, subiu ao céu em seu corpo ressurreto e foi exaltado em sessão celestial à direita de Deus, com domínio sobre todos os poderes, em continuidade pessoal e corporal com aquele que morreu e ressuscitou.**

**Novos usos e localizadores submetidos à avaliação (não aprovados automaticamente por esta revisão):**

- **Escritura:** `PB-ASC1` (Lucas 24:50–51), `PB-ASC2` (Atos 1:9–11), `PB-ASC3` (Efésios 1:20–22), `PB-ASC4` (1Pedro 3:22), `PB-ASC5` (Hebreus 1:3), e as passagens de nuance/tensão `PB-ASC6` (Atos 3:21) e `PB-ASC7` (Efésios 4:10).
- **Fontes confessionais:** uso específico de Augsburgo III §§4–5 (com referência apenas contextual à Declaração Sólida VIII §31, sem propô-la como complemento normativo), Westminster VIII.4, Artigos anglicanos IV (com contexto do Artigo VIII), Artigos metodistas III e Confissão EUB II, BFM 2000 II.B e AG 2025 art. V §3.f, com todas as notas textuais e fronteiras da §4.

## 6. Mapeamento para `Incarnation`, `Resurrection` e `TemporalModel`

| Aspecto | Já existente no repositório (sem alterar APIs) | Novo vocabulário explícito para futuro `spec.md` |
|---|---|---|
| Identidade pessoal e duas naturezas | `Ontology`, `TrinityContext`, `ChristologyContext`, `IncarnationModel` e `IncarnationConfession` ([Incarnation.lean](../../TheoLib/Christology/Incarnation.lean)): identidade `C.christ = T.son` e integridade das naturezas. | Reutilizar diretamente `IncarnationConfession` via `ResurrectionConfession`, transferindo ascensão, sessão/exaltação e domínio a `T.son`. |
| Base temporal e de estados | `TemporalModel` (`Moment`, `existsAt`) e `StateModel` (`State`, `stateAt`, `RespectsExistence`, `Exclusive`, `moments_ne_of_distinct_states`) em [Temporal.lean](../../TheoLib/Core/Temporal.lean). | Introduzir momento `tAscended : TM.Moment` e derivar `tRisen ≠ tAscended` (e `tDead ≠ tAscended`) construtivamente sob `SM.Exclusive` e estados distintos. |
| Continuidade com C4 | `ResurrectionModel` e `ResurrectionConfession` ([Resurrection.lean](../../TheoLib/Christology/Resurrection.lean)): `tDead`, `tRisen`, `R.deadBuriedState`, `R.bodilyRisenState`, `R.precedes`, `R.isBodilyState`, `R.sameBodyAcross`. | Reutilizar diretamente `R.precedes tRisen tAscended`, `R.isBodilyState` e `R.sameBodyAcross C.christ tRisen tAscended` sem alterar `Resurrection.lean`. |
| Ascensão, sessão e domínio | Não há predicados específicos de ascensão, sessão à direita de Deus ou domínio cósmico no núcleo. | Estrutura própria `AscensionModel` (ex.: `ascendedExaltedState : SM.State`, `isAscendedToHeaven : SM.State → Prop`, `isExaltedAtRightHand : SM.State → Prop`, `hasCosmicDominion : O.Person → TM.Moment → Prop`, nomes preliminares a definir no `spec.md`), `AscensionConfession` e `AscensionBridge` a partir de `TheoLib.Scripture.Ascension`. |
| Garantias de fronteira | Os perfis de *communicatio idiomatum* já integrados permanecem isolados do núcleo comum. | Ausência de axioma de localização espacial (nem circunscrição local nem ubiquidade); compatibilidade simultânea com ambos os perfis de *communicatio idiomatum* (sem reabri-los); separação explícita de mediação/expiação/intercessão e *parousia*; independência frente a `PB-ASC6` (Atos 3:21) e `PB-ASC7` (Efésios 4:10). |

## 7. Encaminhamento (Portão 1 → Portão 2)

Esta entrega para no **Portão 1** (aprovação documental):

1. **Portão 1 (atual):** o usuário avalia esta revisão de **Ascensão** (formulação candidata, `PB-ASC1`–`PB-ASC7`, notas textuais confessionais, preservação das tensões espaciais e separação de mediação/expiação e *parousia*).
2. **Portão 2 (futuro, não iniciado):** somente após aprovação documental, desenhar `docs/specs/ascensao/spec.md` (reaproveitando `TemporalModel`, `Incarnation` e `Resurrection`, sem alterá-los) e, após aprovação própria do contrato, configurar o symlink `.lake` dedicado no WSL e implementar `TheoLib/Scripture/Ascension.lean`, `TheoLib/Christology/Ascension.lean` e testes.

## 8. Verificação e limites

- **Conferências diretas nesta etapa:** Lucas 24:50–51, Atos 1:9–11, Atos 3:21, Efésios 1:20–22, Efésios 4:10, 1Pedro 3:22 e Hebreus 1:3 (NAA 2017, Bible.com / SBB); localizadores de Augsburgo III §§4–5, Westminster VIII.4, Artigos anglicanos IV, Artigos metodistas III, Confissão EUB II, BFM 2000 II.B e AG 2025 art. V §3.f.
- **Conferências reaproveitadas:** edições e referências de [matriz-confessional.md](../fundamentos/matriz-confessional.md), [conferencia-fonte-pentecostal.md](../fundamentos/conferencia-fonte-pentecostal.md), [revisao-communicatio-idiomatum.md](revisao-communicatio-idiomatum.md) e [revisao-ressurreicao.md](revisao-ressurreicao.md) (incluindo a nota sobre “flesh, bones” nos Artigos metodistas III).
- **Isolamento preservado:** trabalho exclusivo em `..\TheoLib-ascensao` (branch `recorte/ascensao`, base `ed24947`); nenhum arquivo compartilhado alterado, checkout principal `TheoLib` intacto, sem `spec.md`, sem código Lean, sem build no WSL, sem atualização do Obsidian, sem commit/push e sem consulta ao GitHub.

[LUK24]: https://www.bible.com/pt/bible/1840/LUK.24.NAA
[ACT1]: https://www.bible.com/pt/bible/1840/ACT.1.NAA
[EPH1]: https://www.bible.com/pt/bible/1840/EPH.1.NAA
[1PE3]: https://www.bible.com/pt/bible/1840/1PE.3.NAA
[HEB1]: https://www.bible.com/pt/bible/1840/HEB.1.NAA
[ACT3]: https://www.bible.com/pt/bible/1840/ACT.3.NAA
[EPH4]: https://www.bible.com/pt/bible/1840/EPH.4.NAA
[L3]: https://bookofconcord.org/augsburg-confession/son-of-god/
[R]: https://www.opc.org/wcf.html
[A]: https://www.churchofengland.org/liturgy/book-of-common-prayer/articles-religion
[M1]: https://www.umc.org/en/content/articles-of-religion
[M2]: https://www.umc.org/en/content/confession-of-faith
[B]: https://bfm.sbc.net/bfm2000/
[P]: https://cdn1.acdn.io/sites/agorg/Constitution_Bylaws/2025/2025_AG_Constitution_and_Bylaws.pdf#page=13
