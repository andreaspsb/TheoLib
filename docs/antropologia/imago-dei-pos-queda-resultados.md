# *Imago Dei* — pós-queda e retidão original (Candidata B, Opção 1): fichas e validação

Data: 25 de dezembro de 2026.

**Estado:** implementação e validação da **Candidata B** (**Opção 1**: **B1** e **B2** independentes) concluídas no worktree isolado `..\TheoLib-imago-dei` (branch `recorte/imago-dei`, sobre o commit `6256517` da Candidata A), seguindo o [contrato aprovado](../specs/imago-dei-pos-queda/spec.md) (**Portão 2**). Nenhum arquivo da Candidata A nem arquivo compartilhado (agregadores Lean, `PublicImports`/`BasicImports`, `.github/workflows/`, `docs/plano-longo-prazo.md`, `docs/README.md`, `docs/implementation_plan.md`, `docs/fundamentos/matriz-confessional.md` ou Obsidian) foi alterado. Sem commit, sem push e sem consulta ao GitHub.

---

## 1. Fontes, leituras e separação B1 × B2

Reaproveitam-se a [revisão](revisao-imago-dei.md) e a [consolidação aprovada](consolidacao-imago-dei-pos-queda.md) (**Portão 1** em 25/12/2026):

- **B1 (núcleo comum nas seis famílias):** *No pós-queda, o ser humano carece da retidão original, mas permanece criatura e obra de Deus.*
- **B2 (leitura bíblica pós-queda explícita, com diferenças terminológicas registradas):** *No pós-queda, o ser humano retém o estatuto amplo/criacional de imagem e semelhança de Deus, distinto da retidão moral perdida.*
- **Proveniência bíblica (NAA © 2017 Sociedade Bíblica do Brasil):**
  - `PB-ID3` (`Claim.postFallImageGenesis96`) — Gênesis 9:6 (em 9:1–7), sem a cláusula penal.
  - `PB-ID4` (`Claim.postFallLikenessJames39`) — Tiago 3:9 (em 3:8–12), sem a norma ética.
  - `PB-ID2` (Gênesis 5:1–3) permanece documentado como pano de fundo narrativo/genealógico contextual (não cadastrado como premissa universal equivalente).
- **Complementos delimitados aprovados:** *Solid Declaration* I §11 / *Epitome* I, Wesley *Sermon 45* I.1–I.2, AG *Sanctity of Human Life* (2010, sem bioética) e *Canons of Dort* III/IV, Art. 4.

---

## 2. Módulos implementados

| Módulo | Importações diretas | Conteúdo principal |
|---|---|---|
| [ImagoDeiPostFall.lean (Scripture)](../../TheoLib/Scripture/ImagoDeiPostFall.lean) | `TheoLib.Core.Scripture` | `ImagoDeiPostFallContext`, `Claim` (`PB-ID3`/`PB-ID4`), `scripture`, `BiblicalImagoDeiPostFall` e **R1** |
| [ImagoDeiPostFall.lean (Anthropology)](../../TheoLib/Anthropology/ImagoDeiPostFall.lean) | `TheoLib.Core.Ontology` | `ImagoDeiPostFallModel`, **B1**, **B2** e **R2–R4** |
| [BiblicalImagoDeiPostFall.lean](../../TheoLib/Anthropology/BiblicalImagoDeiPostFall.lean) | Os dois módulos acima | `ImagoDeiPostFallRepresentation` (universos `u` e `v` independentes), **R5** e **R6** |

---

## 3. Fichas dos resultados públicos (R1–R6)

| ID | Teorema | Hipóteses efetivas | Conclusão | Auditoria `#print axioms` | Limite principal |
|---|---|---|---|---|---|
| **R1** | `TheoLib.Scripture.ImagoDeiPostFall.biblical_imago_dei_post_fall_holds` | `C`, `sourceClaim`, `hPremise : BiblicalImagoDeiPostFall C sourceClaim` | `(scripture C).meaning sourceClaim` | `does not depend on any axioms` | Expõe a leitura escolhida (`PB-ID3` ou `PB-ID4`); não prova exegese |
| **R2** | `TheoLib.Anthropology.post_fall_human_remains_creature_without_original_righteousness` | `M`, `hB1`, `p`, `hHuman`, `hPostFall` | `¬ M.hasOriginalRighteousness p ∧ M.remainsCreatedWorkOfGod p` | `does not depend on any axioms` | Aplicação direta de **B1**; **não** deriva **B2** |
| **R3** | `TheoLib.Anthropology.post_fall_human_bears_broad_imago_dei` | `M`, `hB2`, `p`, `hHuman`, `hPostFall` | `M.bearsBroadImageOfGod p` | `does not depend on any axioms` | Aplicação direta de **B2**; **não** deriva **B1** nem ética |
| **R4** | `TheoLib.Anthropology.post_fall_human_bears_broad_image_without_original_righteousness` | `M`, `hB1`, `hB2`, `p`, `hHuman`, `hPostFall` | `M.bearsBroadImageOfGod p ∧ M.remainsCreatedWorkOfGod p ∧ ¬ M.hasOriginalRighteousness p` | `does not depend on any axioms` | Exige **B1** e **B2** explicitamente |
| **R5** | `TheoLib.Anthropology.post_fall_human_bears_broad_imago_dei_of_biblical_premise` | `C`, `sourceClaim`, `M`, `R`, `hSource`, `hReflection`, `hImagePreservation`, `p`, `hHuman`, `hPostFall` | `M.bearsBroadImageOfGod p` | `does not depend on any axioms` | Transporte pontual dependente de testemunha conjunta |
| **R6** | `TheoLib.Anthropology.post_fall_humanity_bears_broad_imago_dei_of_biblical_premise` | `C`, `sourceClaim`, `M`, `R`, `hPremise`, `hReflection`, `hImagePreservation` | `PostFallHumanityBearsBroadImagoDei M` (**B2**) | `does not depend on any axioms` | Não produz **B1** nem normas éticas da Candidata C |

---

## 4. Controles semânticos e fronteiras verificados

### Teste semântico: [tests/ImagoDeiPostFall.lean](../../tests/ImagoDeiPostFall.lean)

Todos os controles construtivos do contrato passaram com **29/29 auditorias `#guard_msgs in #print axioms`** sem dependência de axiomas (6 resultados públicos + 23 teoremas de controle):

1. Proveniência, `postFallImageGenesis96 ≠ postFallLikenessJames39` e **R1** em ambos os identificadores.
2. Modelo positivo não vazio (`cain`, `seth`, `divine`, `unfallen` com `hasOriginalRighteousness = True`) e **R2–R6** aplicados com ambos os identificadores.
3. **Independência mútua B1 × B2:** `b1_holds_without_b2` (preserva a terminologia estrita luterana de *SD* I §11), `b2_holds_without_b1_righteousness` e `b2_holds_without_b1_creature`.
4. Indispensabilidade de `BiblicalImagoDeiPostFall`, `hReflection`, `hImagePreservation` e testemunha conjunta.
5. `HasHumanNature` + `inPostFallScope` sozinho insuficiente (`human_nature_and_scope_insufficient`).
6. Separação de `hasOriginalRighteousness`, `IsDivinePerson` e predicado auxiliar da Candidata C (`separated_from_righteousness_divinity_and_c`).
7. Múltiplas testemunhas válidas sem unicidade global (`non_unique_witnesses_work`).
8. Vacuidade (`empty_vacuous` e `empty_scope_vacuous`).
9. Universos independentes (`Type 1` origem, `Type 2` alvo — `independent_universes`).

### Testes de fronteira de importação

- [ImagoDeiPostFallScriptureImports.lean](../../tests/ImagoDeiPostFallScriptureImports.lean) — confirma isolamento de `Scripture.ImagoDeiPostFall` (sem `Ontology`, `Anthropology`, Candidata A, `Prolegomena`, `TheologyProper`, `Profiles`, `Legacy`).
- [ImagoDeiPostFallLawImports.lean](../../tests/ImagoDeiPostFallLawImports.lean) — confirma isolamento de `Anthropology.ImagoDeiPostFall` (sem `Scripture.ImagoDeiPostFall`, `ImagoDeiPostFallRepresentation`, Candidata A, `Prolegomena`, `Profiles`, `Legacy`).
- [BiblicalImagoDeiPostFallImports.lean](../../tests/BiblicalImagoDeiPostFallImports.lean) — confirma isolamento de `Anthropology.BiblicalImagoDeiPostFall` (sem Candidata A, `Prolegomena`, `TheologyProper`, `Profiles`, `Legacy`).

---

## 5. Validação executada no WSL

Reaproveitado o symlink `.lake` dedicado `/home/andreas/.cache/theolib-wsl/imago-dei`, via `wsl --cd`:

| Comando | Resultado |
|---|---|
| `lake build --wfail TheoLib.Scripture.ImagoDeiPostFall TheoLib.Anthropology.ImagoDeiPostFall TheoLib.Anthropology.BiblicalImagoDeiPostFall` | `exit 0` — `Build completed successfully (12 jobs).` |
| `lake env lean -DwarningAsError=true tests/ImagoDeiPostFall.lean` | `exit 0` — sem erros, sem avisos; 29 auditorias sem axiomas |
| `lake env lean -DwarningAsError=true tests/ImagoDeiPostFallScriptureImports.lean` | `exit 0` — sem erros, sem avisos |
| `lake env lean -DwarningAsError=true tests/ImagoDeiPostFallLawImports.lean` | `exit 0` — sem erros, sem avisos |
| `lake env lean -DwarningAsError=true tests/BiblicalImagoDeiPostFallImports.lean` | `exit 0` — sem erros, sem avisos |
| `lake build --wfail TheoLib theolib` | `exit 0` — `Build completed successfully (193 jobs).` |

**Limitação registrada:** agregadores compartilhados (`Scripture.lean`, `TheoLib.lean`, `Basic.lean`), `PublicImports`/`BasicImports` e `.github/workflows/` ficam para a integração na `main`.

---

## 6. Próximos passos possíveis

- Commit da **Candidata B** em `recorte/imago-dei` (quando autorizado pelo usuário); **e/ou**
- Avançar para a consolidação da **Candidata C** (dignidade intrínseca e ponte ética via `PB-ID3`/`PB-ID4`, BFM III e AG 2010).
