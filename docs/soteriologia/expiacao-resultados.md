# Expiação — resultados do primeiro recorte

O usuário aprovou a [formulação e seus limites](revisao-expiacao.md) e depois o [contrato](../specs/expiacao/spec.md), incluindo a leitura conjunta de 1Co 15.3 e Hb 9.26–28. Implementação local na main.

## Evidência e continuidade

O [registro bíblico](../../TheoLib/Scripture/Atonement.lean) distingue atribuição de verdade assumida. O [módulo de Soteriologia](../../TheoLib/Soteriology/Atonement.lean) aplica a identificação pessoal, localiza a morte real na cruz por Jo 19.17–18,30 e interpreta a finalidade mediante Paulo e Hebreus. A confissão resultante dispensa a ressurreição como premissa.

A prova `son_died_on_cross_for_our_sins_and_rose_bodily` usa `atonement_confession_of_scripture` e [`son_died_and_rose_bodily` de C4](../../TheoLib/Christology/Resurrection.lean). A identidade do encarnado com o Filho transporta cruz e finalidade para o sujeito que morreu e ressuscitou corporalmente com continuidade do corpo. A finalidade qualifica a morte no mesmo instante. A prova depende da ponte interpretativa.

## Controles e comparação

Os [modelos](../../tests/Atonement.lean) realizam C4 e a candidata juntos. Foram testadas as retiradas individuais de Paulo, Hebreus, João, estado de morte, localização, interpretação e igualdade pessoal. A finalidade apenas no instante da ressurreição falha para o instante da morte. O controle sem interpretação também fornece esse caso temporal. Os casos históricos usam a testemunha de C4, exceto a retirada da morte, que usa o instante em que o Filho está ressuscitado.

A pergunta do contrato é se o núcleo exige pena, alcance universal ou aplicação individual. Mantendo a mesma confissão, os testes admitem valores opostos de cada parâmetro externo. A conclusão é restrita à liberdade desses parâmetros. As definições confessionais necessárias para comparar perfis completos continuam abertas.

## Validação local no WSL

- Build dirigido dos dois módulos e build integral de TheoLib e theolib com avisos fatais concluídos. Demonstração executada com sucesso.
- Passaram os 76 arquivos de teste com `-DwarningAsError=true`, incluindo a regressão de Ressurreição e os controles de [isolamento bíblico](../../tests/AtonementScriptureImports.lean) e [API de domínio](../../tests/AtonementImports.lean).
- As 20 auditorias novas registraram zero dependências de axiomas nos três resultados públicos e nas 17 provas de teste. Os testes de fronteira usam nomes conhecidos para detectar importações indevidas.
- Agregadores e workflow atualizados. CI remota sem verificação nesta execução.

Recorte encerrado localmente no escopo aprovado.
