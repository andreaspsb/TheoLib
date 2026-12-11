# Reconhecimento canônico, autoridade e leitura: resultados e controles

Data: 11 de dezembro de 2026.

**Estado:** contrato aprovado pelo usuário, implementado e validado localmente em 11/12/2026. O [contrato](../../specs/canon-usos-comparados/spec.md) fixa as traduções operacionais parciais; a [revisão das seis famílias](revisao-canon-estatuto-livros.md) conserva as fontes e lacunas. Não houve consulta ao GitHub.

## D1 — Três juízos sobre unidades identificadas

**Declaração:** `TheoLib.Profiles.Canon.TextualStatus TextUnit`, em [Canon.lean](../../../TheoLib/Profiles/Canon.lean).

Os campos `recognizedCanonical`, `doctrinalAuthority` e `edifyingReadingPermitted` são predicados independentes. A autoridade é escriturística para estabelecer doutrina; permissão de leitura não é prática ou compreensão. A identidade de cada unidade e a interpretação dos juízos são fornecidas pela aplicação.

É vocabulário de comparação, sem catálogo global, relações automáticas entre campos ou classificação de títulos. Os modelos podem representar livros e partes por identificadores distintos. Juízos não determinados permanecem como parâmetros sem prova positiva ou negativa; ausência de registro não preenche `False`.

## H1 — Recorte de Westminster I.3

**Declaração:** `TheoLib.Profiles.Westminster.TextualUse`, em [Westminster/Canon.lean](../../../TheoLib/Profiles/Westminster/Canon.lean).

Fonte: Westminster I.3, edição OPC, nos localizadores do contrato. Para a classificação de apócrifo fornecida, o perfil exclui canonicidade e autoridade doutrinária. A permissão de leitura implica a permissão humana ordinária separadamente fornecida.

O limite de uso é uma condição necessária, sem recíproca. A lei não afirma que todo escrito humano deva ser lido, não concede leitura por mera permissão ordinária e não proíbe leitura por silêncio. A interpretação é parcial: não formaliza todas as espécies de uso eclesial ou o argumento sobre inspiração.

| Resultado público em `TheoLib.Profiles.Westminster` | Premissas e consequência |
|---|---|
| `noncanonical_and_without_doctrinal_authority` | Perfil e classificação da unidade; retorna as duas exclusões |
| `reading_requires_ordinary_permission` | Mesmas premissas e permissão de leitura; retorna permissão humana ordinária |
| `reading_not_permitted_of_no_ordinary_permission` | Perfil, classificação e prova de ausência de permissão ordinária; refuta a permissão de leitura |

As provas aplicam as leis fornecidas. O terceiro resultado requer a premissa negativa adicional, não a deduz do silêncio documental.

## H2 — Recorte dos Artigos anglicanos VI

**Declaração:** `TheoLib.Profiles.Anglican.TextualUse`, em [Anglican/Canon.lean](../../../TheoLib/Profiles/Anglican/Canon.lean).

Fonte: Artigos VI, Book of Common Prayer publicado pela Church of England. Para a categoria documental de outros livros, o perfil fornece exclusão de canonicidade e autoridade doutrinária e permissão de leitura edificante.

O contrato aprovou a leitura contextual da distinção entre listas e a representação normativa da prática descrita. Isso não prova ocorrência histórica, frequência ou recepção pessoal da leitura. A categoria não é definida como todo texto não canônico.

`TheoLib.Profiles.Anglican.other_book_status` aplica as três leis para uma unidade cuja classificação foi fornecida. Não estabelece autoridade positiva de livros canônicos por contraposição nem fornece a lista completa dos Artigos.

## T5 — Comparação sobre a mesma unidade

**Declaração:** `TheoLib.Profiles.Comparison.exclusions_and_anglican_reading`, em [Comparison/CanonUses.lean](../../../TheoLib/Profiles/Comparison/CanonUses.lean).

Recebe as duas políticas, seus perfis e provas independentes de classificação da mesma unidade. Retorna as duas exclusões de cada política e a permissão anglicana de leitura. Reutiliza os resultados dos perfis.

Não retorna proibição de leitura Westminster, divergência necessária, equivalência global de categorias ou identidade entre documentos. A identificação da unidade comparada precisa de justificação documental; títulos semelhantes não a estabelecem automaticamente.

## Controles, imports e limites

[CanonUses.lean](../../../tests/CanonUses.lean) contém vinte e sete controles semânticos e trinta e duas auditorias dos controles e dos cinco teoremas públicos. Verifica:

- Regras aplicadas a categorias habitadas e modelos em que os dois perfis autorizam leitura.
- Duas políticas Westminster com as mesmas categorias, exclusões e permissão humana, mas leitura diferente; permissão ordinária positiva sem autorização documental.
- A hipótese negativa adicional necessária para refutar leitura e a separação de permissão, canonicidade e autoridade.
- Campos arbitrários fora das categorias, dados conflitantes que impedem os perfis, categorias distintas e não exaustivas e vacuidade identificada.
- Identificadores distintos para livro e parte com a mesma etiqueta, permissão sem prática ou compreensão e domínio paramétrico em universo genérico.

Esses modelos não classificam livros reais nem representam doutrinas completas dos documentos. A liberdade de um campo não descrito neste recorte não é uma negação de relações afirmadas em outras cláusulas da fonte.

[CanonVocabularyImports.lean](../../../tests/CanonVocabularyImports.lean) importa só o vocabulário e verifica que ele não expõe perfis concretos, comparação ou `ScriptureModel`. Os testes existentes de Core e Prolegômenos verificam isolamento; os de raiz e conveniência verificam exportações. As APIs anteriores foram preservadas.

Os quatro módulos são exportados por `TheoLib.Profiles`. Não há relação nova que produza afirmação escriturística ou verdade a partir de reconhecimento, nem novo axioma, instância teológica padrão ou consenso comum das seis famílias. A CI inclui os dois testes novos e mantém os filtros de caminhos.

**Validação no WSL:** `lake build --wfail TheoLib theolib` concluiu 111 tarefas. Os dezenove arquivos de testes passaram com `-DwarningAsError=true` e a demonstração executou corretamente. Os vinte e sete controles semânticos e as trinta e duas auditorias passaram, todas sem dependência de axiomas. O teste inicial detectou a ausência do módulo de vocabulário antes da implementação. Não há novos axiomas teológicos ou provas incompletas. Sem commit, push ou consulta ao GitHub.
