# Antropologia — *Imago Dei*: revisão bíblica e confessional

Data de conferência: 25 de dezembro de 2026.

**Estado:** revisão documental inicial concluída. O usuário autorizou os complementos para avaliação e o avanço incremental (A → B → C). A consolidação da **Candidata A** em [consolidacao-imago-dei-criacao.md](consolidacao-imago-dei-criacao.md) recebeu aprovação do **Portão 1** em 25/12/2026 (incluindo a correção do título da homilia anglicana: *Homily Concerning the Nativity*, e não *Whitsunday*). O contrato [spec.md](../specs/imago-dei-criacao/spec.md) foi aprovado (**Portão 2**) em 25/12/2026, implementado e validado no WSL; ver [imago-dei-criacao-resultados.md](imago-dei-criacao-resultados.md) (commit `6256517` em `recorte/imago-dei`). A consolidação da **Candidata B** em [consolidacao-imago-dei-pos-queda.md](consolidacao-imago-dei-pos-queda.md) foi aprovada no **Portão 1** em 25/12/2026 pela **Opção 1** (separando **B1** e **B2**) com todos os complementos; seu contrato [spec.md](../specs/imago-dei-pos-queda/spec.md) foi aprovado (**Portão 2**), implementado e validado no WSL; ver [imago-dei-pos-queda-resultados.md](imago-dei-pos-queda-resultados.md). Elaborada no worktree isolado `..\TheoLib-imago-dei` (branch `recorte/imago-dei`, a partir de `main` em `bb9e656`). Nenhum arquivo compartilhado (`docs/plano-longo-prazo.md`, `docs/README.md`, `docs/implementation_plan.md`, agregadores Lean, `.github/workflows/`) nem a memória no Obsidian foi alterado. Sem push e sem consulta ao GitHub.

---

## 1. Pergunta, método e distinções

Que apoio positivo existe nas passagens bíblicas (NAA 2017) e nas **seis famílias protestantes** do [corpus do projeto](../fundamentos/matriz-confessional.md) para formular proposições sobre:

1. a **criação da humanidade à imagem e semelhança de Deus** (*imago Dei*);
2. a **permanência ou perda** da imagem após a queda;
3. a relação entre *imago Dei* e **dignidade humana / proibições éticas**?

O método segue os [fundamentos](../fundamentos/fundamentos.md): apoio positivo nas seis famílias é exigido para formulações comuns; **silêncio não conta como assentimento nem como negação**. Evidência documental, ponte interpretativa, aprovação do usuário e verificação formal permanecem camadas distintas. As conferências desta revisão foram feitas via busca e consulta a exemplares digitais; não houve colação crítica de manuscritos, estudo exaustivo de hebraico/grego (`tselem`, `demut`, `eikon`, `homoiosis`) nem levantamento exaustivo de toda a literatura de cada tradição.

| Distinção conceitual | Sentido adotado para análise neste recorte | O que não decorre automaticamente daí |
|---|---|---|
| Imagem na criação | Declaração bíblica de que Deus criou o ser humano (homem e mulher) à sua imagem e conforme a sua semelhança | Que a imagem se reduza a um único atributo filosófico ou corporal |
| Aspecto estrutural / substantivo | Capacidades ou dons criados (racionalidade, alma imortal, vontade, conhecimento/justiça/santidade originais) | Que a perda da justiça original implique perda automática da humanidade ou de toda capacidade racional |
| Aspecto relacional | Existência em relação com Deus e na complementaridade/comunhão humana (homem e mulher) | Uma única teoria contemporânea de gênero ou hierarquia eclesial |
| Aspecto funcional | Vocação de domínio e mordomia sobre a criação (Gênesis 1:26, 28; Salmos 8:6–8) | Autorização para exploração abusiva da criação ou definição exaustiva da imagem pela função |
| Estado pós-queda (*imago* ampla × estrita) | Distinção entre corrupção/perda da justiça original e eventual permanência de dignidade/estrutura/semelhança em sentido amplo | Identidade entre as formulações luterana, reformada, anglicana, wesleyana, batista e pentecostal sobre o que permanece |
| Imagem cristológica e renovação | Cristo como imagem perfeita de Deus e renovação dos crentes à sua imagem | Reduzir a imagem criacional apenas aos regenerados, excluindo não crentes da condição de portadores |
| Dignidade e norma ética | Valor intrínseco da vida humana e proibição de homicídio/maldição fundamentados na imagem | Uma teoria completa de direitos humanos, pena capital, aborto ou ética política sem pontes próprias |

---

## 2. Base bíblica e pontes a avaliar (NAA 2017)

Exemplar de referência: **Nova Almeida Atualizada (NAA) © 2017 Sociedade Bíblica do Brasil**, consultada via YouVersion/Bible.com (`bible.com/pt/bible/1840/...`). Os identificadores `PB-ID1`–`PB-ID4` são localizadores propostos para esta revisão (ainda não aprovados nem cadastrados em Lean).

| ID | Passagem e contexto conferido | Interpretação proposta | Premissa candidata | Ponte necessária | Limite / não-decorrência |
|---|---|---|---|---|---|
| `PB-ID1` | [Gênesis 1:26–28][GN1] (em contexto de 1:26–31). Deus delibera criar o ser humano "à nossa imagem, conforme a nossa semelhança", cria "homem e mulher" à sua imagem, abençoa e ordena multiplicar e ter domínio sobre os demais animais e a terra | Ato criacional singular que qualifica o ser humano — masculino e feminino igualmente — como portador da imagem/semelhança divina, associado a bênção e mandato de domínio | Na criação, Deus fez o ser humano (homem e mulher) à sua imagem e semelhança, conferindo-lhe vocação de domínio | Identificar `ser humano` com quem possui natureza humana (sem reduzir a um indivíduo isolado) e distinguir criação da imagem de uma lista fechada de propriedades estruturais | Não decide sozinha o plural "façamos" como prova trinitária completa, não fixa uma teoria exclusiva (estrutural vs. relacional vs. funcional) e não informa ainda o efeito da queda |
| `PB-ID2` | [Gênesis 5:1–3][GN5]. Genealogia de Adão após a queda/expulsão (Gn 3–4): reafirma que "no dia em que Deus criou o ser humano, à semelhança de Deus o fez" (v. 1) e relata que Adão gerou Sete "à sua semelhança, conforme a sua imagem" (v. 3) | O narrador retoma a fórmula de Gn 1 no limiar da descendência pós-queda e descreve transmissão geracional de semelhança/imagem de Adão a Sete | A narrativa pós-queda preserva a referência à criação à semelhança de Deus e registra transmissão genealógica de Adão a Sete | Concluir que a descendência de Adão permanece no campo da humanidade criada à imagem exige ponte interpretativa (pois v. 3 atribui a Sete a semelhança *de Adão*, não diretamente a *de Deus* na mesma frase) | Não decide sozinha se a imagem de Deus é transmitida intacta, manchada ou perdida na geração; tampouco estabelece sozinha doutrina completa de pecado original |
| `PB-ID3` | [Gênesis 9:6][GN9] (em contexto de 9:1–7). Aliança pós-dilúvio com Noé e seus filhos: proíbe derramar sangue humano e justifica a sanção dizendo "porque Deus fez o ser humano segundo a sua imagem" | Em cenário explicitamente pós-queda (e pós-dilúvio), a razão teológica apresentada para proteger a vida humana contra o homicídio continua sendo o fato de Deus ter feito o ser humano à sua imagem | A proibição do homicídio após a queda é fundamentada no fato de o ser humano ter sido feito segundo a imagem de Deus | Passar de "Deus fez o ser humano à sua imagem" (enunciado no passado) para "todo ser humano pós-queda *continua* portando a imagem em algum sentido normativo/dignificante" requer ponte interpretativa | Não resolve, neste recorte, debates sobre pena de morte judicial (a cláusula "o sangue dele será derramado por outra pessoa"), legítima defesa ou escopo jurídico civil |
| `PB-ID4` | [Tiago 3:9][TG3] (em contexto de 3:8–12). Exortação ética sobre o uso da língua: com ela bendizemos o Senhor e Pai, e com ela amaldiçoamos "as pessoas, criadas à semelhança de Deus" | No Novo Testamento, o texto caracteriza as pessoas contemporâneas em geral como "criadas à semelhança de Deus" para condenar a incoerência moral de amaldiçoá-las | As pessoas humanas em geral são qualificadas como criadas à semelhança de Deus, tornando moralmente impróprio amaldiçoá-las | Vincular o particípio "criadas/feitas" ao estatuto presente de dignidade moral interpessoal (e distinguir de estado regenerado, pois o texto fala de pessoas em geral) | Não define uma ética exaustiva da linguagem nem resolve distinções técnicas entre *eikon* (imagem) e *homoiosis* (semelhança) |

### Passagens contextuais e de fronteira (não incluídas como premissas principais do primeiro núcleo)

| Passagem (NAA 2017) | Conteúdo conferido | Por que fica delimitada / separada neste recorte |
|---|---|---|
| [Salmos 8:4–8][SL8] | O ser humano é feito "por um pouco, menor do que Deus", coroado de glória e honra, recebendo domínio sobre as obras das mãos divinas | Reforça dignidade e domínio (aspecto funcional/honra), mas não usa o termo "imagem" e tem recepção cristológica própria no NT (Hebreus 2) |
| [1Coríntios 11:7][CO11] | Afirma que o homem não deve cobrir a cabeça "por ser ele imagem e glória de Deus, mas a mulher é glória do homem" | Cria tensão hermenêutica aparente com Gênesis 1:27 ("homem e mulher os criou"). Não pode ser achatada nem ignorada; exige análise própria de contexto criacional, retórico e de gênero antes de qualquer formalização sobre gênero |
| [2Coríntios 4:4][CO24] e [Colossenses 1:15][CL15] | Apresentam **Cristo** como "a imagem de Deus" / "a imagem do Deus invisível" | Imagem cristológica/eterna e revelacional — categoria distinta da criação humana finita em Gênesis 1:26–27; misturá-las sem distinção causaria confusão ontológica com `Ontology.IsDivinePerson` |
| [Colossenses 3:10][CL310], [Efésios 4:24][EF424] e [Romanos 8:29][RM829] | Tratam da **nova natureza** / renovação para pleno conhecimento segundo a imagem do Criador, em justiça e retidão (Ef 4:24), e predestinação à conformidade à imagem do Filho (Rm 8:29) | Dimensão soteriológica e escatológica (imagem renovada/perdida na queda e restaurada em Cristo). Fundamenta a leitura de "imagem estrita" (justiça/santidade) presente nas confissões luterana e reformada; exige recorte próprio em Soteriologia/Santificação |

---

## 3. Comparação das seis famílias protestantes

Critério de leitura: registrar primeiro o **corpus inicial aprovado** na [matriz confessional](../fundamentos/matriz-confessional.md), apontando apoio positivo, **silêncios literais** e diferenças reais antes de propor complementos (seção 4).

| Família | Documento do corpus inicial consultado | Apoio positivo e alcance exato | Silêncios / o que não está no texto inicial | Diferença confessional / ponte a consolidar |
|---|---|---|---|---|
| **Luterana** | Confissão de Augsburgo [art. II][LAC2] (*Of Original Sin*) e [art. XVIII][LAC18] (*Of Free Will*); Fórmula de Concórdia, [Epítome I][LFE1] (*Original Sin*), em BookOfConcord.org | **AC II** afirma que, desde a queda de Adão, todos os gerados naturalmente nascem sem temor de Deus, sem confiança em Deus e com concupiscência (verdadeiro pecado). **AC XVIII** distingue liberdade civil (razão/coisas externas) de incapacidade espiritual sem o Espírito Santo. **Epítome I** distingue rigorosamente a **natureza humana** (que permanece criatura e obra de Deus após a queda) do **pecado original** (corrupção herdada inerente à natureza) | AC II e XVIII não usam literalmente a expressão *"image of God"*. A explicitação de que a imagem de Deus consistia em conhecimento de Deus, justiça e verdade e foi perdida pela queda está na [Apologia II][LAP2] e na [Declaração Sólida I][LFS1] (complementos propostos na seção 4) | **Tensão chave:** enfatiza a **perda** da imagem em sentido estrito (justiça/temor/conhecimento originais), preservando a distinção entre criatura/natureza humana (boa obra de Deus) e pecado. Não afirma automaticamente nos artigos iniciais a linguagem moderna de "dignidade inalienável pós-queda" |
| **Reformada / presbiteriana** | Confissão de Westminster, [OPC][WCF], **IV.2** (*Of Creation*) e **VI.2** (*Of the Fall of Man*) | **IV.2**: Deus criou o ser humano, **homem e mulher**, com almas racionais e imortais, dotados de **conhecimento, justiça e verdadeira santidade, à sua própria imagem**, com a lei escrita no coração e liberdade mutável. **VI.2**: pela queda, perderam a justiça original e a comunhão com Deus, ficando mortos em pecado e totalmente contaminados em todas as faculdades e partes da alma e do corpo | IV.2 e VI.2 não explicitam diretamente a **permanência** da imagem em sentido amplo após a queda nem o argumento ético contra o homicídio (Gn 9:6) ou a linguagem de "dignidade plena" | Ênfase marcante no conteúdo moral/cognitivo da imagem (Cl 3:10; Ef 4:24) e na depravação total após a queda (perda da justiça original). A tradição reformada posterior distingue imagem *ampla* (retida) e *estrita* (perdida e restaurada em Cristo), mas essa distinção não está formulada em termos técnicos na própria WCF IV.2/VI.2 |
| **Anglicana** | Trinta e Nove Artigos, edição BCP publicada pela [Church of England][ANG], especialmente **Art. IX** (*Of Original or Birth-sin*) | **Art. IX** ensina que o pecado original é falha e corrupção da natureza de todo homem gerado naturalmente da descendência de Adão, pela qual o ser humano está *"very far gone from original righteousness"* e inclinado ao mal, permanecendo essa infecção mesmo nos regenerados | **Silêncio literal:** os Trinta e Nove Artigos **não contêm a expressão *"image of God"***, nem articulam explicitamente criação em Gn 1:26–27, permanência pós-queda ou dignidade humana (como também não há artigo dedicado a Criação/Antropologia) | Pelo critério do projeto, **silêncio ≠ negação**. Para apoio positivo anglicano explícito à *imago Dei* seria necessário admitir complemento delimitado (seção 4). Note-se também a redação anglicana mais cautelosa em IX (*"very far gone from original righteousness"* vs. perda absoluta/corrupção total) |
| **Batista** | Baptist Faith and Message 2000 ([SBC][BFM]), **Art. III** (*Man*) | **BFM III** afirma explicitamente: o ser humano é criação especial de Deus, **feito à sua imagem**; Deus os criou **homem e mulher** como obra máxima da criação (o dom do gênero faz parte da bondade criacional). Após a queda por livre escolha, a posteridade herda natureza e ambiente inclinados ao pecado. Afirma explicitamente: *"The sacredness of human personality is evident in that God created man in His own image, and in that Christ died for man; therefore, every person of every race possesses full dignity and is worthy of respect and Christian love."* | Não desenvolve a distinção escolástica/reformada clássica entre imagem *ampla* e *estrita* nem detalha tecnicamente quais faculdades estruturais compõem a imagem (além de mencionar liberdade de escolha e capacidade de ação moral) | **Apoio mais explícito do corpus inicial para dignidade universal pós-queda** — mas note-se que fundamenta a sacralidade tanto na **criação à imagem** quanto na **morte de Cristo** (*"and in that Christ died for man"*). Uma ponte para o núcleo comum deve evitar pressupor essa segunda premissa (alcance da expiação) como parte necessária da *imago Dei* |
| **Wesleyana / metodista** | [Artigos de Religião][UMC1] (UMC), **Art. VII** (*Of Original or Birth Sin*); [Confissão de Fé da EUB][UMC2] (UMC), **Art. VII** (*Sin and Free Will*) | **Art. VII (UMC)** reproduz quase literalmente o Artigo IX anglicano (corrupção da natureza, *"very far gone from original righteousness"*, inclinado ao mal continuamente). **Art. VII (EUB)** afirma que o ser humano caiu da justiça, carece de santidade sem a graça de Cristo e, capacitado pelo Espírito Santo, é responsável em liberdade para exercer a vontade para o bem | **Silêncio literal:** nem os *Artigos de Religião* nem a *Confissão de Fé da EUB* trazem explicitamente a expressão *"image of God"* na formulação da criação/queda (embora páginas institucionais explicativas da UMC a afirmem fora desses dois textos confessionais) | Pelo critério do projeto, **silêncio ≠ negação**. Para apoio positivo wesleyano explícito à *imago Dei* e suas dimensões (natural, política e moral), propõe-se o complemento de Wesley, Sermão 45 (seção 4). Diferença confessional relevante: ênfase na graça capacitadora e responsabilidade moral livre |
| **Pentecostal trinitária** | Statement of Fundamental Truths, Constituição AG 2025, art. V, [**§4** *The Fall of Man*][AG25] *(nota: o artigo é **§4**, e não §3, que trata da deidade de Cristo)* | **§4** afirma explicitamente: *"Man was created good and upright; for God said, 'Let us make man in our image, after our likeness.'"* Pela transgressão voluntária, caiu e incorreu em morte física e espiritual (separação de Deus), citando Gn 1:26–27; 2:17; 3:6; Rm 5:12–19 | O §4 **não** trata explicitamente da permanência da imagem após a queda, da distinção estrutural/relacional/funcional nem da dignidade ética contra o homicídio | O apoio do corpus inicial cobre diretamente a **criação à imagem e semelhança** e a queda como morte física/espiritual. Para apoio explícito pós-queda e dignidade, existe documento institucional de posição da AG (seção 4), de estatuto distinto da Constituição |

### Síntese comparativa preliminar

1. **Convergência forte na criação à imagem (mas atenção aos silêncios do corpus inicial):** Reformada (WCF IV.2), Batista (BFM III) e Pentecostal (AG §4) afirmam literalmente a criação humana à imagem de Deus nos documentos do corpus inicial; Luterana explicita-a nos textos confessionais vizinhos do *Book of Concord* (Apologia II, DS I), enquanto os documentos iniciais **Anglicano (39 Artigos)** e **Wesleyano/Metodista (Artigos UMC e EUB)** tratam da perda/afastamento da *justiça original* sem usar literalmente a expressão *"image of God"*.
   - **Implicação para o critério das seis famílias:** sem admissão de complementos delimitados para **Anglicana** e **Wesleyana/Metodista** (e explicitação luterana em Apologia II/DS I), **não há ainda seis citações literais positivas de *"image of God"* dentro do corpus inicial estrito**.
2. **Diferença confessional real no pós-queda:**
   - Luterana (Apologia II; DS I) enfatiza a **perda** da imagem (entendida como conhecimento de Deus, justiça e verdade), mantendo porém que a **natureza humana permanece criatura de Deus**.
   - Reformada (WCF IV.2, VI.2) define a imagem em termos de conhecimento, justiça e verdadeira santidade e afirma contaminação total pós-queda (perda da justiça original), sem formular em VI.2 o que permanece da imagem ampla.
   - Batista (BFM III) e o documento de posição da AG (*Sanctity of Human Life*) afirmam explícita **permanência/dignidade** de toda pessoa pós-queda.
   - Anglicana (Art. IX) e Wesleyana (UMC VII; EUB VII) descrevem afastamento da justiça original e corrupção herdada, com ênfase wesleyana na liberdade moral capacitada pela graça.
3. **Diferença na fundamentação da dignidade:** apenas BFM III (no corpus inicial) articula explicitamente dignidade plena e respeito universal, e o faz conjuntamente pela criação à imagem **e** pela morte de Cristo.

---

## 4. Complementos delimitados propostos e metadados

Os itens abaixo **não** estão admitidos neste tema até aprovação expressa do usuário. Não equiparam autoridade institucional à dos documentos do corpus inicial nem incorporam automaticamente todas as teses das fontes.

| Família | Fonte e edição / localizador | Estatuto documental | Conteúdo pertinente e uso proposto | Limite / o que precisa conferência adicional |
|---|---|---|---|---|
| Luterana | *Apology of the Augsburg Confession*, [art. II][LAP2], §§19–20 (e *Solid Declaration*, [art. I][LFS1]), BookOfConcord.org | Padrão confessional do *Book of Concord* (mesma coleção da AC/Epítome) | Define a *imagem de Deus* (citando Ireneu, Ambrósio, Cl 3:10) como conhecimento de Deus, justiça e verdade (retidão original); DS I reforça a distinção entre natureza (criatura de Deus) e corrupção do pecado original | Não atribui a Melanchthon/Fórmula a tese moderna de dignidade pós-queda sob o rótulo *imago*; preserva o contraste *perda da imagem (estrita)* vs. *permanência da criatura* |
| Reformada / presbiteriana | *Westminster Shorter Catechism*, [Q. 10][WSC10] (OPC) | Padrão catequético associado a Westminster | Acrescenta explicitamente *"with dominion over the creatures"* à definição de IV.2 (homem e mulher, imagem, conhecimento, justiça e santidade) | Não trata da permanência pós-queda; uso estritamente delimitado ao aspecto funcional/domínio |
| Batista | *1689 London Baptist Confession*, [4.2][B1689], transcrição BaptistConfession.org (já admitida em outro tema) | Confissão batista histórica distinta da BFM 2000 | Corrobora formulação próxima a Westminster IV.2: homem e mulher, almas racionais e imortais, imagem de Deus em conhecimento, justiça e verdadeira santidade | Não substitui a BFM 2000 nem apaga diferenças entre tradições batistas (ex.: calvinista vs. geral/SBC) |
| Wesleyana / metodista | John Wesley, *Sermon 45: The New Birth*, [I.1][WES45], ResourceUMC | Testemunho de sermão fundador (não é novo artigo constitucional da UMC) | Explicita a tríplice distinção da imagem de Deus: **natural** (natureza espiritual/imortal, entendimento, liberdade de vontade, afeições), **política** (domínio/mordomia sobre a criação) e **moral** (justiça, verdadeira santidade, amor — perdida na queda e restaurada no novo nascimento) | Não atribuir automaticamente toda a soteriologia/perfeição cristã de Wesley ao núcleo comum; registrar que a distinção tripla é leitura wesleyana, não definição literal universal |
| Pentecostal trinitária | AG (USA), [*Sanctity of Human Life, Abortion and Reproductive Issues*][AGSOL], General Presbytery | Documento oficial de posição (distinto da Constituição 2025) | Afirma explicitamente que a imagem de Deus foi **danificada (*marred*), mas não perdida** após a queda, citando **Gênesis 9:6** e **Tiago 3:9** como prova de que permanece intrínseca à natureza humana e fundamenta o valor intrínseco da vida humana | **Não** incorporar ao núcleo comum de *imago Dei* suas conclusões específicas de bioética (aborto, células-tronco, reprodução assistida), que exigiriam recortes próprios |
| Anglicana | *Second Book of Homilies*, *Homily on Whitsunday* (ou recurso litúrgico/catequético anglicano histórico) — *candidato a conferir integralmente* | Fonte histórica anglicana (Art. XXXV) / não conferida integralmente nesta rodada | Resultados de busca indicam que a *Homily on Whitsunday* menciona explicitamente a criação à imagem de Deus e o contraste pós-queda (*"Instead of the image of God..."*); o catecismo anglicano moderno também explicita *"made in the image of God"* | **Pendente de leitura direta do exemplar completo** antes de qualquer admissão (não usar trecho truncado de busca como evidência consolidada). Alternativa: confirmar se o usuário aceita o complemento na consolidação |

---

## 5. Passagens de tensão, divergências e referência histórica ao código legado

### 5.1. O que não deve ser achatado em axioma comum

1. **Definição única do "conteúdo" da imagem:** as tradições variam no peso atribuído a aspectos estruturais (razão, alma imortal), morais (justiça, santidade originais), relacionais (comunhão, homem e mulher) e funcionais (domínio). O núcleo comum mínimo não deve eleger apenas uma dessas teorias como exclusiva.
2. **Dicotomia escolástica *imago* vs. *similitudo*:** a separação rígida entre *imago* (natural, retida) e *similitudo* (dom sobrenatural, perdido) tem raízes patrísticas/escolásticas e foi amplamente criticada na Reforma; não possui apoio nas seis famílias do corpus e não deve ser pressuposta.
3. **Alcance da imagem pós-queda:** há tensão real entre formulações que falam de **perda da imagem** (sentido estrito: conhecimento/justiça/santidade originais, ex.: Apologia II) e formulações que enfatizam **permanência da imagem manchada** (Gn 9:6; Tg 3:9; BFM III; AG posição). Qualquer formulação comum pós-queda precisa explicitar *em que sentido* (p. ex., estatuto criacional/dignidade distinta da retidão moral perdida).
4. **Dignidade derivada de duas premissas (BFM III) vs. apenas criação (Gn 9:6):** BFM III associa criação à imagem e morte de Cristo para fundamentar dignidade plena; não se deve misturar silenciosamente a extensão da expiação no núcleo de *imago Dei*.
5. **Gênero e 1Coríntios 11:7:** não formalizar relações de gênero ou hierarquia a partir de `Gn 1:27` e `1Co 11:7` sem um estudo exegético e confessional dedicado.
6. **Ética aplicada:** proibições específicas (aborto, eutanásia, pena de morte, direitos civis) não decorrem logicamente apenas de um predicado ontológico `BearsImageOfGod`, exigindo pontes normativas próprias.

### 5.2. Referência histórica: `TheoLib/Legacy/Anthropology/ImageDei.lean`

O arquivo legado [ImageDei.lean](../../TheoLib/Legacy/Anthropology/ImageDei.lean) é preservado apenas como registro histórico de intenções e **não** constitui autoridade nem modelo reaproveitável, por quatro motivos concretos:

1. **Placeholders vazios:** `every_person_bears_imago_dei` afirma `ScriptureAffirms True`, `imago_dei_inalienable` e `imago_dei_defaced_not_destroyed` são axiomas de tipo `True`, e os teoremas finais (`all_persons_equal_dignity`, `murder_attacks_imago_dei`) não provam conteúdo teológico real.
2. **Axiomatização global:** declara `axiom` globais em vez de hipóteses explícitas parametrizadas por modelo, violando o padrão atual do TheoLib.
3. **Identificação implícita de `Person` com pessoa humana:** no legado, `∀ (_ : Person)` não distinguia pessoas humanas de pessoas divinas (nem tratava da natureza dupla de Cristo). No núcleo atual ([Ontology.lean](../../TheoLib/Core/Ontology.lean)), `Person` é geral e exige qualificação explícita via `HasHumanNature`.
4. **Dicotomia não examinada:** o comentário legado adota `*similitudo* lost, *imago* retained` sem exame bíblico ou confessional e mistura aspectos estruturais/funcionais e queda num único bloco indiferenciado.

---

## 6. Ligação com `TheoLib/Core/Ontology.lean` e vocabulário necessário

O arquivo atual [Ontology.lean](../../TheoLib/Core/Ontology.lean) fornece apenas:

- `Person : Type u`, `Nature : Type u`
- `hasNature : Person → Nature → Prop`
- `isDivineNature : Nature → Prop`, `isHumanNature : Nature → Prop`
- `IsDivinePerson O p` (`∃ n, O.hasNature p n ∧ O.isDivineNature n`)
- `HasHumanNature O p` (`∃ n, O.hasNature p n ∧ O.isHumanNature n`)

### O que já é representável com `Ontology`

- Distinguir no modelo quem possui natureza humana (`O.HasHumanNature p`) de quem possui natureza divina (`O.IsDivinePerson p`), evitando a confusão do legado onde todo `Person` era tratado como humano.
- Preservar neutralidade intencional: `Ontology` não impõe cardinalidade, existência, disjunção nem doutrina de pecado sobre a natureza humana (o que permite representar também a encarnação sem contradição).

### O que exigirá novo vocabulário explícito (num futuro `spec.md`)

1. **Distinção de criação/estado humano (opcional, conforme escopo aprovado):** se o contrato incluir criação original vs. pós-queda, será necessário um tipo/predicado explícito (p. ex., estado ou relação parametrizada por `O : Ontology`), e não supor que `HasHumanNature` já distingue pré-queda, pós-queda e regenerado.
2. **Predicado de portar a imagem de Deus:** `Ontology` não possui `BearsImageOfGod : O.Person → Prop` (nem distinção entre imagem criacional finita em `O.Person` humano e imagem eterna cristológica em `O.Person` divino). Deve ser declarado como dado explícito de uma estrutura de antropologia parametrizada por `O`.
3. **Aspectos / sentidos (se o contrato for além de um predicado único):** se o contrato incluir a diferença entre imagem *ampla/criacional* e imagem *estrita/moral* (justiça e santidade originais perdidas na queda e restauradas em Cristo), isso precisará de predicados separados — nunca um único `Prop` que apague a divergência entre luteranos, reformados, wesleyanos, batistas e pentecostais.
4. **Dignidade e consequência normativa (se incluídas):** `Ontology` não contém nenhum conceito ético (`HasInherentDignity`, `UnjustKilling`, `CursingProhibited`). A passagem de *portar a imagem* para *possuir dignidade / não dever ser assassinado ou amaldiçoado* terá de aparecer como **ponte normativa explícita**, nunca como tautologia ontológica.
5. **Cadeia formal auditável:** separar premissas bíblicas assumidas (`PB-ID*`), pontes interpretativas explícitas e conclusões derivadas (sem `axiom` globais), prevendo contramodelos mínimos que mostrem, por exemplo, que:
   - `HasHumanNature` sozinho não implica `BearsImageOfGod` sem premissa;
   - `BearsImageOfGod` criacional não implica automaticamente `HasOriginalRighteousness` pós-queda;
   - `BearsImageOfGod` não implica automaticamente norma ética específica sem ponte normativa;
   - `IsDivinePerson` não deve ser confundido com portar a imagem criacional humana.

---

## 7. Resultado, formulações candidatas e encaminhamento (Portão 1)

### Formulações candidatas graduadas (para decisão do usuário)

- **Candidata mínima A (criação humana à imagem de Deus):**
  > Na criação, Deus fez o ser humano — homem e mulher — à sua própria imagem e semelhança.
  - Apoio bíblico principal: `PB-ID1` (Gn 1:26–28).
  - Situação nas seis famílias: explícita em Reformada (WCF IV.2), Batista (BFM III) e Pentecostal (AG §4); explícita na tradição confessional luterana fora da AC II (Apologia II, DS I); **silêncio literal** nos textos iniciais anglicano (39 Artigos) e wesleyano (Artigos UMC / EUB), exigindo admissão de complementos delimitados (p. ex., Wesley Sermão 45 e fonte anglicana conferida integralmente) ou registro explícito de silêncio no núcleo inicial.

- **Candidata B (permanência pós-queda em sentido amplo, distinta da retidão original):**
  > Embora a queda tenha atingido a humanidade e a separado de sua retidão e comunhão originais, o ser humano continua sendo criatura feita segundo a imagem/semelhança de Deus.
  - Apoio bíblico: `PB-ID2` (Gn 5:1–3, contextual/indireto), `PB-ID3` (Gn 9:6) e `PB-ID4` (Tg 3:9), mediante pontes explícitas.
  - Situação confessional: forte apoio em Batista (BFM III) e Pentecostal (AG *Sanctity of Human Life*, se admitida); apoiável com cautela em Luterana (Epítome I: natureza permanece criatura de Deus, *mas* Apologia II fala em perda da imagem em sentido estrito); não explicitada em WCF VI.2, 39 Artigos, Artigos UMC ou EUB — exigindo cuidado para não forçar unanimidade textual onde há silêncio ou terminologia diferente.

- **Candidata C (dignidade humana e fundamento ético):**
  > Por ser criado à imagem de Deus, o ser humano possui dignidade intrínseca, fundamentando o dever moral de não atentar injustamente contra sua vida nem amaldiçoá-lo.
  - Apoio bíblico: `PB-ID3` (Gn 9:6) e `PB-ID4` (Tg 3:9), mediante ponte normativa.
  - Situação confessional: explícita em BFM III (conjugada com a morte de Cristo) e na posição AG *Sanctity of Human Life* (se admitida); **não** formulada explicitamente nos demais textos do corpus inicial.

### Decisões pedidas ao usuário para fechar o Portão 1

1. **Escopo desejado para este primeiro recorte:**
   - Avançar apenas com a **Candidata A** (criação à imagem, mínimo mais seguro)?
   - Incluir também a **Candidata B** (permanência pós-queda distinguindo sentido criacional/amplo de justiça original perdida) e/ou a **Candidata C** (dignidade e ponte ética)?
2. **Complementos delimitados:**
   - Autoriza conferir integralmente e avaliar na consolidação os complementos listados na seção 4 (Apologia II / DS I; WSC Q. 10; 1689 4.2; Wesley Sermão 45 I.1; AG *Sanctity of Human Life*; e conferência direta de um texto histórico anglicano como *Homily on Whitsunday* / catecismo)?
3. **Próximo passo documental:**
   - Autoriza elaborar `docs/antropologia/consolidacao-imago-dei.md` (fechando as seis pontes e os usos complementares antes do contrato formal) **ou** prefere ajustar/aprovar aqui antes de desenhar `docs/specs/imago-dei/spec.md`?

### Validação e registro operacional desta entrega

- Arquivo criado exclusivamente no worktree isolado: `docs/antropologia/revisao-imago-dei.md`.
- Nenhum arquivo compartilhado editado (`docs/plano-longo-prazo.md`, `docs/README.md`, `docs/implementation_plan.md`, agregadores Lean, `.github/workflows/`).
- Nenhuma atualização no Obsidian (aguarda merge na `main` ou aprovação transversal).
- Nenhuma alteração em código Lean e nenhum build/teste executado (entrega exclusivamente documental).
- Sem commit, sem push e sem consulta ao GitHub.
- Links locais conferidos em relação ao worktree `..\TheoLib-imago-dei`.

[GN1]: https://www.bible.com/pt/bible/1840/GEN.1.NAA
[GN5]: https://www.bible.com/pt/bible/1840/GEN.5.NAA
[GN9]: https://www.bible.com/pt/bible/1840/GEN.9.NAA
[TG3]: https://www.bible.com/pt/bible/1840/JAS.3.NAA
[SL8]: https://www.bible.com/pt/bible/1840/PSA.8.NAA
[CO11]: https://www.bible.com/pt/bible/1840/1CO.11.NAA
[CO24]: https://www.bible.com/pt/bible/1840/2CO.4.NAA
[CL15]: https://www.bible.com/pt/bible/1840/COL.1.NAA
[CL310]: https://www.bible.com/pt/bible/1840/COL.3.NAA
[EF424]: https://www.bible.com/pt/bible/1840/EPH.4.NAA
[RM829]: https://www.bible.com/pt/bible/1840/ROM.8.NAA
[LAC2]: https://bookofconcord.org/augsburg-confession/of-original-sin/
[LAC18]: https://bookofconcord.org/augsburg-confession/of-free-will/
[LFE1]: https://bookofconcord.org/epitome/original-sin/
[LAP2]: https://bookofconcord.org/apology/of-original-sin/
[LFS1]: https://bookofconcord.org/solid-declaration/original-sin/
[WCF]: https://www.opc.org/wcf.html
[WSC10]: https://www.opc.org/sc.html
[ANG]: https://www.churchofengland.org/liturgy/book-of-common-prayer/articles-religion
[BFM]: https://bfm.sbc.net/bfm2000/
[B1689]: https://baptistconfession.org/4.2
[UMC1]: https://www.umc.org/en/content/articles-of-religion
[UMC2]: https://www.umc.org/en/content/confession-of-faith
[WES45]: https://www.resourceumc.org/en/content/sermon-45-the-new-birth
[AG25]: https://cdn1.acdn.io/sites/agorg/Constitution_Bylaws/2025/2025_AG_Constitution_and_Bylaws.pdf#page=11
[AGSOL]: https://ag.org/Beliefs/Position-Papers/Sanctity-of-Human-Life-Abortion
