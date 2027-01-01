# Orientações de trabalho do TheoLib

## Fluxo econômico, com rigor preservado

Orientação aprovada pelo usuário em 11/12/2026: reduzir trabalho redundante e consumo de contexto, preservando o rigor das fontes, dos contratos e dos testes. Economia não justifica omitir evidência, controles exigidos ou pendências relevantes.

### Retomada e consultas

- Recuperar o estado atual pelo plano e pelo documento do recorte ativo. Consultar o índice para localizar arquivos, sem reler todo o histórico ou toda a documentação.
- Ler apenas os trechos de fontes, contratos e código necessários à tarefa. Usar buscas direcionadas e agrupar leituras independentes; evitar saídas extensas ou repetidas.
- Considerar o checkout e as aprovações registradas no repositório como referência para o estado atual. Distinguir registros históricos de decisões vigentes.

### Economia na implementação Lean

- Antes de escrever provas, conferir no checkout as assinaturas Lean, os argumentos implícitos e as projeções que serão usados.
- Reaproveitar modelos e testemunhas de teste por referência ou extensão. Evitar copiar blocos extensos de recortes anteriores para fazer pequenas adaptações.
- Agrupar verificações dirigidas independentes no WSL. Preservar a validação integral aprovada. Se houver falha, reexecutar os controles afetados pela correção, ampliando o alcance quando uma dependência compartilhada exigir.

### Fontes e interpretação

- Reaproveitar conferências já documentadas, com fonte, edição, localizador, data, interpretação e limites identificáveis. Não apresentar evidência reaproveitada como nova consulta direta.
- Reabrir a fonte quando houver dúvida, inconsistência, mudança relevante, novo localizador, ampliação de alcance ou uma inferência ainda não conferida. Não substituir conferência necessária por lembrança ou síntese sem rastreabilidade.
- Preservar o critério de apoio positivo nas seis famílias para formulações comuns. Silêncio não conta como assentimento ou negação; não escolher uma fonte para representar todo um tema.
- Manter separadas evidência documental, ponte interpretativa, aprovação do usuário e verificação formal. Aprovar uma formulação não aprova automaticamente seu contrato, todas as teses da fonte ou sua aplicação a qualquer modelo.

### Critérios de fechamento dos recortes

Aplicar estes critérios aos próximos recortes do TheoLib em todas as ferramentas, incluindo Codex e Antigravity. Registrar a verificação de cada critério aplicável na ficha `*-resultados.md`.

- **Continuidade entre recortes.** Quando um tema der sequência a outro, exigir antes do fechamento uma prova em Lean que use resultados dos dois recortes para demonstrar a conclusão que os liga. Explicitar as premissas necessárias à passagem de um recorte ao outro.
- **Comparação confessional.** Formular a pergunta comparativa antes de fixar o resultado esperado. Aceitar como resultados igualmente legítimos demonstrar a coexistência dos perfis, identificar a premissa adicional que produz a divergência ou provar a incompatibilidade. Registrar as hipóteses e o alcance da conclusão.

### Agentes auxiliares

- Trabalhar com um único agente por padrão. Não acionar uma segunda leitura de rotina para cada documento.
- Usar agentes auxiliares somente quando autorizados pelas instruções aplicáveis e quando houver benefício concreto, como uma revisão independente de uma questão complexa. Delimitar a pergunta e evitar repetir pesquisas já concluídas.

### Documentação e comunicação

- Concentrar o conteúdo no documento do tema e o estado no plano de longo prazo. Acrescentar o novo documento ao índice quando necessário.
- Atualizar matriz, fundamentos, inventário e demais acompanhamentos apenas quando uma decisão ou mudança de estado os afetar de fato. Preferir referências ao documento principal a repetir a mesma narrativa em vários arquivos.
- Registrar aprovações e alterações de escopo nos documentos pertinentes. Preservar fontes, hipóteses, contratos e fichas exigidos; evitar criar documentos ou subdivisões sem necessidade.
- Relatar o resultado, a evidência relevante e os limites de modo conciso. Detalhes rotineiros, como contagens de links, ficam fora da resposta final, salvo falha relevante ou solicitação do usuário.
- Em transições maiores, manter a continuidade recuperável pelo repositório, sem depender da releitura integral de chats anteriores. Não exigir novo chat a cada incremento.

### Testes e validação

- Executar todos os controles e verificações exigidos pelo contrato aprovado e pelas instruções aplicáveis. Preservar contramodelos significativos, auditorias de axiomas e testes de compatibilidade.
- Após mudanças Lean, executar a validação pertinente no WSL; realizar a regressão integral quando prevista pelo contrato ou necessária ao impacto da mudança. Tratar avisos como erros conforme o padrão do projeto.
- Depois de uma validação bem-sucedida, não repeti-la sem mudança relevante, falha ou incerteza que justifique a repetição. Mudanças exclusivamente documentais não exigem build Lean.
- Conferir links e referências alterados na documentação; ampliar a checagem se uma reorganização ou outro impacto justificar. Não confundir existência de destino com validade teológica ou correção da seção referenciada.
- Registrar o que foi realmente executado e suas limitações. Não reduzir a suíte exigida, inventar resultados ou substituir testes por revisão textual para economizar.

### Operações externas

- Respeitar o escopo autorizado pelo usuário para commit, push e consultas remotas. Quando solicitado “sem consultar o GitHub”, não consultar páginas, APIs ou resultados da CI; push continua permitido quando explicitamente solicitado.

### Trabalho paralelo entre ferramentas

- Ao trabalhar em recortes independentes em paralelo (por exemplo, Codex e Antigravity), isolar cada recorte em `git worktree` e branch próprios (`recorte/<tema>`), evitando escrita concorrente no mesmo checkout. Manter operações de `git` no Windows e builds `lake` no WSL.
- Dar a cada worktree um symlink `.lake` dedicado em `~/.cache/theolib-wsl/` (podendo copiar o cache existente para reaproveitar dependências), sem compartilhar o mesmo diretório `.lake` entre execuções simultâneas do Lean/Lake.
- Na fase documental, restringir cada branch aos arquivos do próprio recorte (`revisao-*`, `consolidacao-*`, `spec.md`, `*-resultados.md`). Integrar à `main` um branch por vez ao alterar arquivos compartilhados (`docs/plano-longo-prazo.md`, `docs/README.md`, `docs/implementation_plan.md`, agregadores Lean e workflow da CI), fazendo rebase na `main` atualizada e revalidação no WSL no segundo branch antes do merge.
- Atualizar a memória externa do projeto (Obsidian) apenas após o merge na `main` ou aprovação de decisão transversal, evitando edições simultâneas.
- Ao concluir um recorte em worktree (implementação, validação no WSL e fichas `*-resultados.md`), sinalizar explicitamente o fechamento do recorte e propor a integração na `main` (rebase, arquivos compartilhados, revalidação e limpeza do worktree) antes de iniciar o próximo tema, só continuando no mesmo branch se o usuário optar por agrupar recortes.
