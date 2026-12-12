# Orientações de trabalho do TheoLib

## Fluxo econômico, com rigor preservado

Orientação aprovada pelo usuário em 11/12/2026: reduzir trabalho redundante e consumo de contexto, preservando o rigor das fontes, dos contratos e dos testes. Economia não justifica omitir evidência, controles exigidos ou pendências relevantes.

### Retomada e consultas

- Recuperar o estado atual pelo plano e pelo documento do recorte ativo. Consultar o índice para localizar arquivos, sem reler todo o histórico ou toda a documentação.
- Ler apenas os trechos de fontes, contratos e código necessários à tarefa. Usar buscas direcionadas e agrupar leituras independentes; evitar saídas extensas ou repetidas.
- Considerar o checkout e as aprovações registradas no repositório como referência para o estado atual. Distinguir registros históricos de decisões vigentes.

### Fontes e interpretação

- Reaproveitar conferências já documentadas, com fonte, edição, localizador, data, interpretação e limites identificáveis. Não apresentar evidência reaproveitada como nova consulta direta.
- Reabrir a fonte quando houver dúvida, inconsistência, mudança relevante, novo localizador, ampliação de alcance ou uma inferência ainda não conferida. Não substituir conferência necessária por lembrança ou síntese sem rastreabilidade.
- Preservar o critério de apoio positivo nas seis famílias para formulações comuns. Silêncio não conta como assentimento ou negação; não escolher uma fonte para representar todo um tema.
- Manter separadas evidência documental, ponte interpretativa, aprovação do usuário e verificação formal. Aprovar uma formulação não aprova automaticamente seu contrato, todas as teses da fonte ou sua aplicação a qualquer modelo.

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
