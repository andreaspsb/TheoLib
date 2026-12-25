# Contrato proposto: Cristologia — Encarnação compartilhada

Data: 25 de dezembro de 2026.

**Estado:** revisão bíblica e confessional aprovada no Portão 1 ([revisao-encarnacao.md](../../cristologia/revisao-encarnacao.md)) e contrato aprovado no Portão 2 pelo usuário em 25/12/2026. Módulos Lean, fronteiras e controles implementados e validados no WSL sem avisos e sem axiomas nas provas auditadas; resultados e limites em [encarnacao-resultados.md](../../cristologia/encarnacao-resultados.md). Recorte isolado em `recorte/encarnacao`, sem alteração de arquivos compartilhados, sem atualização do Obsidian e sem commit ou push.

## 1. Objetivo e requisitos

Formalizar a formulação compartilhada delimitada da **Encarnação** (refinamento de **C3**): unidade pessoal do Filho eterno encarnado, integridade e distinção das duas naturezas sem mistura nem divisão, e humanidade real sem pecado, a partir de premissas bíblicas interpretadas (`PB-INC1`–`PB-INC5`), vocabulário explícito estendendo `Ontology` e `ChristologyContext`, e pontes explícitas — sem que a lei alvo entre como campo ou hipótese circular.

| ID | Requisito |
|---|---|
| INC1 | Manter proveniência e significados próprios para `PB-INC1` (João 1:1–14), `PB-INC2` (Filipenses 2:5–11), `PB-INC3` (Colossenses 2:9), `PB-INC4` (Hebreus 2:14–17) e `PB-INC5` (Hebreus 4:15) |
| INC2 | Separar premissa bíblica interpretada, estrutura ontológica/contextual (`Ontology`, `TrinityContext`, `ChristologyContext`), vocabulário explícito da encarnação e ponte formal, sem circularidade |
| INC3 | Exigir explicitamente distinção das naturezas (`C.divineNature ≠ C.humanNature`) e não mistura/não confusão classificatória local ao contexto, sem impor unicidade global de `O.Nature` nem disjunção global não justificada |
| INC4 | Exigir identificação pessoal explícita com o Filho trinitário (`C.christ = T.son`), evitando sujeitos divididos (anti-nestorianismo) e preservando compatibilidade com `T.Distinct` e `T.ShareDivineNature` |
| INC5 | Representar integridade humana (anti-docetismo / anti-apolinarismo) e ausência fática de pecado (*non peccavit*, Hebreus 4:15) por predicados explícitos independentes de `HasHumanNature`, preservando compatibilidade com humanos distintos e pecadores no mesmo modelo (Antropologia) |
| INC6 | Não incorporar ao núcleo comum *communicatio idiomatum* luterana (gênero majestático, Epítome VIII), nem a restrição escolástica reformada (Westminster VIII.7), nem teorias kenóticas, impecabilidade modal (*non posse peccare* vs. *posse non peccare*), *Theotokos*, temporalidade ou harmonizações de Marcos 13:32 (`PB-K7`) e Lucas 2:52 (`PB-INC6`) |
| INC7 | Não alterar `TheoLib/Core/*` nem arquivos compartilhados durante a fase isolada do branch `recorte/encarnacao`; exposição nos agregadores e CI fica registrada para a etapa de integração na `main` |
| INC8 | Resultados públicos e controles construtivos, com universos independentes e zero axiomas nas auditorias (`#print axioms` sem `sorryAx`, `Classical.choice`, `propext`, `Quot.sound`) |

Fontes, edições, citações e limites são reaproveitados de [revisao-encarnacao.md](../../cristologia/revisao-encarnacao.md). Não há nova pesquisa documental neste desenho.

## 2. Organização, importações e isolamento paralelo

Após aprovação própria deste contrato no Portão 2, serão criados apenas arquivos pertencentes ao recorte:

| Arquivo | Responsabilidade e importações diretas |
|---|---|
| `TheoLib/Scripture/Incarnation.lean` | Cadastro bíblico interpretado (`PB-INC1`–`PB-INC5`), premissas e exposição; importa **somente** `TheoLib.Core.Scripture` |
| `TheoLib/Christology/Incarnation.lean` | Vocabulário explícito da encarnação, formulação alvo `IncarnationConfession` e ponte bíblica; importa **somente** `TheoLib.Core.Ontology`, `TheoLib.Core.Contexts` e `TheoLib.Scripture.Incarnation` |
| `tests/Incarnation.lean` | Controles semânticos, contramodelos e auditorias de axiomas |
| `tests/IncarnationScriptureImports.lean` | Fronteira de importação do módulo bíblico |
| `tests/IncarnationImports.lean` | Fronteira de importação do módulo cristológico |
| `docs/cristologia/encarnacao-resultados.md` | Fichas de resultados, limites e registro de validação no WSL (pós-implementação) |

Restrições de dependência:

- `TheoLib/Scripture/Incarnation.lean` não importará `Ontology`, `Contexts`, `Christology`, `TheologyProper`, Prolegômenos, perfis, exemplos ou legado.
- `TheoLib/Christology/Incarnation.lean` não importará `TheologyProper`, Prolegômenos, perfis, exemplos ou legado.
- Por isolamento paralelo (conforme `AGENTS.md`), agregadores compartilhados (`TheoLib/Scripture.lean`, `TheoLib/Christology.lean`, `TheoLib.lean`, `TheoLib/Basic.lean`), workflow da CI, `PublicImports`/`BasicImports` e documentos compartilhados (`docs/plano-longo-prazo.md`, `docs/README.md`, `docs/fundamentos/matriz-confessional.md`, Obsidian) **não** serão alterados durante o trabalho no recorte. A lista exata de integração fica registrada na seção 8 para o merge na `main`.

## 3. Dados bíblicos interpretados (`TheoLib.Scripture.Incarnation`)

Namespace: `TheoLib.Scripture.Incarnation`.

```lean
universe u

structure IncarnationBiblicalContext where
  Subject : Type u
  wordIsDivine : Subject → Prop
  becameFlesh : Subject → Prop
  assumedServantHumanity : Subject → Prop
  fullDeityDwellsBodily : Subject → Prop
  sharesRealFleshAndBlood : Subject → Prop
  temptedWithoutSin : Subject → Prop
  incarnate : Subject

inductive Claim where
  | john1114WordBecameFlesh
  | phil2511EmptiedAssumedHumanity
  | col29FullDeityBodily
  | heb21417RealFleshAndBlood
  | heb415TemptedWithoutSin
```

Definir `scripture (C : IncarnationBiblicalContext) : ScriptureModel`, com `affirmed := fun _ => True` e os seguintes significados:

| Identificador | Significado em `scripture C` | Proveniência |
|---|---|---|
| `.john1114WordBecameFlesh` | `C.wordIsDivine C.incarnate ∧ C.becameFlesh C.incarnate` | `PB-INC1`, João 1:1–14 |
| `.phil2511EmptiedAssumedHumanity` | `C.wordIsDivine C.incarnate ∧ C.assumedServantHumanity C.incarnate` | `PB-INC2`, Filipenses 2:5–11 |
| `.col29FullDeityBodily` | `C.fullDeityDwellsBodily C.incarnate` | `PB-INC3`, Colossenses 2:9 |
| `.heb21417RealFleshAndBlood` | `C.sharesRealFleshAndBlood C.incarnate` | `PB-INC4`, Hebreus 2:14–17 |
| `.heb415TemptedWithoutSin` | `C.temptedWithoutSin C.incarnate` | `PB-INC5`, Hebreus 4:15 |

```lean
structure IncarnationPremises (C : IncarnationBiblicalContext) : Prop where
  john1114WordBecameFlesh : (scripture C).meaning .john1114WordBecameFlesh
  phil2511EmptiedAssumedHumanity : (scripture C).meaning .phil2511EmptiedAssumedHumanity
  col29FullDeityBodily : (scripture C).meaning .col29FullDeityBodily
  heb21417RealFleshAndBlood : (scripture C).meaning .heb21417RealFleshAndBlood
  heb415TemptedWithoutSin : (scripture C).meaning .heb415TemptedWithoutSin
```

- **Resultado público 1:** `incarnation_claim_holds (C : IncarnationBiblicalContext) (hPremises : IncarnationPremises C) (claim : Claim) : (scripture C).meaning claim` — prova por casos em `claim` e projeção do campo correspondente.
- **Limites preservados:** `PB-K7` (Marcos 13:32) e `PB-INC6` (Lucas 2:52) permanecem limites documentais sem predicado harmonizador neste módulo. Não se exige `ScriptureTruthfulness` nem B universal nesta rota, pois cada significado é assumido explicitamente em `IncarnationPremises`. Atribuir os cinco identificadores à Escritura não prova exegese nem inspiração.

## 4. Vocabulário explícito da Encarnação (`TheoLib.Christology`)

Sobre `O : Ontology.{v}`, `T : TrinityContext O` e `C : ChristologyContext O`:

```lean
universe v

structure IncarnationModel (O : Ontology.{v}) where
  isCompleteHumanNature : O.Nature → Prop
  isSinless : O.Person → Prop

def SamePersonAsSon {O : Ontology.{v}}
    (T : TrinityContext O) (C : ChristologyContext O) : Prop :=
  C.christ = T.son

def SharesTrinityDivineNature {O : Ontology.{v}}
    (T : TrinityContext O) (C : ChristologyContext O) : Prop :=
  C.divineNature = T.divineNature

def DistinctUnconfusedNatures (O : Ontology.{v})
    (C : ChristologyContext O) : Prop :=
  C.divineNature ≠ C.humanNature ∧
    ¬ O.isHumanNature C.divineNature ∧
    ¬ O.isDivineNature C.humanNature

def CompleteSinlessHumanity (O : Ontology.{v}) (M : IncarnationModel O)
    (C : ChristologyContext O) : Prop :=
  M.isCompleteHumanNature C.humanNature ∧ M.isSinless C.christ

structure IncarnationConfession (O : Ontology.{v}) (M : IncarnationModel O)
    (T : TrinityContext O) (C : ChristologyContext O) : Prop where
  hasBothNatures : C.HasDivineAndHumanNatures
  samePersonAsSon : SamePersonAsSon T C
  distinctUnconfused : DistinctUnconfusedNatures O C
  completeSinlessHumanity : CompleteSinlessHumanity O M C
```

Justificativa das escolhas de modelagem:

- `DistinctUnconfusedNatures` é **local ao contexto**: impede o colapso degenerado `C.divineNature = C.humanNature` e a classificação dupla dessas duas naturezas no contexto, sem impor unicidade global sobre `O.Nature` (preservando a existência de múltiplas naturezas humanas) nem disjunção global não justificada em todo o modelo.
- `SharesTrinityDivineNature` permanece opcional e explícita: permite identificar a natureza divina do contexto cristológico com `T.divineNature` nas instâncias fiéis sem embutir uma convenção global de índice único na definição de `IncarnationConfession`.
- `IncarnationModel` introduz apenas os predicados estritamente necessários à integridade humana (`isCompleteHumanNature`) e à ausência fática de pecado (`isSinless`). Não contém campos de *communicatio idiomatum*, operações indexadas, temporalidade ou impecabilidade modal.

## 5. Ponte bíblica e resultados públicos (`TheoLib.Christology`)

A ponte explícita mantém universos independentes (`u` para o contexto bíblico e `v` para `Ontology`):

```lean
structure IncarnationBridge
    (B : TheoLib.Scripture.Incarnation.IncarnationBiblicalContext.{u})
    {O : Ontology.{v}} (M : IncarnationModel O)
    (T : TrinityContext O) (C : ChristologyContext O) : Prop where
  wordDivineToDivineNature :
    B.wordIsDivine B.incarnate →
      O.isDivineNature C.divineNature ∧ O.hasNature C.christ C.divineNature
  fullDeityToIdentityWithSon :
    B.fullDeityDwellsBodily B.incarnate →
      SamePersonAsSon T C
  fleshAndServantToHumanNature :
    B.becameFlesh B.incarnate →
    B.assumedServantHumanity B.incarnate →
      O.isHumanNature C.humanNature ∧ O.hasNature C.christ C.humanNature
  realFleshToCompleteHumanity :
    B.sharesRealFleshAndBlood B.incarnate →
      M.isCompleteHumanNature C.humanNature
  temptedWithoutSinToSinless :
    B.temptedWithoutSin B.incarnate →
      M.isSinless C.christ
```

`DistinctUnconfusedNatures O C` entra como **hipótese estrutural/confessional explícita** (`hDistinctUnconfused`) na derivação integrada, e **não** escondida dentro de `IncarnationBridge`. Isso separa honestamente o que deriva das leituras bíblicas (`PB-INC1`–`PB-INC5`) e a condição estrutural de não mistura / não confusão.

### Resultados públicos (além do resultado 1 em `TheoLib.Scripture.Incarnation`)

| # | Nome | Hipóteses principais | Conclusão |
|---|---|---|---|
| 2 | `christ_has_both_natures_of_scripture` | `hJohn : (scripture B).meaning .john1114WordBecameFlesh`, `hPhil : (scripture B).meaning .phil2511EmptiedAssumedHumanity`, `wordDivineToDivineNature`, `fleshAndServantToHumanNature` | `C.HasDivineAndHumanNatures` |
| 3 | `christ_complete_sinless_humanity_of_scripture` | `hHeb2 : (scripture B).meaning .heb21417RealFleshAndBlood`, `hHeb4 : (scripture B).meaning .heb415TemptedWithoutSin`, `realFleshToCompleteHumanity`, `temptedWithoutSinToSinless` | `CompleteSinlessHumanity O M C` |
| 4 | `incarnation_confession_of_scripture` | `hPremises : IncarnationPremises B`, `hBridge : IncarnationBridge B M T C`, `hDistinctUnconfused : DistinctUnconfusedNatures O C` | `IncarnationConfession O M T C` (usando efetivamente todas as cinco premissas `PB-INC1`–`PB-INC5`) |
| 5 | `son_is_divine_and_human_of_incarnation` | `hConf : IncarnationConfession O M T C` | `O.IsDivinePerson T.son ∧ O.HasHumanNature T.son` (reutilizando `C.son_has_human_nature` para a humanidade e `samePersonAsSon` para a divindade) |

## 6. Fidelidade do contexto e limites semânticos

- Aplicações que se apresentem como representação teologicamente fiel da Encarnação devem fornecer também `T.Distinct`, `T.ShareDivineNature` e, quando desejarem identificar a natureza divina do contexto cristológico com a do trinitário, `SharesTrinityDivineNature T C`. Essas condições serão demonstradas nas instâncias positivas dos controles, sem se tornarem argumentos redundantes dos teoremas estruturais.
- A formalização não certifica exegese, não autentica os referentes por rótulos de campos, não resolve Marcos 13:32 (`PB-K7`) nem Lucas 2:52 (`PB-INC6`), não decide entre *communicatio idiomatum* luterana (gênero majestático) e distinção reformada (Westminster VIII.7), nem estabelece impecabilidade modal (*non posse peccare* vs. *posse non peccare*).

## 7. Controles semânticos exigidos (`tests/Incarnation.lean`)

Os testes devem usar modelos construtivos e cobrir os doze grupos abaixo (sem substituir contramodelos por tentativas falhas de tática):

| # | Controle | Resultado esperado |
|---|---|---|
| 1 | Cadastro bíblico | Cinco identificadores distintos em `Claim`, atribuições e exposição individual via resultado 1 (sem derivação automática dos significados) |
| 2 | Modelo positivo fiel | Quatro pessoas distintas (`father`, `son`, `spirit`, `adam`), duas naturezas distintas (`divine`, `human`), `T.Distinct`, `T.ShareDivineNature`, `SharesTrinityDivineNature`, `IncarnationPremises`, `IncarnationBridge` e `DistinctUnconfusedNatures`; aplicar resultados 2–5 e confirmar `O.IsDivinePerson T.son ∧ O.HasHumanNature T.son` |
| 3 | Indispensabilidade de `PB-INC1`–`PB-INC5` | Cinco contramodelos retirando individualmente cada premissa/campo, refutando `IncarnationPremises` e o componente correspondente no alvo |
| 4 | Colapso de naturezas | Modelo degenerado com `C.divineNature = C.humanNature` satisfazendo `HasDivineAndHumanNatures`, mas refutando `DistinctUnconfusedNatures` e `IncarnationConfession` |
| 5 | Mistura classificatória | `C.divineNature ≠ C.humanNature`, mas uma delas classificada simultaneamente como divina e humana; refuta `DistinctUnconfusedNatures` e `IncarnationConfession` |
| 6 | Unidade pessoal (`SamePersonAsSon`) | Modelo com `C.christ ≠ T.son`, refutando `IncarnationConfession` |
| 7 | Integridade humana (anti-docetismo / anti-apolinarismo) | `O.HasHumanNature C.christ` vale, mas `¬ M.isCompleteHumanNature C.humanNature`; refuta `IncarnationConfession` |
| 8 | Ausência de pecado (Hebreus 4:15) | `O.HasHumanNature C.christ` e completa, mas `¬ M.isSinless C.christ`; refuta `IncarnationConfession` |
| 9 | Compatibilidade com Antropologia e sem unicidade global | Modelo onde `IncarnationConfession` vale e coexiste pessoa humana distinta `adam ≠ C.christ` com `O.HasHumanNature adam`, outra instância de natureza humana distinta de `C.humanNature` e `¬ M.isSinless adam` — refutando que a encarnação force `∀ p, O.HasHumanNature p → M.isSinless p` ou unicidade global de `humanNature` |
| 10 | Independência de perfis de *communicatio idiomatum* e tensões | Predicados auxiliares apenas nos testes mostrando que `IncarnationConfession` coexiste tanto com modelo em que a natureza humana compartilha uma propriedade divina (análogo ao gênero majestático) quanto com modelo em que não compartilha (análogo a Westminster VIII.7), sem forçar desfecho único para uma propriedade análoga a Marcos 13:32 / Lucas 2:52 |
| 11 | Universos independentes | `IncarnationBiblicalContext.{u}` e `Ontology.{v}` instanciados em níveis distintos |
| 12 | Auditorias de axiomas | `#guard_msgs` + `#print axioms` nos 5 resultados públicos e nos teoremas de controle, exigindo ausência total de axiomas (`sorryAx`, `Classical.choice`, `propext`, `Quot.sound`) |

## 8. Fronteiras, validação no WSL e integração futura

### Fronteiras de importação

- `tests/IncarnationScriptureImports.lean`: importa apenas `TheoLib.Scripture.Incarnation`; verifica suas declarações próprias e a ausência de `Ontology`, `ChristologyContext`, `IncarnationConfession`, `TheologyProper`, Prolegômenos, perfis e legado.
- `tests/IncarnationImports.lean`: importa apenas `TheoLib.Christology.Incarnation`; verifica suas declarações próprias e a ausência de `TheologyProper`, Prolegômenos, perfis, exemplos e legado.

### Validação exigida após aprovação do Portão 2

No WSL, após criar um symlink `.lake` dedicado em `~/.cache/theolib-wsl/encarnacao` (copiando o cache existente no Linux para reaproveitar dependências), mantendo `git` no Windows:

```bash
lake build --wfail TheoLib.Scripture.Incarnation TheoLib.Christology.Incarnation
lake env lean -DwarningAsError=true tests/Incarnation.lean
lake env lean -DwarningAsError=true tests/IncarnationScriptureImports.lean
lake env lean -DwarningAsError=true tests/IncarnationImports.lean
```

Conferir também links alterados e `git diff --check`, sem consulta ao GitHub.

### Pendências de integração reservadas para o merge na `main`

- Agregadores Lean: `TheoLib/Scripture.lean`, `TheoLib/Christology.lean`, `TheoLib.lean` e `TheoLib/Basic.lean`.
- Testes compartilhados e CI: `tests/PublicImports.lean`, `tests/BasicImports.lean` e workflow da CI em `.github/workflows/`.
- Documentação compartilhada e memória: `docs/plano-longo-prazo.md`, `docs/README.md`, `docs/fundamentos/matriz-confessional.md` e nota correspondente no Obsidian.

## 9. Critérios de aceite e parada no Portão 2

O aceite da futura implementação exigirá os 5 resultados públicos, os 12 grupos de controles e fronteiras, uso efetivo de `PB-INC1`–`PB-INC5` no caminho integrado, universos independentes, build/testes sem avisos no WSL e zero axiomas nas provas auditadas.

A implementação provará apenas a consequência condicional: **premissas bíblicas interpretadas (`IncarnationPremises`) + ponte explícita (`IncarnationBridge`) + não mistura local (`DistinctUnconfusedNatures`) → `IncarnationConfession`**, e daí **`son_is_divine_and_human_of_incarnation`**.

**Parada explícita no Portão 2:** este documento aguarda aprovação própria do contrato pelo usuário antes da criação dos arquivos Lean ou do symlink `.lake` no WSL.
