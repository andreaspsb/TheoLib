# Revisão bíblica e confessional: Cristologia — Encarnação

Data: 25 de dezembro de 2026.

**Estado:** recorte paralelo `recorte/encarnacao` iniciado a partir de `main` (`bb9e656`). Revisão bíblica e confessional aprovada no **Portão 1** e contrato [spec.md](../specs/encarnacao/spec.md) aprovado no **Portão 2** em 25/12/2026. Implementação Lean e validação no WSL concluídas em [encarnacao-resultados.md](encarnacao-resultados.md). Sem alteração de arquivos compartilhados, sem atualização do Obsidian e sem commit ou push.

## 1. Pergunta, escopo e resultado

Como aprofundar a formulação inicial já aprovada **C3** — “Jesus Cristo é uma só pessoa, verdadeiramente Deus e verdadeiramente humano”, registrada na [revisão do núcleo comum](../fundamentos/revisao-nucleo-comum.md) — quanto à doutrina da **Encarnação**, mantendo fidelidade às fontes bíblicas e confessionais e evitando premissas formais não justificadas?

**Resultado:** há apoio bíblico e confessional positivo nas seis famílias do corpus para propor uma formulação compartilhada delimitada afirmando a unidade pessoal do Filho eterno encarnado, a integridade e a distinção das duas naturezas (divina e humana) sem mistura nem divisão, e a humanidade real sem pecado. Permanecem fora do núcleo comum as divergências confessionais explícitas — em especial a *communicatio idiomatum* luterana (com o gênero majestático) frente à distinção reformada de operações em Westminster VIII.7 — e o estatuto formal dos credos ecumênicos. As passagens de tensão (**Marcos 13:32** e **Lucas 2:52**) são preservadas sem harmonização forçada.

## 2. Fontes e procedimento

- **Passagens bíblicas consultadas na NAA © 2017 Sociedade Bíblica do Brasil (YouVersion/Bible.com):**
  - [João 1:1–14][J1] (conferidos diretamente os trechos vv. 1 e 14; referência ao arco vv. 1–14).
  - [Filipenses 2:5–11][PHP2] (conferidos diretamente os vv. 6–11).
  - [Colossenses 2:9][COL2] (em contexto de 2:8–10; conferido diretamente o v. 9).
  - [Hebreus 2:14–17][HEB2] (conferidos diretamente os vv. 14–17).
  - [Hebreus 4:15][HEB4] (em contexto de 4:14–16; conferido diretamente o v. 15).
  - [Lucas 2:52][LUK2] (em contexto de 2:40–52; conferido diretamente o v. 52).
- **Conferências reaproveitadas (não apresentadas como nova consulta direta):**
  - **Marcos 13:32** (em contexto de 13:28–37, `PB-K7`), reaproveitada da conferência em [revisao-atribuicao-trinitaria-conhecimento.md](../teologia-propria/revisao-atribuicao-trinitaria-conhecimento.md) (12/12/2026, NAA 2017).
  - Edições e identificações do corpus das seis famílias reaproveitadas de [matriz-confessional.md](../fundamentos/matriz-confessional.md) e [conferencia-fonte-pentecostal.md](../fundamentos/conferencia-fonte-pentecostal.md), com consulta aos localizadores cristológicos pertinentes desta revisão.
- **Referência histórica (não autoridade):** [Incarnation.lean](../../TheoLib/Legacy/Christology/Incarnation.lean), consultado apenas para mapear intenções e limitações antigas (placeholders `True`, estrutura `HumanNature` vazia e `axiom` sem modelo).
- **Limites metodológicos:** as sínteses em português são paráfrases de trabalho; não houve análise crítica de grego ou variantes textuais, colação integral de edições confessionais nem exegese exaustiva dos capítulos inteiros. Não houve consulta ao GitHub. As citações literais entre aspas reproduzem apenas os versículos conferidos diretamente na NAA 2017 ou nos localizadores confessionais consultados.

## 3. Passagens bíblicas e cadeia interpretativa

A tabela preserva a cadeia **passagem → interpretação → premissa formal proposta → ponte → conclusão e limites**, com identificadores documentais novos (`PB-INC1`–`PB-INC6`) e preservação do identificador existente `PB-K7`. Nenhum desses identificadores corresponde ainda a declaração Lean em `TheoLib/Scripture/`.

| ID e passagem | Evidência textual (NAA 2017) | Interpretação | Premissa formal proposta | Ponte | Conclusão e limites |
|---|---|---|---|---|---|
| **PB-INC1** — [João 1:1–14][J1] | v. 1: “No princípio era o Verbo, e o Verbo estava com Deus, e o Verbo era Deus.” v. 14: “E o Verbo se fez carne e habitou entre nós, cheio de graça e de verdade, e vimos a sua glória, glória como do unigênito do Pai.” | Preexistência e plena divindade do Verbo/Filho eterno; assunção real de humanidade (“carne”) pelo mesmo sujeito pessoal. | Identidade pessoal entre o sujeito encarnado e o Filho trinitário; posse de natureza divina e de natureza humana pelo mesmo sujeito. | Ligar o referente “Verbo/unigênito” ao designador trinitário `T.son` e “fez-se carne” à atribuição de `O.HasHumanNature` a `C.christ`, com `C.christ = T.son`. | Apoia a unidade pessoal e a realidade da encarnação. **Limite:** “fez-se carne” não significa conversão da natureza divina em humana nem autoriza formalizar uma teoria temporal do devir sem contrato próprio. |
| **PB-INC2** — [Filipenses 2:5–11][PHP2] | vv. 6–8: existindo “na forma de Deus”, “se esvaziou, assumindo a forma de servo, tornando-se semelhante aos seres humanos”; “reconhecido em figura humana, ele se humilhou, tornando-se obediente até a morte, e morte de cruz”. vv. 9–11: exaltado como Senhor. | Condição divina prévia, assunção voluntária de humanidade real e obediência até a morte, preservando a identidade do sujeito exaltado. | Continuidade do mesmo sujeito pessoal antes da humilhação, na humanidade assumida e na exaltação. | Vincular “forma de Deus” à posse plena de natureza divina e “forma de servo / semelhante aos seres humanos” à assunção de humanidade real pelo mesmo `C.christ`. | Apoia permanência do sujeito divino na assunção de humanidade real, sem perda de divindade. **Limite:** não escolhe uma teoria kenótica específica (renúncia ontológica de atributos divinos vs. ocultamento ou não exercício); mantém o termo aberto às leituras confessionais compatíveis. |
| **PB-INC3** — [Colossenses 2:9][COL2] (ctx. 2:8–10) | “Porque nele habita corporalmente toda a plenitude da divindade.” | Plenitude integral da divindade — não parcial ou meramente funcional — habitando no Cristo encarnado e corpóreo. | A natureza divina atribuída a Cristo é plena divindade, em união real com sua existência corpórea. | Tratar a atribuição de `O.isDivineNature C.divineNature` em conjunto com `O.hasNature C.christ C.divineNature` e a corporeidade humana em uma única pessoa. | Reforça a plena divindade unida à humanidade corpórea. **Limite:** não deriva automaticamente ubiquidade corporal da natureza humana (ponto de divergência confessional luterano/reformado). |
| **PB-INC4** — [Hebreus 2:14–17][HEB2] | v. 14: participação comum de “carne e sangue” por Jesus para destruir, por sua morte, o que tem o poder da morte; v. 17: convinha que, “em todas as coisas, se tornasse semelhante aos irmãos, para ser misericordioso e fiel sumo sacerdote”. | Humanidade genuína e solidária (anti-docética), fundamento da representação sacerdotal diante de Deus. | Humanidade real e íntegra (não mera aparência), ligada à condição de mediador/sumo sacerdote. | Distinguir uma etiqueta vazia de humanidade de um predicado explícito de integridade humana exigido pela participação real em carne e sangue. | Apoia humanidade real e completa. **Limite:** “em todas as coisas” deve ser lido em conjunto com Hebreus 4:15 (sem pecado), sem inferir corrupção pecaminosa. |
| **PB-INC5** — [Hebreus 4:15][HEB4] (ctx. 4:14–16) | “...ele foi tentado em todas as coisas, à nossa semelhança, mas sem pecado.” | Autenticidade da experiência humana (incluindo tentação real) unida à ausência de pecado. | Separação explícita entre possuir natureza humana real e possuir pecado. | Adicionar predicado específico de ausência de pecado (sem derivar pecaminosidade a partir de `O.HasHumanNature`). | Evita que generalizações antropológicas sobre pecado colidam com Cristo. **Limite:** registra ausência fática de pecado (*non peccavit*); não resolve a controvérsia modal (*non posse peccare* vs. *posse non peccare*). |

### Passagens de tensão preservadas sem harmonização forçada

| ID e passagem | Evidência textual e origem | Questão de tensão | Regra de preservação e limite |
|---|---|---|---|
| **PB-K7** — [Marcos 13:32][M13] (ctx. 13:28–37) | Conferência reaproveitada de [revisao-atribuicao-trinitaria-conhecimento.md](../teologia-propria/revisao-atribuicao-trinitaria-conhecimento.md) (12/12/2026, NAA 2017): a declaração sobre o dia e a hora distingue o Pai, o Filho e os anjos, no contexto do chamado à vigilância. | Relação entre o conhecimento divino do Filho e a declaração sobre o desconhecimento do dia e da hora. | Preservar a tensão. O texto não contém índices formais de natureza; não harmonizar mecanicamente atribuindo desconhecimento só à natureza humana sem justificação própria, nem negando o conhecimento divino do Filho. |
| **PB-INC6** — [Lucas 2:52][LUK2] (ctx. 2:40–52) | “E Jesus crescia em sabedoria, estatura e graça, diante de Deus e dos homens.” (NAA 2017) | Crescimento humano real no tempo frente à plenitude e imutabilidade divinas. | Preservar a tensão. Não adotar uma teoria única de psicologia de Cristo, dupla consciência ou temporalidade ontológica na formulação comum. |

## 4. Cotejo confessional das seis famílias, recepção ecumênica e divergências explícitas

### Apoio positivo nas seis famílias do corpus

| Família | Fonte e localizadores | Síntese do apoio relevante | Recepção ecumênica na fonte | Limite para a formulação comum |
|---|---|---|---|---|
| **Luterana** | [Confissão de Augsburgo, art. III §§1–2][L3]; [Fórmula de Concórdia, Epítome VIII][LE8] (BookOfConcord.org) | O Verbo/Filho de Deus assumiu a natureza humana no ventre da Virgem Maria, de modo que há duas naturezas, divina e humana, inseparavelmente unidas em uma Pessoa, um Cristo, verdadeiro Deus e verdadeiro homem. | A Regra e Norma (§2, reaproveitada do corpus) recebe os Três Credos; o Epítome VIII rejeita explicitamente Nestório e Êutiques. | O Epítome VIII afirma *communicatio idiomatum* real, incluindo a participação da natureza humana na majestade divina (gênero majestático) e a presença corporal na Ceia — perfil luterano, não núcleo comum. |
| **Reformada / presbiteriana** | [Confissão de Westminster VIII.2 e VIII.7][R] (OPC) | O Filho de Deus, segunda pessoa da Trindade, verdadeiro e eterno Deus, de uma substância e igual ao Pai, assumiu a natureza humana com todas as propriedades essenciais e enfermidades comuns, porém sem pecado: duas naturezas inteiras, perfeitas e distintas inseparavelmente unidas em uma pessoa, sem conversão, composição ou confusão. Em VIII.7, age segundo ambas as naturezas, cada uma fazendo o que lhe é próprio; pela unidade da pessoa, o que é próprio de uma natureza é às vezes atribuído na Escritura à pessoa denominada pela outra natureza. | Formulação materialmente calcedoniana (sem nomear o Concílio de Calcedônia no texto citado). | VIII.7 delimita a comunicação de propriedades à pessoa e preserva a distinção das operações de cada natureza, distinguindo-se do gênero majestático luterano (sem transferir propriedades infinitas à natureza humana finita). |
| **Anglicana** | [Trinta e Nove Artigos II e VIII][A] (Church of England) | O Filho, Verbo do Pai, verdadeiro e eterno Deus, de uma substância com o Pai, assumiu a natureza humana no ventre da Virgem, de sua substância; duas naturezas inteiras e perfeitas (Divindade e Humanidade) foram unidas em uma Pessoa, jamais divisíveis, um Cristo, verdadeiro Deus e verdadeiro Homem. | Recepção ecumênica explícita no Artigo VIII (*Of the Three Creeds*: Niceno, Atanasiano e o comumente chamado Apostólico). | Os Artigos não desenvolvem uma teoria escolástica completa da *communicatio idiomatum*. |
| **Wesleyana / metodista** | [Artigos de Religião II][M1] (UMC 2020/2024); [Confissão de Fé EUB II][M2] (UMC 2016) | Artigos II retoma a formulação de duas naturezas inteiras e perfeitas (Divindade e Humanidade) unidas em uma pessoa, jamais divisíveis, um Cristo, verdadeiro Deus e verdadeiro Homem. A Confissão EUB II afirma Jesus Cristo, verdadeiramente Deus e verdadeiramente homem, em quem as naturezas divina e humana estão perfeita e inseparavelmente unidas, o Verbo eterno feito carne. | Conteúdo convergente com Nicéia e Calcedônia (sem cláusula equivalente ao Artigo VIII anglicano nesses dois artigos citados). | Não equiparar automaticamente os dois documentos nem impor uma teoria única sobre a cognição humana de Cristo. |
| **Batista** | [Baptist Faith and Message 2000 II.B][B] (SBC) | Cristo é o Filho eterno de Deus; na encarnação, foi concebido pelo Espírito Santo e nascido da virgem Maria; assumiu a natureza humana com suas demandas e necessidades e identificou-se completamente com a humanidade, porém sem pecado; é o único Mediador, plenamente Deus e plenamente homem, em cuja Pessoa se efetua a reconciliação. | Conteúdo compatível com a unidade pessoal e a integridade das duas naturezas, sem referência nominal a credos antigos. | Não detalha distinções escolásticas de *communicatio idiomatum*. |
| **Pentecostal trinitária** | [Constituição e Estatutos AG 2025, art. V, §2.f–g, §2.j e §3][P] (pp. impressas 10–11; PDF pp. 12–13) | Distinção divina e humana de Cristo (§2.f–g, reaproveitado de [conferencia-fonte-pentecostal.md](../fundamentos/conferencia-fonte-pentecostal.md)); atribuição dos atributos da deidade ao Filho (§2.j, ressalvados títulos relacionais, conforme [revisao-atribuicao-trinitaria-conhecimento.md](../teologia-propria/revisao-atribuicao-trinitaria-conhecimento.md)); §3 lista provas bíblicas da deidade/encarnação: nascimento virginal, vida sem pecado, milagres, obra substitutiva, ressurreição corporal e exaltação. | Perfil assembleiano trinitário compatível com a unidade pessoal e as duas naturezas, sem referência nominal a Calcedônia. | Não representa todo o pentecostalismo (exclui correntes unicistas fora do recorte trinitário já aprovado) nem decide debates sobre *communicatio idiomatum*. |

### Divergências confessionais explícitas (preservadas para perfis)

1. ***Communicatio idiomatum*:**
   - **Perfil luterano (Epítome VIII):** defende uma comunicação real (*realiter*) das propriedades entre as naturezas na união pessoal, rejeitando que a união produza apenas compartilhamento nominal (*communio nominum*), e afirma que a natureza humana participa da majestade divina (gênero majestático), fundamento vinculado à doutrina da presença corporal na Ceia.
   - **Perfil reformado (Westminster VIII.7):** afirma que Cristo age segundo ambas as naturezas, cada natureza fazendo o que lhe é próprio; a predicação cruzada ocorre pela unidade da *pessoa* (aquilo que é próprio de uma natureza é às vezes atribuído na Escritura à pessoa denominada pela outra natureza), sem comunicar atributos divinos infinitos à natureza humana finita.
   - **Demais fontes do corpus:** não desenvolvem essa distinção escolástica nos localizadores citados. O silêncio não é interpretado como adesão a um dos lados nem como negação.

2. **Estatuto formal dos credos ecumênicos:**
   - **Recepção confessional explícita:** Artigos anglicanos VIII (Três Credos) e Livro de Concórdia (Regra e Norma §2; rejeição explícita de Nestório e Êutiques no Epítome VIII).
   - **Convergência material sem subscrição nominal:** BFM 2000 II.B e Constituição AG 2025 art. V §§2–3 sustentam conteúdo convergente, sem incorporar cláusula formal de recepção nominal dos credos antigos.

3. **Questões em aberto / fora da candidata mínima:**
   - Teorias da *kenosis* (Filipenses 2:6–7).
   - Impecabilidade modal (*posse non peccare* vs. *non posse peccare*) além da afirmação fática de ausência de pecado (Hebreus 4:15).
   - Título *Theotokos* (mencionado em [Incarnation.lean](../../TheoLib/Legacy/Christology/Incarnation.lean), exige revisão documental própria caso venha a ser formalizado).
   - Leituras específicas de **Marcos 13:32** (`PB-K7`) e **Lucas 2:52** (`PB-INC6`).

## 5. Formulação candidata e novos usos submetidos à aprovação

Propõe-se para avaliação documental (refinamento de **C3**, sem renumerar C1–C6):

> **O Filho eterno de Deus assumiu na encarnação uma natureza humana real e íntegra, sem pecado, permanecendo plenamente Deus, de modo que Jesus Cristo é uma só pessoa em duas naturezas distintas e inseparavelmente unidas, sem mistura nem divisão.**

A formulação expressa o que recebe apoio positivo nas seis famílias sem incorporar o gênero majestático luterano, a restrição escolástica reformada de VIII.7, teorias kenóticas, teses modais sobre impecabilidade ou harmonizações de Marcos 13:32 e Lucas 2:52.

**Novos usos e localizadores submetidos à avaliação (não aprovados automaticamente por esta revisão):**

- **Escritura:** `PB-INC1` (João 1:1–14), `PB-INC2` (Filipenses 2:5–11), `PB-INC3` (Colossenses 2:9, ctx. 2:8–10), `PB-INC4` (Hebreus 2:14–17), `PB-INC5` (Hebreus 4:15, ctx. 4:14–16), e `PB-INC6` (Lucas 2:52, ctx. 2:40–52), preservando `PB-K7` (Marcos 13:32) como texto de tensão.
- **Fontes confessionais:** Fórmula de Concórdia, Epítome VIII (para delimitação do perfil luterano e divergências); Westminster VIII.7 (para delimitação do perfil reformado e divergências); Artigos anglicanos VIII (recepção ecumênica explícita); Confissão EUB II (convergência wesleyana/metodista); AG 2025, art. V, §3 (lista de provas bíblicas da deidade/encarnação no perfil assembleiano).

## 6. Mapeamento para `Ontology` e `ChristologyContext` e lacunas de vocabulário

A inspeção de [Ontology.lean](../../TheoLib/Core/Ontology.lean) e [Contexts.lean](../../TheoLib/Core/Contexts.lean) mostra o que já existe no núcleo e o que precisará de novo vocabulário explícito em futuro `spec.md`:

| Aspecto | Já representável em `Ontology` / `ChristologyContext` | Lacuna ou risco de modelagem |
|---|---|---|
| Pessoas, naturezas e posse | `Person`, `Nature`, `hasNature`, `isDivineNature`, `isHumanNature`, `IsDivinePerson`, `HasHumanNature`. | Os predicados de classificação não carregam leis de completude, disjunção ou impecabilidade. |
| Contexto e transferência | `ChristologyContext` (`christ`, `divineNature`, `humanNature`), `HasDivineAndHumanNatures` e teorema `son_has_human_nature` via igualdade explícita `C.christ = T.son`. | `C.christ` ser um campo único não basta, por si só, para excluir sujeitos divididos ou garantir identificação correta com `T.son` sem premissa explícita. |
| Distinção das naturezas | Não imposto atualmente. | **Lacuna 1:** `HasDivineAndHumanNatures` admite hoje um modelo degenerado no qual `C.divineNature = C.humanNature`, com uma única natureza satisfazendo ambos os predicados. Precisará de condição explícita `C.divineNature ≠ C.humanNature`. |
| Não mistura / não confusão | Não imposto atualmente. | **Lacuna 2:** evitar que uma mesma natureza no contexto seja simultaneamente classificada como divina e humana (`¬ (O.isDivineNature n ∧ O.isHumanNature n)` em escopo local ao contexto), sem impor unicidade global não justificada sobre `O.Nature`. |
| Unidade pessoal / anti-divisão | `C.christ` e `C.christ = T.son` (passado como hipótese em `son_has_human_nature`). | **Lacuna 3:** formalizar explicitamente a unidade pessoal do sujeito que possui ambas as naturezas e sua identificação com o Filho trinitário (anti-nestorianismo), além de evitar derivações apenas pelo nome do campo. |
| Integridade humana e ausência de pecado | Comentário em `Ontology.lean` adverte expressamente que `HasHumanNature` não afirma completude humana nem ausência de pecado. | **Lacuna 4:** exigirá predicados explícitos para integridade da natureza humana (anti-docetismo / anti-apolinarismo) e ausência de pecado (Hebreus 4:15), garantindo compatibilidade futura com Antropologia (sem derivar acidentalmente que Cristo pecou a partir de generalizações sobre pessoas humanas). |
| Predicação à pessoa vs. por natureza | Não existe ainda vocabulário de propriedades/operações indexadas. | **Lacuna 5:** separar predicação à pessoa de operações/propriedades por natureza será necessário para não colapsar *communicatio idiomatum* luterana e distinção reformada no núcleo comum, e para preservar Marcos 13:32 e Lucas 2:52 sem harmonização forçada. |
| Restrições negativas | O núcleo atual não impõe unicidade, temporalidade nem negação por silêncio. | **Lacuna 6 (salvaguarda):** não assumir unicidade global de `humanNature` (há múltiplas pessoas humanas), não embutir temporalidade (“antes/depois da encarnação”) sem vocabulário temporal próprio, e não derivar negações por silêncio documental. |

### Nota sobre a referência histórica legada

[Incarnation.lean](../../TheoLib/Legacy/Christology/Incarnation.lean) registra intenções úteis (união hipostática, anti-docetismo, anti-apolinarismo, ausência de pecado), mas não é reaproveitável diretamente: usa `True` como placeholder para divindade, ausência de confusão, ausência de divisão e ausência de pecado; define `HumanNature` como estrutura vazia; e postula `axiom` sem modelo explícito nem controles contramodelo.

## 7. Encaminhamento (dois portões)

Esta entrega para no **Portão 1** (aprovação documental):

1. **Portão 1 (atual):** o usuário avalia esta revisão — e decide se aprova a candidata, as leituras bíblicas, o tratamento das tensões e dos perfis divergentes, e se autoriza uma consolidação documental (ou ajustes) em `docs/cristologia/`.
2. **Portão 2 (futuro, não iniciado):** somente após aprovação documental, desenhar `docs/specs/encarnacao/spec.md` com assinaturas, invariantes, contramodelos e auditoria de axiomas; e somente após aprovação própria desse contrato criar o symlink `.lake` dedicado no WSL e implementar em Lean.

## 8. Verificação e limites

- **Checkout e isolamento:** criado worktree dedicado `..\TheoLib-encarnacao` no branch `recorte/encarnacao` a partir de `main` (`bb9e656`). Nenhum arquivo compartilhado (`docs/plano-longo-prazo.md`, `docs/README.md`, `docs/implementation_plan.md`, agregadores Lean, `.github/workflows/`) foi alterado. Memória no Obsidian não foi atualizada.
- **Execuções:** mudança exclusivamente documental; sem criação de código Lean, sem build/testes no WSL, sem commit, sem push e sem consulta ao GitHub.
- **Rastreabilidade:** as conferências diretas realizadas nesta revisão e as conferências reaproveitadas de documentos anteriores do repositório estão distinguidas nas seções 2, 3 e 4. Não houve colação crítica integral de edições confessionais nem verificação exaustiva dos capítulos bíblicos completos.

[J1]: https://www.bible.com/pt/bible/1840/JHN.1.NAA
[PHP2]: https://www.bible.com/pt/bible/1840/PHP.2.NAA
[COL2]: https://www.bible.com/pt/bible/1840/COL.2.NAA
[HEB2]: https://www.bible.com/pt/bible/1840/HEB.2.NAA
[HEB4]: https://www.bible.com/pt/bible/1840/HEB.4.NAA
[LUK2]: https://www.bible.com/pt/bible/1840/LUK.2.NAA
[M13]: https://www.bible.com/pt/bible/1840/MRK.13.NAA
[L3]: https://bookofconcord.org/augsburg-confession/son-of-god/
[LE8]: https://bookofconcord.org/formula-of-concords-epitome/the-person-of-christ/
[R]: https://www.opc.org/wcf.html
[A]: https://www.churchofengland.org/liturgy/book-of-common-prayer/articles-religion
[M1]: https://www.umc.org/en/content/articles-of-religion
[M2]: https://www.umc.org/en/content/confession-of-faith
[B]: https://bfm.sbc.net/bfm2000/
[P]: https://cdn1.acdn.io/sites/agorg/Constitution_Bylaws/2025/2025_AG_Constitution_and_Bylaws.pdf#page=11
