# TheoLib

> **Uma biblioteca de teologia sistemática formalizada em Lean 4.**  
> Teologia sistemática com premissas explícitas, provas verificadas pelo Lean e diferenças confessionais identificadas.

[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://lean-lang.org)
[![Mathlib](https://img.shields.io/badge/Mathlib-v4.36.0-green)](https://github.com/leanprover-community/mathlib4)

---

## Visão Geral

TheoLib tem como objetivo formalizar uma base comum às tradições protestantes, com diferenças confessionais explicitadas, usando teoria de tipos dependentes e prova interativa. A comparação inicial incluirá as famílias luterana, reformada/presbiteriana, anglicana, batista, wesleyana/metodista e pentecostal, a partir de documentos identificados.

A primeira etapa do plano, **definir a identidade e os limites**, foi concluída e aprovada pelo usuário em 10/12/2026. Os [fundamentos](docs/fundamentos.md) e a [matriz confessional inicial](docs/matriz-confessional.md) registram as seis famílias, as fontes, o recorte pentecostal trinitário, o critério de inclusão, as cinco formulações iniciais e as seis regras editoriais aprovados. A [revisão documental](docs/revisao-nucleo-comum.md) apresenta os limites das formulações; sua modelagem formal ainda não foi implementada. A [conferência direta da fonte nacional pentecostal](docs/conferencia-fonte-pentecostal.md) também foi concluída.

A formalização atual é inicial: muitos axiomas e teoremas usam `True` como placeholder. Suas provas não devem ser interpretadas como demonstrações substantivas das doutrinas indicadas apenas pelos nomes e comentários.

A estrutura segue três camadas:

1. **Tipos e relações** — representação formal das entidades e dos conceitos teológicos
2. **Premissas** — afirmações assumidas, com interpretação, fonte e escopo confessional explícitos
3. **Teoremas** — doutrinas derivadas (`theorem`) verificadas pelo kernel do Lean

## Estrutura de Módulos

```
TheoLib/
├── Basic.lean              -- Importação de conveniência que reexporta TheoLib
├── Prolegomena/
│   ├── Types.lean          -- Tipos primitivos: God, Person, Time, ScriptureAffirms
│   └── Scripture.lean      -- Sola Scriptura: autoridade, suficiência, consistência
├── TheologyProper/
│   ├── Attributes.lean     -- Atributos divinos: onisciência, santidade, imutabilidade, eternidade
│   └── Trinity.lean        -- Trindade: DivinePerson (Father | Son | Spirit), theoremas de distinção
├── Anthropology/
│   ├── ImageDei.lean       -- Imago Dei: dignidade inalienável, igualdade entre pessoas
│   └── Hamartiology.lean   -- Doutrina do pecado: universalidade, pecado original, depravação total
├── Christology/
│   ├── Incarnation.lean    -- União Hipostática: HumanNature, HypostaticUnion, Calcedônia
│   └── Atonement.lean      -- Expiação: substituição penal, propiciação, ressurreição
└── Soteriology/
    └── Justification.lean  -- Justificação: ForensicStatus, sola fide, dupla imputação
```

## Exemplos de Código

### Trindade — distinção de pessoas provada por `decide`

```lean
inductive DivinePerson : Type
  | Father : DivinePerson
  | Son    : DivinePerson
  | Spirit : DivinePerson
  deriving DecidableEq, Repr

theorem father_ne_son : DivinePerson.Father ≠ DivinePerson.Son := by decide
theorem anti_modalism : DivinePerson.Father ≠ DivinePerson.Son := father_ne_son
theorem exactly_three_persons :
    [DivinePerson.Father, DivinePerson.Son, DivinePerson.Spirit].length = 3 := by rfl
```

### Justificação — status forense verificado mecanicamente

```lean
inductive ForensicStatus
  | Condemned : ForensicStatus
  | Justified  : ForensicStatus
  deriving DecidableEq

theorem justified_ne_condemned : ForensicStatus.Justified ≠ ForensicStatus.Condemned := by decide
```

### Axioma bíblico (Sola Scriptura)

```lean
/-- Scripture, as the Word of God, carries divine authority in all that it affirms.
    (2 Tim 3:16-17; 2 Pet 1:20-21) -/
axiom scripture_authority : ∀ (p : Prop), ScriptureAffirms p → TheologicallyTrue p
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

Para validar a biblioteca, todos os seus módulos públicos e o demonstrador:

```bash
# Use the revisions recorded in lake-manifest.json
export MATHLIB_NO_CACHE_ON_UPDATE=1
lake build --wfail TheoLib theolib
lake env lean -DwarningAsError=true tests/PublicImports.lean
./.lake/build/bin/theolib
```

O elan seleciona a versão registrada em `lean-toolchain`; não é necessário configurar uma versão global. `lake build` sozinho mantém a biblioteca como alvo padrão. `lake build --wfail TheoLib` valida apenas a biblioteca, incluindo a raiz e todos os módulos sob `TheoLib`, conforme o glob configurado no Lake. `import TheoLib.Basic` é uma alternativa de conveniência a `import TheoLib`.

Use `lake update` ao atualizar dependências intencionalmente e versione o `lake-manifest.json` resultante. Lean e Mathlib devem permanecer compatíveis: confira o `lean-toolchain` da tag da Mathlib antes de trocar suas versões.

Neste checkout, `.lake` é uma ligação simbólica, usada pelo WSL, para um cache dedicado em `~/.cache/theolib-wsl/` no sistema de arquivos Linux. Os fontes continuam na pasta original do Windows; apenas dependências e artefatos de build ficam no Linux, para evitar a lentidão de muitos arquivos pequenos em `/mnt/c`. O cache Windows anterior foi preservado localmente em `.lake-windows-v4.29.1`, ignorado pelo Git. Execute os builds deste checkout pelo WSL.

A [estabilização técnica](docs/base-tecnica.md) verificou uma reconstrução do pacote, a importação pública e a execução do demonstrador, sem avisos. Para repetir uma reconstrução dos artefatos do próprio projeto, execute `lake clean TheoLib` antes dos comandos de validação. Os mesmos comandos passaram em Ubuntu na [execução nº 4 da CI no GitHub](https://github.com/andreaspsb/TheoLib/actions/runs/48608285268), concluindo a segunda etapa.

O cache completo da Mathlib não é necessário aos fontes atuais. Quando o projeto passar a importar seus módulos, reavalie o uso de `lake exe cache get` e a configuração de cache na CI. A atualização anterior para 4.36.0 também verificou um exemplo isolado com `Mathlib.Logic.OpClass`; isso não equivale a compilar toda a Mathlib.

## Fundação Teológica

A Escritura é a referência teológica fundacional do projeto. A passagem do texto bíblico à proposição formal exige interpretação documentada; o Lean verifica as consequências das premissas adotadas, sem validar automaticamente essa interpretação.

O núcleo comum será delimitado por comparação documental. Westminster permanece uma fonte do perfil reformado/presbiteriano, sem funcionar como norma geral das seis famílias. A recepção de formulações trinitárias e cristológicas, assim como as divergências sacramentais e soteriológicas, será identificada nas fontes de cada perfil.

Consulte os [fundamentos](docs/fundamentos.md), a [matriz de convergências e diferenças](docs/matriz-confessional.md) e o [plano de longo prazo](docs/plano-longo-prazo.md).

## Roteiro (Roadmap)

- [ ] `Soteriology.Sanctification` — santificação, crescimento em graça
- [ ] `Soteriology.Glorification` — glorificação, estado final
- [ ] `Eschatology` — ressurreição, julgamento, vida eterna
- [ ] `Ecclesiology` — doutrina da Igreja, sacramentos
- [ ] `Pneumatology` — doutrina do Espírito Santo
- [ ] Substituir axiomas-placeholder (`True`) por proposições ricas com tipos expressivos
- [ ] Integrar com Mathlib `Order`, `Set`, `Logic` para modelagem mais sofisticada

## Licença

MIT — use livremente para estudo, pesquisa teológica e projetos derivados.
