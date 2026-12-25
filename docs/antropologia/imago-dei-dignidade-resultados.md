# *Imago Dei* — dignidade e ponte ética (Candidata C, Opção 1): fichas e validação

Data: 25 de dezembro de 2026.

**Estado:** implementação e validação da **Candidata C** (**Opção 1**: **C1a**, **C1b** e **C2** independentes) concluídas no worktree isolado `..\TheoLib-imago-dei` (branch `recorte/imago-dei`, sobre o commit `4dd2c68` da Candidata B), seguindo o [contrato aprovado](../specs/imago-dei-dignidade/spec.md) (**Portão 2**). Nenhum arquivo das Candidatas A e B nem arquivo compartilhado (agregadores Lean, `PublicImports`/`BasicImports`, `.github/workflows/`, `docs/plano-longo-prazo.md`, `docs/README.md`, `docs/implementation_plan.md`, `docs/fundamentos/matriz-confessional.md` ou Obsidian) foi alterado. Sem commit, sem push e sem consulta ao GitHub.

---

## 1. Fontes, leituras e separação C1a × C1b × C2

Reaproveitam-se a [revisão](revisao-imago-dei.md) e a [consolidação aprovada](consolidacao-imago-dei-dignidade.md) (**Portão 1** em 25/12/2026):

- **C1a (`PB-ID3`, Gênesis 9:6):** *proibição moral do homicídio injusto fundamentada na imagem de Deus* (`unjustKillingProhibitedGenesis96`, excluindo a cláusula penal).
- **C1b (`PB-ID4`, Tiago 3:9):** *proibição moral de amaldiçoar pessoas fundamentada na semelhança de Deus* (`cursingProhibitedJames39`).
- **C2 (dignidade intrínseca / respeito moral):** predicado independente de **C1a** e **C1b**, **não** derivado automaticamente de `PB-ID3` ou `PB-ID4` e **sem** depender da extensão da expiação de BFM III.
- **Complementos delimitados aprovados:** AG *Sanctity of Human Life* (2010, sem bioética), *Large Catechism* V, *WLC* Q. 135–136, *BCP Catechism* (*Duty towards my Neighbour*) e Wesley *Explanatory Notes* em Gn 9:6 e Tg 3:9 (sem colação crítica).

---

## 2. Módulos implementados

| Módulo | Importações diretas | Conteúdo principal |
|---|---|---|
| [ImagoDeiEthics.lean (Scripture)](../../TheoLib/Scripture/ImagoDeiEthics.lean) | `TheoLib.Core.Scripture` | `ImagoDeiEthicsContext`, `Claim` (`PB-ID3`/`PB-ID4` com significados distintos), `scripture`, `BiblicalImagoDeiEthics` e **R1** |
| [ImagoDeiEthics.lean (Anthropology)](../../TheoLib/Anthropology/ImagoDeiEthics.lean) | `TheoLib.Core.Ontology` | `ImagoDeiEthicsModel`, **C1a**, **C1b**, **C2** e **R2–R4** |
| [BiblicalImagoDeiEthics.lean](../../TheoLib/Anthropology/BiblicalImagoDeiEthics.lean) | Os dois módulos acima | `ImagoDeiEthicsRepresentation` (universos `u` e `v` independentes), **R5** e **R6** |

---

## 3. Fichas dos resultados públicos (R1–R6)

| ID | Teorema | Hipóteses efetivas | Conclusão | Auditoria `#print axioms` | Limite principal |
|---|---|---|---|---|---|
| **R1** | `TheoLib.Scripture.ImagoDeiEthics.biblical_imago_dei_ethics_holds` | `C`, `sourceClaim`, `hPremise : BiblicalImagoDeiEthics C sourceClaim` | `(scripture C).meaning sourceClaim` | `does not depend on any axioms` | Expõe a leitura normativa escolhida; `PB-ID3` e `PB-ID4` são **não equivalentes** |
| **R2** | `TheoLib.Anthropology.unjust_killing_prohibited_of_imago_dei` | `M`, `hC1a`, `p`, `hHuman`, `hImage` | `M.unjustKillingProhibited p` | `does not depend on any axioms` | Aplicação direta de **C1a**; não resolve pena capital judicial |
| **R3** | `TheoLib.Anthropology.cursing_prohibited_of_imago_dei` | `M`, `hC1b`, `p`, `hHuman`, `hImage` | `M.cursingProhibited p` | `does not depend on any axioms` | Aplicação direta de **C1b**; não implica **C1a** nem **C2** |
| **R4** | `TheoLib.Anthropology.inherent_dignity_of_imago_dei` | `M`, `hC2`, `p`, `hHuman`, `hImage` | `M.hasInherentDignity p` | `does not depend on any axioms` | Aplicação direta de **C2**; independente da extensão da expiação |
| **R5** | `TheoLib.Anthropology.unjust_killing_prohibition_of_genesis96` | `C`, `M`, `R`, `hPremise` (`PB-ID3`), `hReflection`, `hKillingPreservation` | `ImagoDeiGroundsUnjustKillingProhibition M` (**C1a**) | `does not depend on any axioms` | Ponte explícita sob testemunha conjunta; não deriva **C1b** nem **C2** |
| **R6** | `TheoLib.Anthropology.cursing_prohibition_of_james39` | `C`, `M`, `R`, `hPremise` (`PB-ID4`), `hReflection`, `hCursingPreservation` | `ImagoDeiGroundsCursingProhibition M` (**C1b**) | `does not depend on any axioms` | Ponte explícita sob testemunha conjunta; não deriva **C1a** nem **C2** |

---

## 4. Controles semânticos e fronteiras verificados

### Teste semântico: [tests/ImagoDeiEthics.lean](../../tests/ImagoDeiEthics.lean)

Todos os controles passaram na primeira execução com **32/32 auditorias `#guard_msgs in #print axioms`** sem dependência de axiomas (6 resultados públicos + 26 teoremas de controle):

1. **Proveniência e não-equivalência `PB-ID3` × `PB-ID4`:** `identifiers_distinct`, `pb3_without_pb4`, `pb4_without_pb3`, `r1_gen96`, `r1_jas39`.
2. **Modelo positivo não vazio:** `alice`, `bob`, `divine` e `unflaggedHuman`; **R2–R6** aplicados.
3. **Independência mútua C1a × C1b × C2:** `only_c1a_holds`, `only_c1b_holds`, `only_c2_holds`, `c1ab_without_c2`.
4. **Ontologia sozinha não deriva ética:** `ontology_alone_insufficient`.
5. **Indispensabilidade das pontes e testemunha conjunta:** `premise_indispensable`, `reflection_indispensable`, `preservation_indispensable`, `joint_witness_indispensable`.
6. **Distinção divina e escopo excluído:** `excluded_scope_independent` (pena capital judicial e extensão da expiação).
7. **Não-unicidade, vacuidade e universos independentes:** `non_unique_witnesses_work`, `empty_vacuous`, `empty_image_scope_vacuous`, `independent_universes` (`Type 1` origem, `Type 2` alvo).

### Testes de fronteira de importação

- [ImagoDeiEthicsScriptureImports.lean](../../tests/ImagoDeiEthicsScriptureImports.lean) — sem `Ontology`, `Anthropology`, Candidatas A/B, `Prolegomena`, `TheologyProper`, `Profiles`, `Legacy`.
- [ImagoDeiEthicsLawImports.lean](../../tests/ImagoDeiEthicsLawImports.lean) — sem `Scripture.ImagoDeiEthics`, `ImagoDeiEthicsRepresentation`, Candidatas A/B, `Prolegomena`, `Profiles`, `Legacy`.
- [BiblicalImagoDeiEthicsImports.lean](../../tests/BiblicalImagoDeiEthicsImports.lean) — sem Candidatas A/B, `Prolegomena`, `TheologyProper`, `Profiles`, `Legacy`.

---

## 5. Validação executada no WSL

Reaproveitado o symlink `.lake` dedicado `/home/andreas/.cache/theolib-wsl/imago-dei`, via `wsl --cd`:

| Comando | Resultado |
|---|---|
| `lake build --wfail TheoLib.Scripture.ImagoDeiEthics TheoLib.Anthropology.ImagoDeiEthics TheoLib.Anthropology.BiblicalImagoDeiEthics` | `exit 0` — `Build completed successfully (12 jobs).` |
| `lake env lean -DwarningAsError=true tests/ImagoDeiEthics.lean` | `exit 0` — sem erros, sem avisos; 32 auditorias sem axiomas |
| `lake env lean -DwarningAsError=true tests/ImagoDeiEthicsScriptureImports.lean` | `exit 0` — sem erros, sem avisos |
| `lake env lean -DwarningAsError=true tests/ImagoDeiEthicsLawImports.lean` | `exit 0` — sem erros, sem avisos |
| `lake env lean -DwarningAsError=true tests/BiblicalImagoDeiEthicsImports.lean` | `exit 0` — sem erros, sem avisos |
| `lake build --wfail TheoLib theolib` | `exit 0` — `Build completed successfully (199 jobs).` |

**Limitação registrada:** agregadores compartilhados (`Scripture.lean`, `TheoLib.lean`, `Basic.lean`), `PublicImports`/`BasicImports`, `.github/workflows/`, `docs/plano-longo-prazo.md`, `docs/README.md`, `docs/implementation_plan.md`, `docs/fundamentos/matriz-confessional.md` e Obsidian ficam para a fase de integração na `main`.

---

## 6. Estado consolidado do recorte `recorte/imago-dei`

Com a **Candidata C**, os três incrementos planejados estão concluídos no worktree:

- **Candidata A (criação):** commit `6256517` (22 auditorias sem axiomas).
- **Candidata B (pós-queda — Opção 1: B1 × B2):** commit `4dd2c68` (29 auditorias sem axiomas).
- **Candidata C (dignidade e ponte ética — Opção 1: C1a × C1b × C2):** pronta para commit (32 auditorias sem axiomas).
