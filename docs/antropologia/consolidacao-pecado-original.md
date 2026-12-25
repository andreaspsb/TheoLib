# Antropologia — Pecado e Pecado Original: consolidação das seis famílias

Data: 25 de dezembro de 2026.

**Estado:** **Portão 1 aprovado pelo usuário em 25/12/2026** (formulações **H1–H3**, cinco exclusões obrigatórias, pontes bíblicas `PB-SIN1`–`PB-SIN6` + exceção cristológica `PB-INC5` e seis pontes confessionais do corpus inicial). Contrato formal desenhado em [spec.md](../specs/pecado-original/spec.md), aguardando aprovação própria no **Portão 2** antes de criar o symlink `.lake` no WSL e escrever código Lean. Elaborada exclusivamente no worktree isolado `..\TheoLib-pecado-original` (branch `recorte/pecado-original`, a partir de `main` em `ed24947`). Nenhum arquivo compartilhado (`docs/plano-longo-prazo.md`, `docs/README.md`, `docs/implementation_plan.md`, `docs/fundamentos/matriz-confessional.md`, agregadores Lean, `.github/workflows/`) nem a memória no Obsidian foi alterado. Sem código Lean, sem build/testes no WSL, sem commit, sem push e sem consulta ao GitHub.

---

## 1. Formulações candidatas consolidadas (H1, H2 e H3) e exclusões obrigatórias

Propõem-se três formulações **independentes**, de modo que o usuário possa aprovar o pacote **H1–H3** ou recortar qualquer uma delas sem acoplamento indevido:

- **H1 — Queda histórica e entrada do pecado:**
  > A humanidade foi originalmente criada boa/reta, mas pela transgressão voluntária (queda de Adão) o pecado entrou na história humana, resultando em perda ou afastamento da retidão original, separação de Deus e morte.

- **H2 — Corrupção/inclinação moral pós-queda e necessidade da graça:**
  > Em consequência da queda, os seres humanos no escopo pós-queda encontram-se corrompidos ou inclinados ao pecado, destituídos da justiça original e dependentes da graça de Deus para reconciliação e vida diante dele.

- **H3 — Universalidade do pecado pós-queda, com exceção cristológica explícita:**
  > Todos os seres humanos no escopo pós-queda — preservada explicitamente a exceção cristológica (Jesus Cristo, `PB-INC5` / Hb 4:15) e sem decidir o estatuto de infantes antes da capacidade de ação moral — estão sob o pecado e necessitam da graça redentora.

### Exclusões obrigatórias (não incorporadas ao núcleo comum)

1. **Imputação forense imediata da culpa de Adão** (`WCF VI.3`) vs. realismo agostiniano ou imputação mediata.
2. **Qualificação da concupiscência (especialmente nos regenerados) como pecado propriamente dito** (`AC II`, `WCF VI.5`, 39 Artigos `IX`) vs. omissão editorial em `UMC VII` e silêncio em `BFM III` e `AG §4`.
3. **Escolha entre incapacidade moral total monergista** (`WCF VI.4/IX.3`, `AC XVIII`) e **graça preveniente capacitadora** (39 Artigos `X`, `UMC VIII`, `EUB VII`).
4. **Estatuto de infantes** (condenação e renascimento batismal em `AC II` × condenação ao atingir capacidade de ação moral em `BFM III` × infantes eleitos em `WCF X.3`, fora deste cotejo × silêncio em `AG §4`).
5. **Santificação inteira** (`EUB XI`) e qualquer implicação automática de `O.HasHumanNature` para pecaminosidade.

---

## 2. Pontes bíblicas consolidadas (`PB-SIN1`–`PB-SIN6` e `PB-INC5`)

Reaproveitam-se explicitamente as conferências NAA © 2017 Sociedade Bíblica do Brasil (YouVersion/Bible.com) registradas em [revisao-pecado-original.md](revisao-pecado-original.md) e a conferência de `PB-INC5` registrada em [revisao-encarnacao.md](../cristologia/revisao-encarnacao.md), sem nova consulta bíblica nesta consolidação.

| Localizador | Função em H1/H2/H3 | Ponte interpretativa explícita | Limite preservado |
|---|---|---|---|
| `PB-SIN1` — [Gênesis 3:1–7, 17–19][GN3] | **H1** (narrativa da transgressão e morte) | Vincular o relato narrativo de Gn 3 (tentação, transgressão voluntária e sentença de retorno ao pó) à categoria teológica de queda e entrada do pecado na história humana (reforçada por Rm 5:12). | Não decide sozinha o mecanismo de imputação ou transmissão aos descendentes. |
| `PB-SIN2` — [Romanos 3:9–23][RM3] | **H3** (universalidade do pecado) | Delimitar explicitamente o quantificador universal (*"todos, tanto judeus como gregos"*, *"todos pecaram"*) ao escopo antropológico pós-queda, excluindo Cristo para evitar colisão com `PB-INC5`. | Não deriva pecaminosidade de `O.HasHumanNature` nem decide automaticamente o estatuto moral de infantes. |
| `PB-SIN3` — [Romanos 5:12–19][RM5] | **H1**, **H2** e **H3** (nexo Adão–humanidade) | Ligar *"um só homem"* ao evento da queda (`PB-SIN1`) e afirmar o nexo entre desobediência adâmica, entrada do pecado/morte e condição humana sob pecado, mantendo aberta a teoria específica de transmissão. | Não decide entre imputação imediata/federal (`WCF VI.3`), realismo agostiniano, imputação mediata ou leitura centrada no pecado atual (*eph' hō*). |
| `PB-SIN4` — [Salmos 51:5][SL51] (ctx. 51:1–5) | **H2** (apoio contextual/poético) | Passar da confissão penitencial em primeira pessoa (*"nasci na iniquidade, e em pecado me concebeu a minha mãe"*) para testemunho antropológico da anterioridade da corrupção frente a atos isolados, lida em conjunto com Rm 5 e Ef 2. | Gênero poético-penitencial; não condena a concepção conjugal nem prova sozinha imputação jurídica de culpa a recém-nascidos. |
| `PB-SIN5` — [Efésios 2:1–3][EF2] (ctx. 2:1–5) | **H2** (corrupção e necessidade da graça) | Conectar *"mortos em suas transgressões e pecados"* e *"por natureza filhos da ira"* à corrupção/inclinação carnal e à dependência da graça vivificadora de Deus. | A leitura de *"mortos"* e *"por natureza"* varia entre incapacidade moral total estrita (luterana/reformada) e incapacidade remediada por graça preveniente (wesleyana). |
| `PB-SIN6` — [1João 1:8–10][1JO1] | **H3** (negação da impecabilidade humana comum) | Distinguir a exclusão apostólica de autodeclaração de ausência de pecado (como estado ou prática, vv. 8 e 10) e a necessidade comum de confissão/perdão (v. 9) dos debates confessionais técnicos sobre regenerados. | Não colapsa controvérsias sobre concupiscência remanescente nos regenerados ou sobre santificação inteira (`EUB XI`). |
| `PB-INC5` — [Hebreus 4:15][HB4] (ctx. 4:14–16) | **Exceção cristológica explícita** (salvaguarda de **H3**) | Manter a impecabilidade fática de Cristo (*non peccavit*) como premissa explícita externa à generalização antropológica, nunca como pressuposto implícito. | Não resolve a controvérsia modal (*non posse peccare* vs. *posse non peccare*); restringe-se à compatibilidade com `IncarnationModel.isSinless`. |

---

## 3. Seis pontes confessionais (corpus inicial, sem complementos externos obrigatórios)

Diferentemente de *Imago Dei* — em que silêncios literais sobre a expressão *"image of God"* exigiram complementos delimitados —, **todas as seis famílias já oferecem apoio positivo direto no [corpus inicial aprovado](../fundamentos/matriz-confessional.md)** para **H1**, **H2** e **H3**. Por isso, não são necessários complementos externos nesta primeira consolidação.

| Família | Localizadores do corpus inicial | Ponte para H1, H2 e H3 | O que fica explicitamente fora (preservando silêncios e divergências) |
|---|---|---|---|
| **Luterana** | Confissão de Augsburgo [Art. II][LAC2] e [Art. XVIII][LAC18]; Fórmula de Concórdia, [Epítome I][LFE1] (*BookOfConcord.org*) | **H1:** queda de Adão na origem da condição pós-queda (`AC II`). **H2:** nascimento sem temor/confiança em Deus e com concupiscência; incapacidade espiritual sem o Espírito Santo (`AC II`, `AC XVIII`), preservando a criatura humana (`Epítome I`). **H3:** universalidade entre os gerados naturalmente. | Linguagem de imputação federal posterior (`WCF VI.3`), concupiscência como *truly sin* e condenação/renascimento batismal de infantes (`AC II`) permanecem no perfil luterano. |
| **Reformada / presbiteriana** | Confissão de Westminster ([OPC][WCF]), **Cap. VI** (VI.1–5) e **IX.3** | **H1:** queda histórica dos primeiros pais (`VI.1–2`). **H2:** perda da justiça original, corrupção/contaminação e incapacidade sem graça (`VI.2`, `VI.4`, `IX.3`). **H3:** extensão à descendência por geração ordinária (`VI.3–4`). | Imputação da culpa de Adão (`VI.3`), incapacidade total monergista (`VI.4`, `IX.3`), concupiscência e seus movimentos como *truly and properly sin* nos regenerados (`VI.5`) e estatuto de infantes eleitos (`X.3`, não conferido diretamente). |
| **Anglicana** | Trinta e Nove Artigos ([Church of England][ANG]), **Art. IX** e **Art. X** | **H1:** queda de Adão (`IX`, `X`). **H2:** afastamento acentuado da justiça original (*"very far gone"*), inclinação ao mal e incapacidade por forças naturais sem a graça de Deus em Cristo (`IX`, `X`). **H3:** condição de todo gerado naturalmente de Adão (`IX`). | Imputação forense imediata nos termos de `WCF VI.3`, merecimento de ira/condenação por nascimento e concupiscência com natureza de pecado (`IX`), bem como a formulação técnica de graça preveniente e cooperante (`X`). |
| **Wesleyana / metodista** | [Artigos de Religião][UMC1] (UMC), **Art. VII** e **Art. VIII**; [Confissão de Fé da EUB][UMC2] (UMC), **Art. VII** | **H1:** queda de Adão / queda da justiça (`UMC VII–VIII`, `EUB VII`). **H2:** corrupção da natureza, inclinação ao mal e incapacidade por força própria sem a graça de Cristo (`UMC VII–VIII`, `EUB VII`). **H3:** universalidade entre os gerados naturalmente (`UMC VII`). | **Omissão editorial preservada em `UMC VII`** (não afirma merecer ira/condenação por nascimento, permanência nos regenerados nem concupiscência como pecado); graça preveniente capacitadora e liberdade responsável (`UMC VIII`, `EUB VII`); santificação inteira (`EUB XI`). |
| **Batista** | Baptist Faith and Message 2000 ([SBC][BFM]), **Art. III** | **H1:** inocência original, transgressão voluntária e entrada do pecado na raça humana. **H2:** herança de natureza e ambiente inclinados ao pecado e necessidade exclusiva da graça de Deus para santa comunhão. **H3:** todos se tornam transgressores e ficam sob condenação ao alcançarem capacidade moral. | **Cláusula distintiva preservada:** vincula transgressão pessoal e condenação à condição *"capable of moral action"*. Não afirma imputação federal da culpa adâmica, concupiscência como pecado nos regenerados nem fórmula técnica de incapacidade total vs. graça preveniente. |
| **Pentecostal trinitária** | Constituição AG 2025, art. V, [**§4**][AG25] (em contexto de §5; conferência base reaproveitada de [revisao-imago-dei.md](revisao-imago-dei.md) e [conferencia-fonte-pentecostal.md](../fundamentos/conferencia-fonte-pentecostal.md)) | **H1:** criação boa/reta, transgressão voluntária e entrada da morte física e espiritual (separação de Deus), citando Gn 1:26–27; 2:17; 3:6; Rm 5:12–19. **H2/H3:** estado de morte espiritual/separação da humanidade caída dependente da salvação pela graça/obra redentora de Cristo (`§4` em contexto de `§5`). | **Silêncios literais preservados em `§4`** (silêncio ≠ negação): imputação da culpa de Adão, concupiscência como pecado nos regenerados, estatuto de infantes e mecanismo exato de incapacidade moral ou graça preveniente. |

---

## 4. Relação com o que já está integrado e pré-contrato (encaminhamento formal proposto)

### Compatibilidade sem alteração de APIs existentes

- **[Ontology.lean](../../TheoLib/Core/Ontology.lean):** reutiliza `Person`, `Nature`, `hasNature`, `isDivineNature`, `isHumanNature`, `IsDivinePerson` e `HasHumanNature`, mantendo-os neutros quanto a pecado.
- **[ImagoDeiPostFall.lean](../../TheoLib/Anthropology/ImagoDeiPostFall.lean):** preserva `ImagoDeiPostFallModel` (`inPostFallScope`, `hasOriginalRighteousness`, `remainsCreatedWorkOfGod`, `bearsBroadImageOfGod`) e a formulação **B1** (`¬ M.hasOriginalRighteousness p` para humanos no escopo pós-queda). O futuro módulo de hamartiologia pode relacionar-se explicitamente a `inPostFallScope` sem modificar `ImagoDeiPostFall.lean`.
- **[Incarnation.lean](../../TheoLib/Christology/Incarnation.lean):** preserva `IncarnationModel.isSinless` e `IncarnationConfession`, permitindo testar conjuntamente a compatibilidade de **H1–H3** com a exceção cristológica (`O.HasHumanNature C.christ ∧ I.isSinless C.christ`).

### Estrutura pré-contrato proposta (sujeita a aprovação no Portão 2 / `spec.md`)

1. **Cadastro bíblico separado (`TheoLib/Scripture/OriginalSin.lean`):**
   - Cadastrar `PB-SIN1`–`PB-SIN6`, sem `axiom` nem `sorry`.
   - Manter `PB-INC5` no módulo de Encarnação já existente (ou referenciá-lo sem duplicação).
2. **Vocabulário antropológico explícito (`TheoLib/Anthropology/OriginalSin.lean`, parametrizado por `O : Ontology`):**
   - Manter independência estrita entre:
     - **H1** (entrada histórica / escopo da queda);
     - **H2** (corrupção/inclinação moral + necessidade da graça);
     - **H3** (condição sob o pecado no escopo pós-queda, com exclusão explícita de Cristo);
     - predicados reservados exclusivamente a perfis confessionais futuros (imputação de culpa adâmica, concupiscência como pecado, incapacidade total monergista, graça preveniente, capacidade de ação moral).
3. **Contramodelos obrigatórios previstos no futuro `spec.md`:**
   - **Compatibilidade cristológica:** existe modelo válido satisfazendo **H1–H3** e simultaneamente `O.HasHumanNature C.christ ∧ I.isSinless C.christ` (nenhuma contradição com `IncarnationModel.isSinless`).
   - **Independência entre predicados antropológicos:** `O.HasHumanNature`, `inPostFallScope`, `¬ hasOriginalRighteousness` (B1), corrupção/inclinação (`H2`), pecado atual/transgressão e necessidade da graça não se implicam automaticamente sem ponte ou premissa explícita.
   - **Não derivação de divergências confessionais:** **H1–H3** não derivam imputação de culpa adâmica, concupiscência como pecado, incapacidade total monergista, graça preveniente nem condenação de infantes.

Nomes exatos de estruturas, predicados, teoremas, arquivos Lean e suíte de testes ficam reservados ao desenho do `spec.md` (**Portão 2**).

---

## 5. Aprovação registrada (Portão 1) e encaminhamento ao Portão 2

Em **25 de dezembro de 2026**, o usuário aprovou o **Portão 1**:

1. As formulações independentes **H1**, **H2** e **H3**, com as cinco exclusões obrigatórias da seção 1.
2. As pontes bíblicas (`PB-SIN1`–`PB-SIN6` + exceção cristológica explícita `PB-INC5`) e as seis pontes confessionais da seção 3 (corpus inicial, sem complementos externos obrigatórios, preservando a omissão editorial em `UMC VII`, a cláusula de capacidade moral em `BFM III` e os silêncios literais em `AG §4`).
3. O desenho do contrato formal em [spec.md](../specs/pecado-original/spec.md), agora submetido ao **Portão 2** (nenhuma linha de Lean será escrita nem será criado symlink `.lake` no WSL antes da aprovação própria do contrato).

---

## 6. Verificação operacional

- Arquivo criado exclusivamente no worktree isolado `..\TheoLib-pecado-original`: `docs/antropologia/consolidacao-pecado-original.md` (com atualização pontual de estado em `docs/antropologia/revisao-pecado-original.md`).
- Nenhum arquivo compartilhado (`docs/plano-longo-prazo.md`, `docs/README.md`, `docs/implementation_plan.md`, `docs/fundamentos/matriz-confessional.md`, agregadores Lean, `.github/workflows/`) foi alterado.
- Nenhuma atualização no Obsidian, nenhum código Lean/WSL, sem commit, sem push e sem consulta ao GitHub.
- Links locais verificados em relação ao worktree `..\TheoLib-pecado-original`.

[GN3]: https://www.bible.com/pt/bible/1840/GEN.3.NAA
[RM3]: https://www.bible.com/pt/bible/1840/ROM.3.NAA
[RM5]: https://www.bible.com/pt/bible/1840/ROM.5.NAA
[SL51]: https://www.bible.com/pt/bible/1840/PSA.51.NAA
[EF2]: https://www.bible.com/pt/bible/1840/EPH.2.NAA
[1JO1]: https://www.bible.com/pt/bible/1840/1JN.1.NAA
[HB4]: https://www.bible.com/pt/bible/1840/HEB.4.NAA
[LAC2]: https://bookofconcord.org/augsburg-confession/of-original-sin/
[LAC18]: https://bookofconcord.org/augsburg-confession/of-free-will/
[LFE1]: https://bookofconcord.org/epitome/original-sin/
[WCF]: https://www.opc.org/wcf.html
[ANG]: https://www.churchofengland.org/liturgy/book-of-common-prayer/articles-religion
[UMC1]: https://www.umc.org/en/content/articles-of-religion
[UMC2]: https://www.umc.org/en/content/confession-of-faith
[BFM]: https://bfm.sbc.net/bfm2000/
[AG25]: https://cdn1.acdn.io/sites/agorg/Constitution_Bylaws/2025/2025_AG_Constitution_and_Bylaws.pdf#page=11
