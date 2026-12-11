# Base técnica do TheoLib

Verificação local: 10 de dezembro de 2026.

A segunda etapa estabilizou os alvos existentes no Ubuntu/WSL 2, com Lean e Mathlib fixados em `v4.36.0`. A biblioteca, sua importação de conveniência e o executável passaram nas verificações locais, incluindo uma reconstrução dos artefatos do pacote. O workflow executou os mesmos comandos com sucesso no GitHub em 10/12/2026, no commit `984176d908b0b68975136609fb2ed67d75b30962`.

**Este documento preserva o registro da etapa 2.** A etapa 3 posteriormente migrou a API e a demonstração, acrescentou testes e isolou os módulos antigos em `TheoLib.Legacy`. Para os comandos e resultados atuais, consulte o [README](../../README.md) e a [migração da API](migracao-api.md). A CI citada acima não é uma validação da migração posterior.

## Alvos mantidos na etapa 2

| Alvo ou arquivo | Papel | Validação |
|---|---|---|
| `TheoLib.lean` | Raiz que agrega a API pública | `lake build --wfail TheoLib` |
| `TheoLib/**/*.lean` | Módulos da biblioteca, incluindo os que não forem importados pela raiz | Incluídos por `globs = ["TheoLib.*"]` no mesmo build |
| `TheoLib/Basic.lean` | Reexporta a raiz por meio de `import TheoLib.Basic` | Build da biblioteca e verificação de importação pública |
| `Main.lean` / `theolib` | Executável demonstrativo | Build de `theolib` e execução do binário Linux |
| `tests/PublicImports.lean` | Verifica acesso a declarações públicas por `TheoLib.Basic` | `lake env lean -DwarningAsError=true tests/PublicImports.lean` |

`Basic.lean` estava na raiz do repositório e continha um `import` depois do comentário de módulo. Foi movido para `TheoLib/Basic.lean`, com o import no início. Ele importa `TheoLib`; a raiz não o importa, evitando um ciclo. As importações `TheoLib` e `TheoLib.Basic` expõem a mesma API agregada atualmente.

A verificação de regressão falhou antes da correção porque o módulo público não estava disponível. Depois da correção, passou verificando declarações de Prolegômenos, Trindade e Soteriologia.

## Avisos e limites da intervenção

Os quatro avisos de variáveis não utilizadas foram resolvidos com nomes que explicitam essa condição: `_t`, `_p` e `_q`. Os tipos proposicionais e os placeholders foram preservados para a revisão conceitual da etapa seguinte. Chamadas externas que usem esses parâmetros por nome precisarão observar os novos rótulos.

O build agora falha diante de avisos (`--wfail`); a verificação de importação usa `warningAsError`. Os linters não foram desativados.

A execução do demonstrador verifica que o programa funciona. Suas mensagens não são evidência de que os placeholders atuais representam provas substantivas das doutrinas anunciadas. A modelagem teológica permanece sujeita aos [fundamentos](../fundamentos/fundamentos.md).

## Verificação local realizada na etapa 2

No terminal Ubuntu/WSL, a partir da raiz do checkout:

```bash
lake clean TheoLib
lake build --wfail TheoLib theolib
lake env lean -DwarningAsError=true tests/PublicImports.lean
./.lake/build/bin/theolib
```

`lake clean TheoLib` limpa apenas os artefatos gerados do pacote TheoLib; os artefatos das dependências são preservados. Não é um teste de download de todas as dependências em uma máquina vazia.

Resultados observados:

- Reconstrução da biblioteca e do executável: sucesso, 38 tarefas, sem avisos.
- Importação pública: sucesso, com as três declarações de verificação disponíveis.
- Execução da demonstração: sucesso.

## Windows e caches

O repositório permanece no Windows. A toolchain executada é a do Ubuntu/WSL; neste checkout, `.lake` aponta para um cache no sistema de arquivos Linux. O cache nativo Windows anterior continua preservado em `.lake-windows-v4.29.1`, ignorado pelo Git.

A falha nativa anterior foi associada a bloqueios de DLLs sem assinatura pelo Smart App Control. A configuração WSL foi validada como caminho operacional; esta etapa não alterou as proteções do Windows. As instruções de instalação, uso do checkout e cache estão no [README](../../README.md#build).

## Integração contínua

O workflow em `.github/workflows/lean_action_ci.yml` mantém execução em push, pull request e disparo manual. Na etapa 2, configurava explicitamente:

1. Build da biblioteca completa e do executável, com avisos tratados como erro.
2. Verificação de importação de `TheoLib.Basic`.
3. Execução do demonstrador.

Os inputs de build e cache foram conferidos na [documentação de lean-action][CI]. O download automático do cache completo da Mathlib está desabilitado, pois os módulos atuais não a importam. A dependência continua fixada no manifesto; essa escolha de cache deverá ser reavaliada quando forem usados módulos da Mathlib.

Os comandos passaram localmente e na [execução nº 4 da Lean Action CI](https://github.com/andreaspsb/TheoLib/actions/runs/48608285268), concluída com sucesso no commit `984176d908b0b68975136609fb2ed67d75b30962`. Foram confirmados os passos de build, importação pública e demonstração no runner Ubuntu do GitHub.

## Atualizações futuras

Lean é fixado em `lean-toolchain`; a tag da Mathlib fica em `lakefile.toml` e suas revisões transitivas, em `lake-manifest.json`. Uma atualização deverá conferir a compatibilidade com a tag da Mathlib, regenerar o manifesto intencionalmente e executar as verificações acima antes de ser considerada validada.

A reconstrução posterior dos tipos fundamentais e a separação dos placeholders estão registradas no [desenho do núcleo](nucleo-conceitual.md) e na [migração da API](migracao-api.md).

[CI]: https://github.com/leanprover/lean-action/tree/v1
