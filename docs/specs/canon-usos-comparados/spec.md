# Contrato aprovado: reconhecimento canônico, autoridade e leitura

Data: 11 de dezembro de 2026.

**Estado:** contrato formal e escolhas operacionais aprovados pelo usuário em 11/12/2026 e implementados nos perfis de Westminster e dos Artigos anglicanos, com comparação explícita. As [fichas](../../perfis/escritura/canon-usos-resultados.md) registram a validação local: 111 tarefas de build, dezenove arquivos de testes, demonstração e trinta e duas auditorias novas sem dependência de axiomas. A [revisão das seis famílias](../../perfis/escritura/revisao-canon-estatuto-livros.md) conserva as lacunas de catálogo e estatutos. Não acrescenta uma formulação doutrinária ao núcleo comum. O GitHub não foi consultado.

## 1. Objetivo, fontes e limites

Comparar recortes de **Westminster I.3, edição publicada pela OPC**, e **Artigos anglicanos VI, Book of Common Prayer publicado pela Church of England**, separando três juízos: reconhecimento canônico, autoridade escriturística para estabelecer doutrina e permissão de leitura edificante.

O vocabulário é reutilizável; as leis permanecem documentais e parciais. A revisão registra as fontes das seis famílias e suas lacunas. Este contrato começa pelas duas regras explícitas, sem concluir por isso o catálogo ou os estatutos das demais fontes.

| Fonte primária | Conteúdo relevante | Escolha operacional aprovada |
|---|---|---|
| [Westminster I.3][W] | Os chamados apócrifos não pertencem ao cânon, não têm autoridade na Igreja e não são aprovados ou usados em condição superior à de escritos humanos | Excluir canonicidade e autoridade doutrinária no recorte; limitar a permissão de leitura à permissão fornecida para escritos humanos, sem presumir a recíproca |
| [Artigos anglicanos VI][A] | Distinguem livros canônicos de outros livros lidos para exemplo de vida e instrução de costumes, sem os aplicar para estabelecer doutrina | Para a categoria documental de outros livros, excluir canonicidade e autoridade doutrinária e fornecer permissão de leitura edificante |

A exclusão de canonicidade dos “outros livros” na segunda linha é leitura contextual da distinção entre as listas, não uma consequência lógica do nome de um predicado. Representar a prática descrita pelo artigo como permissão é uma tradução normativa restrita: não prova frequência ou ocorrência histórica de leitura.

Em Westminster, a cláusula de uso fornece aqui um **limite necessário**, não uma autorização geral. O desenho não formaliza todas as espécies de uso humano ou eclesial nem o argumento sobre inspiração. Essas escolhas foram aprovadas como representação parcial limitada às três dimensões solicitadas.

Seguir os [fundamentos](../../fundamentos/fundamentos.md): documentação em português, nomes e comentários Lean em inglês, versões fixadas e validação futura pelo WSL. Sem serviço, dados pessoais, dependências novas ou alteração de legado, C1, S1 e CL mínima.

## 2. Unidades e significado dos juízos

Usar um parâmetro `TextUnit : Type u` que represente unidades textuais identificadas. A aplicação documentará se cada identificador representa livro, parte de livro ou outro recorte. Títulos, grafias, posições editoriais e cardinalidades não definem a identidade automaticamente.

Não criar neste incremento um enum global de 66 livros, uma normalização integral de Esdras ou uma regra que propague estatutos entre livro e partes. Para comparar dois documentos sobre a mesma unidade, a aplicação precisa justificar essa identidade antes de fornecer as duas classificações documentais.

Propor `TheoLib.Profiles.Canon.TextualStatus TextUnit` com três campos independentes em `Prop`:

```lean
structure TextualStatus (TextUnit : Type u) where
  recognizedCanonical : TextUnit → Prop
  doctrinalAuthority : TextUnit → Prop
  edifyingReadingPermitted : TextUnit → Prop
```

- `recognizedCanonical t`: a política documental reconhece essa unidade como canônica.
- `doctrinalAuthority t`: a unidade pode ser empregada como autoridade escriturística para estabelecer doutrina. Não é a verdade de toda frase ou uma proibição de uso histórico, ilustrativo ou argumentativo de qualquer outra espécie.
- `edifyingReadingPermitted t`: autorização de leitura para edificação, no recorte de vida e costumes. Não afirma que alguém leu, entendeu ou endossou o conteúdo.

As classificações `apocryphal` e `otherBooks` serão predicados externos, fornecidos separadamente para os documentos. Não defini-los como equivalentes, complementos de canonicidade ou listas exaustivas.

Campos em `Prop` não implementam uma lógica de três valores ou um banco de registros. Um juízo aberto permanece sem prova de sua afirmação ou de sua negação; não se deve preencher `False` por ausência de evidência. Os contramodelos demonstrarão que a lei parcial pode admitir políticas diferentes, sem atribuir automaticamente essas políticas a uma comunidade real.

## 3. Perfil parcial de Westminster

Criar `TheoLib/Profiles/Westminster/Canon.lean`, namespace `TheoLib.Profiles.Westminster`. O registro aprovado é:

```lean
structure TextualUse (TextUnit : Type u)
    (apocryphal : TextUnit → Prop)
    (S : Canon.TextualStatus TextUnit)
    (ordinaryHumanReadingPermitted : TextUnit → Prop) : Prop where
  noncanonical : ∀ t, apocryphal t → ¬ S.recognizedCanonical t
  noDoctrinalAuthority : ∀ t, apocryphal t → ¬ S.doctrinalAuthority t
  readingBound : ∀ t, apocryphal t → S.edifyingReadingPermitted t →
    ordinaryHumanReadingPermitted t
```

O predicado de permissão humana ordinária também é fornecido; não é definido como sempre verdadeiro ou como a própria permissão que se deseja concluir. Ele delimita o uso no modelo, sem decidir sozinho a política eclesial.

Para uma unidade classificada como apócrifa, obter:

1. `noncanonical_and_without_doctrinal_authority`: conjunção das duas exclusões.
2. `reading_requires_ordinary_permission`: se a leitura edificante for permitida, obter a permissão humana ordinária.
3. `reading_not_permitted_of_no_ordinary_permission`: com prova de ausência da permissão ordinária, refutar a permissão de leitura no recorte.

Todos terão parâmetros explícitos de domínio, categoria, política, permissão ordinária, perfil, unidade e classificação, acrescidos das hipóteses próprias do resultado. O terceiro usa contradição direta entre as hipóteses fornecidas, sem novo axioma teológico.

Haver permissão ordinária **não fornece automaticamente** a permissão documental. Sem informação adicional, o perfil tampouco fornece a proibição de leitura. Dois modelos com as mesmas exclusões e a mesma permissão ordinária positiva, mas permissões documentais diferentes, deverão satisfazer este perfil parcial.

## 4. Perfil parcial dos Artigos anglicanos

Criar `TheoLib/Profiles/Anglican/Canon.lean`, namespace `TheoLib.Profiles.Anglican`:

```lean
structure TextualUse (TextUnit : Type u)
    (otherBooks : TextUnit → Prop)
    (S : Canon.TextualStatus TextUnit) : Prop where
  noncanonical : ∀ t, otherBooks t → ¬ S.recognizedCanonical t
  noDoctrinalAuthority : ∀ t, otherBooks t → ¬ S.doctrinalAuthority t
  edifyingReading : ∀ t, otherBooks t → S.edifyingReadingPermitted t
```

`other_book_status` receberá domínio, categoria, política, perfil, unidade e prova de classificação e retornará `¬ canonical ∧ ¬ authority ∧ readingPermitted`, nos campos correspondentes.

Não tratar qualquer texto não canônico como membro de `otherBooks`. A categoria representa a lista identificada no documento; sua classificação por unidade deve ser fundamentada. O registro não afirma que todos os livros canônicos já foram representados nem define sua autoridade positiva por contraposição das exclusões.

O recorte parcial não nega a autoridade dos livros canônicos: apenas não representa aqui essa relação positiva. Contramodelos sobre campos deixados abertos não são descrições integrais da doutrina de um documento.

## 5. Comparação sem divergência fabricada

Criar `TheoLib/Profiles/Comparison/CanonUses.lean`, namespace `TheoLib.Profiles.Comparison`.

`exclusions_and_anglican_reading` receberá, sobre o mesmo `TextUnit`:

- Predicados documentais `apocryphal` e `otherBooks`.
- Políticas `W` e `A`, e a permissão humana ordinária da aplicação Westminster.
- Testemunhos dos dois perfis.
- Uma unidade e provas de pertencimento às duas categorias.

Retornará as duas exclusões em cada política e a permissão anglicana de leitura edificante:

```lean
(¬ W.recognizedCanonical t ∧ ¬ W.doctrinalAuthority t) ∧
(¬ A.recognizedCanonical t ∧ ¬ A.doctrinalAuthority t ∧
  A.edifyingReadingPermitted t)
```

Não concluirá `¬ W.edifyingReadingPermitted t` nem uma diferença necessária entre as permissões. A comparação deve permitir um modelo em que ambas autorizam leitura. Um contramodelo com outra permissão Westminster apenas demonstra subdeterminação deste recorte formal, não uma divergência doutrinária estabelecida pela fonte.

Não concluir equivalência global entre categorias ou entre documentos. A aplicação por unidade exige as duas provas de classificação, não uma conversão automática de nomes.

## 6. Arquivos, imports e compatibilidade

O vocabulário estará em `TheoLib/Profiles/Canon.lean`, namespace `TheoLib.Profiles.Canon`, sem dependência dos perfis concretos. Os três módulos de perfis e comparação importarão esse vocabulário conforme necessário. `TheoLib/Profiles.lean` exportará os quatro arquivos na ordem das dependências.

As raízes e a conveniência continuarão a exportar os perfis. Importar somente Core, Prolegômenos ou o vocabulário de cânon não deverá carregar os dois perfis concretos de usos. Não criar uma lei comum em Prolegômenos: este incremento fornece vocabulário e premissas documentais, não um consenso teológico novo das seis famílias.

Preservar todos os nomes e assinaturas anteriores. Não modificar `ScriptureModel`, as normas de C1, suficiência, clareza ou suas pontes. Em particular, reconhecimento de uma unidade não produz `S.affirmed c`, fundamento de todo ensinamento associado ou verdade de uma interpretação; essas ligações exigiriam outro contrato.

## 7. Critérios de aceite e controles

| Dado / quando | Resultado esperado |
|---|---|
| Unidade identificada nas duas categorias, com perfis fornecidos | O resultado comparativo obtém quatro exclusões e a permissão anglicana, sem proibição de leitura Westminster |
| Um modelo com ambas as permissões de leitura positivas | Os dois perfis podem coexistir; não há divergência necessária |
| Mesmas categorias, exclusões e permissão humana positiva, mas duas políticas Westminster com leituras distintas | Ambas satisfazem o recorte; não se infere autorização a partir da permissão humana nem proibição somente a partir do perfil |
| Categoria Westminster e prova de ausência de permissão humana ordinária | O terceiro teorema refuta a permissão de leitura, distinguindo a hipótese adicional do silêncio documental |
| Unidade com leitura anglicana autorizada e exclusões fornecidas | Leitura não implica canonicidade ou autoridade doutrinária |
| Uma unidade reconhecida como canônica no dado, fora das categorias selecionadas | É representável, sem que o perfil acrescente automaticamente leitura ou autoridade positiva |
| Unidade fora de uma categoria, com três juízos variáveis | O perfil não impõe por exclusão todas as relações para o restante do domínio |
| Classificação documental positiva e reconhecimento canônico ou autoridade contrários às exclusões | Refutar a possibilidade de fornecer o perfil; os dados não produzem testemunho automático |
| Predicados de categorias distintos sobre o mesmo domínio | Não obter equivalência, exaustividade ou classificação em uma categoria a partir da outra |
| Domínio principal com unidade selecionada e outra unidade distinta | Exercitar as regras substantivamente, sem depender de categorias vazias |
| Categorias vazias em um controle separado | Identificar vacuidade; não obter existência de textos apócrifos ou outros livros apenas pelo registro |
| Livro e parte como identificadores distintos | Estatuto de um não se transfere ao outro sem hipótese; título ou posição não criam identidade |
| Permissão de leitura e fato sintético de leitura sempre falso | Não derivar prática, compreensão ou endosso de uma autorização |
| Unidades e leis paramétricas em universo genérico | API não fica restrita a um enum finito ou `Type 0` |
| Importação só do vocabulário; imports Core/Prolegômenos | Perfis concretos de usos indisponíveis; fronteiras verificadas sem substituir contramodelos por erros de nomes |
| Imports da raiz e da conveniência; dezessete testes atuais | Nova API exportada e API anterior preservada, sem ativação de premissas |

Os controles iniciais serão sintéticos. Não classificar um livro real apenas pelo nome de um construtor, uma busca malsucedida ou a ausência de um título no inventário. Nenhum teste deve converter uma política artificial permitida pelo contrato em conclusão sobre a prática histórica de uma igreja.

Auditar os cinco teoremas públicos e os controles novos com `#print axioms`. Não introduzir `axiom`, `sorry`, `sorryAx` ou instâncias teológicas padrão. Justificar qualquer dependência de axiomas lógicos do Lean se surgir, sem confundi-la com as premissas fornecidas como argumentos.

## 8. Execução e resultados

Após aprovação do contrato, criar `tests/CanonUses.lean` com modelos e contramodelos e `tests/CanonVocabularyImports.lean` com importação somente do vocabulário e rejeição de nomes dos perfis concretos. Os testes existentes de Core, Prolegômenos e imports públicos verificarão as respectivas fronteiras e exportações.

Incluir os dois testes na CI preservando os filtros de caminhos. Executar no WSL os dezessete arquivos existentes e os dois novos, build de biblioteca e demonstração com avisos tratados como erros. Publicar fichas com fontes, interpretação parcial, hipóteses, resultados e validação real. Não é necessário acrescentar um caso à demonstração apenas para repetir os controles.

O [plano de implementação](../../implementation_plan.md) detalha a sequência. A validação de conformidade corresponde ao escopo de `$squad-quality`; não houve delegação nesta execução.

**Conclusão:** contrato aprovado e implementado com vocabulário, dois perfis parciais, cinco resultados e controles. Build, dezenove testes e demonstração passaram; os vinte e sete controles semânticos e as trinta e duas auditorias passaram sem dependência de axiomas. APIs anteriores, dependências e legado foram preservados. Sem commit, push ou consulta ao GitHub.

[W]: https://www.opc.org/wcf.html
[A]: https://www.churchofengland.org/liturgy/book-of-common-prayer/articles-religion
