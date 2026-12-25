# Contrato proposto: *Imago Dei* — criação humana (Candidata A)

Data: 25 de dezembro de 2026.

**Estado:** **Portão 2 aprovado pelo usuário em 25/12/2026**. Implementação e validação da **Candidata A** concluídas no worktree isolado `..\TheoLib-imago-dei` (branch `recorte/imago-dei`, base `main` em `bb9e656`); ver fichas e logs em [imago-dei-criacao-resultados.md](../../antropologia/imago-dei-criacao-resultados.md). Build dos 3 módulos (12 jobs), regressão `TheoLib theolib` (187 jobs), 4 arquivos de testes com `-DwarningAsError=true` e 22 auditorias com zero axiomas aprovados no WSL. Nenhum arquivo compartilhado, agregador Lean, workflow da CI ou nota no Obsidian foi alterado. Sem commit, sem push e sem consulta ao GitHub.

---

## 1. Objetivo e limites do incremento

Formalizar, sobre `TheoLib.Core.Ontology` e `TheoLib.Core.Scripture`, a formulação mínima aprovada da **Candidata A**:

> **Na criação, Deus fez o ser humano — homem e mulher — à sua própria imagem e semelhança.**

A entrega verificará explicitamente a cadeia: premissa bíblica nomeada (`PB-ID1`) + reflexão conjunta no escopo criacional + preservação do predicado de imagem → lei criacional alvo no modelo fornecido. Não alega demonstrar a exegese nem derivar a verdade teológica independentemente da premissa assumida.

| ID | Requisito |
|---|---|
| `ID1` | Reutilizar `TheoLib.Core.Ontology` (`O.Person`, `O.HasHumanNature`, `O.IsDivinePerson`) sem alterar `Ontology.lean` |
| `ID2` | Cadastrar `PB-ID1` (`createdInImageGenesis12628`) com proveniência e leitura mínima explícita em `TheoLib/Scripture/ImagoDeiCreation.lean`, sem `axiom`, `sorry` ou significado constante `True` |
| `ID3` | Manter `inCreationalScope` e `bearsCreatedImageOfGod` como dados livres em `ImagoDeiCreationModel O`, sem lei global nem confusão com `O.HasHumanNature` ou `O.IsDivinePerson` |
| `ID4` | Justificar toda pessoa humana no escopo criacional alvo com uma mesma testemunha de sujeito criado humano na origem e preservação explícita do predicado de imagem |
| `ID5` | Produzir `CreatedHumanityBearsImagoDei M` como conclusão da ponte integrada, sem recebê-la disfarçadamente como campo da representação |
| `ID6` | Preservar separação estrita em relação às Candidatas B (pós-queda / justiça original perdida), C (dignidade / ética), imagem cristológica eterna e código legado (`TheoLib/Legacy/Anthropology/ImageDei.lean`) |
| `ID7` | Manter o trabalho paralelo isolado nos arquivos próprios do recorte; adiar reexportações em agregadores compartilhados (`TheoLib/Scripture.lean`, `TheoLib.lean`, `TheoLib/Basic.lean`), workflow da CI, matriz/plano/índice e Obsidian para a fase de integração na `main` |

As fontes, edições, seis pontes confessionais e complementos delimitados (incluindo o limite registrado para a *Homily Concerning the Nativity*) são reaproveitados da [revisão](../../antropologia/revisao-imago-dei.md) e da [consolidação](../../antropologia/consolidacao-imago-dei-criacao.md) aprovadas. Eles fundamentam a classificação documental da Candidata A, mas não se tornam axiomas ocultos na prova Lean.

---

## 2. Arquivos e fronteiras (isolamento paralelo)

| Arquivo novo (no worktree `..\TheoLib-imago-dei`) | Conteúdo e importações diretas |
|---|---|
| `TheoLib/Scripture/ImagoDeiCreation.lean` | Contexto de sujeitos de origem, identificador `PB-ID1` e premissa bíblica indexada; importar **somente** `TheoLib.Core.Scripture` |
| `TheoLib/Anthropology/ImagoDeiCreation.lean` | Dados neutros `ImagoDeiCreationModel O`, lei criacional alvo e aplicação direta; importar **somente** `TheoLib.Core.Ontology` |
| `TheoLib/Anthropology/BiblicalImagoDeiCreation.lean` | Representação de sujeitos, transporte e ponte integrada até a lei alvo; importar **somente** `TheoLib.Scripture.ImagoDeiCreation` e `TheoLib.Anthropology.ImagoDeiCreation` |

### Arquivos compartilhados explicitamente **não** editados nesta fase paralela

- `TheoLib/Core/Ontology.lean` e `TheoLib/Core/Scripture.lean` (reutilizados sem alteração).
- Agregadores: `TheoLib/Scripture.lean`, `TheoLib.lean`, `TheoLib/Basic.lean` (e eventual futuro `TheoLib/Anthropology.lean`).
- `.github/workflows/`, `docs/plano-longo-prazo.md`, `docs/README.md`, `docs/implementation_plan.md`, `docs/fundamentos/matriz-confessional.md` e memória no Obsidian.
- `TheoLib/Legacy/Anthropology/ImageDei.lean` (permanece preservado apenas como referência histórica).

O cadastro de origem não importa Antropologia nem a ponte; o módulo neutro de lei alvo não importa Escritura nem a ponte; nenhum módulo novo importa perfis, exemplos ou legado. Sem `axiom`, `sorry` ou instâncias globais.

**Nota de ambiente (após aprovação do Portão 2):** para compilar e testar no WSL sem disputar cache com o checkout principal, criar um symlink `.lake` dedicado em `~/.cache/theolib-wsl/` (copiando o cache existente no Linux para reaproveitar dependências), mantendo `git` no Windows e `lake` no WSL.

---

## 3. Dados e premissa bíblica indexada (`TheoLib.Scripture.ImagoDeiCreation`)

Namespace `TheoLib.Scripture.ImagoDeiCreation`:

```lean
universe u

/-- Data for representing created human subjects in a supplied biblical context. -/
structure ImagoDeiCreationContext where
  Subject : Type u
  isCreatedHuman : Subject → Prop
  bearsCreatedImageOfGod : Subject → Prop

/-- Provenance identifiers for approved biblical readings on creation in God's image. -/
inductive Claim where
  | createdInImageGenesis12628
```

Definir `scripture (C : ImagoDeiCreationContext.{u}) : ScriptureModel.{u}` com:

- `Claim := Claim`
- `meaning := fun | .createdInImageGenesis12628 => ∀ s : C.Subject, C.isCreatedHuman s → C.bearsCreatedImageOfGod s`
- `affirmed := fun | .createdInImageGenesis12628 => True`

O significado **não** é `True`: a atribuição cadastral registra apenas que a leitura foi acolhida como pertencente ao registro bíblico interpretado, sem provar que ela valha em qualquer `C`. Os predicados `C.isCreatedHuman` e `C.bearsCreatedImageOfGod` permanecem dados livres.

```lean
/-- Explicit premise that the indexed biblical reading holds in the supplied context. -/
structure BiblicalImagoDeiCreation
    (C : ImagoDeiCreationContext.{u}) (claim : Claim) : Prop where
  holds : (scripture C).meaning claim
```

| Identificador | Proveniência e leitura aprovada | Limite preservado |
|---|---|---|
| `createdInImageGenesis12628` | `PB-ID1`, NAA 2017, Gênesis 1:26–28 (em contexto de 1:26–31): Deus criou o ser humano (homem e mulher) à sua imagem e semelhança, associado a bênção e mandato de domínio | Não usa o plural "façamos" isoladamente como prova trinitária; não reduz a imagem a uma única faculdade; não decide pós-queda (B), ética (C), 1Co 11:7 nem imagem cristológica eterna |

### Resultado público 1 — exposição da premissa escolhida

`biblical_imago_dei_creation_holds (C : ImagoDeiCreationContext.{u}) (sourceClaim : Claim) (hPremise : BiblicalImagoDeiCreation C sourceClaim) : (scripture C).meaning sourceClaim`

- Método: projetar `hPremise.holds`.
- Não prova exegese nem fornece `isCreatedHuman` ou `bearsCreatedImageOfGod` para qualquer sujeito sem a implicação assumida.

---

## 4. Vocabulário antropológico neutro e lei alvo (`TheoLib.Anthropology`)

Em `TheoLib/Anthropology/ImagoDeiCreation.lean`, namespace `TheoLib.Anthropology`:

```lean
universe u

/-- Explicit anthropological data over a supplied ontology model.
Makes no assumption about the Fall, moral righteousness, dignity or Christological image. -/
structure ImagoDeiCreationModel (O : Ontology.{u}) where
  inCreationalScope : O.Person → Prop
  bearsCreatedImageOfGod : O.Person → Prop

/-- Target creational law: every human person in the creational scope bears
the created image of God in this model. -/
structure CreatedHumanityBearsImagoDei {O : Ontology.{u}}
    (M : ImagoDeiCreationModel.{u} O) : Prop where
  allCreatedHumansBearImage : ∀ p : O.Person,
    O.HasHumanNature p → M.inCreationalScope p → M.bearsCreatedImageOfGod p
```

Notas de modelagem:

- `O.HasHumanNature p` reutiliza diretamente `TheoLib.Core.Ontology`, evitando o erro do legado que tratava todo `O.Person` como humano.
- `M.inCreationalScope p` explicita que esta formulação trata do plano **criacional** (Candidata A), sem decidir automaticamente se `M.bearsCreatedImageOfGod p` permanece após a queda (Candidata B).
- `M.bearsCreatedImageOfGod` não é confundido com `O.IsDivinePerson` nem com retidão moral/justiça original ou dignidade normativa.

### Resultado público 2 — aplicação direta da lei alvo

`created_human_bears_imago_dei {O : Ontology.{u}} (M : ImagoDeiCreationModel.{u} O) (hLaw : CreatedHumanityBearsImagoDei M) (p : O.Person) (hHuman : O.HasHumanNature p) (hCreated : M.inCreationalScope p) : M.bearsCreatedImageOfGod p`

- Método: aplicar `hLaw.allCreatedHumansBearImage p hHuman hCreated`.
- Não deriva `M.inCreationalScope p`, `O.HasHumanNature p` nem qualquer norma ética ou afirmação pós-queda.

---

## 5. Correspondência, justificação e ponte integrada (`TheoLib.Anthropology`)

Em `TheoLib/Anthropology/BiblicalImagoDeiCreation.lean`, namespace `TheoLib.Anthropology`:

```lean
universe u v

/-- Representation relating target persons to subjects in a biblical context.
Contains no law of image-bearing or divine attribution. -/
structure ImagoDeiCreationRepresentation
    (C : TheoLib.Scripture.ImagoDeiCreation.ImagoDeiCreationContext.{u})
    {O : Ontology.{v}}
    (M : ImagoDeiCreationModel.{v} O) where
  represents : O.Person → C.Subject → Prop
```

Hipóteses explícitas de ligação (com `R : ImagoDeiCreationRepresentation C M`):

```text
hReflection : ∀ p : O.Person, O.HasHumanNature p → M.inCreationalScope p →
  ∃ s : C.Subject, C.isCreatedHuman s ∧ R.represents p s

hImagePreservation : ∀ p : O.Person, ∀ s : C.Subject,
  R.represents p s → C.bearsCreatedImageOfGod s → M.bearsCreatedImageOfGod p
```

Requisitos sobre as hipóteses:

- `hReflection` exige uma **testemunha conjunta** `s` que seja simultaneamente `C.isCreatedHuman s` e relacionada a `p` por `R.represents p s`.
- `hImagePreservation` preserva a predicação de imagem dessa **mesma** testemunha `s` para `p`, sem incluir `M.bearsCreatedImageOfGod p` diretamente nos dados de `R`.
- Não se exige que `R.represents` seja funcional, injetiva, bijetiva ou cubra sujeitos fora do alvo.

### Resultado público 3 — aplicação pontual a uma pessoa

`created_human_bears_imago_dei_of_biblical_premise`
`(C : ImagoDeiCreationContext.{u}) (sourceClaim : Claim) {O : Ontology.{v}} (M : ImagoDeiCreationModel.{v} O) (R : ImagoDeiCreationRepresentation C M)`
`(hSource : (scripture C).meaning sourceClaim)`
`(hReflection : ...)`
`(hImagePreservation : ...)`
`(p : O.Person) (hHuman : O.HasHumanNature p) (hCreated : M.inCreationalScope p) : M.bearsCreatedImageOfGod p`

- Método: obter `⟨s, hsHuman, hRep⟩` por `hReflection`; aplicar `hSource` a `s` e `hsHuman` para obter `C.bearsCreatedImageOfGod s`; transportar via `hImagePreservation p s hRep`.

### Resultado público 4 — ponte integrada para a lei alvo

`created_humanity_bears_imago_dei_of_biblical_premise`
`(C : ImagoDeiCreationContext.{u}) (sourceClaim : Claim) {O : Ontology.{v}} (M : ImagoDeiCreationModel.{v} O) (R : ImagoDeiCreationRepresentation C M)`
`(hPremise : BiblicalImagoDeiCreation C sourceClaim)`
`(hReflection : ...)`
`(hImagePreservation : ...) : CreatedHumanityBearsImagoDei M`

- Método: expor R1 via `biblical_imago_dei_creation_holds` e construir `CreatedHumanityBearsImagoDei.mk` aplicando R3 a cada `p` humano no escopo criacional.
- Não recebe `CreatedHumanityBearsImagoDei M` como hipótese escondida.

---

## 6. Controles semânticos exigidos (`tests/ImagoDeiCreation.lean`)

Modelos construtivos, sem axiomas e com testemunhas explícitas. Modelos sintéticos inadequados testam a necessidade das hipóteses formais, não afirmações teológicas falsas.

| Controle | Resultado exigido |
|---|---|
| Proveniência e R1 | `createdInImageGenesis12628` está atribuído no cadastro (`(scripture C).affirmed`), sem tornar o significado automaticamente verdadeiro; R1 expõe o significado sob `BiblicalImagoDeiCreation` |
| Modelo positivo não vazio | Duas pessoas humanas distintas no escopo criacional (ex.: homem e mulher, sem impor teoria de gênero), uma pessoa divina não humana e uma pessoa fora do escopo criacional; aplicação de R2, R3 e R4 |
| Premissa bíblica indispensável | Reflexão e preservação válidas, mas sujeito criado humano na origem não porta a imagem; refutar `BiblicalImagoDeiCreation` e `CreatedHumanityBearsImagoDei` |
| Reflexão indispensável | Origem válida e preservação válida, mas pessoa humana no escopo criacional não tem testemunha criada humana correspondente; refutar `hReflection` e a lei alvo |
| Preservação de imagem indispensável | Origem válida e reflexão válida, mas `R.represents` aponta para sujeito com imagem enquanto `M.bearsCreatedImageOfGod p` é falso; refutar `hImagePreservation` e a lei alvo |
| Mesma testemunha conjunta | Existem separadamente um sujeito criado humano e um sujeito representado para `p`, mas nenhum que satisfaça ambas as condições; `M.bearsCreatedImageOfGod p` pode falhar |
| `HasHumanNature` não basta sozinho | Sem a lei alvo, `O.HasHumanNature p` (com ou sem `M.inCreationalScope p`) não implica `M.bearsCreatedImageOfGod p` |
| Distinção cristológica / divina | `O.IsDivinePerson p` não acarreta automaticamente `M.bearsCreatedImageOfGod p`; tampouco `M.bearsCreatedImageOfGod p` acarreta `O.IsDivinePerson p` |
| Separação de B e C | `M.bearsCreatedImageOfGod p` coexiste com predicados auxiliares independentes de estado pós-queda / retidão original (B) e de dignidade / proibição ética (C), sem derivá-los automaticamente |
| Correspondência sem unicidade global | Pessoa humana ligada a múltiplas testemunhas adequadas na origem; R3 e R4 funcionam sem funcionalidade, injetividade ou bijeção |
| Vacuidade | `O.Person` vazio ou `inCreationalScope` sempre falso satisfaz `CreatedHumanityBearsImagoDei` vacuamente, sem provar existência de seres humanos |
| Universos independentes | `C` em `Type 1`, `O` e `M` em `Type 2`, sem unificação forçada de universos |

Auditoria obrigatória: aplicar `#guard_msgs` e `#print axioms` aos quatro resultados públicos (R1–R4) e aos teoremas de controle relevantes, exigindo **zero axiomas** (inclusive ausência de `sorryAx`, `Classical.choice`, `propext` e `Quot.sound`).

---

## 7. Testes de fronteiras de importação

Criar três arquivos isolados além do teste semântico:

1. `tests/ImagoDeiCreationScriptureImports.lean`: importa **somente** `TheoLib.Scripture.ImagoDeiCreation`; verifica contexto, identificador, premissa e R1.
2. `tests/ImagoDeiCreationLawImports.lean`: importa **somente** `TheoLib.Anthropology.ImagoDeiCreation`; verifica `ImagoDeiCreationModel`, `CreatedHumanityBearsImagoDei` e R2.
3. `tests/BiblicalImagoDeiCreationImports.lean`: importa **somente** `TheoLib.Anthropology.BiblicalImagoDeiCreation`; verifica representação e R3–R4.

As atualizações em `tests/PublicImports.lean`, `tests/BasicImports.lean` e `.github/workflows/` ficam adiadas para a integração na `main`, conforme `ID7` e as regras de trabalho paralelo do `AGENTS.md`.

---

## 8. Fichas, validação no WSL e aceite

Após aprovação deste contrato (**Portão 2**) e implementação dos 3 módulos Lean e 4 arquivos de teste:

1. Criar `docs/antropologia/imago-dei-criacao-resultados.md` com fonte, edição, localizador `PB-ID1`, referência às seis pontes e complementos aprovados, significado formal, hipóteses efetivas, auditorias e limites de R1–R4.
2. Preparar no WSL um symlink `.lake` dedicado para `TheoLib-imago-dei` em `~/.cache/theolib-wsl/` (copiando o cache existente no Linux).
3. Executar no WSL:
   - `lake build --wfail TheoLib.Scripture.ImagoDeiCreation TheoLib.Anthropology.ImagoDeiCreation TheoLib.Anthropology.BiblicalImagoDeiCreation`
   - `lake env lean -DwarningAsError=true` em `tests/ImagoDeiCreation.lean`, `tests/ImagoDeiCreationScriptureImports.lean`, `tests/ImagoDeiCreationLawImports.lean` e `tests/BiblicalImagoDeiCreationImports.lean`.
   - `lake build --wfail TheoLib theolib` (regressão do pacote existente no worktree, se oportuno sem editar agregadores).
4. Conferir links relativos dos documentos do recorte e `git diff --check` / `git status --short` (no Windows).

### Critério de aceite

- R1–R4 implementados exatamente conforme as seções 3–5, sem `axiom`, `sorry` ou instâncias globais.
- Todos os 12 controles semânticos da seção 6 e os 3 testes de fronteira da seção 7 passando com avisos Lean tratados como erros e zero axiomas nas provas auditadas.
- Zero alterações em arquivos compartilhados ou no Obsidian durante a fase paralela.
- Limites preservados: este contrato **não** formaliza exegese, permanência pós-queda (B), dignidade/proibições éticas (C), 1Co 11:7 nem a imagem eterna cristológica.
