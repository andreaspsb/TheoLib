# Antropologia — Pecado Original: revisão comparada dos perfis confessionais

Data: 25 de dezembro de 2026.

**Estado:** **Portão 1 aprovado pelo usuário em 25/12/2026 com a Opção B (5 perfis: Westminster, Augsburgo, 39 Artigos, Wesleyano e BFM 2000; `AG §4` como silêncio aberto)**, sobre o commit local `6381dc8` do núcleo **H1–H3**. Contrato formal desenhado em [spec.md](../specs/perfis-pecado-original/spec.md), aguardando aprovação própria no **Portão 2** antes de escrever código Lean. Os módulos recém-commitados ([OriginalSin.lean](../../TheoLib/Anthropology/OriginalSin.lean) e [BiblicalOriginalSin.lean](../../TheoLib/Anthropology/BiblicalOriginalSin.lean)) permanecem inalterados; nenhum arquivo compartilhado, workflow da CI ou nota no Obsidian foi alterado. Sem código Lean, sem build no WSL, sem push e sem consulta ao GitHub.

---

## 1. Pergunta, escopo e resultado resumido

Como modelar, sobre o núcleo já validado em [OriginalSin.lean](../../TheoLib/Anthropology/OriginalSin.lean) (sem alterá-lo), os **quatro eixos explícitos de divergência confessional** deixados fora da base comum **H1–H3**:

1. **Imputação de culpa adâmica** vs. corrupção/inclinação herdada;
2. **Concupiscência como pecado propriamente dito** (inclusive nos regenerados);
3. **Alcance da incapacidade moral e graça preveniente**;
4. **Estatuto de infantes** (e relação com capacidade de ação moral).

**Resultado resumido:**

- Os quatro eixos exprimem divergências confessionais **reais e irredutíveis** que pertencem exclusivamente a **perfis explícitos**, nunca ao núcleo comum **H1–H3**.
- **Cuidados anticaricatura obrigatórios:**
  - **Luterana (`AC XVIII`):** a incapacidade espiritual sem o Espírito Santo **preserva explicitamente a liberdade em coisas externas / justiça civil**, e `Epítome I` preserva a natureza humana como criatura de Deus.
  - **Reformada (`WCF X.3`):** afirma a regeneração e salvação de *"elect infants, dying in infancy"* por Cristo pelo Espírito — **não** declara universalismo infantil nem condenação universal de todos os infantes.
  - **Wesleyana (`UMC VII`):** a omissão editorial em relação ao Artigo IX anglicano significa ausência de afirmação confessional sobre merecer ira/condenação por nascimento e sobre concupiscência como pecado nos regenerados — **não** deve ser caricaturada como pelagianismo.
  - **Anglicana (`39 Artigos IX–X`):** combinação histórica singular que une **concupiscência com natureza de pecado** (`IX`) e **graça preveniente e cooperante** (`X`).
- **Silêncio literal preservado:** a Constituição das Assembleias de Deus (AG 2025, art. V, `§4`) permanece em silêncio nos quatro eixos de divergência — silêncio registrado como questão aberta, nunca como adesão ou negação.

---

## 2. Fontes e procedimento

- **Conferência direta nova (25/12/2026):**
  - **Confissão de Westminster, Cap. X, §3** (*Of Effectual Calling*, [OPC][WCF]): *"Elect infants, dying in infancy, are regenerated, and saved by Christ, through the Spirit, who worketh when, and where, and how he pleaseth: so also are all other elect persons who are incapable of being outwardly called by the ministry of the Word."*
- **Conferências reaproveitadas (não apresentadas como nova consulta direta):**
  - **Luterana:** Confissão de Augsburgo [Art. II][LAC2] e [Art. XVIII][LAC18]; Fórmula de Concórdia, [Epítome I][LFE1] (*BookOfConcord.org*).
  - **Reformada / presbiteriana:** Confissão de Westminster ([OPC][WCF]), **VI.1–6** e **IX.3**.
  - **Anglicana:** Trinta e Nove Artigos ([Church of England][ANG]), **Art. IX** e **Art. X**.
  - **Wesleyana / metodista:** [Artigos de Religião][UMC1] (UMC), **Art. VII** e **Art. VIII**; [Confissão de Fé da EUB][UMC2] (UMC), **Art. VII**.
  - **Batista:** Baptist Faith and Message 2000 ([SBC][BFM]), **Art. III**.
  - **Pentecostal trinitária:** Constituição AG 2025, art. V, [**§4**][AG25] (*The Fall of Man*, em contexto de `§5`).
  - **Passagens bíblicas:** `PB-SIN1`–`PB-SIN6` e exceção cristológica `PB-INC5` (Hb 4:15), reaproveitadas de [revisao-pecado-original.md](revisao-pecado-original.md) e [consolidacao-pecado-original.md](consolidacao-pecado-original.md).
- **Limites metodológicos:** paráfrases de trabalho em português; sem colação crítica integral de edições além das conferências registradas; sem consulta ao GitHub.

---

## 3. Mapeamento detalhado dos quatro eixos nas seis famílias

| Família (localizadores) | 1. Culpa adâmica imputada vs. corrupção herdada | 2. Concupiscência como pecado (nos regenerados) | 3. Incapacidade moral e graça preveniente | 4. Estatuto de infantes |
|---|---|---|---|---|
| **Luterana** (`AC II`, `AC XVIII`, `Epítome I`) | Nascidos naturalmente com pecado/vício de origem (*truly sin*, trazendo condenação/morte eterna sem renascimento). Sem linguagem posterior de imputação federal (`WCF VI.3`). | **Sim:** concupiscência/vício de origem é *truly sin*. | Incapacidade espiritual sem o Espírito Santo; **preserva justiça civil / liberdade em coisas externas** (`AC XVIII`). | Condenação/morte eterna para os não renascidos pelo Batismo e Espírito Santo (`AC II`). |
| **Reformada** (`WCF VI.3–5`, `IX.3`, `X.3`) | **Sim (explícita):** *"the guilt of this sin was imputed"* + morte e natureza corrompida transmitidas por geração ordinária (`VI.3`). | **Sim (explícita):** corrupção remanescente nos regenerados e todos os seus movimentos são *"truly and properly sin"* (`VI.5`). | **Incapacidade total monergista:** *"utterly indisposed, disabled"* (`VI.4`); *"wholly lost all ability of will to any spiritual good accompanying salvation"* (`IX.3`). | **Infantes eleitos** que morrem na infância são regenerados e salvos por Cristo através do Espírito (`X.3`), sem afirmar universalismo nem condenação universal. |
| **Anglicana** (`39 Artigos IX–X`) | Falha e corrupção da natureza desde o nascimento merecendo ira e condenação de Deus (`IX`). Silêncio sobre imputação federal explícita. | **Sim (explícita):** permanece nos regenerados; *"concupiscence and lust hath of itself the nature of sin"* (`IX`). | Incapacidade natural remediada pela **graça de Deus em Cristo prevenindo (*preventing us*) e cooperando (*working with us*)** (`X`). | **Silêncio nos Artigos IX–X** sobre destino final de infantes. |
| **Wesleyana / metodista** (`UMC VII–VIII`, `EUB VII`) | Corrupção herdada (*"very far gone from original righteousness"*, inclinado ao mal). **Omissão editorial** de merecer ira/condenação por nascimento e silêncio sobre imputação federal. | **Omissão editorial** em `UMC VII` (não reproduz a cláusula anglicana de permanência nos regenerados nem de concupiscência com natureza de pecado). | Incapacidade natural remediada por **graça preveniente e cooperante** (`UMC VIII`) e **responsabilidade livre capacitada pelo Espírito** (`EUB VII`). | **Silêncio** nos localizadores `UMC VII–VIII` e `EUB VII` sobre destino final de infantes. |
| **Batista** (`BFM 2000 III`) | Herança de natureza e ambiente inclinados ao pecado. Sem fórmula de imputação federal da culpa adâmica. | **Silêncio** sobre concupiscência nos regenerados como pecado propriamente dito. | Necessidade exclusiva da graça de Deus; silêncio sobre fórmula técnica (incapacidade total vs. graça preveniente). | **Cláusula distintiva:** transgressão pessoal e condenação vinculadas a *"as soon as they are capable of moral action"*. |
| **Pentecostal trinitária** (`AG 2025 §4`) | **Silêncio literal** sobre imputação de culpa adâmica (`§4` afirma queda e morte física/espiritual). | **Silêncio literal.** | **Silêncio literal** sobre o mecanismo exato. | **Silêncio literal.** |

### Notas anticaricatura por tradição

- **Luterana:** distinguir rigorosamente **incapacidade espiritual** (coisas de Deus/salvação) de **justiça civil** (`AC XVIII`), e **natureza criada** de **pecado original** (`Epítome I`).
- **Reformada (`WCF X.3`):** não reduzir `WCF X.3` a “todos os infantes são salvos” nem a “todos os infantes não batizados são condenados”; o texto afirma especificamente o cuidado salvífico de *elect infants, dying in infancy*, mantendo silêncio sobre não eleitos.
- **Anglicana (`39 Artigos IX–X`):** não classificar a posição anglicana como “puramente reformada” nem “puramente wesleyana”; os artigos combinam `IX` (concupiscência com natureza de pecado nos regenerados) e `X` (graça preveniente e cooperante).
- **Wesleyana (`UMC VII–VIII`, `EUB VII`):** a omissão editorial em `UMC VII` não anula a afirmação de corrupção da natureza e inclinação contínua ao mal nem de incapacidade sem a graça (`UMC VIII`, `EUB VII`). `EUB XI` (santificação inteira) permanece fora deste recorte.
- **Batista (`BFM III`):** não atribuir à BFM ausência de graça ou pelagianismo; ela afirma explicitamente herança de natureza/ambiente inclinados ao pecado e dependência exclusiva da graça de Deus, embora vincule transgressão e condenação à capacidade de ação moral.
- **Pentecostal (`AG §4`):** não ler o silêncio de `§4` como negação de qualquer uma das posições históricas nem como adesão implícita a uma delas.

---

## 4. Arquitetura proposta para futura modelagem (camada neutra + perfis + contrastes)

Sem alterar [OriginalSin.lean](../../TheoLib/Anthropology/OriginalSin.lean) nem [BiblicalOriginalSin.lean](../../TheoLib/Anthropology/BiblicalOriginalSin.lean), um futuro contrato (`docs/specs/perfis-pecado-original/spec.md`) poderá seguir o padrão validado de `Communicatio Idiomatum`:

1. **Camada neutra (`TheoLib/Profiles/OriginalSin.lean`):**
   - Estrutura explícita parametrizada por `O : Ontology` (e integrável com `OriginalSinModel O` sem modificá-lo), contendo apenas predicados livres para os quatro eixos:
     - `hasImputedAdamicGuilt : O.Person → Prop`
     - `concupiscenceIsProperlySin : O.Person → Prop`
     - `hasTotalSpiritualInability : O.Person → Prop`
     - `retainsCivilRighteousness : O.Person → Prop`
     - `hasPrevenientEnablingGrace : O.Person → Prop`
     - `isCapableOfMoralAction : O.Person → Prop`
     - `underCondemnation : O.Person → Prop`
     - `isInfant : O.Person → Prop`
     - (além de `isRegenerate : O.Person → Prop` e `isElect : O.Person → Prop` quando necessários para expressar fielmente `WCF VI.5`, `39 Artigos IX` e `WCF X.3` sem caricatura).

2. **Opções de escopo de perfis para decisão do usuário no Portão 1:**
   - **Opção A (4 perfis):**
     - **Westminster** (`WCF VI.3–5`, `IX.3`, `X.3`);
     - **Luterano** (`AC II`, `AC XVIII`);
     - **Wesleyano** (`UMC VII–VIII`, `EUB VII`);
     - **Batista** (`BFM 2000 III`);
     - *Anglicana e AG §4 mantidas registradas como abertas/não formalizadas nesta rodada.*
   - **Opção B (5 perfis — recomendada para preservar a combinação singular anglicana):**
     - os 4 perfis acima **+ perfil Anglicano** (`39 Artigos IX–X`, combinando `concupiscenceIsProperlySin` nos regenerados e `hasPrevenientEnablingGrace`), mantendo `AG §4` como silêncio aberto.

3. **Contrastes formais previstos no futuro `spec.md`:**
   - **Compatibilidade individual:** cada perfil é individualmente compatível com **H1–H3** e com a exceção cristológica (`IncarnationModel.isSinless` / `isExemptFromPostFallSinScope`).
   - **Incompatibilidades mútuas em testemunhas não vazias:**
     - *Westminster / Augsburgo × BFM 2000:* condenação de infante antes da capacidade de ação moral (preservando a cláusula de `WCF X.3` para infantes eleitos e a condição batismal de `AC II`).
     - *Westminster × EUB VII:* incapacidade total monergista sem graça preveniente capacitadora vs. responsabilidade livre capacitada pelo Espírito.
     - *AC II / WCF VI.5 / 39 Artigos IX × modelo compatível com a omissão de UMC VII:* onde concupiscência nos regenerados **não** é qualificada como pecado propriamente dito.
   - **Silêncio aberto de `AG §4`:** compatível simultaneamente com modelos que satisfazem qualquer um dos perfis acima, provando que silêncio não força adesão nem negação.

---

## 5. Aprovação registrada (Portão 1 — Opção B) e encaminhamento ao Portão 2

Em **25 de dezembro de 2026**, o usuário aprovou o **Portão 1** com a **Opção B (5 perfis)**:

1. Mapeamento dos quatro eixos, nova conferência de `WCF X.3` e cuidados anticaricatura / preservação de silêncios da seção 3.
2. **Opção B:** cinco perfis explícitos (**Westminster**, **Augsburgo**, **39 Artigos**, **Wesleyano** e **BFM 2000**), mantendo **AG 2025 §4** como silêncio aberto.
3. Desenho do contrato formal em [spec.md](../specs/perfis-pecado-original/spec.md), agora submetido ao **Portão 2** (nenhuma linha de Lean será escrita antes da aprovação própria do contrato).

---

## 6. Verificação e limites operacionais

- **Base local:** commit local `6381dc8` no branch `recorte/pecado-original` (núcleo **H1–H3**, 11 arquivos).
- **Isolamento:** apenas este arquivo (`docs/antropologia/revisao-perfis-pecado-original.md`) foi adicionado no worktree `..\TheoLib-pecado-original`; nenhum módulo Lean existente, arquivo compartilhado ou nota no Obsidian foi alterado; sem build no WSL, sem push e sem consulta ao GitHub.

[LAC2]: https://bookofconcord.org/augsburg-confession/of-original-sin/
[LAC18]: https://bookofconcord.org/augsburg-confession/of-free-will/
[LFE1]: https://bookofconcord.org/epitome/original-sin/
[WCF]: https://www.opc.org/wcf.html
[ANG]: https://www.churchofengland.org/liturgy/book-of-common-prayer/articles-religion
[UMC1]: https://www.umc.org/en/content/articles-of-religion
[UMC2]: https://www.umc.org/en/content/confession-of-faith
[BFM]: https://bfm.sbc.net/bfm2000/
[AG25]: https://cdn1.acdn.io/sites/agorg/Constitution_Bylaws/2025/2025_AG_Constitution_and_Bylaws.pdf#page=11
