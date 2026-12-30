# Antropologia — Perfis comparados de Pecado Original (Opção B: 5 perfis): fichas e validação

**Revisão aprovada dos perfis.** O [contrato revisado](../specs/perfis-pecado-original/spec.md) distingue ingresso em condenação, merecimento e estado presente. O modelo batista admite regenerado moralmente capaz sem condenação atual. O modelo anglicano satisfaz também BFM III. Westminster e o perfil wesleyano coexistem com graça habilitadora anterior à regeneração quando a capacidade assistida difere da natural. Os controles de X.3 cobrem sobrevivência e a falta de cada conclusão exigida para o eleito que morre na infância. As contagens e registros de execução da entrega inicial são históricos.

Data: 25 de dezembro de 2026.

**Estado:** implementação e validação concluídas no worktree isolado `..\TheoLib-pecado-original` (branch `recorte/pecado-original`, sobre o commit local `6381dc8` do núcleo **H1–H3**), seguindo o [contrato aprovado](../specs/perfis-pecado-original/spec.md) (**Portão 2** em 25/12/2026). Nenhum módulo existente (`6381dc8`, `Ontology.lean`, `ImagoDeiPostFall.lean`, `Incarnation.lean`) nem arquivo compartilhado (agregadores Lean, `PublicImports`/`BasicImports`, `.github/workflows/`, `docs/plano-longo-prazo.md`, `docs/README.md`, `docs/implementation_plan.md`, `docs/fundamentos/matriz-confessional.md` ou Obsidian) foi alterado. Sem commit desta frente, sem push e sem consulta ao GitHub. **Recorte completo (`H1–H3` + 5 perfis) pronto para fechamento e integração na `main`.**

---

## 1. Escopo confessional e cuidados anticaricatura preservados

Reaproveitam-se a [revisão comparada](revisao-perfis-pecado-original.md) (**Portão 1**, **Opção B** em 25/12/2026) e o núcleo validado em [pecado-original-resultados.md](pecado-original-resultados.md) (commit `6381dc8`):

- **Westminster (`WCF VI.3–5, IX.3, X.3`):** culpa adâmica imputada, concupiscência como pecado nos regenerados, incapacidade espiritual total nos não regenerados e salvação de *elect infants, dying in infancy* (sem universalismo infantil).
- **Augsburgo (`AC II, AC XVIII`):** concupiscência como *truly sin*, condenação dos não renascidos pelo Batismo e Espírito, e incapacidade espiritual **preservando justiça civil em coisas externas** (`AC XVIII`).
- **39 Artigos (`Art. IX–X`):** combinação singular entre concupiscência com natureza de pecado nos regenerados (`IX`) e graça preveniente habilitando boa vontade (`X`).
- **Wesleyano (`UMC VII–VIII, EUB VII`):** incapacidade sem graça e responsabilidade livre capacitada pela graça preveniente, **preservando a omissão editorial de `UMC VII`** (sem exigir condenação por nascimento nem concupiscência como pecado nos regenerados). `EUB XI` (santificação inteira) permanece fora de escopo.
- **BFM 2000 (`BFM III`):** condenação vinculada à capacidade de ação moral, distinguindo infante incapaz de ação moral do transgressor moralmente capaz.
- **Pentecostal trinitária (`AG 2025 §4`):** silêncio literal nos quatro eixos preservado como questão aberta.

---

## 2. Módulos implementados

| Módulo | Importações diretas | Conteúdo principal |
|---|---|---|
| [OriginalSin.lean (Profiles)](../../TheoLib/Profiles/OriginalSin.lean) | `TheoLib.Anthropology.OriginalSin` | `OriginalSinProfileData` (13 predicados livres), `NonExemptPostFallHuman`, `SharedOriginalSinCore` e **R1** |
| [Westminster/OriginalSin.lean](../../TheoLib/Profiles/Westminster/OriginalSin.lean) | `TheoLib.Profiles.OriginalSin` | `WestminsterOriginalSinProfile`, **R2** e **R3** |
| [Augsburg/OriginalSin.lean](../../TheoLib/Profiles/Augsburg/OriginalSin.lean) | `TheoLib.Profiles.OriginalSin` | `AugsburgOriginalSinProfile` e **R4** |
| [ThirtyNineArticles/OriginalSin.lean](../../TheoLib/Profiles/ThirtyNineArticles/OriginalSin.lean) | `TheoLib.Profiles.OriginalSin` | `ArticlesIXToXProfile` e **R5** |
| [Wesleyan/OriginalSin.lean](../../TheoLib/Profiles/Wesleyan/OriginalSin.lean) | `TheoLib.Profiles.OriginalSin` | `WesleyanOriginalSinProfile` e **R6** |
| [BFM/OriginalSin.lean](../../TheoLib/Profiles/BFM/OriginalSin.lean) | `TheoLib.Profiles.OriginalSin` | `BFMOriginalSinProfile` e **R7** |
| [Comparison/OriginalSin.lean](../../TheoLib/Profiles/Comparison/OriginalSin.lean) | Os 5 módulos de perfil acima | Comparações condicionais **R8–R11** sob testemunhas explícitas |

---

## 3. Fichas dos resultados públicos (`R1`–`R11`)

| ID | Teorema | Conclusão | Auditoria `#print axioms` |
|---|---|---|---|
| **R1** | `TheoLib.Profiles.shared_core_applies_to_non_exempt_post_fall_human` | Aplica **H1–H3** a humano pós-queda não isento | `does not depend on any axioms` |
| **R2** | `TheoLib.Profiles.Westminster.westminster_unregenerate_imputed_and_unable` | `hasImputedAdamicGuilt ∧ hasTotalSpiritualInability ∧ ¬ canWillSpiritualGoodByOwnStrength` | `does not depend on any axioms` |
| **R3** | `TheoLib.Profiles.Westminster.westminster_elect_infant_saved_without_universalism` | `Eleito que morre na infância, com regeneração e salvação por X.3 e culpa imputada por VI.3` (sem universalismo) | `does not depend on any axioms` |
| **R4** | `TheoLib.Profiles.Augsburg.augsburg_unreborn_condemned_yet_retains_civil_righteousness` | `underCondemnation ∧ concupiscenceIsProperlySin ∧ hasTotalSpiritualInability ∧ retainsCivilRighteousness` | `does not depend on any axioms` |
| **R5** | `TheoLib.Profiles.ThirtyNineArticles.anglican_combines_concupiscence_sin_and_prevenient_grace` | `concupiscenceIsProperlySin ∧ canWillSpiritualGood` | `does not depend on any axioms` |
| **R6** | `TheoLib.Profiles.Wesleyan.wesleyan_prevenient_grace_enables_free_will_for_good` | `canWillSpiritualGood ∧ corruptedOrInclinedToSin ∧ needsDivineGrace` | `does not depend on any axioms` |
| **R7** | `TheoLib.Profiles.BFM.bfm_distinguishes_incapable_infant_from_moral_transgressor` | Com `NoInfantCondemnationBeforeCapacity`, `¬ underCondemnation inf ∧ entersCondemnationAtMoralOnset adult` | `does not depend on any axioms` |
| **R8** | `TheoLib.Profiles.Comparison.westminster_and_wesleyan_incompatible_on_unregenerate_prevenient_grace` | Com `GraceAbilityImpliesNaturalAbility`, `¬ (Westminster ∧ Wesleyan)` sob testemunha não regenerada com graça preveniente | `does not depend on any axioms` |
| **R9** | `TheoLib.Profiles.Comparison.augsburg_and_bfm_incompatible_on_unreborn_incapable_infant` | Com `NoInfantCondemnationBeforeCapacity`, `¬ (Augsburg ∧ BFM)` sob infante não renascido incapaz de ação moral | `does not depend on any axioms` |
| **R10** | `TheoLib.Profiles.Comparison.anglican_and_bfm_distinguish_desert_from_status` | Merecimento compatível com ausência de condenação atual sob a premissa adicional sobre infantes | `does not depend on any axioms` |
| **R11** | `TheoLib.Profiles.Comparison.westminster_and_anglican_incompatible_on_unregenerate_prevenient_grace` | Com `GraceAbilityImpliesNaturalAbility`, `¬ (Westminster ∧ ArticlesIXToX)` sob testemunha não regenerada com graça preveniente | `does not depend on any axioms` |

---

## 4. Controles semânticos e fronteira verificados

- **[tests/OriginalSinProfiles.lean](../../tests/OriginalSinProfiles.lean):** todos os 10 grupos exigidos pelo contrato passaram com **30/30 auditorias `#guard_msgs in #print axioms`** sem dependência de axiomas (11 resultados públicos + 19 teoremas de controle):
  1. Compatibilidade individual dos 5 perfis com `SharedOriginalSinCore` + `IncarnationConfession`/`isSinless` (**R1–R7**);
  2. Comparações **R8–R11** com premissas explícitas e coexistência em R10;
  3. Indispensabilidade das testemunhas (`all_five_coexist_without_diverging_witnesses`);
  4. Omissão editorial em `UMC VII` (`wesleyan_editorial_omission_rejects_concupiscence_profiles`);
  5. Justiça civil preservada em `AC XVIII` (`augsburg_ac18_civil_righteousness_preserved`);
  6. Infante eleito salvo sem universalismo em `WCF X.3` (`westminster_wcf_x3_no_universalism`);
  7. Silêncio aberto de `AG 2025 §4` (`ag_section4_open_silence_compatible_with_all`);
  8. Exceção cristológica explícita nos 5 perfis (`christ_exempt_in_all_profiles`);
  9. Universo independente (`Type 1` — `universe_u1_wesleyan`);
  10. 30/30 auditorias `does not depend on any axioms`.
- **[tests/OriginalSinProfilesImports.lean](../../tests/OriginalSinProfilesImports.lean):** verifica símbolos públicos dos 7 módulos e ausência de `TheologyProper`, `Prolegomena`, `BaptismContext`, `Canon` e `Legacy`.

---

## 5. Validação executada no WSL

Reaproveitado o symlink `.lake -> /home/andreas/.cache/theolib-wsl/pecado-original`:

| Comando | Resultado |
|---|---|
| `lake build --wfail` dos 7 novos módulos `TheoLib.Profiles.*OriginalSin` | `exit 0` — `Build completed successfully (20 jobs).` |
| `lake env lean -DwarningAsError=true tests/OriginalSinProfiles.lean` | `exit 0` — sem avisos; 30/30 auditorias sem axiomas |
| `lake env lean -DwarningAsError=true tests/OriginalSinProfilesImports.lean` | `exit 0` — sem avisos |
| `lake build --wfail TheoLib theolib` | `exit 0` — `Build completed successfully (258 jobs).` |

---

## 6. Checkpoint de fechamento (`AGENTS.md`) — recorte completo

Com o núcleo **H1–H3** (commit local `6381dc8`) e os **5 perfis comparados** (esta entrega), o recorte **`recorte/pecado-original`** está **concluído na fase isolada** (10 módulos Lean novos, 6 arquivos de teste novos, 78 auditorias zero axiomas no total). Antes de iniciar qualquer próximo tema, propõe-se:

1. Commit local dos arquivos da frente de perfis em `recorte/pecado-original`;
2. Rebase sobre a `main` atualizada (verificando coexistência com `TheoLib` e `TheoLib-ascensao-mediacao`);
3. Atualização dos arquivos compartilhados (`TheoLib/Scripture.lean`, `TheoLib/Anthropology.lean`, `TheoLib/Profiles.lean`, `TheoLib.lean`, `TheoLib/Basic.lean`, `PublicImports`/`BasicImports`, `.github/workflows/`, `docs/plano-longo-prazo.md`, `docs/README.md`, `docs/fundamentos/matriz-confessional.md`);
4. Revalidação integral no WSL após rebase/integração;
5. Merge na `main`, limpeza do worktree `..\TheoLib-pecado-original` e atualização da memória no Obsidian.
