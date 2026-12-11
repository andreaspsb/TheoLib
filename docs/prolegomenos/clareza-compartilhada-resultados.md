# Clareza mínima compartilhada: resultados e controles

Data: 11 de dezembro de 2026.

**Estado:** contrato aprovado, implementado e validado localmente em 11/12/2026. O usuário aprovou separadamente CL mínima, as pontes documentais, os seis complementos da [consolidação](../perfis/escritura/consolidacao-clareza-seis-familias.md) e o [contrato formal](../specs/clareza-compartilhada/spec.md). O GitHub não foi consultado.

## D1 — Contexto de recepção

**Declaração:** `TheoLib.Prolegomena.ScriptureReceptionContext C`, em [Clarity.lean](../../TheoLib/Prolegomena/Clarity.lean).

**Conteúdo:** leitores, situações, alcançabilidade, meios apropriados por leitor/conteúdo/situação, iluminação e entendimento suficiente situados, além de entendimento atual separado. Reutiliza o contexto canônico de ensino salvífico, com universos independentes para conteúdos, leitores e situações.

**Fonte e interpretação:** operacionalização aprovada da formulação compartilhada sobre compreensão suficiente do ensino escriturístico necessário à salvação. A consolidação identifica as fontes, funções institucionais e pontes das seis famílias; não lhes atribui uma lista uniforme de meios.

**Premissas e limites:** os dados e juízos são fornecidos pela aplicação. Não há reconhecimento automático de passagens, exegese, capacidade humana ou iluminação de pessoas reais. A estrutura não fornece sua lei de clareza e não pressupõe categorias de instruídos/não instruídos.

## D2 — Possibilidade testemunhada

**Declaração:** `TheoLib.Prolegomena.CanReceiveSufficientUnderstanding K r t`.

**Conteúdo:** existe situação com quatro provas: alcançabilidade, meios apropriados, iluminação e entendimento suficiente. Não é o predicado de entendimento atual.

**Fonte e interpretação:** escolha formal adicional do contrato aprovado. Os meios e a iluminação estão na testemunha possível; não se afirma que meios humanos causam iluminação ou que aquela situação se realizou.

**Limites:** situações arbitrariamente imaginadas não bastam. Juízos da aplicação precisam de critérios e proveniência documentados. Entendimento não fornece verdade do significado, assentimento, concordância ou salvação.

## H1 — Clareza mínima

**Declaração:** `TheoLib.Prolegomena.ScriptureClarity C K`, registro em `Prop`.

**Conteúdo:** `∀ t, C.necessaryForSalvation t → ∃ r, CanReceiveSufficientUnderstanding K r t`. Para cada necessário, fornece algum leitor e situação; as testemunhas podem variar com o conteúdo.

**Premissas e limites:** é uma premissa explícita por modelo, sem instância ou axioma global. Não afirma possibilidade para todo leitor ou um único leitor para todos os conteúdos. Se algum conteúdo é necessário, leitores ou situações vazios impedem fornecer a lei. Se nenhum conteúdo é necessário, a lei pode ser vacuamente verdadeira; isso não demonstra conteúdo salvífico real ou completude do domínio.

## T1 e T2 — Resultados canônicos

| Declaração em `TheoLib.Prolegomena` | Premissas e conclusão | Prova e limite |
|---|---|---|
| `possible_understanding_of_necessary` | Contexto, modelo, lei de clareza, candidato e prova de necessidade; obtém algum leitor com possibilidade de entendimento suficiente | Aplica H1; não escolhe um leitor real ou prova entendimento atual |
| `reception_witness_of_necessary` | Mesmas premissas; explicita leitor, situação e as quatro condições | Expõe a definição da possibilidade; não acrescenta aquisição atual, exposição uniforme ou concordância |

## D3 e T3 — Ponte com Westminster

Em [Comparison/ScriptureClarity.lean](../../TheoLib/Profiles/Comparison/ScriptureClarity.lean), namespace `TheoLib.Profiles.Comparison`:

- `westminsterReceptionContext C K` conserva leitores, situações, alcançabilidade, iluminação e entendimentos do contexto Westminster. Interpreta os meios da aplicação como classificação de instruído/não instruído junto ao uso adequado de meios ordinários. Essa interpretação pertence ao adaptador.
- `shared_clarity_of_westminster` recebe o perfil e uma prova explícita de existência de leitor elegível com meios. Aplica a lei do perfil a esse leitor para cada necessário e obtém a lei mínima do adaptador.

**Limites:** a lei antiga pode ser verdadeira sem leitores elegíveis; ela não fornece sozinha a hipótese de existência da ponte. A API mínima tampouco fornece a lei de exposição clara ou todo o perfil Westminster. Os contramodelos verificam ambos os limites. A passagem e sua exposição continuam no contexto antigo, sem se tornarem condições universais da API mínima.

## API, controles e validação

A nova API é exportada por `TheoLib.Prolegomena`; o adaptador é exportado somente com os perfis. Os arquivos e assinaturas anteriores de `Profiles.Clarity` e `Profiles.Westminster.Clarity` foram preservados. Não foram criados perfis de 1689 ou dos demais complementos somente por sua admissão documental.

[SharedScriptureClarity.lean](../../tests/SharedScriptureClarity.lean) acrescenta vinte e dois controles sobre testemunhas por conteúdo, quantificadores, quatro condições indispensáveis, possibilidade e aquisição, verdade e endosso, independência de S1, vacuidade e domínios vazios, além de universos independentes e fronteiras de imports.

[ScriptureClarity.lean](../../tests/ScriptureClarity.lean) conserva os vinte e cinco controles anteriores e acrescenta nove sobre a ponte: existência de leitor, aplicação e testemunha, conservação dos campos, necessidade de elegibilidade e meios, ausência de lei de exposição na representação mínima e universos genéricos. Os testes públicos da raiz e da conveniência verificam as novas declarações.

**Totais novos:** trinta e um controles e trinta e quatro auditorias dos controles e dos três teoremas públicos. A CI inclui o novo arquivo e preserva os filtros de caminhos.

**Validação no WSL:** `lake build --wfail TheoLib theolib` concluiu 99 tarefas. Os dezessete arquivos de testes passaram com `-DwarningAsError=true`, e a demonstração executou corretamente. Os trinta e um controles novos e as trinta e quatro auditorias passaram, todas sem dependência de axiomas. O teste inicial detectou a ausência da API antes da implementação. As definições sintéticas foram simplificadas após a auditoria identificar uso indireto de `propext`; a versão final não depende dele. Não há novos axiomas teológicos, instâncias padrão ou provas incompletas nos módulos novos. Não houve consulta ao GitHub, commit ou push.
