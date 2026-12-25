# *Imago Dei* — Dignidade e ponte ética (Candidata C): consolidação das seis famílias

Data: 25 de dezembro de 2026.

**Estado:** **Portão 1 aprovado pelo usuário em 25/12/2026** pela **Opção 1** (**C1a**, **C1b** e **C2** independentes), com aprovação das leituras normativas distintas `PB-ID3` e `PB-ID4`, das seis pontes com seus silêncios literais e de todos os novos complementos delimitados (*Large Catechism* V, *WLC* Q. 135–136, *BCP Catechism* *Duty towards my Neighbour* e Wesley *Explanatory Notes* em Gn 9:6 / Tg 3:9). O contrato formal [spec.md](../specs/imago-dei-dignidade/spec.md) recebeu aprovação (**Portão 2**) em 25/12/2026 e foi implementado e validado no WSL; resultados e auditorias em [imago-dei-dignidade-resultados.md](imago-dei-dignidade-resultados.md). Elaborada exclusivamente no worktree isolado `..\TheoLib-imago-dei` (branch `recorte/imago-dei`, sobre o commit `4dd2c68` da Candidata B). Nenhum arquivo das Candidatas A e B, nenhum arquivo compartilhado, agregador Lean, workflow da CI ou nota no Obsidian foi alterado. Sem commit, sem push e sem consulta ao GitHub.

---

## 1. Formulações e sentido propostos (Candidata C)

Mantendo o rigor da **Opção 1** adotada na Candidata B, propõe-se distinguir **duas camadas normativas independentes**:

- **C1 (ponte normativa bíblica específica via `PB-ID3` e `PB-ID4`):**
  > **A condição humana de ser criado à imagem e semelhança de Deus fundamenta a proibição moral do homicídio injusto (Gênesis 9:6) e de amaldiçoar pessoas humanas (Tiago 3:9).**
- **C2 (dignidade humana intrínseca / respeito moral):**
  > **Por ser criado à imagem de Deus, todo ser humano possui dignidade intrínseca digna de respeito moral.**

### Exclusões obrigatórias

- A passagem de *portar a imagem* (fato criacional/amplo) para *proibição moral* (**C1**) ou *dignidade normativa* (**C2**) é **ponte normativa explícita**, nunca tautologia lógica derivada apenas da ontologia de A ou B.
- **Não** incorpora a segunda premissa de BFM III (*"and in that Christ died for man"* — extensão da expiação) como condição necessária da dignidade criacional.
- **Não** resolve debates sobre pena de morte judicial (cláusula *"o sangue dele será derramado por outra pessoa"* em Gn 9:6), legítima defesa, guerra justa, bioética aplicada (aborto, eutanásia, células-tronco) nem teoria política completa de direitos humanos.
- **Não** funde a proibição de homicídio injusto com a proibição de amaldiçoar pessoas numa única norma indiferenciada.

---

## 2. Pontes bíblicas propostas (`PB-ID3` e `PB-ID4` no recorte normativo)

Reaproveitam-se as conferências NAA © 2017 Sociedade Bíblica do Brasil (YouVersion/Bible.com) registradas na [revisão, seção 2](revisao-imago-dei.md#2-base-bíblica-e-pontes-a-avaliar-naa-2017), distinguindo explicitamente o uso em **B2** (estatuto pós-queda) do uso em **C** (fundamento ético):

| Localizador | Função normativa em C | Ponte normativa explícita | Limite preservado |
|---|---|---|---|
| `PB-ID3` — [Gênesis 9:6][GN9] (em 9:1–7) | Fundamenta a **proibição moral do homicídio injusto** (*"Se alguém derramar o sangue de uma pessoa... porque Deus fez o ser humano segundo a sua imagem"*) | Vincular o predicado de imagem à norma de proibição do homicídio injusto (`bearsImageOfGod p → unjustKillingProhibited p`) | **Não** formaliza nem resolve a cláusula de retribuição judicial (*"o sangue dele será derramado por outra pessoa"*), legítima defesa ou guerra justa |
| `PB-ID4` — [Tiago 3:9][TG3] (em 3:8–12) | Fundamenta a **proibição moral de amaldiçoar pessoas** (*"amaldiçoamos as pessoas, criadas à semelhança de Deus"*) | Vincular o predicado de semelhança à norma de proibição de maldição interpessoal (`bearsImageOfGod p → cursingProhibited p`) | **Não** formula uma ética exaustiva da linguagem nem resolve *eikon* × *homoiosis* |

---

## 3. Seis pontes confessionais para a Candidata C

Distinção transparente entre **apoio explícito que liga a norma/dignidade à *imago Dei*** e **apoio ético decalogal de proteção à vida e da língua** (sem citação literal de *"image of God"* no parágrafo consultado):

| Família | Apoio positivo e localizadores | O que o texto apoia diretamente em C1 / C2 | Limite literal / silêncio |
|---|---|---|---|
| **Luterana** | *Large Catechism*, **Quinto Mandamento** (*Thou shalt not kill*, [BookOfConcord.org][LLC5]) — **novo complemento proposto** | **C1 (conteúdo ético):** explica que matar é proibido *"neither with hand, heart, mouth, signs, gestures, help, nor counsel"*, abrangendo violência física, raiva, palavras maliciosas e omissão de socorro ao próximo | **Silêncio literal no trecho:** não cita literalmente *"image of God"* nem a expressão *"full dignity"* (**C2**); distingue ainda o mandamento individual da autoridade judicial/civil |
| **Reformada / presbiteriana** | *Westminster Larger Catechism*, **Q. 135–136** (*Sixth Commandment*, [OPC][WLC135]) — **novo complemento proposto** | **C1 (conteúdo ético):** exige preservar a vida e cultivar palavras pacíficas e corteses; proíbe tirar injustamente a vida (*"except in case of public justice, lawful war, or necessary defense"*), ódio e palavras provocativas | **Silêncio literal no corpo de Q. 135–136:** não inclui literalmente *"image of God"* ou *"full dignity"* (**C2**) no texto da resposta (embora preserve o dever ético de proteção da vida e da fala) |
| **Anglicana** | *Book of Common Prayer* (1662), Catechism, ***My duty towards my Neighbour*** ([Church of England][BCPC]) — **novo complemento proposto** | **C1 (conteúdo ético):** formula expressamente o dever de *"hurt nobody by word nor deed"*, não nutrir malícia e guardar a língua de *"evil-speaking, lying, and slandering"* | **Silêncio literal na resposta:** não cita literalmente *"image of God"* nem a expressão *"full dignity"* (**C2**) |
| **Batista** | Baptist Faith and Message 2000 ([SBC][BFM]), **Art. III** (*Man*) — corpus inicial | **C1/C2 explícitos:** *"The sacredness of human personality is evident in that God created man in His own image, and in that Christ died for man; therefore, every person of every race possesses full dignity and is worthy of respect and Christian love."* | Co-fundamenta a dignidade na **morte de Cristo**, premissa que **não** é incorporada ao núcleo criacional de *imago Dei* |
| **Wesleyana / metodista** | John Wesley, *Explanatory Notes Upon the Old Testament* (Gn 9:6) e *Upon the New Testament* (Tg 3:9) — **novo complemento proposto** | **C1 e C2 explícitos:** em Gn 9:6 condena o derramamento de sangue (incluindo *"heart-murder"* em Mt 5:21–22); em Tg 3:9 afirma textualmente que, apesar da perda da semelhança moral, *"there remains from thence an **indelible nobleness**, which we ought to reverence both in ourselves and others."* | A nota de Gn 9:6 aborda o papel do magistrado (fora do escopo de C). Os Artigos UMC VII e EUB VII silenciam literalmente sobre *"image of God"* |
| **Pentecostal trinitária** | AG (USA), [*Sanctity of Human Life, Abortion and Reproductive Issues*][AGSOL] (General Presbytery, 9–11/08/2010) — já autorizado | **C1 e C2 explícitos:** vincula a permanência da imagem de Deus (Gn 9:6) ao valor intrínseco e à dignidade de toda vida humana | Documento institucional distinto da Constituição de 2025; suas conclusões bioéticas (aborto, eutanásia, células-tronco, reprodução) **não** são incorporadas |

### Balanço crítico (critério das seis famílias)

- **Proibição moral de violência injusta e de dano verbal ao próximo (núcleo ético de C1):** **apoio positivo nas seis famílias** — diretamente vinculado à *imago Dei* em Batista, Wesleyana e Pentecostal, e ancorado no Decálogo/amor ao próximo (com silêncio literal sobre *"image of God"* no trecho consultado) em Luterana, Reformada e Anglicana.
- **Terminologia explícita de *"dignidade intrínseca / nobreza indelével"* derivada da imagem (C2):** **explícita em 3 famílias** (Batista BFM III, Wesleyana *Notes* em Tg 3:9, Pentecostal AG 2010) e **não explicitada literalmente** nos trechos catequéticos consultados de Luterana, Reformada e Anglicana.

**Recomendação metodológica ao usuário:**
- **Opção 1 (mais rigorosa e completa):** separar **C1** (proibições bíblicas específicas de homicídio injusto `PB-ID3` e maldição `PB-ID4`) de **C2** (dignidade intrínseca / respeito moral), mantendo **C1a**, **C1b** e **C2** mutuamente independentes e separados da ontologia de A e B — registrando explicitamente as diferenças terminológicas e a exclusão da segunda premissa de BFM III (extensão da expiação).
- **Opção 2 (mais enxuta):** formalizar apenas **C1** (`PB-ID3` e `PB-ID4`), sem introduzir ainda um predicado geral de dignidade (**C2**).

---

## 4. Usos complementares delimitados na Candidata C

| Complemento | Edição / localizador conferido | Situação de autorização | Uso delimitado | Limite / não incluído |
|---|---|---|---|---|
| AG (USA), *Sanctity of Human Life* (2010) ([AG.org][AGSOL]) | General Presbytery, 9–11/08/2010 | Já autorizado para avaliação | Vínculo entre *imago Dei* (Gn 9:6) e valor intrínseco da vida humana | **Não** inclui conclusões de bioética (aborto, células-tronco, reprodução) |
| *Large Catechism*, Quinto Mandamento ([BookOfConcord.org][LLC5]) | Tradução inglesa BookOfConcord.org (conferida em 25/12/2026) | **Novo complemento proposto** | Apoio ético luterano à proibição de dano físico, raiva e dano verbal ao próximo | Não atribui a esse trecho citação literal de *"image of God"* nem resolve autoridade civil |
| *Westminster Larger Catechism*, Q. 135–136 ([OPC][WLC135]) | Edição eletrônica OPC (conferida em 25/12/2026) | **Novo complemento proposto** | Apoio ético reformado à preservação da vida e proibição de homicídio injusto e palavras provocativas | Não atribui às respostas citação literal de *"image of God"* nem resolve guerra justa/pena judicial |
| *Book of Common Prayer* (1662), Catechism, *Duty towards my Neighbour* ([Church of England][BCPC]) | Edição eletrônica Church of England (conferida em 25/12/2026) | **Novo complemento proposto** | Apoio ético anglicano ao dever de não ferir ninguém *"by word nor deed"* | Não atribui à resposta citação literal de *"image of God"* nem *"full dignity"* |
| John Wesley, *Explanatory Notes* (Gn 9:6 e Tg 3:9) | Reproduções digitais conferidas em 25/12/2026 (sem colação crítica com impressos de 1755/1765) | **Novo complemento proposto** | Ligação explícita entre semelhança divina e *"indelible nobleness"* / reverência moral (Tg 3:9) e condenação do homicídio (Gn 9:6) | Não incorpora a leitura sobre magistrado/pena capital em Gn 9:6 |

---

## 5. Limites preservados

- **Não** mistura ontologia criacional (A), estatuto pós-queda (B), norma ética específica (**C1**) e dignidade geral (**C2**).
- **Não** deriva pena capital, legítima defesa, guerra justa, aborto, eutanásia ou teoria jurídica de direitos humanos.
- **Não** depende da extensão da expiação (co-fundamento de BFM III).
- **Não** altera os módulos já comitados em `6256517` (Candidata A) e `4dd2c68` (Candidata B).

---

## 6. Encaminhamento formal proposto (pré-contrato)

Se aprovada (na Opção 1 ou Opção 2), a modelagem futura da **Candidata C** seguirá a mesma arquitetura modular isolada:

1. **Cadastro bíblico normativo** (`TheoLib/Scripture/ImagoDeiEthics.lean`): `PB-ID3` (`unjustKillingProhibitedGenesis96`) e `PB-ID4` (`cursingProhibitedJames39`) com significados **distintos** (a implicação de imagem para proibição de homicídio **não** é a mesma que a implicação para proibição de maldição).
2. **Vocabulário ético neutro** (`TheoLib/Anthropology/ImagoDeiEthics.lean`, parametrizado por `O : Ontology`): predicados livres `bearsImageOfGod`, `unjustKillingProhibited`, `cursingProhibited` e (se Opção 1) `hasInherentDignity`.
3. **Pontes independentes** (`TheoLib/Anthropology/BiblicalImagoDeiEthics.lean`):
   - `PB-ID3` → `unjustKillingProhibited` (**C1a**);
   - `PB-ID4` → `cursingProhibited` (**C1b**);
   - e, se Opção 1, ponte normativa explícita para `hasInherentDignity` (**C2**), nunca implícita nos dados de `bearsImageOfGod`.
4. **Contramodelos previstos:** `bearsImageOfGod` sozinho não implica `unjustKillingProhibited`, `cursingProhibited` nem `hasInherentDignity`; **C1a**, **C1b** e **C2** são mutuamente independentes.

---

## 7. Aprovação registrada (Portão 1 da Candidata C) e verificação

Em **25 de dezembro de 2026**, o usuário aprovou o **Portão 1** da **Candidata C**:

1. **Opção 1** — separação independente entre **C1a** (homicídio injusto via `PB-ID3`), **C1b** (maldição via `PB-ID4`) e **C2** (dignidade intrínseca / respeito moral).
2. As leituras normativas **distintas** `PB-ID3` (Gn 9:6 sem cláusula penal) e `PB-ID4` (Tg 3:9).
3. As seis pontes da seção 3 mantendo explícita a distinção entre vínculo literal com *imago Dei* (Batista, Wesleyana, Pentecostal) e apoio ético decalogal (Luterana, Reformada, Anglicana).
4. Todos os complementos delimitados da seção 4: AG *Sanctity of Human Life* (2010, sem bioética), *Large Catechism* V, *WLC* Q. 135–136, *BCP Catechism* (*Duty towards my Neighbour*) e Wesley *Explanatory Notes* em Gn 9:6 e Tg 3:9 (registrado sem colação crítica).

O contrato formal proposto foi elaborado em [spec.md](../specs/imago-dei-dignidade/spec.md), aguardando aprovação própria (**Portão 2**) antes de qualquer código Lean.

### Verificação operacional desta entrega

- Arquivos tocados exclusivamente no worktree isolado `..\TheoLib-imago-dei`: `docs/antropologia/consolidacao-imago-dei-dignidade.md`, `docs/antropologia/revisao-imago-dei.md` e `docs/specs/imago-dei-dignidade/spec.md`.
- Nenhum arquivo das Candidatas A e B, nenhum arquivo compartilhado, código Lean, teste, workflow da CI ou nota no Obsidian foi alterado.
- Sem commit, sem push e sem consulta ao GitHub.
- Links locais conferidos em relação ao worktree.

[GN9]: https://www.bible.com/pt/bible/1840/GEN.9.NAA
[TG3]: https://www.bible.com/pt/bible/1840/JAS.3.NAA
[LLC5]: https://bookofconcord.org/large-catechism/the-fifth-commandment/
[WLC135]: https://www.opc.org/lc.html
[BCPC]: https://www.churchofengland.org/liturgy/book-of-common-prayer/catechism
[BFM]: https://bfm.sbc.net/bfm2000/
[AGSOL]: https://ag.org/Beliefs/Position-Papers/Sanctity-of-Human-Life-Abortion
