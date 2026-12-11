# Contrato aprovado: suficiência do conteúdo necessário à salvação

Data: 10 de dezembro de 2026.

**Estado:** contrato detalhado aprovado pelo usuário, implementado e validado localmente em 10/12/2026, mantendo a EUB somente em cotejo documental neste incremento. As [fichas dos resultados](suficiencia-conteudo-salvacao-resultados.md) registram o build de 84 tarefas, os quatorze arquivos de testes, as vinte e cinco auditorias novas e a demonstração. Não houve consulta ao GitHub.

Este trabalho integra a sexta etapa do [plano](../../plano-longo-prazo.md#6-desenvolver-o-conteúdo-teológico-dos-módulos-atuais), após os [perfis de limites à imposição salvífica](limites-imposicao-salvacao-resultados.md). A [revisão documental da suficiência](revisao-suficiencia-escrituras.md) distingue S1, S2 e S3. A aprovação do recorte não promove S1 a consenso das seis famílias.

## 1. Objetivo e limites

Representar a afirmação positiva de que **todo ensinamento necessário à salvação encontra fundamento nas Escrituras**, com sentido e domínio explicitados. A representação será uma premissa fornecida para um contexto interpretado, não uma prova da suficiência da Bíblia real a partir de pressupostos neutros.

O novo registro será independente da proibição de impor conteúdos como necessários. Não alterará a API de imposição existente nem exigirá acrescentar essa nova premissa para usar os perfis anteriores.

O incremento aprovado tem dois registros documentais: Artigos anglicanos VI e Artigos metodistas V. A EUB permanece em cotejo documental, com a decisão específica descrita na seção 3. Não são ampliados os perfis de batismo ou os contratos de C1, autoria e veracidade.

Mantêm-se os [fundamentos](../../fundamentos/fundamentos.md): biblioteca pública, manutenção pelo usuário, código e comentários em inglês, documentação em português, versões fixadas e validação pelo WSL. Não há novos serviços, dados pessoais, dependências ou requisitos de escala. Não se formalizarão neste recorte clareza, cânon, artigos de fé em geral ou suficiência ampla para fé e prática.

## 2. Fontes e interpretação dos Artigos

As três fontes foram reconferidas diretamente em 10/12/2026 para este desenho. As sínteses abaixo são paráfrases de trabalho.

| Documento e edição | Localizador e apoio | Passagem interpretativa proposta |
|---|---|---|
| [Trinta e Nove Artigos, Book of Common Prayer, publicação Church of England][A] | VI afirma que a Escritura contém o necessário à salvação e relaciona a restrição de exigências ao que nela se lê ou por ela pode ser provado | Representar a disponibilidade do conteúdo necessário por `necessaryForSalvation t → G.supported t`, preservando `G.supported` como leitura ou prova |
| [Artigos de Religião metodistas, UMC, página identificada como Book of Discipline 2020/2024][M] | V reúne a afirmação positiva de suficiência salvífica e a cláusula de leitura/prova | Mesmo formato restrito, com registro documental próprio e dados fornecidos explicitamente |

A passagem de “contém” para o predicado de fundamento é uma escolha formal adicional. Ela não exige citação literal de toda formulação humana, mas tampouco transforma qualquer inferência em prova escriturística. O juízo `provableFromScripture` permanece sujeito à documentação do argumento e de suas premissas.

A partilha do formato entre os dois registros não prova identidade integral dos documentos ou das respectivas tradições. A lei expressa somente a suficiência do conteúdo no recorte escolhido.

## 3. Cotejo da Confissão EUB IV

[EUB IV, na publicação UMC identificada como Book of Discipline 2016][E], relaciona a revelação da Palavra de Deus ao necessário à salvação, recebe a Bíblia pelo Espírito como regra e guia de fé e prática e restringe o ensino do essencial salvífico ao revelado ou estabelecido pela Escritura.

Há apoio positivo ao tema; a linguagem de revelação e estabelecimento deve continuar distinguível de leitura e prova. A aprovação anterior do perfil EUB de imposição não aprova por si uma lei positiva de suficiência, e o registro existente não fornece essa lei automaticamente.

**Encaminhamento aprovado para esta entrega:** manter o cotejo documental e não acrescentar `Eub.SalvationSufficiency`. A inclusão de um registro positivo EUB exigirá revisar a ponte da primeira cláusula para a quantificação de S1 e decidir o papel de cada via de fundamento. Não é uma conclusão de incompatibilidade ou negação de suficiência pela EUB.

A lei genérica será parametrizada por qualquer predicado de fundamento. Sua eventual aplicação a `EubGrounding.supported` só será possível fornecendo a premissa positiva correspondente; isso não autoriza uma conversão automática entre os dois fundamentos nem constitui um perfil EUB aprovado.

## 4. Dados reutilizados e domínio da afirmação

Reutilizar, sem mudança de significado, o vocabulário de [Profiles/Salvation.lean](../../../TheoLib/Profiles/Salvation.lean):

| Elemento existente | Papel neste contrato |
|---|---|
| `C : SalvationTeachingContext` | Domínio dos ensinamentos candidatos interpretados |
| `C.Teaching` | Identificadores sobre os quais a lei quantifica |
| `C.meaning t` | Significado proposicional, separado da suficiência |
| `C.necessaryForSalvation t` | Juízo fornecido de necessidade salvífica |
| `G : ArticlesGrounding C` | Leitura e possibilidade de prova pela Escritura |
| `G.supported t` | `G.readInScripture t ∨ G.provableFromScripture t` |

Não definir necessidade como fundamento, nem fundamento como necessidade, verdade ou imposição. Não transformar campos de dados em conclusões automáticas.

**Limite da quantificação:** o teorema vale para os identificadores de `C`. Cada aplicação deve documentar o que representam e justificar os juízos de necessidade e fundamento. Uma enumeração pequena não demonstra ter catalogado todos os ensinamentos realmente necessários à salvação. A estrutura não comprova a adequação ou exaustividade do modelo perante a fonte.

O registro permite raciocínio condicional também em domínios vazios ou sem conteúdos classificados como necessários. Os controles principais, entretanto, deverão incluir candidatos necessários efetivos. A satisfação por vacuidade será identificada separadamente.

## 5. Premissa genérica de suficiência

`SalvationContentSufficiency C supported : Prop`, no namespace `TheoLib.Profiles.Salvation`, fornece um campo:

`supportsNecessary : ∀ t, C.necessaryForSalvation t → supported t`.

`supported : C.Teaching → Prop` será parâmetro explícito. Nos dois registros dos Artigos, será instanciado por `ArticlesGrounding.supported`.

A lei exige que o necessário possua fundamento; não exige que todo conteúdo fundamentado seja necessário à salvação. Ela não fornece `C.meaning t`, uma obrigação de ensinar, uma proibição de impor, conformidade prática ou salvação de uma pessoa.

Não haverá `axiom`, instância global ou definição que preencha essa premissa para qualquer contexto arbitrário. A interpretação documental motiva fornecer a lei no perfil; a prova de que um modelo a satisfaz deve ser construída ou recebida explicitamente.

## 6. Dois registros documentais independentes

| Registro implementado | Parâmetros | Campo de prova |
|---|---|---|
| `TheoLib.Profiles.Anglican.SalvationSufficiency` | `C`, `G : ArticlesGrounding C` | `sufficiency : SalvationContentSufficiency C G.supported` |
| `TheoLib.Profiles.MethodistArticles.SalvationSufficiency` | `C`, `G : ArticlesGrounding C` | Mesmo tipo de campo, com atribuição aos Artigos metodistas V |

Serão registros novos em `Prop`, ao lado de `SalvationImposition`. Não estender nem modificar os registros existentes: suas construções e assinaturas permanecerão válidas sem fornecer suficiência material.

Os dados de fundamento poderão ser distintos em aplicações dos dois perfis. Não criar uma equivalência global de interpretações ou atribuir dados a partir de um rótulo confessional. A lei genérica compartilhada não é uma premissa do núcleo comum.

## 7. Duas consequências condicionais

| Teorema genérico implementado | Hipóteses explícitas | Conclusão |
|---|---|---|
| `supported_of_necessary_for_salvation` | `C`, `supported`, `hSufficiency : SalvationContentSufficiency C supported`, `t`, `hNecessary : C.necessaryForSalvation t` | `supported t` |
| `not_necessary_for_salvation_of_unsupported` | `C`, `supported`, `hSufficiency`, `t`, `hUnsupported : ¬ supported t` | `¬ C.necessaryForSalvation t` |

O primeiro aplica a lei; o segundo a usa para refutar uma alegação de necessidade. A segunda conclusão será construtiva, sem exigir decidibilidade ou terceiro excluído. Os testes aplicarão ambos aos dois perfis pelo campo `sufficiency`, sem duplicar teoremas genéricos apenas para trocar a atribuição documental.

Uma prova de ausência de fundamento é mais forte que ausência de citação ou de registro. A segunda consequência não poderá ser aplicada apenas porque uma busca falhou ou um candidato não aparece em uma lista de referências.

Os resultados não demonstram que uma pessoa é salva, que leu a Bíblia, que conhece esses ensinamentos ou que os recebeu pela fé. O contexto atual nem sequer contém um domínio de pessoas ou uma relação de salvação; não acrescentar tais conceitos apenas para sugerir conclusões fora do recorte.

## 8. Relação com os limites à imposição

Os dois registros genéricos permanecerão independentes:

| Premissa | Tipo de afirmação | O que não fornece |
|---|---|---|
| `SalvationContentSufficiency C supported` | Necessidade do conteúdo implica fundamento | Uma política de imposição ou obediência a ela |
| `SalvationImpositionLimit C supported N` | Ausência de fundamento implica proibição de imposição salvífica | Classificação material de todos os conteúdos necessários |

Um modelo pode satisfazer uma lei e refutar a outra, e os controles demonstrarão ambas as direções com testemunhas habitadas. Isso delimita dependências do formalismo, não atribui aos documentos reais a rejeição de uma das cláusulas.

Quando ambas as premissas forem fornecidas, um candidato comprovadamente sem fundamento poderá ter duas conclusões distintas: não ser necessário à salvação, pela suficiência, e ter sua imposição vedada, pelo limite normativo. A ausência de imposição efetiva ainda exigirá conformidade, usando o teorema já existente. Não é necessário acrescentar outro teorema público que apenas reúna essas conclusões.

Não se concluirá proibição de impor a partir da mera informação `¬ necessaryForSalvation t`. Tampouco se concluirá fundamento a partir de imposição observada, permissão de impor a partir de fundamento ou verdade do conteúdo a partir de uma das leis.

## 9. Controles previstos

Modelos sintéticos não serão identificados com ensinamentos controvertidos de uma comunidade real. As provas deverão fornecer testemunhas e contramodelos completos; falhas de elaboração não substituirão evidência das distinções.

| Nº | Controle | Evidência exigida |
|---|---|---|
| 1 | Necessidade efetiva | Domínio com candidatos distintos: necessários por leitura e por prova, fundamentado não necessário e comprovadamente sem fundamento. Provar a lei e a presença de candidatos necessários |
| 2 | Dois perfis | Construir separadamente registros anglicano e metodista e aplicar os dois teoremas a ambos |
| 3 | Duas vias de fundamento | Um necessário com só leitura e outro com só prova. A lei não exige que ambas as vias sejam satisfeitas ou que todo necessário seja citação literal |
| 4 | Direção não reversível | Candidato fundamentado e não necessário à salvação, em modelo que satisfaz a lei |
| 5 | Ausência real de fundamento | Provar a negação das duas vias e obter `¬ necessaryForSalvation` pela API proposta |
| 6 | Registro incompleto | Candidato necessário e fundamentado apesar de não constar de um predicado técnico de registros; manter a suficiência e refutar a passagem de ausência de registro a ausência de fundamento |
| 7 | Limite sem suficiência | Modelo habitado com necessário sem fundamento e limite normativo satisfeito. Refutar a premissa de suficiência, preservando a lei de imposição |
| 8 | Suficiência sem limite | Modelo com necessários fundamentados e candidato sem fundamento cuja imposição a política não veda. Provar suficiência e refutar o limite normativo |
| 9 | Uso conjunto | Fornecer suficiência, limite e conformidade compatíveis. Para o candidato sem fundamento, obter separadamente não necessidade, proibição e não imposição pelas APIs correspondentes |
| 10 | Verdade independente | Modelo abstrato com candidato necessário e fundamentado de significado falso, mantendo a lei de suficiência; não atribuir esse caso à Bíblia real |
| 11 | Prática independente | Manter suficiência em um modelo cuja prática impõe como necessário um candidato não necessário; demonstrar que a suficiência não garante conformidade ou comportamento |
| 12 | Vacuidade identificada | Modelo sem candidatos classificados como necessários, em que a lei é satisfeita por vacuidade; contrastar explicitamente com o controle 1 |
| 13 | Sem fornecimento automático | Modelo habitado que refuta os novos registros; nenhum axioma ou instância fornece suficiência, fundamento ou juízos de necessidade por importação |
| 14 | Compatibilidade e regressão | Manter os registros de imposição anteriores sem exigir campos novos, a exposição pública e o isolamento de núcleo/Prolegômenos. Preservar o legado, o exemplo de Efésios e os treze arquivos atuais de testes |
| 15 | Auditoria | Assinaturas e definições inspecionadas, provas completas e asserções de dependências dos dois teoremas e dos controles principais; sem `sorry`, novos axiomas ou instâncias de premissas |

O controle 10 separa o papel formal de `meaning` da classificação de fundamento; não aprova fundamentar interpretações falsas em aplicações reais. O controle 12 não será apresentado como demonstração substantiva de conteúdo suficiente. Não haverá decisão automática sobre a necessidade de ensinamentos reais.

## 10. Organização implementada

- `TheoLib/Profiles/Salvation.lean`: acrescentar o registro genérico e os dois teoremas, preservando todas as declarações existentes.
- `TheoLib/Profiles/Anglican/Salvation.lean`: acrescentar `SalvationSufficiency`, sem mudar `SalvationImposition`.
- `TheoLib/Profiles/MethodistArticles/Salvation.lean`: mesmo incremento documentalmente identificado.
- `TheoLib/Profiles/Eub/Salvation.lean`: preservar a API de imposição existente; nenhum novo registro positivo EUB neste primeiro incremento.
- `tests/SalvationSufficiency.lean`: controles e auditorias; atualizar testes de importação pertinentes.
- Fichas próprias com fonte, interpretação, enunciados, hipóteses, limites e validação executada quando houver implementação.

Os arquivos de perfis já são reexportados por `TheoLib.Profiles`, pela raiz e pela entrada de conveniência. Não se exige novo agregado ou refatoração. O núcleo e Prolegômenos continuam independentes; o exemplo de Efésios mantém importação explícita. Não mudar dependências, toolchain ou demonstração.

Na implementação futura, executar build da biblioteca e do executável com `--wfail`, os quatorze arquivos de testes e o demonstrador no WSL. Acrescentar o teste ao workflow, preservando os filtros de caminhos. Não consultar GitHub ou CI remota; o usuário poderá acompanhar a CI no VS Code após publicação autorizada.

## 11. Decisões e maturidade

| Item | Estado | Razão e limite |
|---|---|---|
| Recorte positivo S1, começando pelos Artigos e cotejando EUB IV | Aprovado e implementado | Desenvolve uma pendência distinta dos limites à imposição |
| Quantificar necessidade sobre candidatos do modelo | Aprovado e implementado | Permite raciocínio condicional sem fingir um catálogo completo da Bíblia real |
| Reutilizar contexto e fundamento dos Artigos | Aprovado e implementado | Evita duplicação e preserva leitura/prova |
| Criar premissa e registros separados dos de imposição | Aprovado e implementado | Evita alterar a API e mantém dependências distinguíveis |
| Dois teoremas genéricos e quinze grupos de controles | Aprovado e implementado | Aplica a premissa e verifica consequências e limites |
| EUB somente em cotejo documental neste incremento | Aprovado pelo usuário | Preserva sua redação e exige decisão própria para uma representação positiva |

**Decisão registrada:** o usuário aprovou a passagem de conteúdo suficiente a fundamento por leitura/prova, o limite do domínio, a independência das leis e o encaminhamento documental da EUB antes da implementação.

O resultado da validação local executada está nas [fichas dos resultados](suficiencia-conteudo-salvacao-resultados.md#validação), separado da aprovação interpretativa e da conferência das fontes. A documentação foi agrupada por assunto, com navegação pelo [índice](../../README.md). A sexta etapa permanece em andamento; suficiência ampla, clareza, cânon e a classificação de S1 como comum às seis famílias continuam pendentes.

[A]: https://www.churchofengland.org/liturgy/book-of-common-prayer/articles-religion
[M]: https://www.umc.org/en/content/articles-of-religion
[E]: https://www.umc.org/en/content/confession-of-faith
