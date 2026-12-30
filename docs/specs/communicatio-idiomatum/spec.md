# Contrato proposto: Encarnação — Perfis de Communicatio Idiomatum

**Revisão aprovada da comparação.** O núcleo compartilhado formaliza a atribuição à pessoa com preservação das propriedades essenciais. A negação da comunicação por união (`DeniesCommunicationByUnion`) é uma hipótese interpretativa adicional do perfil reformado. A comparação depende dessa hipótese e de uma propriedade selecionada no escopo da Epítome VIII. O modelo `compatibleCore` preserva o núcleo e admite comunicação. A posse pela união distingue-se do exercício durante a humilhação e da posse por essência humana. A prova de incompatibilidade vale para os perfis assim interpretados. Ver [revisão das fontes](../../cristologia/revisao-communicatio-idiomatum.md).

Data: 25 de dezembro de 2026.

**Estado:** revisão comparativa aprovada no Portão 1 ([revisao-communicatio-idiomatum.md](../../cristologia/revisao-communicatio-idiomatum.md)) e contrato aprovado no Portão 2 pelo usuário em 25/12/2026. Quatro módulos Lean, fronteira e controles implementados e validados no WSL sem avisos e sem axiomas nas provas auditadas; resultados e limites em [communicatio-idiomatum-resultados.md](../../cristologia/communicatio-idiomatum-resultados.md). Recorte isolado em `recorte/encarnacao`; núcleo compartilhado da Encarnação (`Incarnation.lean`) permanece inalterado; sem alteração de arquivos compartilhados, sem atualização do Obsidian e sem commit ou push.

## 1. Objetivo e requisitos

Formalizar, sobre `IncarnationConfession` (sem alterá-lo), uma camada neutra de propriedades/predicação e dois perfis confessionais distintos e comparáveis: **Luterano (Fórmula de Concórdia, Epítome VIII §§1–3, 6–8)** e **Reformado (Confissão de Westminster VIII.2, VIII.7)**.

| ID | Requisito |
|---|---|
| CI1 | Não alterar `TheoLib/Core/*`, `TheoLib/Scripture/Incarnation.lean` nem `TheoLib/Christology/Incarnation.lean` |
| CI2 | Distinguir formalmente **propriedade essencial da natureza** (`essentialToNature`) de **propriedade majestática comunicada à natureza humana pela união pessoal** (`communicatedToHumanByUnion`), evitando caricatura eutiquiana do perfil luterano (Epítome VIII §§2–3 vs. §§6–8) |
| CI3 | Capturar o núcleo convergente (`SharedPredicationCore`): `IncarnationConfession`, preservação das propriedades essenciais de cada natureza (`PreservesEssentialProperties`) e predicação cruzada à pessoa una (`GenusIdiomaticum`) |
| CI4 | Isolar a divergência confessional em módulos de perfil separados (`TheoLib/Profiles/FormulaOfConcord/CommunicatioIdiomatum.lean` e `TheoLib/Profiles/Westminster/CommunicatioIdiomatum.lean`) e módulo comparativo (`TheoLib/Profiles/Comparison/CommunicatioIdiomatum.lean`), mantendo fora do núcleo comum e preservando o silêncio aberto das outras quatro famílias |
| CI5 | Provar formalmente que ambos os perfis são individualmente compatíveis com `IncarnationConfession` e mutuamente incompatíveis na presença de uma testemunha de propriedade divina majestática (`∃ prop, P.isDivineMajestic prop`) |
| CI6 | Não harmonizar `PB-K7` (Marcos 13:32) nem `PB-INC6` (Lucas 2:52), não projetar a cláusula ausente na NAA 2017 em João 3:13 (`PB-CI4`), e não embutir teorias eucarísticas, kenóticas ou modais |
| CI7 | Provas 100% construtivas, níveis de universo independentes (`v` para `Ontology`, `w` para `Property`) e zero axiomas nas auditorias (`#print axioms` sem `sorryAx`, `Classical.choice`, `propext`, `Quot.sound`) |

Fontes, citações, nota textual sobre João 3:13 e limites são reaproveitados de [revisao-communicatio-idiomatum.md](../../cristologia/revisao-communicatio-idiomatum.md). Não há nova pesquisa documental neste desenho.

## 2. Organização, importações e isolamento paralelo

Após aprovação própria deste contrato no Portão 2, serão criados apenas arquivos pertencentes a esta frente no recorte:

| Arquivo | Responsabilidade e importações diretas |
|---|---|
| `TheoLib/Profiles/CommunicatioIdiomatum.lean` | Camada neutra sobre `IncarnationConfession`; importa **somente** `TheoLib.Christology.Incarnation` |
| `TheoLib/Profiles/FormulaOfConcord/CommunicatioIdiomatum.lean` | Perfil luterano (Epítome VIII); importa **somente** `TheoLib.Profiles.CommunicatioIdiomatum` |
| `TheoLib/Profiles/Westminster/CommunicatioIdiomatum.lean` | Perfil reformado (Westminster VIII.7); importa **somente** `TheoLib.Profiles.CommunicatioIdiomatum` |
| `TheoLib/Profiles/Comparison/CommunicatioIdiomatum.lean` | Comparação entre os dois perfis; importa **somente** os dois módulos de perfil acima |
| `tests/CommunicatioIdiomatum.lean` | Controles semânticos, contramodelos e auditorias de axiomas |
| `tests/CommunicatioIdiomatumImports.lean` | Fronteira de importação dos novos módulos |
| `docs/cristologia/communicatio-idiomatum-resultados.md` | Fichas de resultados e registro de validação no WSL (pós-implementação) |

Por isolamento paralelo (`AGENTS.md`), `TheoLib/Profiles.lean`, `TheoLib.lean`, `TheoLib/Basic.lean`, `.github/workflows/` e documentos compartilhados (`docs/plano-longo-prazo.md`, `docs/README.md`, `docs/fundamentos/matriz-confessional.md`, Obsidian) **não** serão alterados até a integração na `main`.

## 3. Camada neutra (`TheoLib.Profiles.CommunicatioIdiomatum`)

Namespace: `TheoLib.Profiles`.

```lean
universe v w

structure PropertyModel (O : Ontology.{v}) where
  Property : Type w
  essentialToNature : O.Nature → Property → Prop
  attributedToPerson : O.Person → Property → Prop
  communicatedToHumanByUnion : Property → Prop
  isDivineMajestic : Property → Prop

def PreservesEssentialProperties (O : Ontology.{v}) (P : PropertyModel.{v, w} O)
    (C : ChristologyContext O) : Prop :=
  (∀ prop, P.essentialToNature C.divineNature prop → ¬ P.essentialToNature C.humanNature prop) ∧
  (∀ prop, P.essentialToNature C.humanNature prop → ¬ P.essentialToNature C.divineNature prop)

def GenusIdiomaticum (O : Ontology.{v}) (P : PropertyModel.{v, w} O)
    (C : ChristologyContext O) : Prop :=
  (∀ prop, P.essentialToNature C.divineNature prop → P.attributedToPerson C.christ prop) ∧
  (∀ prop, P.essentialToNature C.humanNature prop → P.attributedToPerson C.christ prop)

structure SharedPredicationCore (O : Ontology.{v}) (M : IncarnationModel O)
    (P : PropertyModel.{v, w} O) (T : TrinityContext O)
    (C : ChristologyContext O) : Prop where
  incarnation : IncarnationConfession O M T C
  preservesEssential : PreservesEssentialProperties O P C
  genusIdiomaticum : GenusIdiomaticum O P C
```

- **Resultado público 1:** `son_attributed_of_essential_nature_property` — dado `SharedPredicationCore O M P T C`, se `P.essentialToNature C.divineNature prop ∨ P.essentialToNature C.humanNature prop`, então `P.attributedToPerson T.son prop` (via `incarnation.samePersonAsSon`).
- **Resultado público 2:** `essential_properties_not_confused` — dado `SharedPredicationCore O M P T C`, `¬ (P.essentialToNature C.divineNature prop ∧ P.essentialToNature C.humanNature prop)`.

## 4. Perfil Luterano — Epítome VIII (`TheoLib.Profiles.FormulaOfConcord`)

```lean
structure EpitomeVIIIProfile (O : Ontology.{v}) (M : IncarnationModel O)
    (P : PropertyModel.{v, w} O) (T : TrinityContext O)
    (C : ChristologyContext O) : Prop where
  sharedCore : SharedPredicationCore O M P T C
  majesticAreDivineEssential :
    ∀ prop, P.isDivineMajestic prop → P.essentialToNature C.divineNature prop
  majesticCommunicatedByUnion :
    ∀ prop, P.isDivineMajestic prop → P.communicatedToHumanByUnion prop
```

- **Resultado público 3:** `lutheran_majestic_communicated_without_essential_confusion` — dado `EpitomeVIIIProfile` e `hMaj : P.isDivineMajestic prop`, conclui `P.communicatedToHumanByUnion prop ∧ ¬ P.essentialToNature C.humanNature prop ∧ P.attributedToPerson T.son prop`. Mostra formalmente comunicação pela união pessoal **sem** confusão essencial eutiquiana.

## 5. Perfil Reformado — Westminster VIII.7 (`TheoLib.Profiles.Westminster`)

```lean
structure WestminsterVIII7Profile (O : Ontology.{v}) (M : IncarnationModel O)
    (P : PropertyModel.{v, w} O) (T : TrinityContext O)
    (C : ChristologyContext O) : Prop where
  sharedCore : SharedPredicationCore O M P T C
  majesticAreDivineEssential :
    ∀ prop, P.isDivineMajestic prop → P.essentialToNature C.divineNature prop
  noMajesticCommunicatedToHuman :
    ∀ prop, P.isDivineMajestic prop → ¬ P.communicatedToHumanByUnion prop
```

- **Resultado público 4:** `reformed_majestic_attributed_to_son_not_communicated_to_human` — dado `WestminsterVIII7Profile` e `hMaj : P.isDivineMajestic prop`, conclui `P.attributedToPerson T.son prop ∧ ¬ P.essentialToNature C.humanNature prop ∧ ¬ P.communicatedToHumanByUnion prop`.

## 6. Comparação (`TheoLib.Profiles.Comparison`)

- **Resultado público 5:** `lutheran_and_reformed_profiles_incompatible_on_majestic_property` — dado `∃ prop, P.isDivineMajestic prop`, conclui `¬ (EpitomeVIIIProfile O M P T C ∧ WestminsterVIII7Profile O M P T C)`.

## 7. Controles semânticos exigidos (`tests/CommunicatioIdiomatum.lean`)

Os testes devem usar modelos construtivos (sem `propext`, `Classical.choice` ou `Quot.sound`) cobrindo os nove grupos abaixo:

| # | Controle | Resultado esperado |
|---|---|---|
| 1 | Perfil luterano positivo | Compatível com `IncarnationConfession` (com propriedade divina majestática e propriedade humana própria, como `blood`/`crucified`), aplicando resultados 1, 2 e 3 |
| 2 | Perfil reformado positivo | Compatível com o mesmo `IncarnationConfession`, aplicando resultados 1, 2 e 4 |
| 3 | Incompatibilidade mútua | Com testemunha majestática, aplicar resultado 5 |
| 4 | Indispensabilidade da testemunha majestática | Modelo com `isDivineMajestic := fun _ => False` no qual `EpitomeVIIIProfile` e `WestminsterVIII7Profile` coexistem vacuamente — provando que `∃ prop, P.isDivineMajestic prop` no resultado 5 é indispensável |
| 5 | Confusão essencial rejeitada | Modelo eutiquiano com propriedade essencial simultaneamente divina e humana refuta `PreservesEssentialProperties`, `SharedPredicationCore` e ambos os perfis |
| 6 | Ausência de *genus idiomaticum* rejeitada | Modelo onde propriedade humana não é atribuída a `C.christ` refuta `GenusIdiomaticum` e `SharedPredicationCore` |
| 7 | Independência de `PB-K7` e `PB-INC6` | Predicados auxiliares apenas nos testes mostram que `SharedPredicationCore` não impõe harmonização única de Marcos 13:32 ou Lucas 2:52 |
| 8 | Universos independentes | `Ontology.{0}` e `PropertyModel.{0, 1}` (com `ULift`) |
| 9 | Auditorias de axiomas | `#guard_msgs in #print axioms` para todos os 5 resultados públicos e todos os teoremas de controle, exigindo ausência total de axiomas |

## 8. Fronteiras, validação no WSL e integração futura

- `tests/CommunicatioIdiomatumImports.lean`: verifica as declarações públicas dos quatro módulos e a ausência de `TheologyProper`, `Prolegomena`, `Examples`, `Legacy` e perfis não relacionados (`BaptismContext`, `Canon`).
- Comandos WSL após aprovação do Portão 2 (reaproveitando o symlink dedicado `~/.cache/theolib-wsl/encarnacao`):

```bash
cd '/mnt/c/Users/andre/Repositórios Git/TheoLib-encarnacao' && \
lake build --wfail \
  TheoLib.Profiles.CommunicatioIdiomatum \
  TheoLib.Profiles.FormulaOfConcord.CommunicatioIdiomatum \
  TheoLib.Profiles.Westminster.CommunicatioIdiomatum \
  TheoLib.Profiles.Comparison.CommunicatioIdiomatum && \
lake env lean -DwarningAsError=true tests/CommunicatioIdiomatum.lean && \
lake env lean -DwarningAsError=true tests/CommunicatioIdiomatumImports.lean
```

- **Pendências reservadas para integração na `main`:** `TheoLib/Profiles.lean`, `TheoLib.lean`, `TheoLib/Basic.lean`, `.github/workflows/`, `docs/plano-longo-prazo.md`, `docs/README.md`, `docs/fundamentos/matriz-confessional.md` e Obsidian.

## 9. Critérios de aceite e parada no Portão 2

O aceite da futura implementação exigirá os 5 resultados públicos, os 9 grupos de controles e fronteiras, build/testes sem avisos no WSL, ausência de alterações em `Incarnation.lean` e zero axiomas nas provas auditadas.

**Parada explícita no Portão 2:** este contrato aguarda aprovação própria do usuário antes da implementação em Lean.
