# Identidade e limites do TheoLib

Data: 10 de dezembro de 2026.

Status: primeira etapa concluída e aprovada pelo usuário em 10/12/2026. Estão aprovados a base comum protestante, as seis famílias, as fontes iniciais, o recorte pentecostal trinitário, o critério de inclusão, C1–C5 e as seis regras editoriais consolidadas. A [conferência direta da fonte pentecostal](conferencia-fonte-pentecostal.md) foi concluída. A aprovação das formulações é documental, sem implementação de novos axiomas Lean.

**Ampliação documental na sexta etapa, em 11/12/2026:** o usuário aprovou S1 mínima — “As Escrituras fornecem o conteúdo de ensino necessário à salvação” — e as pontes interpretativas da [consolidação das seis famílias](../perfis/escritura/consolidacao-suficiencia-seis-familias.md) como compartilhadas no corpus. A aprovação não inclui suficiência ampla, uma lei comum de imposição ou identidade das vias de fundamento. O [contrato formal](../specs/suficiencia-compartilhada/spec.md) também foi aprovado e implementado em Prolegômenos, com compatibilidade para os perfis; as [fichas](../prolegomenos/suficiencia-compartilhada-resultados.md) registram a validação local. O identificador S1 é conservado; C6 continua designando vocabulário de batismo e Ceia.

**Clareza mínima, aprovada em 11/12/2026:** “O ensino das Escrituras necessário à salvação pode ser compreendido suficientemente, sob a ação do Espírito e com meios apropriados de recepção.” O usuário aprovou as pontes da [consolidação](../perfis/escritura/consolidacao-clareza-seis-familias.md) como compartilhadas e admitiu seus seis complementos documentais, com funções e limites preservados na [matriz](matriz-confessional.md). Não se promove por isso toda a regra de Westminster a lei comum. O [contrato formal](../specs/clareza-compartilhada/spec.md) também foi aprovado e implementado, com testemunhas de recepção por conteúdo e ponte explícita de Westminster; as [fichas](../prolegomenos/clareza-compartilhada-resultados.md) acompanham a validação local.

**Comunicação divina mínima, aprovada em 11/12/2026:** “Deus comunica, por meio das Escrituras do Antigo e do Novo Testamento, o ensino necessário à salvação.” O usuário aprovou a formulação, as seis pontes e os usos complementares da [consolidação](../prolegomenos/consolidacao-comunicacao-divina-seis-familias.md) como compartilhados no corpus. O identificador CD mínima não renumera C1–C6, S1 ou clareza mínima. A premissa A universal do piloto e a veracidade B permanecem distintas dessa aprovação restrita. O [contrato formal](../specs/comunicacao-divina-compartilhada/spec.md) recebeu aprovação própria e foi implementado em Prolegômenos, com testemunhas por ensino, B separada e API anterior preservada; as [fichas](../prolegomenos/comunicacao-divina-compartilhada-resultados.md) registram os controles e a validação.

**Limite mínimo à imposição, aprovado em 12/12/2026:** “Não se devem impor exigências religiosas meramente humanas como condições necessárias à salvação.” A aprovação inclui as seis pontes e o complemento de Augsburgo XXVIII da [consolidação](../perfis/escritura/consolidacao-limites-imposicao-seis-familias.md), com o [contrato próprio](../specs/limites-imposicao-compartilhados/spec.md). Classificação documental, proibição normativa e cumprimento permanecem distintos; não se promove a lei ampla dos perfis. As [fichas](../prolegomenos/limites-imposicao-compartilhados-resultados.md) registram a implementação e os controles.

**Dimensão normativa da conduta, aprovada em 12/12/2026:** “As Escrituras do Antigo e do Novo Testamento constituem norma para avaliar a fé e a conduta cristãs.” Formulação complementar, seis pontes e usos delimitados aprovados na [consolidação](../perfis/escritura/consolidacao-suficiencia-fe-vida-pratica.md), incluindo Epítome VI. Não renumera C1–C6 nem reescreve C1 vigente; o [contrato operacional](../specs/autoridade-fe-conduta/spec.md) recebeu aprovação própria para aplicar C1 a juízos de fé e de dever, com controles específicos. A suficiência material foi aprovada em decisão posterior própria, registrada a seguir.

**Suficiência material para fé e vida, aprovada em 12/12/2026:** “As Escrituras fornecem o ensino necessário à fé e à vida cristãs.” A [consolidação](../perfis/escritura/consolidacao-suficiencia-fe-vida-pratica.md#7-formulação-material-aprovada) registra as seis pontes e os usos complementares aprovados, com limites de domínio e vias de fundamento preservados. Não substitui S1 ou C1, não exige prescrição singular de toda circunstância e não incorpora todas as teses das fontes. O [contrato formal](../specs/suficiencia-fe-vida/spec.md) recebeu aprovação própria e foi implementado; resultados e validação nas [fichas](../prolegomenos/suficiencia-fe-vida-resultados.md).

## Propósito e público

O TheoLib é uma biblioteca de teologia sistemática em Lean 4. Seu objetivo é representar conceitos com precisão, explicitar as premissas adotadas e verificar consequências lógicas, permitindo comparar formulações confessionais sem apagar suas diferenças.

O público inicial é o mantenedor do projeto e leitores interessados em teologia e formalização. A documentação deve explicar os resultados mesmo a quem ainda não conhece Lean; o código deve permitir a inspeção técnica das provas.

Uma prova aceita pelo Lean demonstra um enunciado formal sob determinadas premissas. A correspondência desse enunciado com a doutrina descrita depende da modelagem e da interpretação das fontes, que precisam de revisão própria.

## Escopo confessional confirmado

A comparação inicial incluirá seis famílias:

1. Luterana.
2. Reformada/presbiteriana.
3. Anglicana.
4. Batista.
5. Wesleyana/metodista.
6. Pentecostal.

Esses nomes organizam a pesquisa; não identificam seis posições internamente uniformes. Cada perfil deverá indicar o documento e a edição que representa. Documentos diferentes dentro de uma família poderão exigir perfis diferentes.

A [matriz inicial](matriz-confessional.md) registra o corpus de referência aprovado pelo usuário, incluindo o recorte pentecostal trinitário. Esse recorte documental não equivale a uma decisão de representar todas as correntes das seis famílias, nem autoriza classificar os grupos não estudados. O corpus poderá ser ampliado por decisões posteriores; sua aprovação não implica aprovação automática de todas as sínteses e classificações da matriz.

Westminster será uma fonte do perfil reformado/presbiteriano, sem funcionar como norma automática do núcleo compartilhado.

## O que significa base comum

“Comum” significa sustentado no corpus comparado, sob uma formulação identificada. Não significa aceito por todo protestante, nem escolhido por votação entre tradições.

**Critério aprovado pelo usuário em 10/12/2026:** uma afirmação só entra no núcleo comum quando houver apoio positivo nas fontes das seis famílias, significado compatível e ausência de divergência relevante não resolvida. Diferenças ficam nos perfis confessionais; falta de evidência permanece questão aberta. Silêncio não conta como concordância.

Uma proposição será candidata ao núcleo compartilhado quando:

- Seu significado, alcance e eventuais exceções estiverem explícitos.
- Houver apoio positivo em fonte primária identificada para cada uma das seis famílias do corpus.
- As diferenças de vocabulário tiverem sido examinadas, sem equiparar sentidos distintos apenas porque usam a mesma palavra.
- Não houver divergência relevante não resolvida no corpus consultado sobre aquela formulação.
- O resultado não depender de uma premissa específica de um perfil.

Ausência de informação será registrada como questão aberta. Compatibilidade aparente ou silêncio não contarão como apoio positivo. Uma objeção documental relevante suspenderá a classificação como comum até a revisão.

Uma definição compartilhada também não será confundida com concordância doutrinária: podemos definir batismo e fé para formular posições distintas sem pressupor uma única doutrina de eficácia batismal.

## Da fonte à prova

| Elemento | Função | Limite |
|---|---|---|
| Texto bíblico | Identificar passagem, contexto e edição ou tradução utilizada | A referência não produz automaticamente uma proposição Lean |
| Interpretação | Explicar como a passagem sustenta a afirmação teológica | Deve registrar escolhas e leituras alternativas relevantes |
| Documento confessional | Testemunhar uma formulação identificável de uma tradição | Não representa automaticamente todos os membros daquela família |
| Definição formal | Fixar o significado de um conceito no modelo | Não pode incorporar silenciosamente a conclusão que se deseja provar |
| Premissa formal | Declarar o que será assumido, com fonte e escopo | Não é uma conclusão demonstrada pelo sistema |
| Teorema | Demonstrar uma consequência das premissas explicitadas | Seu nome e comentário não podem prometer mais que o enunciado |

A Escritura é a referência teológica fundacional do projeto. A seleção de suas afirmações e sua tradução em premissas formais serão explícitas e revisáveis. Confissões e literatura auxiliar documentam interpretações; não serão tratadas como textos inspirados por decisão do software.

O uso técnico de `axiom` também precisa ser justificado: afirmações demonstráveis pela lógica ou pelas definições existentes não deverão ser acrescentadas como novos axiomas sem necessidade. Premissas de perfis alternativos deverão ser fornecidas explicitamente ao raciocínio, sem reunir posições incompatíveis como axiomas globais.

## Política para divergências e resultados incompletos

O escopo de uma afirmação e sua maturidade serão registrados separadamente. Aprovação documental não é um estado de verificação em Lean; uma prova em um perfil também não se torna automaticamente compartilhada.

| Escopo | Tratamento |
|---|---|
| Vocabulário compartilhado | Definições úteis à comparação, sem pressupor concordância sobre todas as propriedades do conceito; inclui o tratamento editorial aprovado para C6 |
| Núcleo comum | Formulação admitida segundo o critério aprovado, com apoio e limites identificados nas seis famílias |
| Perfil confessional | Formulação com documento, hipóteses e alcance próprios; pode ser compartilhada por alguns perfis sem pertencer ao núcleo das seis famílias |
| Em investigação | Questão com evidência ou interpretação ainda insuficiente para uma classificação; registrar o que falta examinar |

| Maturidade | Significado |
|---|---|
| Em elaboração | Formulação e interpretação ainda em revisão |
| Aprovado documentalmente | Significado e limites aprovados, sem alegar que existe formalização verificada |
| Formalizado | Representação Lean disponível, ainda sem conclusão de todas as verificações necessárias para a alegação pretendida |
| Verificado formalmente | Representação validada e, para teoremas, prova completa aceita pelo Lean; premissas e limitações identificadas |

Declarações de axiomas podem ser aceitas pelo Lean como premissas sem que seu conteúdo tenha sido provado. Essa distinção acompanha qualquer indicação de verificação. A revisão da fidelidade teológica continua necessária em todos os estados.

C1–C5 têm escopo de núcleo comum e maturidade de aprovação documental. A classificação de escopo não estabelece, por si mesma, a verdade ou falsidade teológica de posições alternativas.

Placeholders como `True` serão identificados como incompletos quando não exprimirem a doutrina anunciada. Resultados com esse problema não serão apresentados como demonstrações substantivas daquela doutrina. Os módulos atuais ainda precisam dessa revisão.

## Fontes, citações e interpretações

Cada atribuição doutrinária indicará documento, edição ou versão e localizador de artigo, capítulo, seção ou página. Uma referência bíblica também identificará a edição ou tradução efetivamente utilizada quando o texto ou sua redação fizer parte da argumentação. Não é necessário escolher uma tradução global antes de iniciar o piloto.

Paráfrases serão identificadas como sínteses; citações literais preservarão o texto e indicarão a origem de eventuais traduções próprias. Quando uma conclusão resultar de leitura contextual, como em C4, o percurso interpretativo será registrado, sem apresentá-lo como frase literal da fonte.

Fontes primárias fundamentam atribuições confessionais. Estudos auxiliares podem esclarecer vocabulário e contexto, mas seu uso não elimina a necessidade de localizar a posição no documento representado. Reprodução, edição histórica e publicação nacional terão sua procedência e alcance identificados; uma edição antiga não será apresentada automaticamente como a posição atual de uma instituição.

As sínteses de perfis ainda não submetidas à revisão específica poderão permanecer na matriz como inventário de pesquisa. Sua existência não representa aprovação de todas as afirmações da fonte. A primeira etapa não exige resolver antecipadamente esses desenvolvimentos futuros.

## Critérios de fidelidade e verificação

Cada resultado público deverá permitir localizar:

1. Uma explicação em português, com escopo e maturidade.
2. As fontes, suas edições e os localizadores.
3. A interpretação adotada, seus limites e as alternativas relevantes.
4. O enunciado formal e as definições necessárias, quando disponíveis.
5. As premissas efetivamente utilizadas, incluindo pressupostos lógicos relevantes à prova.
6. A prova, quando aplicável, e os comandos e resultados de validação na toolchain fixada.

Campos ainda não disponíveis serão indicados como pendentes; a documentação não atribuirá a um resultado uma prova ou validação ainda não realizada. Para apresentar um teorema como verificado, sua prova deverá estar completa, sem `sorry` ou `admit`, e a validação correspondente deverá ter sido executada. Avisos relevantes serão registrados com o resultado.

`#print axioms` auxiliará a inspeção das dependências efetivas. Também serão examinadas as definições: uma conclusão pode ter sido assumida na própria definição sem aparecer como axioma adicional.

Compilação bem-sucedida não é prova de consistência global do conjunto de axiomas. Onde for viável, exemplos, modelos e consequências indesejadas ajudarão a avaliar a modelagem. A ausência de uma contradição encontrada não será apresentada como demonstração de consistência.

Provas de distinção entre construtores ou de comprimento de listas serão descritas pelo que efetivamente estabelecem. Não substituirão, sem justificativa adicional, provas sobre pessoas, naturezas ou cardinalidade de um domínio teológico.

## Limites desta etapa

Esta etapa define identidade, critérios e fontes iniciais. Não altera o comportamento dos módulos Lean nem exige resolver toda a teologia sistemática antes do primeiro piloto.

Ficam fora do trabalho inicial: exegese automática, processamento integral do texto bíblico, análise automática de hebraico e grego, prova da inspiração a partir de pressupostos neutros, integração OWL e uma interface web. Novas inclusões precisarão de decisão própria.

O projeto poderá examinar consequências e tensões entre premissas, inclusive contradições que venham a ser demonstradas. A conclusão deverá identificar exatamente quais interpretações e pressupostos estão envolvidos; isso não constitui, por si só, um julgamento total da verdade de uma tradição ou da legitimidade de uma igreja. Afirmações de ineditismo exigiriam pesquisa própria e não integram a entrega inicial.

## Premissas operacionais

O projeto é público e mantido inicialmente pelo usuário. Revisões assistidas por IA deverão ser conferíveis nas fontes; não contarão como revisão externa independente.

A prioridade é correção e clareza. Não há requisito inicial de servidor, disponibilidade contínua, escala de tráfego ou tratamento de dados pessoais. O desempenho deverá permitir o trabalho incremental; metas numéricas só serão definidas se surgir uma necessidade mensurável.

Os builds locais usarão WSL, com versões fixadas de Lean e Mathlib e validação por CI. Documentação será escrita em português; nomes e comentários de código, em inglês, conforme as preferências existentes do projeto.

## Revisões e decisões

| Decisão | Estado | Motivo |
|---|---|---|
| Base comum com diferenças explícitas, em vez de Westminster como norma geral | Confirmada pelo usuário | Preservar a proposta de comparação protestante |
| Incluir as seis famílias listadas | Confirmada pelo usuário | Abrangência escolhida para a comparação inicial |
| Trabalhar com documentos identificados, em vez de rótulos confessionais uniformes | Aprovado nas regras editoriais em 10/12/2026 | Tornar as atribuições verificáveis e permitir diversidade interna |
| Exigir apoio positivo nas seis famílias, significado compatível e ausência de divergência relevante não resolvida; separar diferenças e questões abertas | Confirmado pelo usuário em 10/12/2026 | Evitar promover uma posição particular ou silêncio documental a consenso |
| Conjunto inicial de fontes e recorte pentecostal trinitário | Confirmados pelo usuário em 10/12/2026 | Estabelecer o ponto de partida documental da comparação |
| Formulações C1–C5, com os limites registrados na revisão | Aprovadas pelo usuário em 10/12/2026 | Fixar a primeira base documental do núcleo comum |
| Seis regras editoriais consolidadas abaixo, incluindo C6 como vocabulário compartilhado | Aprovadas pelo usuário em 10/12/2026 | Encerrar a identidade e os limites sem antecipar decisões de implementação |
| Encerramento da primeira etapa do plano | Autorizado pelo usuário e registrado em 10/12/2026 | Concluir a entrega documental de identidade, limites e matriz inicial |

Uma mudança de fonte, interpretação, definição ou premissa deverá registrar o motivo e os resultados afetados. Se uma objeção documental relevante atingir uma afirmação do núcleo, sua classificação ficará em revisão até a análise. Uma aprovação anterior não elimina a necessidade de corrigir um problema identificado.

Quando mudar o significado ou o escopo de um resultado aprovado, a revisão deverá identificar a formulação anterior, a nova redação, a justificativa e os efeitos sobre resultados dependentes. O histórico Git deverá preservar a versão anterior; a alteração de conteúdo precisará de nova revisão e decisão registrada. Correções de redação que preservem o sentido não exigem reabrir a decisão doutrinária.

## Regras editoriais aprovadas

1. **Rastreabilidade:** cada atribuição identifica a fonte, a edição e o localizador; paráfrase, citação e interpretação contextual são distinguíveis.
2. **Escopo e maturidade:** registrar separadamente vocabulário, núcleo, perfil ou investigação e o estado de elaboração, aprovação documental, formalização ou verificação. C6 fica como vocabulário compartilhado.
3. **Fidelidade:** nome, comentário, definição e enunciado representam o mesmo conteúdo; placeholders não contam como formalização substantiva da doutrina.
4. **Premissas e provas:** explicitar hipóteses, manter alternativas confessionais separadas e exigir prova completa e validação executada para alegar verificação formal.
5. **Revisões:** registrar mudanças de significado e seus efeitos, preservar versões pelo Git e reexaminar o núcleo quando houver objeção documental relevante.
6. **Limites e manutenção:** seguir o propósito, o público, as exclusões iniciais e as premissas operacionais deste documento; expansões de escopo serão decisões próprias.

Essas regras organizam a documentação e a evolução do projeto. Não escolhem ainda a estrutura de tipos, os mecanismos de parametrização dos perfis, a tradução bíblica global ou o conteúdo de novos módulos.

## Conclusão da primeira etapa

- [x] Definir a direção geral e as seis famílias.
- [x] Redigir fundamentos e uma matriz inicial com referências.
- [x] Aprovar o conjunto inicial de fontes e o recorte pentecostal trinitário.
- [x] Aprovar o critério de inclusão no núcleo comum e o tratamento de diferenças e falta de evidência.
- [x] Realizar a revisão documental inicial das seis candidatas, com recomendações e limites registrados.
- [x] Concluir a conferência direta da fonte nacional pentecostal, com edição e páginas registradas.
- [x] Aprovar as cinco formulações C1–C5, com os limites registrados na revisão.
- [x] Revisar as demais regras editoriais e incorporar os ajustes ao documento.
- [x] Aprovar as seis regras consolidadas e registrar o encerramento da etapa.

As cinco formulações da [revisão](revisao-nucleo-comum.md) estão aprovadas documentalmente. Sua futura tradução em definições, premissas e provas Lean dependerá de especificação própria.

A entrega documental da primeira etapa foi concluída e aprovada em 10/12/2026. Os desenvolvimentos doutrinários ainda abertos e as correções técnicas do código serão tratados nas etapas seguintes do plano. O próximo marco é estabilizar a base técnica existente; seu início não faz parte deste registro de encerramento.

## Conhecimento divino mínimo: ampliação compartilhada

Em 12/12/2026, o usuário aprovou “Nenhuma verdade está oculta ao conhecimento de Deus”, as seis pontes e os quatro usos complementares delimitados na [consolidação](../teologia-propria/consolidacao-conhecimento-divino.md). A ampliação preserva as diferenças confessionais e não incorpora uma teoria completa de eternidade, possibilidades, liberdade ou decreto. O [contrato aprovado](../specs/conhecimento-divino-minimo/spec.md) separa pessoa/natureza, verdade e conhecimento; recebeu aprovação própria e foi implementado. A validação e os limites estão nas [fichas](../teologia-propria/conhecimento-divino-resultados.md).

A [revisão da base bíblica de conhecimento divino](../teologia-propria/revisao-base-biblica-conhecimento-divino.md) aplica a distinção “Da fonte à prova” ao primeiro atributo: o módulo atual recebe a lei como premissa, e as leituras de PB-K1–PB-K4 e o recorte inicial dessa ligação receberam aprovação própria. O [contrato da ligação bíblica](../specs/base-biblica-conhecimento-divino/spec.md) recebeu aprovação própria e foi implementado com premissas nomeadas e transporte para um par indicado; resultados e limites estão nas [fichas](../teologia-propria/base-biblica-conhecimento-resultados.md). O estudo não reclassifica as fontes confessionais como substitutas da Escritura nem registra a derivação bíblica como concluída.

## Atribuição trinitária do conhecimento: aprovação compartilhada

Em 12/12/2026, o usuário aprovou “O Pai, o Filho e o Espírito Santo conhecem toda verdade segundo a única natureza divina, preservada a distinção pessoal”, com as pontes pessoais/confessionais e os usos delimitados da [consolidação](../teologia-propria/consolidacao-atribuicao-trinitaria-conhecimento.md). Marcos 13:32 permanece limite sem harmonização incorporada. O índice canônico para naturezas divinas possuídas foi adotado separadamente como convenção de representação, sem transformá-lo em proposição bíblica ou doutrina comum. O [contrato](../specs/conhecimento-trinitario-compartilhado/spec.md) recebeu aprovação própria e foi implementado; as [fichas](../teologia-propria/conhecimento-trinitario-resultados.md) registram a ponte condicional até a lei geral e sua validação.

## Correção mínima do conhecimento: aprovação compartilhada

Em 12/12/2026, o usuário aprovou “O conhecimento divino é isento de erro”, no sentido mínimo de verdade do conteúdo conhecido como verdadeiro, com as leituras de Jó/Isaías, seis pontes e três complementos delimitados na [consolidação](../teologia-propria/consolidacao-correcao-conhecimento-divino.md). Foi aprovada separadamente a manutenção da correção como condição explícita sobre os dados livres do modelo. Não se acrescenta uma tese sobre todas as crenças, falas ou impossibilidade modal de erro. O [contrato](../specs/correcao-conhecimento-divino/spec.md) recebeu aprovação própria e foi implementado, com [fichas de resultados e controles](../teologia-propria/correcao-conhecimento-resultados.md); validação concluída no WSL em 13/12/2026. Uma premissa bíblica, três reflexões pessoais e preservação semântica fornecidas separadamente fundamentam o fechamento dos pares; alcance e correção continuam independentes.

## Veracidade assertiva mínima: aprovação compartilhada

Em 13/12/2026, o usuário aprovou “Tudo o que Deus afirma é verdadeiro”, no sentido mínimo e com as três leituras bíblicas, seis pontes e usos complementares delimitados da [consolidação](../teologia-propria/consolidacao-veracidade-afirmacoes-divinas.md). A aprovação preserva as diferenças confessionais e distingue verdade objetiva, sinceridade, intenção e impossibilidade modal. Não adota uma harmonização das passagens de engano/juízo, não autentica qualquer atribuição formal e não produz A ou fidelidade interpretativa automaticamente. O [contrato](../specs/veracidade-afirmacoes-divinas/spec.md) recebeu aprovação própria e foi implementado: premissa bíblica escolhida, justificação de cada atribuição alvo e preservação semântica até a B existente. As [fichas](../teologia-propria/veracidade-afirmacoes-resultados.md) registram resultados, controles e validação concluída no WSL em 13/12/2026; A continua separada.

## Atribuição divina ampla: aprovação compartilhada

Em 13/12/2026, o usuário aprovou “O que as Escrituras efetivamente afirmam é comunicado por Deus por meio de autores humanos”, as quatro leituras bíblicas, seis pontes e usos delimitados da [consolidação](../prolegomenos/consolidacao-atribuicao-divina-ampla.md), com os limites e o efeito de A+B. A ampliação conserva mediação humana, relato/endosso e diferenças confessionais; não adota mecanismo uniforme de ditado ou harmonização integral de 1Coríntios 7. Sob atribuição e significado fiéis, A ampla com B implica verdade dos conteúdos afirmados, sem resolver todos os qualificadores técnicos de inerrância ou autenticar modelos arbitrários. O [contrato](../specs/atribuicao-divina-ampla/spec.md) recebeu aprovação própria e foi implementado: testemunhas humanas com a ontologia existente, premissa de inspiração separada da mediação interpretativa e transporte até a A já disponível. As [fichas](../prolegomenos/atribuicao-divina-ampla-resultados.md) registram resultados, controles e validação concluída no WSL, registrada em 14/12/2026; a participação humana é verificada condicionalmente no modelo, sem autenticação histórica.
