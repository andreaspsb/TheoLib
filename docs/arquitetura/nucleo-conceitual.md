# Desenho do novo núcleo conceitual

Data: 10 de dezembro de 2026.

**Estado:** etapa 3 concluída em 10/12/2026. O desenho aprovado e seus cinco incrementos, incluindo a migração autorizada, foram implementados e validados no WSL e na [execução nº 6 da CI](https://github.com/andreaspsb/TheoLib/actions/runs/48623943323), no commit `11aa96b9a055fa249a32e1e12719505b53e1e165`. Os registros abaixo distinguem as validações de cada incremento e o encerramento integral.

Este desenho segue os [fundamentos](../fundamentos/fundamentos.md), os limites de C1–C5 na [revisão documental](../fundamentos/revisao-nucleo-comum.md) e a [terceira etapa do plano](../plano-longo-prazo.md#3-reconstruir-o-núcleo-conceitual). A aprovação documental das cinco formulações permanece válida; este texto não lhes atribui uma formalização concluída.

## Primeiro incremento: ontologia

O código de [Ontology](../../TheoLib/Core/Ontology.lean) implementa os cinco campos especificados e os predicados derivados `Ontology.IsDivinePerson` e `Ontology.HasHumanNature`. Cada predicado exige uma relação com uma natureza e sua classificação correspondente. Não há axiomas teológicos, instâncias globais de perfil, exigência de domínio habitado ou igualdade decidível.

A importação `import TheoLib.Core` agrega ontologia, tempo, afirmações escriturísticas interpretadas e contextos com nomes. Nos primeiros incrementos, a raiz ainda preservava a API antiga; desde o quinto incremento, `import TheoLib` e `import TheoLib.Basic` também expõem somente o novo núcleo. O material anterior exige `import TheoLib.Legacy`.

Os [controles](../../tests/CoreModels.lean) incluem domínios vazio, unitário e de números naturais, duas pessoas distintas, uma pessoa com duas naturezas distintas e contramodelos para igualdade universal e exclusividade entre atribuição divina e humana. Também verificam que as classificações e as relações precisam corresponder: possuir alguma natureza não basta para satisfazer qualquer classificação.

Os usos de `True` e `False` nesses modelos são tabelas de relações concretas para exemplos artificiais. Não representam os placeholders doutrinários antigos nem pretendem demonstrar C2 ou C3. As treze provas têm auditoria de dependências com `#guard_msgs` e `#print axioms`, configurada para rejeitar a introdução de axiomas nas provas dos controles.

Comandos de verificação no WSL, após o build:

```bash
lake build --wfail TheoLib theolib
lake env lean -DwarningAsError=true tests/CoreModels.lean
lake env lean -DwarningAsError=true tests/PublicImports.lean
./.lake/build/bin/theolib
```

**Validação local concluída em 10/12/2026:** os quatro comandos acima passaram no WSL, com build completo de 42 tarefas e avisos tratados como erros. Os treze controles passaram, incluindo as treze asserções de ausência de axiomas, e a importação pública e o demonstrador existentes continuaram funcionando. O primeiro teste, escrito antes da implementação, havia falhado pela ausência do módulo `TheoLib.Core`.

O workflow passou a incluir `tests/CoreModels.lean`. Na conclusão deste incremento, a execução remota ainda aguardava publicação; a conferência final está registrada no quinto incremento. As mensagens doutrinárias do demonstrador antigo permaneciam sujeitas às limitações dos placeholders, até a revisão no passo de migração.

Esse registro descreve a entrega do primeiro incremento. A continuação temporal foi autorizada pelo usuário e está descrita abaixo. A terceira etapa permanecia aberta naquele momento.

## Segundo incremento: tempo e estados

Implementação autorizada pelo usuário em 10/12/2026. O módulo [Temporal](../../TheoLib/Core/Temporal.lean) adiciona `TemporalModel`, com momentos e existência temporal, e `StateModel`, uma extensão opcional com um domínio próprio de estados e uma relação `stateAt`. Os domínios de pessoas, momentos e estados admitem parâmetros de universo independentes. Não há ordem temporal, exigência de domínio habitado nem igualdade decidível na API.

As propriedades `StateModel.RespectsExistence` (um estado atribuído implica existência naquele momento) e `StateModel.Exclusive` (no máximo um estado por pessoa e momento) são proposições fornecidas separadamente. Exclusividade não exige que todos possuam algum estado, nem que um estado persista entre momentos.

O resultado condicional `moments_ne_of_distinct_states` demonstra que, sob exclusividade, dois estados distintos atribuídos à mesma pessoa exigem momentos distintos. Esse resultado não estabelece uma ordem entre os momentos.

Os dez [controles temporais](../../tests/TemporalModels.lean) cobrem mudança de estado com existência nos dois momentos, ausência de persistência automática, domínio temporal vazio, uma pessoa sem existência temporal, existência sem estado atribuído e modelos que refutam as duas propriedades opcionais. O modelo de mudança satisfaz tanto `RespectsExistence` quanto `Exclusive`: a mudança pode ser representada com essas leis. Os nomes dos momentos são rótulos; não constituem uma relação de anterioridade.

Uma atribuição de estado sem existência temporal é permitida pelo vocabulário, mas o respectivo contramodelo refuta `RespectsExistence`. Dois estados distintos no mesmo momento são permitidos pelo vocabulário, mas o respectivo contramodelo refuta `Exclusive`. Esses exemplos identificam a necessidade das premissas, sem apresentá-los como modelos teológicos adequados.

O teste importa `TheoLib.Core`, verificando também a disponibilidade da extensão na entrada independente. A auditoria usa onze asserções de `#print axioms`: dez controles e o teorema geral. A CI inclui uma etapa para executar esse arquivo.

Para reproduzir a validação conjunta no WSL:

```bash
lake build --wfail TheoLib theolib
lake env lean -DwarningAsError=true tests/TemporalModels.lean
lake env lean -DwarningAsError=true tests/CoreModels.lean
lake env lean -DwarningAsError=true tests/PublicImports.lean
./.lake/build/bin/theolib
```

**Validação local concluída em 10/12/2026:** os cinco comandos acima passaram no WSL, com build completo de 44 tarefas e avisos tratados como erros. Passaram os dez controles temporais, suas onze asserções de ausência de axiomas (incluindo o teorema geral), os treze controles de ontologia com suas auditorias, a importação pública e a execução do demonstrador existente. O teste temporal inicial, anterior à implementação, falhou pela ausência do módulo `TheoLib.Core.Temporal`.

Na conclusão deste incremento, a verificação remota ainda aguardava publicação. Esse registro descreve a validação do segundo incremento; a continuação escriturística autorizada pelo usuário está descrita abaixo. A etapa permanecia aberta naquele momento.

## Terceiro incremento: afirmação, interpretação e verdade

Implementação autorizada pelo usuário em 10/12/2026. O módulo [Scripture](../../TheoLib/Core/Scripture.lean) implementa `ScriptureModel` com os campos `Claim`, `meaning` e `affirmed`, sem importar a ontologia ou os módulos antigos. Não exige afirmações existentes, igualdade decidível ou uma interpretação textual global.

`ScriptureTruthfulness S` é um registro de provas em `Prop`, fornecido explicitamente. O teorema `affirmed_claim_holds` aplica essa premissa a uma afirmação atribuída pelo modelo. Não demonstra a própria premissa nem a fidelidade da interpretação, e não promove C1 a uma hipótese universal de veracidade. A decomposição em autoria e veracidade divina pertence ao piloto da etapa 4.

Os dez [controles escriturísticos](../../tests/ScriptureModels.lean) verificam:

- Um modelo com uma afirmação efetivamente atribuída, significado verdadeiro e prova de veracidade; o controle positivo não é apenas vacuamente verdadeiro.
- Uma proposição verdadeira que não está atribuída à Escritura no modelo, mesmo quando a premissa de veracidade é satisfeita.
- Identificadores distintos com significado proposicional igual e atribuições diferentes: a igualdade de significado, por si só, não transfere o julgamento sobre o identificador.
- Dois modelos com os mesmos identificadores e atribuições, mas interpretações formais diferentes: uma verdadeira e outra falsa.
- Um modelo que atribui uma afirmação de significado falso e, por isso, refuta `ScriptureTruthfulness`.
- Um domínio vazio de afirmações, no qual a premissa pode valer vacuamente, para distinguir esse caso do controle positivo.

As afirmações dos controles são sintéticas e não possuem referências bíblicas ou confessionais. Os usos de `True` e `False` são os significados concretos desses exemplos, não placeholders para doutrinas. Alterar a interpretação fornecida pode alterar a satisfação da premissa; essa observação formal não é um julgamento sobre uma passagem ou tradição.

O teste importa `TheoLib.Core`, conferindo a disponibilidade da API agregada. Há onze asserções de dependências: dez controles e o teorema geral. O workflow inclui a execução desse arquivo.

Comandos de validação conjunta no WSL:

```bash
lake build --wfail TheoLib theolib
lake env lean -DwarningAsError=true tests/ScriptureModels.lean
lake env lean -DwarningAsError=true tests/TemporalModels.lean
lake env lean -DwarningAsError=true tests/CoreModels.lean
lake env lean -DwarningAsError=true tests/PublicImports.lean
./.lake/build/bin/theolib
```

**Validação local concluída em 10/12/2026:** os seis comandos acima passaram no WSL, com build completo de 46 tarefas e avisos tratados como erros. Passaram os dez controles escriturísticos e suas onze asserções de ausência de axiomas, incluindo o teorema geral, além dos controles anteriores de ontologia e tempo, da importação pública e da execução do demonstrador existente. O teste inicial, escrito antes da implementação, falhou pela ausência do módulo `TheoLib.Core.Scripture`.

Na conclusão deste incremento, a execução remota ainda aguardava publicação. Esse registro descreve o terceiro incremento; a continuação com contextos foi autorizada pelo usuário e está descrita abaixo. A implementação deste contrato não conclui o piloto teológico de Prolegômenos da etapa 4.

## Quarto incremento: contextos, distinção e exaustividade

O módulo [Contexts](../../TheoLib/Core/Contexts.lean) fornece `TrinityContext` e `ChristologyContext`, parametrizados por uma ontologia. Os designadores são dados: fornecer um contexto escolhe elementos do domínio, sem tornar nomes diferentes automaticamente distintos nem classificar as naturezas designadas. O domínio da ontologia continua livre; construir um contexto é que exige fornecer seus elementos.

No contexto trinitário, três propriedades são independentes:

| Propriedade | Conteúdo |
|---|---|
| `Distinct` | Pai, Filho e Espírito designados são distintos par a par |
| `ShareDivineNature` | A natureza designada é classificada como divina e atribuída às três pessoas |
| `Exhaustive` | Toda pessoa que possui alguma natureza divina é uma das três designadas |

`divine_person_iff_named` usa compartilhamento e exaustividade para caracterizar o predicado de pessoa divina. `exactly_three_divine_persons` acrescenta distinção e produz três testemunhas distintas com essa caracterização para todo indivíduo. A conclusão não é o comprimento de uma lista nem a cardinalidade do domínio inteiro de pessoas. Não afirma unicidade de natureza divina nem formaliza integralmente C2.

No contexto cristológico, `HasDivineAndHumanNatures` exige classificação divina e humana das naturezas e sua atribuição à mesma pessoa. Uma desigualdade entre as naturezas pode ser fornecida separadamente, como no controle positivo; não há disjunção global embutida entre as classificações. O teorema `son_has_human_nature` transfere a atribuição humana para o Filho apenas com a hipótese explícita de que Cristo e o Filho designam a mesma pessoa. Esses contratos não são uma formalização completa de C3 ou da união hipostática.

Os doze [controles de contextos](../../tests/ContextModels.lean) verificam as premissas e consequências positivas e incluem os seguintes limites:

- Um domínio com quatro pessoas, mas exatamente três divinas: a quarta é excluída do predicado, não do domínio.
- Dois nomes coincidentes, permitidos pelos dados, que refutam a premissa de distinção.
- Uma quarta pessoa divina, compatível com distinção e compartilhamento entre as três primeiras, que refuta exaustividade.
- Exaustividade vacuamente satisfeita em um modelo sem pessoas divinas, apesar de nomes distintos: falta compartilhamento para obter as testemunhas divinas.
- Contextos trinitário e cristológico que satisfazem suas propriedades, mas designam Cristo e Filho diferentes; o Filho desse controle não possui natureza humana.
- Designadores de naturezas coincidentes, permitidos pelos dados. Nesse controle específico, a natureza escolhida não tem classificação humana e o contrato cristológico é refutado; isso não estabelece uma proibição universal de sobreposição entre classificações.

São modelos artificiais de controle, sem atribuição confessional ou pretensão de representar adequadamente toda uma doutrina. O teste importa `TheoLib.Core` e audita quinze dependências: doze controles e três teoremas gerais. O workflow inclui sua execução.

Comando do incremento, além do build e das verificações anteriores documentados no README:

```bash
lake env lean -DwarningAsError=true tests/ContextModels.lean
```

**Validação local concluída em 10/12/2026:** passaram no WSL o build completo de 48 tarefas, os doze controles de contextos e suas quinze asserções de ausência de axiomas, os três conjuntos anteriores de controles, a importação pública e a execução do demonstrador existente, com avisos tratados como erros. O primeiro teste, escrito antes da implementação, falhou pela ausência do módulo `TheoLib.Core.Contexts`.

Na conclusão do quarto incremento, a execução remota aguardava publicação e a migração ainda estava pendente; sua entrega está registrada abaixo. Os resultados estruturais deste incremento não concluem a formalização doutrinária de C2 ou C3.

## Quinto incremento: migração da API pública

Migração autorizada pelo usuário e validada localmente em 10/12/2026. `TheoLib.lean` agora importa `TheoLib.Core`, e `TheoLib.Basic` reexporta essa entrada. Os nove módulos antigos foram movidos para `TheoLib/Legacy`, com declarações em `TheoLib.Legacy` e avisos de material histórico. Seus corpos foram comparados ao commit anterior e preservados, normalizando apenas quebras de linha para a comparação. Não há aliases ou arquivos de compatibilidade que recoloquem os axiomas antigos na API principal.

A [documentação de migração](migracao-api.md) registra as mudanças de caminhos e de significado. `Main.lean` agora demonstra distinção entre indivíduos de um modelo artificial e uma consequência condicionada à premissa de veracidade explicitamente construída. As antigas mensagens que anunciavam doutrinas por meio de placeholders foram retiradas.

Os testes de importação foram separados por entrada: raiz, conveniência, legado explícito e demonstração. Verificações negativas de nomes impedem carregar o legado silenciosamente; o teste histórico confirma coexistência com o núcleo. As três provas do demonstrador possuem auditoria de ausência de axiomas. O workflow executa esses quatro arquivos e os quatro conjuntos de controles de modelos.

**Validação local:** após `lake clean TheoLib`, passaram o build completo de 46 tarefas, os oito arquivos de testes e a execução do novo demonstrador, sem avisos. A limpeza dos artefatos do pacote impediu que arquivos compilados nos caminhos antigos mascarassem falhas. O teste da raiz havia falhado antes da migração por falta de exposição do núcleo e presença dos nomes antigos; passou após a troca da entrada.

**Validação remota e encerramento:** a [execução nº 6 da Lean Action CI](https://github.com/andreaspsb/TheoLib/actions/runs/48623943323), no commit `11aa96b9a055fa249a32e1e12719505b53e1e165`, concluiu com sucesso o build, os oito arquivos de testes e o demonstrador. Com a validação local anterior e essa conferência, a etapa 3 está concluída. O desenvolvimento dos conteúdos teológicos nos módulos atuais pertence à etapa 6, usando o legado como referência histórica; o piloto teológico de Prolegômenos pertence à etapa 4.

## Objetivo e fronteira da entrega

Construir uma linguagem formal pequena para representar indivíduos, suas relações e afirmações interpretadas. Cada teorema deverá informar sobre qual modelo e sob quais premissas vale.

O núcleo precisa permitir pessoas distintas, uma pessoa relacionada a naturezas distintas e estados diferentes em momentos diferentes. Também precisa permitir modelos que não satisfaçam uma premissa teológica: isso possibilita verificar se uma conclusão foi introduzida indevidamente pela própria definição.

Nesta etapa serão implementados vocabulário, consequências estruturais pequenas e modelos de controle. A fundamentação teológica das pontes entre autoria divina, veracidade e afirmação escriturística pertence ao piloto da etapa 4. O desenvolvimento substantivo dos demais conteúdos selecionados para os módulos atuais permanece na etapa 6, com o legado como referência histórica.

## Decisão arquitetural e alternativas

| Opção | Benefício | Custo ou limite | Encaminhamento |
|---|---|---|---|
| Tipos fixos e axiomas globais | Assinaturas curtas | Um único contexto; dificulta comparar interpretações e controlar dependências | Substituir a arquitetura atual |
| Tipos abstratos fixos com hipóteses nos teoremas | Explicita hipóteses com pouca mudança | A representação dos indivíduos e relações continua fixa | Alternativa considerada |
| Modelos explícitos e premissas separadas | Permite interpretações e controles diferentes sem ativar crenças ao importar módulos | Assinaturas maiores e necessidade de fornecer modelos | Abordagem aprovada pelo usuário |

Usar registros `structure` para os dados e registros em `Prop` ou hipóteses individuais para as leis. Os argumentos do modelo e das premissas serão fornecidos explicitamente; não haverá instâncias globais que selecionem um perfil confessional por inferência.

O desenho usa registros com campos dependentes e tipos parametrizados por universos, recursos descritos na documentação oficial de [estruturas](https://lean-lang.org/theorem_proving_in_lean4/Structures-and-Records/) e [universos do Lean 4.36](https://lean-lang.org/doc/reference/4.36.0/The-Type-System/Universes/). Não exige atualização de Lean ou Mathlib, nem nova dependência.

## 1. Pessoas, naturezas e relações

Contrato proposto para `Ontology`:

| Campo | Papel |
|---|---|
| `Person : Type u` | Domínio de pessoas fornecido pelo modelo |
| `Nature : Type u` | Domínio de naturezas fornecido pelo modelo |
| `hasNature : Person → Nature → Prop` | Relação entre uma pessoa e uma natureza |
| `isDivineNature : Nature → Prop` | Classificação de uma natureza como divina |
| `isHumanNature : Nature → Prop` | Classificação de uma natureza como humana |

Não usar estruturas vazias como representação dos indivíduos. Não exigir que esses domínios sejam habitados, finitos, enumeráveis ou tenham igualdade decidível. Essas propriedades serão fornecidas apenas onde necessárias. Um modelo finito de teste poderá escolher tipos enumerados; essa escolha não se torna uma afirmação sobre a realidade teológica.

Haverá um único domínio de pessoas. “Pessoa divina” e “pessoa com natureza humana” serão predicados derivados da relação com uma natureza classificada dessa maneira. Não haverá tipos disjuntos que obriguem a representar Cristo como duas pessoas. Também não será assumido que possuir natureza humana implique pecado.

`hasNature` expressará a atribuição de uma natureza à pessoa. Essa relação mínima não descreve partes, graus de divindade, completude da humanidade, vontade ou operações. Não receberá nomes que sugiram que esses conteúdos já foram formalizados.

A igualdade será a igualdade do Lean dentro do domínio escolhido. Identificações como “Cristo é o Filho” e distinções como “o Pai não é o Filho” precisarão de hipóteses ou de uma construção explícita do modelo. Dois nomes não serão automaticamente duas pessoas diferentes.

O antigo `God : Type`, comentado como natureza divina, será retirado da API principal. O desenho distingue pessoa, natureza e os predicados sobre elas. **Unicidade de natureza divina não será apresentada, isoladamente, como formalização completa de “há um único Deus”.** A tradução completa de C2 exigirá revisão própria do significado dessas relações.

### Contextos teológicos pequenos

Os nomes de figuras teológicas ficarão em contextos de dados usados pelos módulos correspondentes, não no registro mínimo `Ontology`:

- Um contexto trinitário poderá designar `father`, `son`, `spirit` e uma natureza divina.
- Um contexto cristológico poderá designar `christ`, uma natureza divina e uma natureza humana.

Premissas separadas poderão afirmar distinção das três pessoas, participação na mesma natureza ou que Cristo possui as duas naturezas. A identificação entre `christ` e `son` será explícita ao combinar os contextos.

Para “exatamente três pessoas divinas”, exigir as três testemunhas, distinção par a par e exaustividade: toda pessoa divina é uma delas. O comprimento de uma lista de nomes não substitui essa condição. Na etapa 3, um modelo de controle ilustrará esse contrato sem alegar uma demonstração completa da Trindade ou uma refutação de outras doutrinas.

Não introduzir um registro `CommonCore` que concentre todas as crenças aprovadas. Primeiro modelar cada conceito adequadamente; os futuros perfis poderão combinar premissas por composição, com as fontes e os limites documentados.

## 2. Tempo e estados

Uma extensão `TemporalModel` receberá uma ontologia e fornecerá:

- `Moment : Type v`, sem impor que tempo seja `Nat`, uma ordem linear ou uma sequência discreta.
- `existsAt : Person → Moment → Prop`, para representar existência em um momento dentro do modelo.

Um módulo que necessite de estados poderá acrescentar seu próprio domínio `State` e uma relação `stateAt : Person → Moment → State → Prop`. Usar uma relação evita pressupor que toda pessoa tenha exatamente um estado em todo momento, inclusive quando não existe naquele momento.

Existência de um elemento no domínio lógico e existência temporal serão conceitos diferentes. Qualquer ligação entre `stateAt` e `existsAt`, exclusividade de estados, ordenação temporal ou persistência deverá ser uma premissa identificada. A possibilidade de representar mudança não atribui mudança a Deus.

O primeiro controle usará dois momentos e uma pessoa com estados diferentes. Será um exemplo estrutural; não formalizará ainda a doutrina da justificação, a eternidade ou a ressurreição.

## 3. Afirmações escriturísticas e interpretação

Contrato proposto para `ScriptureModel`, independente de `Ontology`:

| Campo | Papel |
|---|---|
| `Claim : Type u` | Identificadores de afirmações interpretadas |
| `meaning : Claim → Prop` | Proposição formal atribuída a cada afirmação |
| `affirmed : Claim → Prop` | Indica quais afirmações o modelo atribui à Escritura |

Cada `Claim` representará uma interpretação formal identificada, não o texto bíblico bruto. Sua documentação deverá ligar o identificador à passagem, edição ou tradução utilizada, formulação em linguagem natural e justificativa interpretativa. Se houver interpretações alternativas, elas deverão ser distinguíveis por identificadores ou modelos diferentes.

O Lean verificará consequências das proposições fornecidas. A adequação da tradução do texto para `meaning` continuará sujeita a revisão documental; uma referência em comentário não é prova dessa adequação.

Essa escolha acrescenta um identificador em relação a `Prop → Prop`, permitindo documentar interpretações diferentes da mesma passagem. O custo é fornecer identificadores e seus significados. Processamento textual, cadastro completo do cânon e um sistema de metadados verificável não fazem parte desta etapa.

Não definir verdade como afirmação escriturística. A proposição formal será `meaning c`; atribuí-la à Escritura será `affirmed c`. A passagem de uma para a outra exigirá uma premissa adicional.

Contrato implementado no terceiro incremento (ver o registro de validação acima):

```lean
universe u

structure ScriptureModel where
  Claim : Type u
  meaning : Claim → Prop
  affirmed : Claim → Prop

structure ScriptureTruthfulness (S : ScriptureModel) : Prop where
  sound : ∀ c, S.affirmed c → S.meaning c

theorem affirmed_claim_holds (S : ScriptureModel)
    (h : ScriptureTruthfulness S) (c : S.Claim)
    (hc : S.affirmed c) : S.meaning c :=
  h.sound c hc
```

Esse resultado será descrito como aplicação de uma premissa, sem alegar que demonstra a inspiração ou a veracidade bíblica. `ScriptureTruthfulness` não será uma instância fornecida automaticamente para qualquer modelo, nem uma tradução já aprovada de C1.

O piloto posterior poderá decompor essa premissa em conceitos de autoria e veracidade divina. Não antecipar essa decomposição com um teorema cujo conteúdo já tenha sido incluído integralmente nas hipóteses e cujo nome sugira uma conclusão mais forte.

O identificador `TheologicallyTrue`, atualmente um sinônimo de `ScriptureAffirms`, será retirado da API principal. Não será preservado com um significado diferente sob o mesmo nome.

## 4. Organização proposta

| Arquivo ou área | Responsabilidade |
|---|---|
| `TheoLib/Core/Ontology.lean` | Pessoas, naturezas, relação e predicados derivados |
| `TheoLib/Core/Temporal.lean` | Momentos, existência temporal e extensão opcional de estados, com leis separadas |
| `TheoLib/Core/Scripture.lean` | Afirmações interpretadas e contrato condicional mínimo |
| `TheoLib/Core/Contexts.lean` | Designadores teológicos e premissas separadas de distinção, atribuição e exaustividade |
| `TheoLib/Core.lean` | Importação conjunta do núcleo |
| `tests/CoreModels.lean` | Modelos testemunha, contramodelos e consequências estruturais |
| `tests/TemporalModels.lean` | Mudança de estado, limites das leis temporais e auditoria de dependências |
| `tests/ScriptureModels.lean` | Separação de afirmação, interpretação e verdade, com auditoria de dependências |
| `tests/ContextModels.lean` | Contextos positivos, nomes coincidentes, quarta pessoa divina e identificação explícita |
| `TheoLib/Legacy/…` | Módulos anteriores, temporariamente preservados para consulta |
| `TheoLib/Legacy.lean` | Importação explícita do material histórico |
| `TheoLib.lean` e `TheoLib/Basic.lean` | Entrada pública para o novo núcleo |
| `tests/PublicImports.lean` e `tests/BasicImports.lean` | Exposição e isolamento das duas entradas públicas |
| `tests/LegacyImports.lean` e `tests/DemoImports.lean` | Coexistência do legado e auditoria da demonstração |

Os módulos do núcleo usarão o namespace `TheoLib`. O código antigo preservado ficará em `TheoLib.Legacy`, com importação própria. `Core` não importará módulos legados, e a entrada pública não os reexportará. Contextos teológicos serão introduzidos conforme os primeiros exemplos precisarem deles; não criar uma árvore vazia de todos os futuros perfis.

## 5. Migração da base existente

Esta será uma mudança de API documentada. Não há compromisso de preservar nomes cujos enunciados ou significados estavam inadequados.

1. Adicionar o núcleo e os controles sem ativar axiomas teológicos globais. Manter os módulos atuais funcionando durante esse primeiro passo.
2. Mover os módulos antigos para `TheoLib/Legacy`, ajustar suas importações e namespaces e identificá-los como material histórico com placeholders. Os axiomas antigos permanecerão limitados à importação explícita do legado; não serão generalizados para valer em todo modelo novo.
3. Trocar a importação principal para `TheoLib.Core`. Retirar da API principal `God`, os antigos `Person`, `Time`, `HumanNature`, `HypostaticUnion`, `ScriptureAffirms` e `TheologicallyTrue`. A enumeração antiga `DivinePerson` e `ForensicStatus` permanecerão apenas no legado até sua revisão substantiva.
4. Atualizar `Main.lean`, exemplos do README e `tests/PublicImports.lean` para demonstrar o núcleo real. A demonstração deverá identificar controles estruturais e resultados condicionais, sem anunciar doutrinas ainda não formalizadas como provadas.
5. Incluir os controles na CI, documentar a quebra de API e registrar o resultado dos comandos de validação. A configuração que compila todos os módulos deverá continuar cobrindo também o legado enquanto ele existir.

O histórico Git preservará a implementação anterior. Não criar uma segunda cópia do repositório nem uma camada de compatibilidade que esconda o contexto assumido. Na etapa 6, o legado servirá de inventário para desenvolver o conteúdo selecionado nos módulos atuais. Sua preservação ou eventual remoção não exige reimplementar ou corrigir cada arquivo histórico.

## 6. Controles de aceitação

Os casos abaixo especificam o aceite da etapa completa e foram atendidos pelos controles e verificações registrados acima, no WSL e na CI:

| Controle | Evidência exigida |
|---|---|
| Pessoas distintas | Construir um modelo com `p ≠ q`; impedir a regressão para um domínio obrigatoriamente unitário |
| Sem cardinalidade implícita | Instanciar o vocabulário com domínios de pessoas de tamanhos diferentes, incluindo domínio vazio onde não há nomes designados |
| Pessoa e naturezas | Uma mesma pessoa possuir duas naturezas distintas em um controle; isso não será chamado de formalização completa de C3 |
| Sem distinção automática de nomes | Um contexto de dados permitir designadores coincidentes; as premissas de distinção rejeitarem esse caso |
| Exaustividade | Um controle com quarta pessoa divina satisfazer a distinção das três primeiras, mas violar a condição de exatamente três |
| Estado temporal | Uma pessoa, dois momentos e estados diferentes sem forçar igualdade dos momentos nem contradição |
| Afirmação e verdade separadas | Construir um modelo que atribua uma proposição falsa à Escritura e provar que ele não satisfaz `ScriptureTruthfulness` |
| Premissa satisfazível | Construir um modelo com uma afirmação efetivamente afirmada, verdadeira, e uma prova de `ScriptureTruthfulness`; evitar um controle positivo apenas vacuamente verdadeiro |
| Dependências explícitas | Inspecionar `#print axioms` e as assinaturas dos teoremas do núcleo; não depender dos axiomas do legado, de `sorry` ou de `admit` |
| Importações e execução | Compilar biblioteca e executável, verificar a importação pública e executar os controles na CI |

Contramodelos deverão satisfazer as hipóteses relevantes e refutar a conclusão testada. Uma tentativa de prova que falhou não será usada, isoladamente, como demonstração de que algo é impossível de provar. Modelos de controle não representam automaticamente interpretações confessionais nem demonstram a consistência global de toda a biblioteca.

Além dos axiomas listados pelo Lean, revisar as hipóteses das assinaturas e o conteúdo das definições. Ausência de axiomas teológicos globais não significa ausência de premissas ou escolhas interpretativas. Axiomas lógicos padrão eventualmente utilizados serão identificados; não serão tratados como posições confessionais.

## 7. Ordem de implementação e encerramento

1. Implementar `Ontology` e os controles de identidade e relação com naturezas.
2. Implementar a extensão temporal e seu controle de mudança.
3. Implementar `ScriptureModel`, o contrato condicional e os dois controles de veracidade.
4. Concluir a separação do legado, a atualização da API, da demonstração e da documentação.
5. Executar build com avisos tratados como erros, os testes de importação e de modelos, a demonstração e a inspeção de dependências no WSL. Conferir a CI quando a alteração for publicada.

A terceira etapa só poderá ser marcada como concluída após a implementação e a validação desses critérios. O desenho documental é um marco intermediário.

As escolhas poderão ser revistas se os primeiros controles revelarem uma consequência inadequada ou se o piloto exigir uma relação que o vocabulário não consegue expressar. Desenvolvimentos completos sobre monoteísmo, união hipostática, autoria divina, pecado e justificação precisarão de especificações próprias e fidelidade às formulações documentais aprovadas.
