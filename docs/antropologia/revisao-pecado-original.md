# Antropologia — Pecado e Pecado Original: revisão bíblica e confessional

Data de conferência: 25 de dezembro de 2026.

**Estado:** **Portão 1 aprovado pelo usuário em 25/12/2026**, conforme [consolidacao-pecado-original.md](consolidacao-pecado-original.md). Contrato formal desenhado em [spec.md](../specs/pecado-original/spec.md), aguardando aprovação própria no **Portão 2** antes de criar o symlink `.lake` no WSL e escrever código Lean. Elaborada no worktree isolado `..\TheoLib-pecado-original` (branch `recorte/pecado-original`, a partir de `main` em `ed24947`). Nenhum arquivo compartilhado (`docs/plano-longo-prazo.md`, `docs/README.md`, `docs/implementation_plan.md`, `docs/fundamentos/matriz-confessional.md`, agregadores Lean, `.github/workflows/`) nem a memória no Obsidian foi alterado. Sem código Lean, sem build/testes no WSL, sem commit, sem push e sem consulta ao GitHub.

---

## 1. Pergunta, método e distinções conceituais

Que apoio positivo existe nas passagens bíblicas (NAA 2017) e nas **seis famílias protestantes** do [corpus do projeto](../fundamentos/matriz-confessional.md) para formular proposições sobre:

1. a **queda histórica e a entrada do pecado** na história humana;
2. a **universalidade do pecado** entre seres humanos pós-queda, preservando explicitamente a **exceção cristológica** (impecabilidade de Cristo);
3. a **corrupção/inclinação moral pós-queda** e a **necessidade da graça divina**, distinguindo o que recebe apoio comum das divergências confessionais explícitas?

O método segue os [fundamentos](../fundamentos/fundamentos.md): apoio positivo nas seis famílias é exigido para formulações comuns; **silêncio não conta como assentimento nem como negação**. Evidência documental, ponte interpretativa, aprovação do usuário e verificação formal permanecem camadas distintas.

**Procedência das conferências:**
- **Conferências diretas desta revisão (25/12/2026):** passagens `PB-SIN1`–`PB-SIN6` na NAA 2017 via busca no Bible.com (`bible.com/pt/bible/1840/...`); trechos confessionais de AC II, WCF VI.2–5 e IX.3, 39 Artigos IX–X, Artigos de Religião UMC VII–VIII, Confissão de Fé EUB VII e BFM 2000 III.
- **Conferências reaproveitadas (não apresentadas como nova consulta direta):** `PB-INC5` (Hebreus 4:15, NAA 2017), de [revisao-encarnacao.md](../cristologia/revisao-encarnacao.md) (25/12/2026); síntese de AC XVIII e Epítome I, de [revisao-imago-dei.md](revisao-imago-dei.md) (25/12/2026); síntese de AG 2025 art. V §4 (*The Fall of Man*) e identificação da edição nacional, de [revisao-imago-dei.md](revisao-imago-dei.md) e [conferencia-fonte-pentecostal.md](../fundamentos/conferencia-fonte-pentecostal.md) (10/12/2026).

Não houve colação crítica de manuscritos, estudo exaustivo de termos hebraicos/gregos (*ḥaṭṭāʾṯ*, *ʿāwōn*, *hamartia*, *paraptōma*, *epithymia*, *phronēma sarkos*, *eph' hō*) nem levantamento integral de todos os documentos de cada tradição.

| Distinção conceitual | Sentido adotado para análise neste recorte | O que não decorre automaticamente daí |
|---|---|---|
| Queda histórica / entrada do pecado vs. mecanismos de transmissão | Afirmação de um ato voluntário de transgressão original pelo qual o pecado e a morte entraram na história humana | Identidade entre federalismo (imputação imediata), realismo agostiniano, imputação mediata ou explicação puramente por pecado atual |
| Pecado atual (*actual sin*) vs. corrupção herdada / pecado original | Separação entre atos conscientes de transgressão e a condição/inclinação moral herdada após a queda | Que toda corrupção herdada tenha o mesmo estatuto jurídico de culpa imputada em todas as famílias |
| Culpa adâmica imputada (*imputed guilt*) vs. corrupção/inclinação herdada | Distinção entre atribuição forense da culpa do primeiro pecado de Adão e transmissão de natureza/ambiente inclinados ao pecado | Que afirmar inclinação ou corrupção herdada implique automaticamente subscrição à imputação imediata da culpa de Adão |
| Concupiscência como pecado propriamente dito vs. inclinação/vulnerabilidade | Distinção entre qualificar o desejo desordenado (*concupiscence*) como *verdadeiro pecado* (inclusive nos regenerados) ou apenas como inclinação/vulnerabilidade ao pecado | Identidade entre AC II / WCF VI.5 / 39 Artigos IX e a redação omitida em UMC VII ou o silêncio de BFM III e AG §4 |
| Incapacidade moral total vs. graça preveniente / liberdade capacitada | Distinção entre perda total da habilidade espiritual sem regeneração e atuação capacitadora da graça preveniente restaurando responsabilidade livre | Que dependência da graça para salvação elimine automaticamente divergências entre monergismo e sinergismo evangélico |
| Universalidade do pecado pós-queda vs. exceção cristológica | Qualificação explícita do sujeito humano pós-queda para que proposições sobre pecado não contradigam a impecabilidade fática de Cristo (*non peccavit*) | Que `O.HasHumanNature` implique pecaminosidade ou que a impecabilidade de Cristo seja assumida implicitamente sem premissa própria |
| Condenação e morte vs. estatuto de infantes / idade de responsabilidade moral | Separação entre a condição mortal/caída da humanidade pós-queda e a imputação/condenação de crianças antes da capacidade de ação moral | Decisão comum sobre condenação infantil, batismo infantil ou idade de responsabilidade moral |

---

## 2. Base bíblica e cadeia interpretativa (NAA 2017)

Exemplar de referência: **Nova Almeida Atualizada (NAA) © 2017 Sociedade Bíblica do Brasil**, consultada via YouVersion/Bible.com (`bible.com/pt/bible/1840/...`). Os identificadores `PB-SIN1`–`PB-SIN6` são propostas documentais desta revisão (ainda não aprovados nem declarados em `TheoLib/Scripture/`).

| ID e passagem | Evidência textual (NAA 2017) | Interpretação | Premissa formal proposta | Ponte | Conclusão e limites |
|---|---|---|---|---|---|
| **`PB-SIN1`** — [Gênesis 3:1–7, 17–19][GN3] | Conferidos diretamente vv. 1–4 (tentação da serpente e ordem divina de não comer para não morrer), v. 6 (*"Vendo a mulher que a árvore era boa para se comer, agradável aos olhos e árvore desejável para dar entendimento, tomou do seu fruto e comeu; e deu também ao marido, e ele comeu."*) e v. 19 (*"No suor do seu rosto você comerá o seu pão, até que volte à terra, pois dela você foi formado; porque você é pó, e ao pó voltará."*). Contexto narrativo: vv. 5, 7, 17–18. | A narrativa relata a tentação, a transgressão voluntária da ordem divina pelo primeiro casal e a sentença de retorno ao pó (morte). | Houve transgressão humana voluntária na origem da história humana caída, seguida de ruptura e morte. | Vincular o relato narrativo de Gn 3 ao conceito teológico de "queda" e entrada do pecado no mundo (leitura reforçada no NT por Rm 5:12). | Apoia historicidade confessional da queda e consequência de morte. **Limite:** não decide sozinha o mecanismo de imputação ou transmissão aos descendentes. |
| **`PB-SIN2`** — [Romanos 3:9–23][RM3] | v. 9 (*"todos, tanto judeus como gregos, estão debaixo do pecado"*); v. 10 (*"Não há justo, nem um sequer"*); v. 11 (*"não há quem entenda, não há quem busque a Deus"*); v. 12 (*"Todos se desviaram e juntamente se tornaram inúteis; não há quem faça o bem, não há nem um sequer"*); v. 23 (*"pois todos pecaram e carecem da glória de Deus"*). | Síntese apostólica da universalidade do pecado entre judeus e gentios, privando a humanidade de justiça própria diante de Deus. | Todos os seres humanos no escopo pós-queda — sem distinção étnica ou religiosa — estão debaixo do pecado e carecem da glória de Deus. | Delimitar explicitamente o quantificador "todos" ao escopo antropológico pós-queda (excluindo Cristo) para evitar colisão com `PB-INC5` (Hb 4:15). | Sustenta a universalidade do pecado humano. **Limite:** não autoriza derivar pecaminosidade de `O.HasHumanNature` sem restrição de escopo, nem decide automaticamente o estatuto moral de infantes. |
| **`PB-SIN3`** — [Romanos 5:12–19][RM5] | v. 12 (*"Portanto, assim como por um só homem entrou o pecado no mundo, e pelo pecado veio a morte, assim também a morte passou a toda a humanidade, porque todos pecaram."*), v. 18 (*"Portanto, assim como, por uma só ofensa, veio o juízo sobre todos os seres humanos para condenação, assim também, por um só ato de justiça, veio a graça sobre todos para a justificação que dá vida."*), v. 19 (*"Porque, como, pela desobediência de um só homem, muitos se tornaram pecadores, assim também, por meio da obediência de um só, muitos se tornarão justos."*). | Paralelo Adão–Cristo: por um só homem entraram pecado, morte e condenação, atingindo toda a humanidade; em Cristo vêm obediência, graça e justificação. | O pecado e a morte entraram na humanidade a partir da desobediência de Adão, estabelecendo a condição pecaminosa e mortal da qual Cristo resgata. | Ligar "um só homem" ao evento da queda (`PB-SIN1`) e distinguir a afirmação comum do nexo Adão–humanidade da teoria específica de como culpa ou corrupção se transmitem. | Base principal da doutrina do pecado original. **Limite:** não decide sozinha entre imputação imediata/federal (WCF VI.3), realismo agostiniano, imputação mediata ou leitura centrada no pecado atual (*eph' hō* / *"porque todos pecaram"*). |
| **`PB-SIN4`** — [Salmos 51:5][SL51] (ctx. 51:1–5) | v. 5 (*"Eu nasci na iniquidade, e em pecado me concebeu a minha mãe."*). Contexto: confissão penitencial e pedido de purificação (vv. 1–4). | O salmista confessa que sua pecaminosidade antecede atos conscientes isolados, enraizando-se na própria origem vital. | Há testemunho bíblico de condição pecaminosa presente desde a origem da existência humana individual pós-queda. | Passar da expressão poética em primeira pessoa para afirmação antropológica geral exige ponte interpretativa apoiada no conjunto de Rm 5 e Ef 2. | Apoia a anterioridade da corrupção frente ao pecado atual. **Limite:** gênero poético-penitencial; não condena a concepção conjugal nem prova sozinha imputação jurídica de culpa a recém-nascidos. |
| **`PB-SIN5`** — [Efésios 2:1–3][EF2] (ctx. 2:1–5) | v. 1 (*"Ele lhes deu vida, quando vocês estavam mortos em suas transgressões e pecados"*); v. 2 (andavam segundo o curso deste mundo e o príncipe da potestade do ar); v. 3 (*"Entre eles também nós todos andamos no passado, segundo as inclinações da nossa carne, fazendo a vontade da carne e dos pensamentos; e éramos por natureza filhos da ira, como também os demais."*). | Descreve a condição humana pré-redenção como morte espiritual em transgressões, submissão às inclinações da carne e condição de "filhos da ira por natureza". | Seres humanos pós-queda, fora da graça vivificadora de Deus, acham-se espiritualmente mortos/corrompidos, inclinados aos desejos da carne e sob a ira divina. | Conectar a metáfora de "morte" e a expressão "por natureza" à necessidade de graça regeneradora/vivificadora, sem fixar um único modelo de agência da vontade. | Reforça corrupção profunda e necessidade radical da graça. **Limite:** a leitura de *"mortos"* e *"por natureza"* varia entre incapacidade moral total estrita (luterana/reformada) e incapacidade remediada por graça preveniente (wesleyana). |
| **`PB-SIN6`** — [1João 1:8–10][1JO1] | v. 8 (*"Se dissermos que não temos pecado nenhum, a nós mesmos enganamos, e a verdade não está em nós."*), v. 9 (*"Se confessarmos os nossos pecados, ele é fiel e justo para nos perdoar os pecados e nos purificar de toda injustiça."*), v. 10 (*"Se dissermos que não cometemos pecado, fazemos dele um mentiroso, e a sua palavra não está em nós."*). | Exclui qualquer autodeclaração humana de ausência de pecado (seja como estado, v. 8, seja como prática, v. 10), apontando a confissão e a purificação em Deus (v. 9). | Nenhuma pessoa humana destinatária comum da exortação apostólica pode afirmar ausência de pecado em si mesma; todos necessitam do perdão e purificação divinos. | Distinguir a negação da auto-justificação humana (vv. 8, 10) da controvérsia técnica sobre concupiscência remanescente como pecado nos regenerados. | Confirma universalidade da necessidade de confissão e perdão. **Limite:** não colapsa os debates confessionais sobre concupiscência nos regenerados ou sobre santificação inteira (EUB XI). |

### Exceção cristológica explícita e passagens de fronteira

- **Exceção cristológica (`PB-INC5` — [Hebreus 4:15][HB4], ctx. 4:14–16):** conferência **reaproveitada** de [revisao-encarnacao.md](../cristologia/revisao-encarnacao.md) (25/12/2026, NAA 2017): *"...ele foi tentado em todas as coisas, à nossa semelhança, mas sem pecado."* A impecabilidade fática de Cristo (*non peccavit*) **não** é assumida implicitamente neste recorte. Em qualquer formalização futura, os axiomas ou hipóteses sobre universalidade do pecado pós-queda terão de delimitar explicitamente o seu escopo para permanecerem compatíveis com `IncarnationModel.isSinless` (de [Incarnation.lean](../../TheoLib/Christology/Incarnation.lean)), evitando derivar que Cristo pecou apenas por possuir `O.HasHumanNature`.
- **Passagens contextuais e de fronteira (não incluídas como premissas principais do núcleo mínimo):**
  - **Gênesis 2:17:** advertência pré-queda sobre a morte no dia em que comer da árvore do conhecimento do bem e do mal (base narrativa para `PB-SIN1` e Rm 6:23; não reaberta diretamente nesta rodada).
  - **Romanos 6:23:** citado no arquivo legado `Hamartiology.lean` quanto ao salário do pecado ser a morte; pertence primariamente ao nexo pecado–morte/justificação–vida eterna em Soteriologia.
  - **1João 3:4:** definição de pecado como transgressão da lei (relevante para o debate sobre `WSC Q. 14`, mas não reaberta diretamente nesta rodada).

---

## 3. Comparação positiva nas seis famílias protestantes (corpus inicial)

Critério de leitura: registrar primeiro os documentos do **corpus inicial aprovado** na [matriz confessional](../fundamentos/matriz-confessional.md), apontando apoio positivo, **silêncios literais** e diferenças confessionais explícitas.

| Família | Fonte e localizadores | Apoio positivo e alcance exato | Silêncios literais / omissões | Diferença confessional relevante |
|---|---|---|---|---|
| **Luterana** | Confissão de Augsburgo [Art. II][LAC2] (*Of Original Sin*) e [Art. XVIII][LAC18] (*Of Free Will*, reaproveitado de `revisao-imago-dei.md`); Fórmula de Concórdia, [Epítome I][LFE1] (*Original Sin*, reaproveitado de `revisao-imago-dei.md`), BookOfConcord.org | **AC II**: desde a queda de Adão, todos os gerados naturalmente nascem com pecado — sem temor de Deus, sem confiança em Deus e com **concupiscência**; essa doença/vício de origem é **verdadeiramente pecado** (*truly sin*), condenando e trazendo morte eterna aos não renascidos pelo Batismo e Espírito Santo; rejeita os pelagianos. **AC XVIII**: distingue justiça civil/coisas externas de incapacidade espiritual sem o Espírito Santo. **Epítome I**: distingue a natureza humana (criatura de Deus) do pecado original inerente. | AC II não utiliza a linguagem reformada posterior de "imputação federal" de Westminster VI.3. | Afirma explicitamente que a concupiscência/vício de origem é *truly sin* e traz condenação/morte eterna sem renascimento batismal e do Espírito; distingue rigorosamente natureza criada vs. pecado original. |
| **Reformada / presbiteriana** | Confissão de Westminster ([OPC][WCF]), **Cap. VI** (VI.1–6, *Of the Fall of Man, of Sin, and of the Punishment Thereof*) e **IX.3** (*Of Free Will*) | **VI.1–2**: queda histórica dos primeiros pais; perda da justiça original e comunhão com Deus, mortos em pecado e *"wholly defiled in all the parts and faculties of soul and body"*. **VI.3**: sendo raiz de toda a humanidade, *"the guilt of this sin was imputed"*, e a mesma morte em pecado e natureza corrompida transmitidas por *"ordinary generation"*. **VI.4**: *"utterly indisposed, disabled, and made opposite to all good, and wholly inclined to all evil"*. **VI.5**: a corrupção permanece nos regenerados, e tanto ela quanto todos os seus movimentos são *"truly and properly sin"*. **IX.3**: o ser humano *"wholly lost all ability of will to any spiritual good accompanying salvation"*. | Não detalha no cap. VI o estatuto de infantes eleitos que morrem na infância (assunto tratado em outro local da confissão, WCF X.3, fora deste cotejo direto). | Formulação clássica de **imputação da culpa de Adão**, **depravação/incapacidade total** e **concupiscência/movimentos internos como pecado propriamente dito** nos regenerados. |
| **Anglicana** | Trinta e Nove Artigos ([Church of England][ANG]), **Art. IX** (*Of Original or Birth-sin*) e **Art. X** (*Of Free-Will*) | **Art. IX**: o pecado original não consiste na mera imitação de Adão (rejeitando pelagianos), mas é falha e corrupção da natureza de todo homem gerado naturalmente da descendência de Adão, pela qual está *"very far gone from original righteousness"*, inclinado ao mal, de modo que merece a ira e a condenação de Deus; permanece nos regenerados; *"concupiscence and lust hath of itself the nature of sin"*. **Art. X**: após a queda, não pode voltar-se por força natural e boas obras para a fé e invocação de Deus; não tem poder para boas obras agradáveis a Deus *"without the grace of God by Christ preventing us"*, e cooperando conosco. | Não formula explicitamente a teoria da imputação forense imediata da culpa de Adão nos termos de WCF VI.3. | Redação mais cautelosa (*"very far gone"* vs. *"wholly lost"*), afirma merecimento de ira/condenação e concupiscência com natureza de pecado, e articula explicitamente **graça preveniente e cooperante**. |
| **Wesleyana / metodista** | [Artigos de Religião][UMC1] (UMC), **Art. VII** (*Of Original or Birth Sin*) e **Art. VIII** (*Of Free Will*); [Confissão de Fé da EUB][UMC2] (UMC), **Art. VII** (*Sin and Free Will*) | **Art. VII (UMC)**: não mera imitação de Adão (contra pelagianos), mas corrupção da natureza de todo gerado naturalmente de Adão, *"very far gone from original righteousness"*, continuamente inclinado ao mal. **Art. VIII (UMC)**: incapacidade por força natural para voltar-se à fé e boas obras agradáveis a Deus sem a graça de Deus em Cristo prevenindo (*"preventing us"*) e cooperando (*"working with us"*). **Art. VII (EUB)**: caído da justiça e, sem a graça de Cristo, destituído de santidade e inclinado ao mal; incapaz por si mesmo, mas influenciado e capacitado pelo Espírito Santo é **responsável em liberdade para exercer a vontade para o bem**. | **Omissão editorial relevante:** o Art. VII (UMC), editado por Wesley a partir do Art. IX anglicano, **omite** as cláusulas de que a infecção merece a ira e condenação de Deus por nascimento, de que permanece nos regenerados e de que a concupiscência tem por si mesma natureza de pecado. Também não enuncia imputação federal de culpa. | Combina corrupção herdada e incapacidade natural com ênfase distintiva na **graça preveniente capacitadora** e na **liberdade responsável** (além da distinção histórica da santificação inteira na EUB XI, fora deste recorte). |
| **Batista** | Baptist Faith and Message 2000 ([SBC][BFM]), **Art. III** (*Man*) | Inocência original e livre escolha; por livre escolha pecou contra Deus e trouxe o pecado à raça humana; por tentação de Satanás transgrediu e caiu da inocência original, pelo que sua posteridade herda *"a nature and an environment inclined toward sin"*. *"Therefore, as soon as they are capable of moral action, they become transgressors and are under condemnation."* Somente a graça de Deus pode trazer o ser humano à sua santa comunhão. | Não afirma imputação da culpa adâmica por geração natural, não define concupiscência como pecado propriamente dito nos regenerados e não detalha a mecânica de incapacidade total vs. graça preveniente. | **Diferença marcante:** vincula explicitamente a transgressão pessoal e a condenação ao momento em que a pessoa se torna *"capable of moral action"*, distinguindo inclinação herdada de condenação atual de infantes. |
| **Pentecostal trinitária** | Constituição AG 2025, art. V, [**§4** *The Fall of Man*][AG25], em contexto de §5 (*The Salvation of Man*); conferência base reaproveitada de [revisao-imago-dei.md](revisao-imago-dei.md) e [conferencia-fonte-pentecostal.md](../fundamentos/conferencia-fonte-pentecostal.md) | Criado bom e reto; pela transgressão voluntária caiu e incorreu em **morte física e espiritual**, isto é, separação de Deus (citando Gn 1:26–27; 2:17; 3:6; Rm 5:12–19). Em contexto de §5, a salvação e restauração vêm somente pela graça/obra redentora de Cristo. | **Silêncio literal** em §4 quanto a: (a) imputação da culpa de Adão; (b) concupiscência como pecado nos regenerados; (c) estatuto de infantes; (d) mecanismo exato de incapacidade moral ou graça preveniente. | Pelo critério do projeto, **silêncio ≠ negação**: §4 estabelece claramente a queda histórica e a morte física/espiritual, sem fixar posição confessional sobre as quatro controvérsias acima. |

---

## 4. Base comum mínima vs. divergências confessionais explícitas

### 4.1. Base comum mínima candidata (apoio positivo nas seis famílias)

As três proposições abaixo reúnem apoio positivo nas seis famílias do corpus inicial, sem importar as divergências confessionais explicitadas na subseção 4.2:

- **H1 — Queda histórica e entrada do pecado:**
  > A humanidade foi originalmente criada boa/reta, mas pela transgressão voluntária (queda de Adão) o pecado entrou na história humana, resultando em perda ou afastamento da retidão original, separação de Deus e morte.
  - Apoio bíblico principal: `PB-SIN1` (Gn 3:1–7, 17–19) e `PB-SIN3` (Rm 5:12–19).
  - Apoio nas seis famílias: AC II (desde a queda de Adão); WCF VI.1–2; 39 Artigos IX–X (queda de Adão); UMC VII–VIII e EUB VII; BFM III; AG 2025 art. V §4.

- **H2 — Corrupção/inclinação moral pós-queda e necessidade da graça:**
  > Em consequência da queda, os seres humanos no escopo pós-queda encontram-se corrompidos ou inclinados ao pecado, destituídos da justiça original e dependentes da graça de Deus para reconciliação e vida diante dele.
  - Apoio bíblico principal: `PB-SIN3` (Rm 5:12–19), `PB-SIN4` (Sl 51:5, apoio contextual/poético) e `PB-SIN5` (Ef 2:1–3).
  - Apoio nas seis famílias: AC II e XVIII; WCF VI.2, VI.4 e IX.3; 39 Artigos IX–X; UMC VII–VIII e EUB VII; BFM III; AG 2025 art. V §4 (em contexto de §5). *(Nota: respeita o limite mais cauteloso de BFM III — "nature and an environment inclined toward sin" — e de AG §4 — morte espiritual/separação de Deus — sem impor "incapacidade total sem graça preveniente".)*

- **H3 — Universalidade do pecado entre humanos pós-queda, com exceção cristológica explícita:**
  > Todos os seres humanos no escopo pós-queda — preservada explicitamente a exceção cristológica (Jesus Cristo, `PB-INC5` / Hb 4:15) e sem decidir o estatuto de infantes antes da capacidade de ação moral — estão sob o pecado e necessitam da graça redentora.
  - Apoio bíblico principal: `PB-SIN2` (Rm 3:9–23), `PB-SIN3` (Rm 5:12–19), `PB-SIN6` (1Jo 1:8–10) e exceção explícita `PB-INC5` (Hb 4:15).
  - Apoio nas seis famílias: AC II; WCF VI.3–4; 39 Artigos IX; UMC VII e EUB VII; BFM III; AG 2025 art. V §4 (em contexto de §5).

### 4.2. Divergências confessionais explícitas (fora do núcleo comum)

Estes quatro eixos **não** devem ser achatados na base comum mínima e ficam reservados a futuros perfis confessionais comparados:

| Eixo de divergência | Posições documentadas no corpus | Consequência para a modelagem |
|---|---|---|
| **1. Imputação de culpa adâmica vs. corrupção/inclinação herdada** | **WCF VI.3** afirma explicitamente imputação da culpa do pecado de Adão (*"the guilt of this sin was imputed"*); **AC II** e **39 Artigos IX** afirmam condição pecaminosa/merecimento de ira e condenação desde o nascimento; **UMC VII** omite a cláusula de condenação/ira por nascimento; **BFM III** fala apenas em herança de natureza e ambiente inclinados ao pecado; **AG §4** silencia sobre imputação. | Manter `hasImputedAdamicGuilt` fora do núcleo comum; distingui-lo explicitamente de corrupção/inclinação herdada. |
| **2. Concupiscência como pecado propriamente dito** | **AC II**, **WCF VI.5** e **39 Artigos IX** afirmam que a concupiscência (inclusive nos regenerados) é verdadeira e propriamente pecado (*"truly sin"*, *"hath of itself the nature of sin"*). **UMC VII** omite essa cláusula editorialmente. **BFM III** e **AG §4** silenciam. | Não identificar inclinação/concupiscência com pecado atual ou culpa forense na camada comum. |
| **3. Alcance da incapacidade moral e graça preveniente** | **WCF VI.4 / IX.3** e **AC XVIII** enfatizam incapacidade espiritual total para o bem salvífico sem regeneração/Espírito Santo. **39 Artigos X**, **UMC VIII** e **EUB VII** articulam a incapacidade natural em conjunto com **graça preveniente e cooperante** (na EUB VII, destacando responsabilidade em liberdade para o bem). **BFM III** afirma necessidade exclusiva da graça sem adotar tecnicamente uma das duas fórmulas; **AG §4** silencia sobre o mecanismo. | Não embutir nem incapacidade total monergista nem graça preveniente universal como axioma comum. |
| **4. Estatuto de infantes** | **AC II** vincula o pecado original à condenação e ao renascimento pelo Batismo e Espírito Santo. **BFM III** situa a transgressão e a condenação no momento em que a pessoa se torna *"capable of moral action"*. **WCF** trata infantes eleitos em seção própria fora do cap. VI (X.3, não conferida diretamente nesta rodada). **AG §4** silencia. | Delimitar `H3` ao escopo pós-queda sem decidir automaticamente condenação ou inocência de infantes antes da ação moral. |

---

## 5. Mapeamento para `Ontology`, `ImagoDeiPostFall`, `Incarnation` e referência ao legado

### 5.1. Compatibilidade com APIs existentes (sem alterá-las)

| Módulo existente | Elementos já disponíveis | Como se conecta ao recorte (sem alterar o código existente) |
|---|---|---|
| [Ontology.lean](../../TheoLib/Core/Ontology.lean) | `Person`, `Nature`, `hasNature`, `isDivineNature`, `isHumanNature`, `IsDivinePerson`, `HasHumanNature` | Fornece os tipos base intencionalmente neutros quanto a pecado. Evita a confusão do legado de tratar todo `Person` como humano pecador. |
| [ImagoDeiPostFall.lean](../../TheoLib/Anthropology/ImagoDeiPostFall.lean) | `ImagoDeiPostFallModel` (`inPostFallScope`, `hasOriginalRighteousness`, `remainsCreatedWorkOfGod`, `bearsBroadImageOfGod`), `PostFallCreaturehoodWithoutOriginalRighteousness` (B1) | Já expressa perda da justiça original (`¬ M.hasOriginalRighteousness p`) para `O.HasHumanNature p` com `M.inPostFallScope p`, preservando a criaturalidade e independência de B2. O futuro modelo de hamartiologia pode reutilizar ou relacionar-se explicitamente a `inPostFallScope` sem alterar `ImagoDeiPostFall.lean`. |
| [Incarnation.lean](../../TheoLib/Christology/Incarnation.lean) | `IncarnationModel` (`isCompleteHumanNature`, `isSinless`), `IncarnationConfession` | Garante que o futuro vocabulário de pecado seja testável em modelos que contêm `C.christ` satisfazendo `O.HasHumanNature C.christ ∧ I.isSinless C.christ`, comprovando formalmente ausência de contradição com a exceção cristológica. |

### 5.2. Novo vocabulário explícito necessário num futuro `spec.md`

Separado rigorosamente entre núcleo comum e perfis confessionais futuros:

- **Para o núcleo comum (`H1`–`H3`):**
  1. Predicado de escopo antropológico pós-queda compatível com `ImagoDeiPostFallModel.inPostFallScope` e distinguível da pessoa encarnada de Cristo (ex.: predicado explícito para excluir `C.christ` ou exigir descendência ordinária pós-queda, sem assumir essa exclusão por nome de variável).
  2. Distinção explícita entre perda da justiça original (já capturada em B1), **corrupção/inclinação moral pós-queda**, **pecado/transgressão atual**, **condição de estar sob pecado/morte/separação de Deus** e **necessidade da graça divina**.
  3. Registro explícito da exceção cristológica (`isSinless` / `PB-INC5`), garantindo via contramodelo que `O.HasHumanNature p` sozinho **não** implica pecaminosidade nem corrupção.
  4. Contramodelos mínimos previstos para o futuro contrato:
     - `HasHumanNature p` sem escopo pós-queda não implica pecado (permite Cristo sem pecado);
     - falta de justiça original não implica automaticamente pecado atual ou culpa imputada sem ponte/premissa;
     - corrupção herdada não implica automaticamente imputação federal ou concupiscência como pecado nos regenerados;
     - necessidade da graça não decide automaticamente entre incapacidade total e graça preveniente.

- **Reservado apenas a perfis confessionais futuros (fora do núcleo comum):**
  - `hasImputedAdamicGuilt` (WCF VI.3);
  - `concupiscenceIsProperlySin` (AC II, WCF VI.5, 39 Artigos IX);
  - `hasTotalSpiritualInability` (WCF VI.4/IX.3, AC XVIII) vs. `hasPrevenientGrace` (39 Artigos X, UMC VIII, EUB VII);
  - `isCapableOfMoralAction` (BFM III) / estatuto de infantes.

### 5.3. Nota crítica sobre a referência histórica legada

O arquivo [Hamartiology.lean](../../TheoLib/Legacy/Anthropology/Hamartiology.lean) é preservado apenas como registro histórico de intenções e **não** constitui autoridade nem modelo reutilizável:

1. **Placeholders vazios:** `IsSinner` é definido como `ScriptureAffirms True`, e `original_sin`, `sin_penalty_is_death` e `total_depravity` são axiomas de tipo `True`.
2. **Colisão teológica e lógica com a Trindade e a Cristologia:** `axiom universal_sinfulness : ∀ (p : Person), IsSinner p` quantifica sobre todo `Person` sem restrição de natureza nem exceção cristológica — o que conflitaria diretamente com pessoas divinas e com a impecabilidade de Cristo (`IncarnationModel.isSinless`).
3. **Mistura acrítica de perfil confessional com núcleo comum:** apresenta `WSC Q. 14`, imputação adâmica (WCF VI) e depravação total (WCF VI.4) como axiomas universais, sem comparação nas seis famílias nem separação entre evidência bíblica e ponte interpretativa.

---

## 6. Encaminhamento e decisões pedidas ao usuário (Portão 1)

Esta entrega **para no Portão 1** (aprovação documental). Não foram criados `docs/specs/pecado-original/spec.md` nem arquivos Lean.

Para avançar, peço sua decisão sobre os três pontos abaixo:

1. **Evidência bíblica e confessional:** aprova o recorte das passagens `PB-SIN1`–`PB-SIN6` (NAA 2017), a reutilização explícita de `PB-INC5` (Hb 4:15) como exceção cristológica e o cotejo das seis famílias da seção 3 (incluindo a omissão editorial em UMC VII e o silêncio literal de AG §4)?
2. **Escopo da base comum mínima:** aprova as candidatas mínimas **H1**, **H2** e **H3** como base comum, mantendo as quatro divergências confessionais explícitas (imputação de culpa adâmica, concupiscência como pecado, incapacidade moral vs. graça preveniente, e estatuto de infantes) **fora** deste primeiro contrato (para eventuais perfis comparados futuros)?
3. **Próximo passo documental:** prefere passar por uma consolidação intermediária (`docs/antropologia/consolidacao-pecado-original.md`) detalhando as seis pontes interpretativas antes do contrato formal, **ou** aprovar aqui e seguir diretamente ao desenho de `docs/specs/pecado-original/spec.md` (Portão 2)?

---

## 7. Verificação e limites operacionais

- **Isolamento do worktree:** criada `..\TheoLib-pecado-original` no branch `recorte/pecado-original` a partir de `main` (`ed24947`). Apenas este arquivo (`docs/antropologia/revisao-pecado-original.md`) foi adicionado no worktree.
- **Arquivos preservados:** nenhum arquivo compartilhado (`docs/plano-longo-prazo.md`, `docs/README.md`, `docs/implementation_plan.md`, `docs/fundamentos/matriz-confessional.md`, agregadores Lean, `.github/workflows/`) foi editado; memória no Obsidian não foi atualizada.
- **Execuções:** entrega exclusivamente documental; nenhum arquivo Lean criado/alterado, nenhum symlink `.lake` ou build/teste executado no WSL, sem commit, sem push e sem consulta ao GitHub.
- **Rastreabilidade:** as conferências diretas realizadas em 25/12/2026 e as conferências reaproveitadas estão discriminadas na seção 1. Links locais verificados em relação ao worktree `..\TheoLib-pecado-original`.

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
[AG25]: https://cdn1.acdn.io/sites/agorg/Constitution_Bylaws/2025/2025_AG_Constitution_and_Bylaws.pdf#page=13
