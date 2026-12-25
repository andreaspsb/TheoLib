# Revisão bíblica e confessional: Cristologia — Ressurreição corporal (C4)

Data: 25 de dezembro de 2026.

**Estado:** novo subtema no recorte paralelo `recorte/encarnacao` (base local `e8c8614`). Revisão bíblica e confessional de **C4** aprovada no **Portão 1** e contrato [spec.md](../specs/ressurreicao/spec.md) aprovado no **Portão 2** em 25/12/2026. Implementação Lean e validação no WSL concluídas em [ressurreicao-resultados.md](ressurreicao-resultados.md). Sem alteração de arquivos compartilhados ou já validados, sem atualização do Obsidian e sem commit ou push.

## 1. Pergunta, escopo e resultado

Como aprofundar a formulação já aprovada **C4** — “Jesus Cristo, que foi crucificado e morreu, verdadeiramente ressuscitou corporalmente dentre os mortos” ([revisao-nucleo-comum.md](../fundamentos/revisao-nucleo-comum.md)) — em uma revisão bíblica e confessional que preserve a continuidade pessoal e corporal do Cristo crucificado e ressuscitado, sem colapsar o acontecimento da ressurreição com conclusões adicionais sobre aceitação da expiação ou necessidade para o evangelho, e sem harmonizar à força as tensões sobre a natureza física do corpo glorificado?

**Resultado:** há apoio bíblico e confessional positivo nas seis famílias do corpus (preservando a leitura contextual já aprovada de Augsburgo III §§1–4) para uma candidata delimitada sobre a morte real, o sepultamento e a ressurreição corporal verdadeira do mesmo Jesus Cristo, com continuidade pessoal e corporal. Permanecem fora do núcleo comum:

- teorias físicas específicas sobre o corpo glorificado (1Coríntios 15:44 e João 20:26);
- a ubiquidade corporal pós-ascensão (ligada ao perfil luterano já mapeado em [revisao-communicatio-idiomatum.md](revisao-communicatio-idiomatum.md));
- o sentido de *descensus ad inferos* (descida ao inferno);
- inferências soteriológicas adicionais (aceitação da expiação, justificação, necessidade para o evangelho), que pertencem a recortes próprios.

## 2. Fontes e procedimento

- **Passagens bíblicas conferidas diretamente na NAA © 2017 SBB (YouVersion/Bible.com):**
  - [1Coríntios 15:3–4][1CO15] (morte, sepultamento e ressurreição ao terceiro dia segundo as Escrituras).
  - [Lucas 24:39][LUK24] (mãos, pés, identidade “sou eu mesmo”, “carne nem ossos”).
  - [João 20:27][JHN20] (marcas das mãos e do lado mostradas a Tomé).
  - Passagens de nuance e tensão: [1Coríntios 15:44][1CO15] (“corpo natural” / “corpo espiritual”) e [João 20:26][JHN20] (“Estando as portas trancadas, Jesus veio, pôs-se no meio deles”).
- **Conferências confessionais:**
  - Reaproveitamento identificado das edições e da leitura contextual já aprovada de C4 em [revisao-nucleo-comum.md](../fundamentos/revisao-nucleo-comum.md), [matriz-confessional.md](../fundamentos/matriz-confessional.md) e [conferencia-fonte-pentecostal.md](../fundamentos/conferencia-fonte-pentecostal.md).
  - Conferência direta dos localizadores de ressurreição: Confissão de Augsburgo art. III §§1–4 (BookOfConcord.org), Confissão de Westminster VIII.4 (OPC), Trinta e Nove Artigos IV (Church of England / BCP), Artigos de Religião III (UMC 2020/2024; com nota textual abaixo sobre a omissão de “flesh, bones”), BFM 2000 II.B (SBC, reaproveitada) e AG 2025 art. V §3.e (reaproveitada).
- **Limites metodológicos:** paráfrases de trabalho em português; sem análise crítica de grego ou variantes textuais nem colação integral de edições; sem consulta ao GitHub.

## 3. Passagens bíblicas e cadeia interpretativa

A tabela preserva a cadeia **passagem → interpretação → premissa formal proposta → ponte → conclusão e limites**, com identificadores novos `PB-RES1`–`PB-RES5` (sem declaração Lean existente ainda).

| ID e passagem | Evidência textual (NAA 2017) | Interpretação | Premissa formal proposta | Ponte | Conclusão e limites |
|---|---|---|---|---|---|
| **PB-RES1** — [1Coríntios 15:3–4][1CO15] | “Antes de tudo, entreguei a vocês o que também recebi: que Cristo morreu pelos nossos pecados, segundo as Escrituras, e que foi sepultado e ressuscitou ao terceiro dia, segundo as Escrituras.” | Sequência histórica real de morte, sepultamento e ressurreição do mesmo Cristo. | Estados distintos (morto vs. ressuscitado) atribuídos ao mesmo sujeito `C.christ` em momentos distintos (`tDead ≠ tRisen`), com precedência explícita apenas se aprovada no futuro `spec.md`. | Vincular morte, sepultamento e ressurreição ao mesmo sujeito via `TemporalModel` / `StateModel`. | Apoia a sequência histórica do acontecimento. **Limite:** separa o fato da morte e ressurreição da inferência soteriológica “pelos nossos pecados” (recorte próprio de Soteriologia/Expiação). |
| **PB-RES2** — [Lucas 24:39][LUK24] | “Vejam as minhas mãos e os meus pés, que sou eu mesmo. Toquem em mim e vejam que é verdade, porque um espírito não tem carne nem ossos, como vocês estão vendo que eu tenho.” | Continuidade pessoal (“sou eu mesmo”) e corporal real (não mera aparição espiritual ou docética). | Predicado explícito de ressurreição corporal real (excluindo leitura meramente simbólica ou puramente imaterial) no mesmo sujeito `C.christ`. | Distinguir um estado genérico de “ressurreição” da ressurreição **corporal** verdadeira do mesmo Cristo encarnado. | Exclui leituras apenas simbólicas ou docéticas. **Limite:** não impõe uma física escolástica completa do corpo ressurreto nem deriva ubiquidade corporal. |
| **PB-RES3** — [João 20:27][JHN20] | “E logo disse a Tomé: — Ponha aqui o seu dedo e veja as minhas mãos. Estenda também a sua mão e ponha no meu lado. Não seja incrédulo, mas crente.” | Continuidade identificável entre o corpo crucificado (marcas das mãos e do lado) e o corpo ressuscitado. | Relação explícita de continuidade corporal entre o estado de crucificação/morte e o estado de ressurreição do mesmo `C.christ`. | Conectar o corpo que sofreu à corporeidade ressuscitada do mesmo sujeito pessoal. | Sustenta continuidade corporal, não mera substituição por outro corpo. **Limite:** não decide se ou como as marcas permanecem na eternidade além do relato das aparições. |

### Passagens de nuance e tensão preservadas sem harmonização forçada

| ID e passagem | Evidência textual (NAA 2017) | Nuance / tensão | Regra de preservação e limite |
|---|---|---|---|
| **PB-RES4** — [1Coríntios 15:44][1CO15] | “Semeia-se corpo natural, ressuscita corpo espiritual. Se há corpo natural, há também corpo espiritual.” | Relação entre continuidade corporal e transformação glorificada. | Preservar a tensão. Não reduzir “corpo espiritual” a imaterialidade nem formalizar uma metafísica única da glorificação. |
| **PB-RES5** — [João 20:26][JHN20] | “Passados oito dias, os discípulos de Jesus estavam outra vez reunidos, e Tomé estava com eles. Estando as portas trancadas, Jesus veio, pôs-se no meio deles e disse: — Que a paz esteja com vocês!” | Entrada de Jesus com portas trancadas em corpo ressurreto. | Preservar o fenômeno narrado sem impor uma teoria física única (ex.: penetração de sólidos vs. ubiquidade corporal). |

## 4. Cotejo confessional das seis famílias e diferenças preservadas

| Família | Fonte e localizadores | Síntese do apoio relevante | Limite e observação |
|---|---|---|---|
| **Luterana** | [Confissão de Augsburgo, art. III §§1–4][L3] (BookOfConcord.org) | Afirma que “truly rose again the third day” na sequência da união inseparável das duas naturezas, paixão, morte e sepultamento. | Mantém-se a leitura contextual de corporalidade já aprovada em C4 ([revisao-nucleo-comum.md](../fundamentos/revisao-nucleo-comum.md)), sem afirmar citação literal da palavra “corporalmente”. Menciona *descensus ad inferos* (“descended into hell”), que fica fora desta candidata. |
| **Reformada / presbiteriana** | [Confissão de Westminster VIII.4][R] (OPC) | Crucificado, morreu, sepultado, sem corrupção; “On the third day he arose from the dead, with the same body in which he suffered”, com o qual subiu ao céu. | Ascensão, intercessão e juízo final permanecem eventos distintos fora do núcleo estrito de C4. |
| **Anglicana** | [Trinta e Nove Artigos IV][A] (Church of England / BCP) | “Christ did truly rise again from death, and took again his body, with flesh, bones, and all things appertaining to the perfection of Man's nature”. | Não decide teorias físicas de glorificação. |
| **Wesleyana / metodista** | [Artigos de Religião III][M1] (UMC 2020/2024); [Confissão EUB II][M2] (UMC 2016) | Artigos III: “Christ did truly rise again from the dead, and took again his body, with all things appertaining to the perfection of man's nature”. Confissão EUB II: ressuscitou dos mortos. | **Nota textual:** Artigos III (UMC) omite as palavras “flesh, bones” do Artigo IV anglicano, mantendo explicitamente “took again his body” e a perfeição da natureza humana. Não equiparar automaticamente os dois documentos metodistas. |
| **Batista** | [BFM 2000 II.B][B] (SBC, reaproveitada) | “He was raised from the dead with a glorified body and appeared to His disciples as the person who was with them before His crucifixion.” | Une explicitamente corpo glorificado e continuidade pessoal. |
| **Pentecostal trinitária** | [Constituição AG 2025, art. V, §3.e][P] (p. impressa 11; PDF p. 13, reaproveitada) | “His bodily resurrection from the dead” (citando Mt 28:6, Lc 24:39 e 1Co 15:4). | Perfil assembleiano trinitário; não representa todo o pentecostalismo nem decide debates físicos sobre glorificação. |

### Diferenças e pontos fora do núcleo comum (preservados)

1. ***Descensus ad inferos***: presente em Augsburgo III e interpretado de modos distintos entre tradições; permanece fora da candidata de C4.
2. **Modo físico da glorificação e presença corporal pós-ascensão**: ligado à divergência luterano/reformada já tratada em [revisao-communicatio-idiomatum.md](revisao-communicatio-idiomatum.md).
3. **Conclusões soteriológicas adicionais**: aceitação da expiação, justificação e necessidade para o evangelho permanecem separadas do acontecimento da ressurreição, conforme limite já aprovado em [revisao-nucleo-comum.md](../fundamentos/revisao-nucleo-comum.md).

## 5. Formulação candidata e novos usos submetidos à aprovação

Propõe-se para avaliação documental (refinamento de **C4**, preservando seu sentido aprovado e sem renumerar C1–C6):

> **Jesus Cristo, o mesmo Filho encarnado que foi crucificado, morreu e foi sepultado, verdadeiramente ressuscitou corporalmente dentre os mortos, em continuidade pessoal e corporal com aquele que sofreu.**

**Novos usos e localizadores submetidos à avaliação (não aprovados automaticamente por esta revisão):**

- **Escritura:** `PB-RES1` (1Coríntios 15:3–4), `PB-RES2` (Lucas 24:39), `PB-RES3` (João 20:27), e as passagens de nuance/tensão `PB-RES4` (1Coríntios 15:44) e `PB-RES5` (João 20:26).
- **Fontes confessionais:** uso detalhado de Westminster VIII.4, Artigos anglicanos IV, Artigos metodistas III (com a nota textual acima), preservando o reaproveitamento de Augsburgo III §§1–4, Confissão EUB II, BFM 2000 II.B e AG 2025 art. V §3.e.

## 6. Mapeamento para `Ontology`, `TemporalModel`/`StateModel` e `IncarnationConfession`

| Aspecto | Já existente no repositório (sem alterar `TheoLib/Core/`) | Novo vocabulário explícito para futuro `spec.md` |
|---|---|---|
| Sujeito e humanidade | `Ontology`, `ChristologyContext` e `IncarnationConfession` ([Incarnation.lean](../../TheoLib/Christology/Incarnation.lean)): identidade `C.christ = T.son` e integridade da humanidade. | Vincular explicitamente a ressurreição ao mesmo sujeito encarnado `C.christ` (e portanto `T.son`). |
| Momentos e estados distintos | `TemporalModel` (`Moment`, `existsAt`) e `StateModel` (`State`, `stateAt`, `RespectsExistence`, `Exclusive`, `moments_ne_of_distinct_states`) em [Temporal.lean](../../TheoLib/Core/Temporal.lean): já permite derivar construtivamente `tDead ≠ tRisen` a partir de `Exclusive` e de estados distintos (`dead ≠ bodilyRisen`). | Relação explícita de precedência temporal (`precedes : Moment → Moment → Prop`, opcional e local, sem impor linearidade global ou teoria completa do tempo) caso se queira expressar que a morte precede a ressurreição. |
| Corporalidade e continuidade | Não existem predicados específicos de ressurreição no núcleo. | Predicados explícitos de crucificação/morte real, sepultamento, ressurreição corporal verdadeira e continuidade corporal (excluindo leitura meramente simbólica ou docética). |
| Fronteira soteriológica e tensões | Não há acoplamento automático no núcleo. | Manter separação explícita entre o acontecimento da ressurreição e inferências soteriológicas (expiação/justificação), bem como independência frente a `PB-RES4` (1Co 15:44) e `PB-RES5` (Jo 20:26). |

## 7. Encaminhamento (Portão 1 → Portão 2)

Esta entrega para no **Portão 1** (aprovação documental):

1. **Portão 1 (atual):** o usuário avalia esta revisão de **C4** (candidata, `PB-RES1`–`PB-RES5`, nota textual dos Artigos metodistas III, preservação das tensões e separação soteriológica).
2. **Portão 2 (futuro, não iniciado):** somente após aprovação documental, desenhar `docs/specs/ressurreicao/spec.md` (reaproveitando `TheoLib.Core.Temporal` e `TheoLib.Christology.Incarnation`, sem alterá-los) e, após aprovação própria do contrato, implementar `TheoLib/Scripture/Resurrection.lean`, `TheoLib/Christology/Resurrection.lean` e testes no WSL.

## 8. Verificação e limites

- **Conferências diretas nesta etapa:** 1Coríntios 15:3–4 e 15:44, Lucas 24:39, João 20:26–27 (NAA 2017, Bible.com); localizadores de Augsburgo III, Westminster VIII.4, Artigos anglicanos IV e Artigos metodistas III.
- **Conferências reaproveitadas:** leitura contextual de C4 em Augsburgo III §§1–4, Confissão EUB II, BFM 2000 II.B e AG 2025 art. V §3.e, conforme [revisao-nucleo-comum.md](../fundamentos/revisao-nucleo-comum.md), [matriz-confessional.md](../fundamentos/matriz-confessional.md) e [conferencia-fonte-pentecostal.md](../fundamentos/conferencia-fonte-pentecostal.md).
- **Isolamento preservado:** nenhum arquivo compartilhado alterado, commits anteriores (`da664c2`, `e8c8614`) intocados, sem `spec.md`, sem código Lean, sem build no WSL, sem atualização do Obsidian, sem commit/push e sem consulta ao GitHub.

[1CO15]: https://www.bible.com/pt/bible/1840/1CO.15.NAA
[LUK24]: https://www.bible.com/pt/bible/1840/LUK.24.NAA
[JHN20]: https://www.bible.com/pt/bible/1840/JHN.20.NAA
[L3]: https://bookofconcord.org/augsburg-confession/son-of-god/
[R]: https://www.opc.org/wcf.html
[A]: https://www.churchofengland.org/liturgy/book-of-common-prayer/articles-religion
[M1]: https://www.umc.org/en/content/articles-of-religion
[M2]: https://www.umc.org/en/content/confession-of-faith
[B]: https://bfm.sbc.net/bfm2000/
[P]: https://cdn1.acdn.io/sites/agorg/Constitution_Bylaws/2025/2025_AG_Constitution_and_Bylaws.pdf#page=13
