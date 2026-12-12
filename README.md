# TheoLib

> **Uma biblioteca de teologia sistemática formalizada em Lean 4.**  
> Teologia sistemática com premissas explícitas, provas verificadas pelo Lean e diferenças confessionais identificadas.

[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://lean-lang.org)
[![Mathlib](https://img.shields.io/badge/Mathlib-v4.36.0-green)](https://github.com/leanprover-community/mathlib4)

---

## Visão Geral

A documentação está organizada por assunto no [índice de docs](docs/README.md); o [plano de longo prazo](docs/plano-longo-prazo.md) acompanha as etapas.

TheoLib tem como objetivo formalizar uma base comum às tradições protestantes, com diferenças confessionais explicitadas, usando teoria de tipos dependentes e prova interativa. A comparação inicial incluirá as famílias luterana, reformada/presbiteriana, anglicana, batista, wesleyana/metodista e pentecostal, a partir de documentos identificados.

A primeira etapa do plano, **definir a identidade e os limites**, foi concluída e aprovada pelo usuário em 10/12/2026. Os [fundamentos](docs/fundamentos/fundamentos.md) e a [matriz confessional inicial](docs/fundamentos/matriz-confessional.md) registram as seis famílias, as fontes, o recorte pentecostal trinitário, o critério de inclusão, as cinco formulações iniciais e as seis regras editoriais aprovados. A [revisão documental](docs/fundamentos/revisao-nucleo-comum.md) apresenta os limites das formulações; sua implementação avança por recortes aprovados, como o primeiro recorte normativo de C1 descrito abaixo. A [conferência direta da fonte nacional pentecostal](docs/fundamentos/conferencia-fonte-pentecostal.md) também foi concluída.

A API atual fornece vocabulário e consequências condicionais sobre modelos explícitos. Os módulos antigos, com axiomas globais e placeholders doutrinários, estão preservados em `TheoLib.Legacy` para revisão posterior.

O [desenho do novo núcleo](docs/arquitetura/nucleo-conceitual.md) foi aprovado. Ele inclui ontologia de pessoas e naturezas, tempo e estados, afirmações escriturísticas interpretadas e contextos com nomes, acessíveis por `import TheoLib.Core`. As entradas `import TheoLib` e `import TheoLib.Basic` agregam também Prolegômenos e os perfis confessionais parciais, sem importar o legado ou fornecer suas premissas automaticamente. A [migração da API](docs/arquitetura/migracao-api.md) documenta as mudanças de caminhos, nomes e significado.

A terceira etapa, reconstruir o núcleo conceitual, foi concluída em 10/12/2026, com validação local no WSL e na [execução nº 6 da CI](https://github.com/andreaspsb/TheoLib/actions/runs/48623943323). Passaram build, oito arquivos de testes e demonstração. O piloto teológico de Prolegômenos será tratado na etapa 4.

A etapa 4 foi concluída em 10/12/2026, com o [piloto de Prolegômenos](docs/prolegomenos/piloto-prolegomenos.md) validado no WSL e na [execução nº 8 da CI](https://github.com/andreaspsb/TheoLib/actions/runs/48658679745). O piloto separa atribuição divina e veracidade em duas premissas explícitas. As [fichas dos resultados públicos](docs/prolegomenos/prolegomenos-resultados.md) registram fontes, interpretação, escopo, hipóteses e limites. A classificação confessional das premissas permanece em investigação; sua aprovação para uso condicional não as incorpora ao núcleo comum.

A etapa 5 implementa o [contrato restrito aprovado dos perfis Westminster e BFM 2000](docs/perfis/batismo/perfis-confessionais.md), sobre destinatários do batismo. As [fichas dos resultados](docs/perfis/batismo/perfis-confessionais-resultados.md) documentam os critérios separados, a comparação condicional e seus limites. O novo módulo pode ser importado por `TheoLib.Profiles`; seu uso não seleciona uma confissão global.

A etapa 6 desenvolve conteúdo teológico nos módulos atuais, usando o legado como referência histórica. A [revisão de Escritura e fundamentos](docs/prolegomenos/revisao-escritura-fundamentos.md) registra o que já foi atendido e o que ainda falta formular. O primeiro recorte de [autoridade normativa de C1](docs/prolegomenos/contrato-autoridade-normativa.md) foi aprovado e implementado, com quatro consequências condicionais e quinze controles. As [fichas dos resultados](docs/prolegomenos/autoridade-normativa-resultados.md) distinguem interpretação, norma, conformidade e verdade. Passaram localmente o build de 70 tarefas, os onze arquivos de testes e a demonstração no WSL, sem avisos. A etapa 6 permanece em andamento; o GitHub não foi consultado.

O primeiro exemplo de aplicação a uma passagem real está em `TheoLib.Examples.Ephesians425`, sob importação explícita. O [contrato aprovado de Efésios 4:25](docs/exemplos/contrato-efesios-4-25.md) e suas [fichas](docs/exemplos/efesios-4-25-resultados.md) documentam fonte, interpretação comunitária, premissas e limites. O exemplo distingue dever de falar a verdade, endosso do ensinamento e prática efetiva. Passaram localmente build de 72 tarefas, doze arquivos de testes e demonstração; a CI remota não foi consultada.

O exemplo `TheoLib.Examples.Ephesians289` integra S1, comunicação divina e verdade restrita em Efésios 2:8–9, com necessidade salvífica e fidelidade fornecidas explicitamente. As [fichas](docs/exemplos/efesios-2-8-9-resultados.md) registram os cinco resultados e seus limites; a importação permanece explícita.

A [revisão documental da suficiência](docs/perfis/escritura/revisao-suficiencia-escrituras.md) compara o conteúdo necessário à salvação, os limites à imposição e as formulações amplas de fé e prática. O [recorte de imposição salvífica aprovado](docs/perfis/escritura/contrato-limites-imposicao-salvacao.md) está implementado nos perfis anglicano, dos Artigos metodistas e EUB, com premissas explícitas e [fichas próprias](docs/perfis/escritura/limites-imposicao-salvacao-resultados.md). Passaram no WSL o build de 84 tarefas, treze arquivos de testes e demonstração. Isso não formaliza toda a suficiência ou altera o núcleo comum; a CI remota não foi consultada.

A [suficiência do conteúdo necessário à salvação](docs/perfis/escritura/contrato-suficiencia-conteudo-salvacao.md) está implementada nos perfis dos Artigos anglicanos e metodistas, com premissa própria e dois resultados condicionais, independentes da imposição. As [fichas](docs/perfis/escritura/suficiencia-conteudo-salvacao-resultados.md) registram build de 84 tarefas, quatorze arquivos de testes e demonstração aprovados no WSL. A EUB permanece em cotejo documental para este incremento; S1 não é promovida ao núcleo comum.

O [perfil parcial de clareza de Westminster I.7](docs/perfis/escritura/contrato-clareza-westminster.md) representa compreensão suficiente possível sob condições, com iluminação na situação possível e aquisição efetiva separada. As [fichas](docs/perfis/escritura/clareza-westminster-resultados.md) documentam premissas, limites, resultados e validação local. Isso não acrescenta uma tese de clareza ao núcleo comum das seis famílias.

A estrutura segue três camadas:

1. **Tipos e relações** — representação formal das entidades e dos conceitos teológicos
2. **Premissas** — afirmações assumidas, com interpretação, fonte e escopo confessional explícitos
3. **Teoremas** — consequências das premissas fornecidas, verificadas pelo kernel do Lean

## Estrutura de Módulos

```
TheoLib/
├── Basic.lean              -- Reexporta a API atual
├── Prolegomena.lean        -- Agrega as premissas explícitas de Escritura
├── Prolegomena/
│   ├── Scripture.lean      -- Atribuição divina, veracidade e consequências condicionais
│   ├── Authority.lean      -- Norma, vínculos interpretativos e conformidade explícita
│   ├── Sufficiency.lean    -- Suficiência mínima compartilhada, com premissa explícita
│   ├── Clarity.lean        -- Recepção possível por conteúdo necessário
│   ├── DivineCommunication.lean -- Comunicação divina por testemunha de ensino necessário
│   └── SalvationTruthfulness.lean -- Verdade restrita, com fidelidade interpretativa separada
├── Profiles.lean           -- Agrega os contratos confessionais parciais
├── Profiles/
│   ├── Baptism.lean        -- Fatos fornecidos independentemente dos critérios
│   ├── Canon.lean          -- Reconhecimento, autoridade e leitura independentes
│   ├── Westminster/Canon.lean
│   ├── Anglican/Canon.lean
│   ├── Comparison/CanonUses.lean
│   ├── Westminster/Baptism.lean
│   ├── Westminster/Clarity.lean
│   ├── Bfm2000/Baptism.lean
│   ├── Comparison/BaptismRecipients.lean
│   ├── Comparison/ScriptureClarity.lean
│   ├── Salvation.lean      -- Fundamentos, norma e conformidade separados
│   ├── Clarity.lean        -- Leitores, exposições e situações possíveis
│   ├── Anglican/Salvation.lean
│   ├── MethodistArticles/Salvation.lean
│   └── Eub/Salvation.lean
├── Core.lean               -- Agrega o núcleo
├── Core/
│   ├── Ontology.lean       -- Pessoas, naturezas e relações
│   ├── Temporal.lean       -- Momentos, existência e estados
│   ├── Scripture.lean      -- Afirmação, interpretação e premissa de veracidade
│   └── Contexts.lean       -- Designadores e premissas de distinção e exaustividade
├── Examples/
│   ├── Ephesians425.lean   -- Aplicação interpretativa de C1, com importação explícita
│   └── Ephesians289.lean   -- Exemplo salvífico integrado, sob importação explícita
├── Legacy.lean             -- Entrada histórica, com importação explícita
└── Legacy/                 -- Nove módulos anteriores em TheoLib.Legacy
    ├── Prolegomena/
    ├── TheologyProper/
    ├── Anthropology/
    ├── Christology/
    └── Soteriology/
```

A suficiência mínima compartilhada está disponível por `import TheoLib.Prolegomena`, com premissa explícita e três resultados condicionais. A [documentação dos resultados](docs/prolegomenos/suficiencia-compartilhada-resultados.md) registra fontes, limites e compatibilidade com os nomes anteriores dos perfis.

A clareza mínima compartilhada também está em `TheoLib.Prolegomena`, com testemunhas possíveis por conteúdo e premissa explícita. A [ponte com Westminster](docs/prolegomenos/clareza-compartilhada-resultados.md) exige existência de leitor elegível com meios; compreensão atual e a API dos perfis permanecem separadas.

A comunicação divina mínima compartilhada está em `TheoLib.Prolegomena`, com uma mesma afirmação ligada ao ensino necessário e atribuída à Escritura e a Deus. Os quatro resultados incluem relações condicionais com S1 e A; concluir o significado do ensino exige B e transporte semântico separados. As [fichas](docs/prolegomenos/comunicacao-divina-compartilhada-resultados.md) registram contrato, controles e validação no WSL.

O módulo `Prolegomena.SalvationTruthfulness` acrescenta a veracidade restrita do ensino salvífico comunicado. Ele permite concluir o significado do ensino sob CD e fidelidade explícitas, sem exigir B universal nesse resultado. As [fichas](docs/prolegomenos/verdade-ensino-salvacao-resultados.md) registram os quatro resultados e os contramodelos de suas dependências.

Os perfis parciais de [cânon e usos dos textos](docs/perfis/escritura/canon-usos-resultados.md) distinguem reconhecimento, autoridade doutrinária e permissão de leitura. A comparação entre Westminster e Artigos anglicanos não presume divergência necessária ou um catálogo completo comum.

## Exemplos de Código

### Uma pessoa possui uma natureza classificada como divina

```lean
import TheoLib

example (O : TheoLib.Ontology) (p : O.Person) (n : O.Nature)
    (hRelation : O.hasNature p n) (hClassification : O.isDivineNature n) :
    O.IsDivinePerson p :=
  ⟨n, hRelation, hClassification⟩
```

### Aplicar uma premissa explícita a uma afirmação interpretada

```lean
import TheoLib

example (S : TheoLib.ScriptureModel) (h : TheoLib.ScriptureTruthfulness S)
    (c : S.Claim) (hc : S.affirmed c) : S.meaning c :=
  TheoLib.affirmed_claim_holds S h c hc
```

Esse resultado aplica a hipótese fornecida. Ele não demonstra inspiração, veracidade bíblica ou fidelidade da interpretação formal.

### Consultar material histórico

```lean
import TheoLib.Legacy

#check TheoLib.Legacy.scripture_affirmed_is_true
```

## Dependências

| Dependência | Versão  | Uso |
|-------------|---------|-----|
| Lean 4      | v4.36.0 | Linguagem principal |
| Mathlib4    | v4.36.0 | Dependência disponível para futuras formalizações; os módulos atuais usam apenas Lean |

## Build

No Windows, o ambiente adotado é **Ubuntu no WSL 2**, com Lean e Lake instalados no Linux. Isso permite manter o Smart App Control ativo; a instalação nativa do Lean no Windows apresentou bloqueios de DLLs sem assinatura.

Para abrir este checkout no WSL, execute no PowerShell, ajustando o caminho quando necessário:

```powershell
wsl -d Ubuntu --cd "C:\Users\andre\Repositórios Git\TheoLib"
```

Na primeira configuração do Linux, instale o elan:

```bash
# Install elan on the first setup only
curl https://elan.lean-lang.org/elan-init.sh -sSf | sh
source "$HOME/.elan/env"
```

Para um novo checkout, clone o projeto no Linux ou acesse uma pasta montada do Windows. No checkout existente desta sessão, os comandos de clone não são necessários:

```bash
# For a new checkout only
git clone https://github.com/andreaspsb/TheoLib
cd TheoLib
```

Em novos checkouts mantidos no Windows, o cache pode ficar no Linux. Execute o trecho abaixo no WSL, na raiz do projeto, antes do primeiro build. Ele cria a ligação apenas se `.lake` ainda não existir:

```bash
if [ ! -e .lake ] && [ ! -L .lake ]; then
  mkdir -p "$HOME/.cache/theolib-wsl"
  theolib_cache_dir=$(mktemp -d "$HOME/.cache/theolib-wsl/checkout.XXXXXX")
  ln -s "$theolib_cache_dir" .lake
fi
```

A CI automática em push e pull request executa quando mudam arquivos Lean, arquivos em `tests/`, configuração ou manifesto do Lake, `lean-toolchain` ou o próprio workflow. Alterações apenas no README e em `docs/` não disparam o build. O disparo manual continua disponível.

Para validar a biblioteca, incluindo os módulos legados, as importações e o demonstrador:

```bash
# Use the revisions recorded in lake-manifest.json
export MATHLIB_NO_CACHE_ON_UPDATE=1
lake build --wfail TheoLib theolib
lake env lean -DwarningAsError=true tests/PublicImports.lean
lake env lean -DwarningAsError=true tests/BasicImports.lean
lake env lean -DwarningAsError=true tests/LegacyImports.lean
lake env lean -DwarningAsError=true tests/DemoImports.lean
lake env lean -DwarningAsError=true tests/CoreModels.lean
lake env lean -DwarningAsError=true tests/TemporalModels.lean
lake env lean -DwarningAsError=true tests/ScriptureModels.lean
lake env lean -DwarningAsError=true tests/ContextModels.lean
lake env lean -DwarningAsError=true tests/ProlegomenaModels.lean
lake env lean -DwarningAsError=true tests/ConfessionalProfiles.lean
lake env lean -DwarningAsError=true tests/ScriptureAuthority.lean
lake env lean -DwarningAsError=true tests/Ephesians425.lean
lake env lean -DwarningAsError=true tests/Ephesians289.lean
lake env lean -DwarningAsError=true tests/SalvationImposition.lean
lake env lean -DwarningAsError=true tests/SalvationSufficiency.lean
lake env lean -DwarningAsError=true tests/ScriptureClarity.lean
lake env lean -DwarningAsError=true tests/SharedDivineCommunication.lean
lake env lean -DwarningAsError=true tests/SharedSalvationTruthfulness.lean
./.lake/build/bin/theolib
```

O elan seleciona a versão registrada em `lean-toolchain`; não é necessário configurar uma versão global. `lake build` sozinho mantém a biblioteca como alvo padrão. `lake build --wfail TheoLib` valida apenas a biblioteca, incluindo a raiz, o núcleo e os módulos legados, conforme o glob configurado no Lake. Compilar o legado não o importa na API principal. `import TheoLib.Basic` é uma alternativa de conveniência a `import TheoLib`.

Use `lake update` ao atualizar dependências intencionalmente e versione o `lake-manifest.json` resultante. Lean e Mathlib devem permanecer compatíveis: confira o `lean-toolchain` da tag da Mathlib antes de trocar suas versões.

Neste checkout, `.lake` é uma ligação simbólica, usada pelo WSL, para um cache dedicado em `~/.cache/theolib-wsl/` no sistema de arquivos Linux. Os fontes continuam na pasta original do Windows; apenas dependências e artefatos de build ficam no Linux, para evitar a lentidão de muitos arquivos pequenos em `/mnt/c`. O cache Windows anterior foi preservado localmente em `.lake-windows-v4.29.1`, ignorado pelo Git. Execute os builds deste checkout pelo WSL.

A [estabilização técnica](docs/arquitetura/base-tecnica.md) registra a validação da etapa 2, anterior à migração, inclusive a [execução nº 4 da CI no GitHub](https://github.com/andreaspsb/TheoLib/actions/runs/48608285268). Os comandos e testes atuais estão registrados na [migração](docs/arquitetura/migracao-api.md). Para reconstruir os artefatos do próprio pacote, execute `lake clean TheoLib` antes dos comandos de validação; as dependências são preservadas.

O demonstrador usa a entrada pública e apresenta um modelo artificial com duas pessoas distintas e uma afirmação sintética. Ele fornece separadamente as premissas de atribuição divina e veracidade e demonstra suas consequências pelo piloto. Suas cinco provas são auditadas em `tests/DemoImports.lean`; sua execução não anuncia doutrinas ainda não formalizadas como demonstradas.

O cache completo da Mathlib não é necessário aos fontes atuais. Quando o projeto passar a importar seus módulos, reavalie o uso de `lake exe cache get` e a configuração de cache na CI. A atualização anterior para 4.36.0 também verificou um exemplo isolado com `Mathlib.Logic.OpClass`; isso não equivale a compilar toda a Mathlib.

## Fundação Teológica

A Escritura é a referência teológica fundacional do projeto. A passagem do texto bíblico à proposição formal exige interpretação documentada; o Lean verifica as consequências das premissas adotadas, sem validar automaticamente essa interpretação.

O núcleo comum será delimitado por comparação documental. Westminster permanece uma fonte do perfil reformado/presbiteriano, sem funcionar como norma geral das seis famílias. A recepção de formulações trinitárias e cristológicas, assim como as divergências sacramentais e soteriológicas, será identificada nas fontes de cada perfil.

Consulte os [fundamentos](docs/fundamentos/fundamentos.md), a [matriz de convergências e diferenças](docs/fundamentos/matriz-confessional.md) e o [plano de longo prazo](docs/plano-longo-prazo.md).

## Roteiro (Roadmap)

- [ ] `Soteriology.Sanctification` — santificação, crescimento em graça
- [ ] `Soteriology.Glorification` — glorificação, estado final
- [ ] `Eschatology` — ressurreição, julgamento, vida eterna
- [ ] `Ecclesiology` — doutrina da Igreja, sacramentos
- [ ] `Pneumatology` — doutrina do Espírito Santo
- [ ] Desenvolver conteúdo teológico substantivo nos módulos atuais, com fontes e premissas explícitas, usando o legado como referência histórica
- [ ] Integrar com Mathlib `Order`, `Set`, `Logic` para modelagem mais sofisticada

## Licença

MIT — use livremente para estudo, pesquisa teológica e projetos derivados.
