# *Imago Dei* — criação humana (Candidata A): fichas e validação

Data: 25 de dezembro de 2026.

**Estado:** implementação e validação da **Candidata A** concluídas no worktree isolado `..\TheoLib-imago-dei` (branch `recorte/imago-dei`, base `main` em `bb9e656`), seguindo o [contrato aprovado](../specs/imago-dei-criacao/spec.md) (**Portão 2**). Nenhum arquivo compartilhado (agregadores Lean, `PublicImports`/`BasicImports`, `.github/workflows/`, `docs/plano-longo-prazo.md`, `docs/README.md`, `docs/implementation_plan.md`, `docs/fundamentos/matriz-confessional.md` ou Obsidian) foi alterado. Sem commit, sem push e sem consulta ao GitHub.

---

## 1. Fonte, leitura e contexto aprovados

As conferências documentais, edições, seis pontes confessionais e complementos delimitados (incluindo o limite registrado para a *Homily Concerning the Nativity*) são reaproveitados da [revisão](revisao-imago-dei.md) e da [consolidação aprovada](consolidacao-imago-dei-criacao.md) (**Portão 1** em 25/12/2026):

- **Formulação mínima:** *"Na criação, Deus fez o ser humano — homem e mulher — à sua própria imagem e semelhança."*
- **Localizador bíblico:** `PB-ID1` — Gênesis 1:26–28 (em contexto de 1:26–31), NAA © 2017 Sociedade Bíblica do Brasil (YouVersion/Bible.com), cadastrado como `Claim.createdInImageGenesis12628`.
- **Atenção ao cadastro:** `scripture C : ScriptureModel` (em `Type 0`) registra `affirmed` como proveniência cadastral (`True`), mas mantém o **significado** como a implicação não trivial `∀ s : C.Subject, C.isCreatedHuman s → C.bearsCreatedImageOfGod s`.

---

## 2. Módulos implementados

| Módulo | Importações diretas | Conteúdo principal |
|---|---|---|
| [ImagoDeiCreation.lean (Scripture)](../../TheoLib/Scripture/ImagoDeiCreation.lean) | `TheoLib.Core.Scripture` | `ImagoDeiCreationContext`, `Claim.createdInImageGenesis12628`, `scripture`, `BiblicalImagoDeiCreation` e **R1** |
| [ImagoDeiCreation.lean (Anthropology)](../../TheoLib/Anthropology/ImagoDeiCreation.lean) | `TheoLib.Core.Ontology` | `ImagoDeiCreationModel`, `CreatedHumanityBearsImagoDei` e **R2** |
| [BiblicalImagoDeiCreation.lean](../../TheoLib/Anthropology/BiblicalImagoDeiCreation.lean) | Os dois módulos acima | `ImagoDeiCreationRepresentation` (universos independentes `u` e `v`), **R3** e **R4** |

---

## 3. Fichas dos resultados públicos (R1–R4)

| ID | Teorema | Hipóteses efetivas | Conclusão | Auditoria `#print axioms` | Limite principal |
|---|---|---|---|---|---|
| **R1** | `TheoLib.Scripture.ImagoDeiCreation.biblical_imago_dei_creation_holds` | `C : ImagoDeiCreationContext.{u}`, `sourceClaim : Claim`, `hPremise : BiblicalImagoDeiCreation C sourceClaim` | `(scripture C).meaning sourceClaim` | `does not depend on any axioms` | Expõe a leitura assumida; não prova exegese nem fornece existência de sujeitos |
| **R2** | `TheoLib.Anthropology.created_human_bears_imago_dei` | `M : ImagoDeiCreationModel.{u} O`, `hLaw : CreatedHumanityBearsImagoDei M`, `p : O.Person`, `hHuman : O.HasHumanNature p`, `hCreated : M.inCreationalScope p` | `M.bearsCreatedImageOfGod p` | `does not depend on any axioms` | Aplicação direta da lei alvo; não deriva natureza humana, escopo criacional, estado pós-queda ou norma ética |
| **R3** | `TheoLib.Anthropology.created_human_bears_imago_dei_of_biblical_premise` | `C`, `sourceClaim`, `M`, `R`, `hSource`, `hReflection` (testemunha conjunta), `hImagePreservation`, `p`, `hHuman`, `hCreated` | `M.bearsCreatedImageOfGod p` | `does not depend on any axioms` | Transporte pontual dependente da premissa `PB-ID1` e da testemunha conjunta; não pressupõe unicidade global da representação |
| **R4** | `TheoLib.Anthropology.created_humanity_bears_imago_dei_of_biblical_premise` | `C`, `sourceClaim`, `M`, `R`, `hPremise : BiblicalImagoDeiCreation C sourceClaim`, `hReflection`, `hImagePreservation` | `CreatedHumanityBearsImagoDei M` | `does not depend on any axioms` | Constrói a lei alvo no escopo criacional de `M`; não decide permanência pós-queda (B), dignidade/ética (C), 1Co 11:7 nem imagem cristológica eterna |

---

## 4. Controles semânticos e fronteiras verificados

### Teste semântico: [tests/ImagoDeiCreation.lean](../../tests/ImagoDeiCreation.lean)

Os 12 controles previstos no contrato foram implementados construtivamente (sem `axiom`, `sorry` ou axiomas clássicos):

1. **Proveniência e R1:** `provenance_affirmed`, `source_premise`, `r1_exposed`.
2. **Modelo positivo não vazio:** `adam` e `eve` (duas pessoas humanas distintas no escopo criacional), `divine` (pessoa divina não humana) e `unscoped` (humana fora do escopo criacional); `r2_adam`, `r3_adam`, `r3_eve`, `r4_law`, `positive_distinctness`.
3. **Premissa bíblica indispensável:** `attributed_without_premise` (atribuição cadastral verdadeira, mas `BiblicalImagoDeiCreation` e `CreatedHumanityBearsImagoDei` refutadas).
4. **Reflexão indispensável:** `reflection_indispensable`.
5. **Preservação de imagem indispensável:** `preservation_indispensable`.
6. **Mesma testemunha conjunta indispensável:** `joint_witness_indispensable`.
7. **`HasHumanNature` sozinho insuficiente:** `human_nature_alone_insufficient`.
8. **Distinção cristológica / divina:** `divine_distinction` (`IsDivinePerson` não acarreta `bearsCreatedImageOfGod` e vice-versa).
9. **Separação de B e C:** `separated_from_b_and_c` (predicados auxiliares independentes de retidão original pós-queda e dignidade ética permanecem falsos).
10. **Correspondência sem unicidade global:** `non_unique_witnesses_work` (múltiplas testemunhas válidas para `adam`).
11. **Vacuidade:** `empty_vacuous_and_no_existence` (`PEmpty`) e `empty_scope_vacuous` (`inCreationalScope` sempre falso).
12. **Universos independentes:** `independent_universes` (origem em `Type 1`, alvo em `Type 2`).

**Nota de implementação:** a primeira execução acusou `[propext, Classical.choice]` nos teoremas de teste por causa de um padrão curinga `| _, _ => False` em `hasTargetNature` e de `simp` em `independent_universes`; substituindo o curinga por ramos explícitos e eliminando `simp`, todas as **22 auditorias `#guard_msgs in #print axioms`** (4 resultados públicos + 18 teoremas de controle) passaram com `does not depend on any axioms`.

### Testes de fronteira de importação

- [ImagoDeiCreationScriptureImports.lean](../../tests/ImagoDeiCreationScriptureImports.lean) — importa só `TheoLib.Scripture.ImagoDeiCreation`; confirma ausência de `Ontology`, `Anthropology`, `Prolegomena`, `TheologyProper`, `Profiles` e `Legacy`.
- [ImagoDeiCreationLawImports.lean](../../tests/ImagoDeiCreationLawImports.lean) — importa só `TheoLib.Anthropology.ImagoDeiCreation`; confirma ausência de `Scripture.ImagoDeiCreation`, `ImagoDeiCreationRepresentation`, `Prolegomena`, `Profiles` e `Legacy`.
- [BiblicalImagoDeiCreationImports.lean](../../tests/BiblicalImagoDeiCreationImports.lean) — importa só `TheoLib.Anthropology.BiblicalImagoDeiCreation`; confirma ausência de `Prolegomena`, `TheologyProper`, `Profiles` e `Legacy`.

---

## 5. Validação executada no WSL

Ambiente isolado conforme `AGENTS.md`: symlink `.lake` dedicado em `/home/andreas/.cache/theolib-wsl/imago-dei` (cópia do cache Linux existente). Todos os comandos executados em `c:\Users\andre\Repositórios Git\TheoLib-imago-dei` via `wsl --cd`:

| Comando | Resultado |
|---|---|
| `lake build --wfail TheoLib.Scripture.ImagoDeiCreation TheoLib.Anthropology.ImagoDeiCreation TheoLib.Anthropology.BiblicalImagoDeiCreation` | `exit 0` — `Build completed successfully (12 jobs).` (nota: após ajustar `scripture` de `ScriptureModel.{u}` para `ScriptureModel` para corresponder a `Claim : Type`) |
| `lake env lean -DwarningAsError=true tests/ImagoDeiCreation.lean` | `exit 0` — sem erros, sem avisos; 22 auditorias sem axiomas |
| `lake env lean -DwarningAsError=true tests/ImagoDeiCreationScriptureImports.lean` | `exit 0` — sem erros, sem avisos |
| `lake env lean -DwarningAsError=true tests/ImagoDeiCreationLawImports.lean` | `exit 0` — sem erros, sem avisos |
| `lake env lean -DwarningAsError=true tests/BiblicalImagoDeiCreationImports.lean` | `exit 0` — sem erros, sem avisos |
| `lake build --wfail TheoLib theolib` | `exit 0` — `Build completed successfully (187 jobs).` |

**Limitação registrada:** os agregadores compartilhados (`TheoLib/Scripture.lean`, `TheoLib.lean`, `TheoLib/Basic.lean`), `tests/PublicImports.lean`, `tests/BasicImports.lean` e `.github/workflows/` não foram atualizados nesta fase paralela; portanto, os testes existentes de `PublicImports`/`BasicImports` e a CI ainda não exercitam os novos módulos até a integração na `main`.

---

## 6. Próximos passos possíveis

- Iniciar a revisão/consolidação da **Candidata B** (permanência pós-queda distinta da justiça original perdida — `PB-ID2`–`PB-ID4`), **ou**
- Preparar a integração da **Candidata A** na `main` (quando autorizado pelo usuário: commit, rebase/merge, atualização dos agregadores/CI/documentos compartilhados e Obsidian).
