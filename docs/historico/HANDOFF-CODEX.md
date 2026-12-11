# Handoff do TheoLib para Codex

Atualizado em 2026-12-10, com base no histórico do chat “Usar repositório TheoLib com Lean 4” (10/05/2026).

Este handoff preserva o contexto anterior à migração. Para o estado técnico atual, consulte a [base técnica](../arquitetura/base-tecnica.md) e o [README](../../README.md). As decisões atuais de identidade e escopo estão nos [fundamentos](../fundamentos/fundamentos.md).

## Contexto

TheoLib é uma biblioteca em Lean 4 para formalizar teologia sistemática protestante clássica. A intenção é explicitar premissas como axiomas e derivar delas teoremas verificados pelo kernel do Lean. O projeto ainda está em estágio inicial: parte importante das afirmações doutrinárias está representada por `True` e não por proposições teológicas estruturadas.

## Stack e comandos

- Lean: `leanprover/lean4:v4.29.1` (`lean-toolchain`).
- Mathlib: `v4.29.1` (`lakefile.toml`; dependências travadas em `lake-manifest.json`).
- Build principal: `lake build TheoLib`.
- CI: `.github/workflows/lean_action_ci.yml`, executa `leanprover/lean-action@v1` em push, pull request e execução manual.

O histórico confirma que `lake build TheoLib` passou em 10/05/2026 (`Build completed successfully (12 jobs)`). O build não foi executado nesta sessão; confirme novamente antes de alterar o projeto. Confira também `git status` ao retomar.

## Contexto recuperado do trabalho anterior

- O objetivo original era aprender o repositório e construir o TheoLib como biblioteca de teologia sistemática em Lean 4, não apenas manter os arquivos existentes.
- A arquitetura acordada tem três níveis: tipos ontológicos primitivos, axiomas recebidos como premissas teológicas e teoremas derivados/verificados pelo kernel. Preserve a diferença entre uma premissa axiomatizada e uma prova real.
- A análise de ontologias concluiu que não se deve importar OWL para o núcleo Lean. Vocabulários externos podem servir como referência ou mapeamento; uma exportação limitada de Lean para OWL foi considerada uma possibilidade futura.
- A conversa pesquisou trabalhos próximos e identificou formalizações do argumento ontológico de Gödel por Benzmüller–Paleo em Isabelle/HOL e Coq. A alegação de que TheoLib é pioneiro em teologia sistemática reformada no Lean foi uma conclusão daquela pesquisa, não uma garantia permanente; revalide antes de usá-la como afirmação pública.
- A memória `Memoria/Projetos/TheoLib.md` existe no Obsidian Vault, fora deste repositório. Ela confirma a stack, o build histórico bem-sucedido, os comandos, as lições práticas de Lean e o roadmap descritos abaixo.
- Houve um bloqueio de push ao adicionar o workflow porque o PAT usado não tinha o escopo `workflow`. O histórico registra que, após o usuário atualizar o PAT, o push do workflow foi confirmado como bem-sucedido. Trate isso como histórico, não como situação atual das credenciais ou do Git.

## Lições práticas registradas

- Se `lake` não for reconhecido no PowerShell, adicione `C:\Users\andre\.elan\bin` ao `PATH` da sessão; confirme o ambiente atual antes de reaplicar esse ajuste.
- No Lean usado pelo projeto, os imports precisaram vir antes dos comentários de módulo `/-! ... -/`.
- `deriving Fintype` não estava disponível automaticamente para o inductive simples usado; a contagem pela lista com `.length = 3` e prova `rfl` passou.
- Não use `_` como nome de binder se o termo precisar ser referido no corpo; dê um nome ao parâmetro.
- Durante a implementação original, o Mathlib e suas dependências exigiram download de cache; a primeira configuração pode levar mais tempo que builds seguintes.

Comandos registrados na memória do projeto:

```powershell
$env:PATH = "C:\Users\andre\.elan\bin;$env:PATH"
lake update
lake build TheoLib
lake build theolib
```

`lake update` é necessário na primeira configuração para baixar dependências; `lake build TheoLib` constrói a biblioteca e `lake build theolib` o executável. A memória reporta quatro warnings não bloqueantes de variáveis não utilizadas em axiomas-placeholder.

## Organização

- `TheoLib/Prolegomena/Types.lean`: tipos primitivos, incluindo `God`, `Person`, `Time` e `ScriptureAffirms`.
- `TheoLib/Prolegomena/Scripture.lean`: axiomas sobre autoridade, suficiência e consistência das Escrituras; primeiros teoremas derivados.
- `TheoLib/TheologyProper/Attributes.lean` e `Trinity.lean`: atributos divinos e Trindade.
- `TheoLib/Anthropology/ImageDei.lean` e `Hamartiology.lean`: imagem de Deus e pecado.
- `TheoLib/Christology/Incarnation.lean` e `Atonement.lean`: encarnação e expiação.
- `TheoLib/Soteriology/Justification.lean`: justificação.
- `TheoLib.lean`: imports que formam a biblioteca pública.
- `Main.lean`: executável demonstrativo; `Basic.lean` reexporta a biblioteca.

## Estado técnico e cuidados

- Há axiomas explícitos, coerentes com a proposta de tratar afirmações fundacionais como premissas.
- Muitos axiomas e teoremas ainda têm tipo `True` (ou estruturas triviais). Um teorema que apenas retorna um desses axiomas não é uma derivação substantiva da doutrina; preserve essa distinção ao documentar o que está formalizado.
- Há resultados efetivamente decididos pelo Lean, como a distinção entre os construtores `DivinePerson` e `ForensicStatus`, provada com `by decide`.
- `docs/historico/ontologies-analysis.md` registra a decisão atual de não importar OWL; considera eventual exportação e uso de vocabulários externos como caminhos futuros.
- A busca realizada nos módulos não encontrou `sorry` ou `admit`; ainda assim, valide alterações pelo build do Lean.

## Próximos passos sugeridos

1. Confirmar o estado do worktree e executar `lake build TheoLib`.
2. Escolher um módulo pequeno e substituir placeholders `True` por tipos/proposições que capturem as relações pretendidas.
3. Separar claramente axiomas assumidos de teoremas derivados e manter essa distinção na documentação.
4. Só então expandir o roadmap do `README.md` (por exemplo, santificação, glorificação e escatologia).

## Fontes do contexto

- `README.md`: visão geral, dependências, build e roadmap.
- `lakefile.toml` e `lean-toolchain`: configuração da toolchain.
- `TheoLib.lean`: composição dos módulos.
- `docs/historico/ontologies-analysis.md`: análise sobre ontologias e integração com OWL.
- Chat “Usar repositório TheoLib com Lean 4” (10/05/2026): implementação inicial, decisões de modelagem, validação do build e lições de ambiente.
