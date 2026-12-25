# Revisão bíblica e confessional: Encarnação — Communicatio Idiomatum (perfis comparados)

Data: 25 de dezembro de 2026.

**Estado:** continuação do recorte paralelo `recorte/encarnacao` (base local `da664c2`). Revisão comparativa aprovada no **Portão 1** e contrato [spec.md](../specs/communicatio-idiomatum/spec.md) aprovado no **Portão 2** em 25/12/2026. Implementação Lean e validação no WSL concluídas em [communicatio-idiomatum-resultados.md](communicatio-idiomatum-resultados.md). O núcleo compartilhado da Encarnação (`IncarnationConfession`) permanece inalterado; sem alteração de arquivos compartilhados, sem atualização do Obsidian e sem commit ou push.

## 1. Pergunta, escopo e resultado

Como modelar, sobre o núcleo já validado em [Incarnation.lean](../../TheoLib/Christology/Incarnation.lean) (sem alterá-lo), a relação entre as propriedades/operações de cada natureza e a predicação à pessoa una de Cristo — distinguindo o que converge (predicação cruzada à *pessoa* una e preservação das propriedades essenciais de cada natureza) da divergência confessional explícita entre o **perfil luterano** (Fórmula de Concórdia, Epítome VIII) e o **perfil reformado** (Confissão de Westminster VIII.7)?

**Resultado resumido:**

- Há convergência entre Epítome VIII §§1–3 e Westminster VIII.2/VIII.7 na preservação da unidade pessoal e na distinção das **propriedades essenciais** de cada natureza (rejeitando confusão eutiquiana e divisão nestoriana), bem como na predicação à pessoa una.
- Há **divergência real e irredutível** (pertencente a perfis, nunca ao núcleo comum): Epítome VIII §§6–8 afirma uma comunicação real da majestade divina à natureza humana *em virtude da união pessoal* (não como propriedade essencial *per se*, mas recebida pela união pessoal — gênero majestático), rejeitando que a união produza apenas compartilhamento nominal (*communio nominum*); Westminster VIII.7 afirma que cada natureza faz o que lhe é próprio na mediação e restringe a predicação cruzada à *pessoa* denominada pela outra natureza, sem afirmar comunicação de atributos divinos majestáticos à natureza humana.
- As demais quatro famílias do corpus (Anglicana, Wesleyana/metodista, Batista e Pentecostal trinitária) não desenvolvem essa distinção escolástica nos documentos do corpus consultados — silêncio registrado como questão aberta, nunca como adesão ou negação.

## 2. Fontes e procedimento

- **Passagens bíblicas classicamente citadas nos debates históricos, conferidas diretamente na NAA © 2017 SBB (YouVersion/Bible.com):**
  - [Atos 20:28][AT20]: “Cuidem de vocês mesmos e de todo o rebanho no qual o Espírito Santo os colocou como bispos, para pastorearem a igreja de Deus, a qual ele comprou com o próprio sangue.”
  - [1Coríntios 2:8][1CO2]: “Nenhum dos poderosos deste mundo conheceu essa sabedoria. Porque, se a tivessem conhecido, jamais teriam crucificado o Senhor da glória.”
  - [Mateus 28:18][MT28]: “Jesus, aproximando-se, falou-lhes, dizendo: — Toda a autoridade me foi dada no céu e na terra.”
  - [João 3:13][JO3]: “Ora, ninguém subiu ao céu, a não ser aquele que de lá desceu, o Filho do Homem.” (**Nota textual obrigatória:** a NAA 2017 não contém a cláusula do *Textus Receptus* “que está no céu”, historicamente citada em traduções como a KJV nas notas de Westminster VIII.7. Este registro preserva rigor documental sem projetar variantes ausentes na NAA 2017.)
- **Fontes confessionais:**
  - **Luterana:** [Fórmula de Concórdia, Epítome VIII (*Of the Person of Christ*)][LE8] (BookOfConcord.org), §§1–3 e §§6–8 (novo cotejo detalhado de parágrafos; identificação editorial reaproveitada de [matriz-confessional.md](../fundamentos/matriz-confessional.md)).
  - **Reformada / presbiteriana:** [Confissão de Westminster VIII.2 e VIII.7][R] (OPC, reaproveitada da conferência em [revisao-encarnacao.md](revisao-encarnacao.md)).
  - **Demais quatro famílias:** reaproveitamento do registro de [revisao-encarnacao.md](revisao-encarnacao.md) sobre Artigos anglicanos II/VIII, Artigos metodistas II / Confissão EUB II, BFM 2000 II.B e AG 2025 art. V §§2–3.
- **Limites metodológicos:** paráfrases de trabalho em português; sem colação crítica integral de edições nem análise crítica de grego/variantes textuais além da observação factual sobre João 3:13 na NAA 2017; sem consulta ao GitHub.

## 3. Passagens bíblicas no debate histórico (sem exegese única forçada)

| ID e passagem | Texto NAA 2017 | Papel no debate histórico | Limite interpretativo |
|---|---|---|---|
| **PB-CI1** — [Atos 20:28][AT20] | “...para pastorearem a igreja de Deus, a qual ele comprou com o próprio sangue.” | Predicação cruzada à pessoa una: um atributo humano (sangue) é predicado do sujeito denominado “Deus” (*genus idiomaticum*). | O modelo formal não impõe uma única análise exegética nem afirma que o sangue seja propriedade da essência divina. |
| **PB-CI2** — [1Coríntios 2:8][1CO2] | “...jamais teriam crucificado o Senhor da glória.” | Predicação cruzada à pessoa una: uma ação sofrida segundo a humanidade (crucificação) é predicada do sujeito denominado “Senhor da glória”. | Não deriva passibilidade da natureza divina *per se*. |
| **PB-CI3** — [Mateus 28:18][MT28] | “...Toda a autoridade me foi dada no céu e na terra.” | Citado no Epítome VIII §6 como apoio à comunicação da majestade divina a Cristo segundo a humanidade exaltada à direita de Deus (junto com Ef 1:22). | O modelo formal não decide qual leitura exegética de Mateus 28:18 é única (gênero majestático luterano vs. autoridade conferida ao Mediador/pessoa una na leitura reformada). |
| **PB-CI4** — [João 3:13][JO3] | “Ora, ninguém subiu ao céu, a não ser aquele que de lá desceu, o Filho do Homem.” | Frequentemente invocado em debates históricos de predicação cruzada (atribuir procedência celeste ao “Filho do Homem”). **Nota textual:** a cláusula “que está no céu” (*Textus Receptus* / KJV) não consta na NAA 2017. | Não se projeta no texto NAA 2017 a cláusula ausente para provar onipresença simultânea; mantém-se o verso exatamente como consultado. |

**Passagens de tensão preservadas sem harmonização forçada:** `PB-K7` (Marcos 13:32) e `PB-INC6` (Lucas 2:52), já registradas em [revisao-encarnacao.md](revisao-encarnacao.md), permanecem abertas sem axioma harmonizador.

## 4. Cotejo confessional detalhado: Luterana × Reformada e estatuto das demais famílias

### Perfil Luterano (Fórmula de Concórdia, Epítome VIII §§1–3 e §§6–8)

- **§§1–3 (união pessoal e preservação das propriedades essenciais):** confessa que as naturezas divina e humana estão pessoalmente unidas — não dois Cristos, mas um e o mesmo Filho de Deus e Filho do Homem — sem mistura em uma substância nem mudança de uma natureza na outra. Cada natureza retém suas *propriedades essenciais*, que nunca se tornam propriedades essenciais da outra natureza: ser onipotente, eterno, infinito e, *de si mesmo segundo sua essência natural*, onipresente e onisciente são propriedades essenciais da natureza divina e nunca se tornam propriedades essenciais da natureza humana.
- **§§6–8 (comunicação real da majestade pela união pessoal):** em virtude da *união pessoal* (*unio personalis*), não há apenas compartilhamento nominal e vazio de títulos (*homonyma* / *communio nominum*), mas verdadeira comunicação da majestade divina a Cristo segundo sua humanidade, exaltada à direita da majestade e poder de Deus (citando Mateus 28:18 e Efésios 1:22). Essa majestade é dada e comunicada *segundo a união pessoal*, e **não** segundo a propriedade essencial da natureza divina (não fazendo com que a natureza humana possua, *essencialmente e de si mesma*, a propriedade divina da onipresença).
- **Cuidado anticaricatura:** o perfil luterano jamais pode ser representado como eutiquianismo (mistura ou conversão de propriedades essenciais). Uma formalização fiel precisa distinguir explicitamente **propriedade essencial da natureza** vs. **propriedade majestática comunicada à natureza humana pela união pessoal**.

### Perfil Reformado (Confissão de Westminster VIII.2 e VIII.7)

- **VIII.2:** reafirma duas naturezas inteiras, perfeitas e distintas inseparavelmente unidas em uma pessoa, sem conversão, composição ou confusão.
- **VIII.7:** afirma que Cristo, na obra da mediação, age segundo ambas as naturezas, cada natureza fazendo o que lhe é próprio; contudo, em razão da unidade da pessoa, aquilo que é próprio de uma natureza é às vezes na Escritura atribuído à *pessoa* denominada pela outra natureza.
- **Diferença explícita:** preserva a predicação cruzada à *pessoa* una (*genus idiomaticum*) e a cooperação de cada natureza segundo o que lhe é próprio (*genus apotelesmaticum*), **sem** afirmar comunicação de propriedades majestáticas divinas à natureza humana.

### Demais quatro famílias do corpus

| Família | Base já conferida ([revisao-encarnacao.md](revisao-encarnacao.md)) | Posição sobre *communicatio idiomatum* nos localizadores do corpus |
|---|---|---|
| **Anglicana** | Artigos de Religião II e VIII | Apoia `IncarnationConfession` e os Três Credos; não desenvolve essa distinção escolástica nesses artigos. Silêncio mantido como aberto. |
| **Wesleyana / metodista** | Artigos de Religião II; Confissão EUB II | Apoia `IncarnationConfession`; não especifica gênero majestático nem restrição escolástica de VIII.7 nesses artigos. Silêncio mantido como aberto. |
| **Batista** | BFM 2000 II.B | Apoia `IncarnationConfession`; não detalha distinções escolásticas de *communicatio idiomatum*. Silêncio mantido como aberto. |
| **Pentecostal trinitária** | Constituição AG 2025, art. V §§2.f–g, 2.j e 3 | Apoia `IncarnationConfession` e atribuição dos atributos da deidade ao Filho (§2.j, ressalvados títulos relacionais); não decide a controvérsia luterana × reformada. Silêncio mantido como aberto. |

## 5. Classificação proposta para futura modelagem (núcleo neutro vs. perfis)

Sem alterar [TheoLib/Christology/Incarnation.lean](../../TheoLib/Christology/Incarnation.lean), a futura especificação formal (`docs/specs/communicatio-idiomatum/spec.md`) poderá separar três camadas:

1. **Camada neutra sobre `IncarnationConfession`:**
   - Vocabulário preliminar de propriedades/operações indexadas por natureza: `Property`, `essentialToNature`, `attributedToPerson` e `communicatedToHumanByUnion` (nomes preliminares para avaliação no futuro `spec.md`).
   - Princípio convergente (Epítome VIII §§2–3 e Westminster VIII.7): propriedades essenciais de uma natureza permanecem próprias dessa natureza (sem confusão eutiquiana), e propriedades próprias de qualquer das duas naturezas podem ser predicadas da *pessoa* una (`C.christ`), capturando o *genus idiomaticum* de modo neutro.
2. **Dois perfis explícitos e distintos (fora do núcleo comum):**
   - **Perfil Luterano (Epítome VIII):** admite propriedades majestáticas comunicadas à natureza humana *em virtude da união pessoal*, mantendo-as distintas das propriedades essenciais *per se* (preservando Epítome VIII §§2–3 e §§6–8).
   - **Perfil Reformado (Westminster VIII.7):** nega que propriedades divinas majestáticas sejam comunicadas à natureza humana, restringindo cada natureza ao que lhe é próprio e a predicação cruzada à *pessoa* una.
3. **Contraste formal desejado para o futuro `spec.md`:**
   - Ambos os perfis devem ser individualmente compatíveis com `IncarnationConfession` (sem contradição).
   - Instanciados sobre uma mesma propriedade divina majestática não vazia, os dois perfis devem ser **mutuamente incompatíveis** — demonstrando formalmente que a divergência confessional é real e preservada, não mascarada.

## 6. Encaminhamento (Portão 1 → Portão 2)

Esta entrega para no **Portão 1** (aprovação documental):

1. **Portão 1 (atual):** avaliação e aprovação documental desta revisão comparativa (leituras `PB-CI1`–`PB-CI4`, nota textual de João 3:13 na NAA 2017, caracterização não caricatural do perfil luterano, distinção frente a Westminster VIII.7 e separação entre camada neutra e perfis).
2. **Portão 2 (futuro, não iniciado):** somente após aprovação documental, desenhar `docs/specs/communicatio-idiomatum/spec.md` e, após aprovação própria do contrato, implementar módulos de perfil/comparação e testes no WSL (sem alterar o núcleo compartilhado da Encarnação).

## 7. Verificação e limites

- **Conferência direta nesta etapa:** Atos 20:28, 1Coríntios 2:8, Mateus 28:18 e João 3:13 (NAA 2017, Bible.com), e Epítome VIII §§1–3 e §§6–8 (BookOfConcord.org).
- **Conferências reaproveitadas:** Westminster VIII.2/VIII.7, demais quatro famílias do corpus e `PB-K7`/`PB-INC6` reaproveitadas de [revisao-encarnacao.md](revisao-encarnacao.md) e [matriz-confessional.md](../fundamentos/matriz-confessional.md).
- **Isolamento preservado:** nenhum arquivo compartilhado alterado, [Incarnation.lean](../../TheoLib/Christology/Incarnation.lean) e arquivos commitados em `da664c2` inalterados, sem `spec.md`, sem código Lean, sem build no WSL, sem atualização do Obsidian, sem commit/push e sem consulta ao GitHub.

[AT20]: https://www.bible.com/pt/bible/1840/ACT.20.NAA
[1CO2]: https://www.bible.com/pt/bible/1840/1CO.2.NAA
[MT28]: https://www.bible.com/pt/bible/1840/MAT.28.NAA
[JO3]: https://www.bible.com/pt/bible/1840/JHN.3.NAA
[LE8]: https://bookofconcord.org/formula-of-concords-epitome/the-person-of-christ/
[R]: https://www.opc.org/wcf.html
