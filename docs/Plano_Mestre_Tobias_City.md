# Tobias City — A Terra do Nunca
# Plano Mestre do Projeto

**Documento central de direção, organização e acompanhamento da produção**  
**Consolidação:** 26/12/2026  
**Repositório oficial:** https://github.com/pvchambinho/Tobias-City-A-Terra-do-Nunca  
**Titular:** conta GitHub `pvchambinho`  
**Branch de produção:** `development/0.10.1-full-gameplay-integration`  
**Projeto Godot:** `development/0.10.0/` — Godot 4.3 — Android

> Este é o documento vivo do projeto. Atualizar aqui as decisões, o estado consolidado e as prioridades. O Plano Conceito e o Plano Técnico permanecem referências estáveis, alteradas apenas quando uma decisão estrutural ou correção factual exigir.

## 1. Objetivo do projeto

Construir **Tobias City — A Terra do Nunca**, um jogo mobile de ação e RPG cyberpunk isométrico em 3D, com identidade própria e ambientação inspirada em Tobias Barreto, Sergipe. Cyberika serve como referência de experiência, qualidade visual, exploração e sistemas; não é fonte de assets, código, mapas, áudio ou conteúdo protegido.

O objetivo final é um jogo funcional, consistente, jogável e instalável em Android — não apenas uma demonstração visual ou um APK que abre.

## 2. Identidade e separação dos projetos

- **Tobias City — A Terra do Nunca:** projeto principal da conta `pvchambinho`, neste repositório.
- **ModXambex:** identidade histórica; classificar arquivos pelo conteúdo e origem, não apenas pelo nome.
- **Cyberika ModXambex / Cyberika Mod Menu:** projeto principal separado da conta `danielchambinho`. Não misturar código, APKs, workflows, documentação ou arquivos com Tobias City.
- **Cyberika Local Companion:** ferramenta auxiliar estudada/desenvolvida dentro de Cyberika Mod Menu; não é projeto principal independente nem parte de Tobias City.
- `pvchambinho` é conta de apoio a `danielchambinho`, mas isso não autoriza alterar repositórios da conta Cyberika. Nenhuma transferência ou exclusão entre contas sem confirmação explícita.
- Identificadores legados como `com.modxambex.tobiascity` e nomes internos antigos devem ser migrados somente com análise de dependências e plano de compatibilidade.

## 3. Estrutura territorial aprovada

A regra de design do jogo é:

- **16 bairros de gameplay**, organizados em **4 zonas**, com quatro bairros por zona.
- **8 gangues**, duas por zona.
- Gangues disputam e controlam **pontos estratégicos entre bairros**; não existe relação de uma gangue para cada bairro.
- **Centro** é núcleo urbano, comercial e narrativo conectado aos bairros; não substitui nem reduz os 16 bairros.
- O atlas atual contém 16 slots (`bairro_01` a `bairro_16`), quatro zonas, quatro facções, oito gangues e oito pontos iniciais (dois por zona), cada ponto ligado conceitualmente a dois bairros.
- Os nomes/identidades geográficas dos 16 slots e a localização cartográfica dos pontos ainda são provisórios. As 15 referências cartográficas reais atuais são contexto para ambientação, não limite para o mundo ficcional.
- A captura territorial em runtime ainda não está implementada. Dados e associação de pontos não equivalem a domínio territorial jogável concluído.

## 4. Estado técnico confirmado

### Base do projeto

- Branch ativa: `development/0.10.1-full-gameplay-integration`.
- `main` é a branch padrão, não deve ser sobrescrita ou sincronizada à força; comparar históricos antes de qualquer merge.
- Projeto Godot 4.3 em `development/0.10.0/`; preservar as versões legadas 0.9.3, 0.9.2 e 0.8.0.
- Sistemas presentes incluem protagonista e controles móveis, combate, inimigos, animações, HUD/minimapa, missões, XP, economia, equipamentos, inventário, crafting, salvamento/backup, Jogo do Anjo, Passe Premium, interiores e áudio.
- A existência de arquivo, cena ou script não comprova funcionalidade concluída. Exigir testes integrados, evidência de CI e, quando aplicável, teste físico em Android.

### Mundo e edifícios

- A cena de mundo possui validação automatizada para **16 quadras/edifícios territoriais**, instanciados a partir do módulo original `zone_residential_block.glb`, com 16 colisores independentes distribuídos nas quatro zonas. É reutilização de um módulo arquitetônico, não 16 modelos únicos.
- A avenida central tem seis edifícios originais com envelopes de colisão conferidos pelo teste.
- O Centro também valida 16 módulos de pavimentação, fachadas prioritárias da clínica e da feira têxtil, mobiliário, terminais, iluminação e outros elementos de rua.
- A fundação ainda contém graybox e módulos repetidos; faltam variedade arquitetônica, identidade visual própria por bairro, detalhes, interiores, conteúdo e avaliação de desempenho em aparelho.

### Território e validação

- O validador territorial anteriormente falhava porque procurava `keep_real_cartography_separate_from_gameplay`, enquanto o JSON declara `keep_real_cartography_separate_from_gameplay_slots`.
- A correção foi feita em `development/0.10.0/scripts/validate_world_atlas.gd`.
- O validador agora exige oito pontos únicos, dois por zona, bairros distintos e pertencentes à própria zona, além de conferir o vínculo da gangue proprietária com a zona.
- Workflow iniciado após a correção: https://github.com/pvchambinho/Tobias-City-A-Terra-do-Nunca/actions/runs/51993791577 — aprovação ainda pendente até sua conclusão.
- A transição automatizada rua → residência → rua passou no workflow 51991437728; esse workflow, porém, falhou depois na checagem da política do atlas.

### Android

- A build de prévia visual foi concluída com sucesso no run https://github.com/pvchambinho/Tobias-City-A-Terra-do-Nunca/actions/runs/51991740244 e gerou artefato `Tobias-City-0.10.0-visual-preview-Android-debug`.
- Essa é uma prévia visual, não a versão completa de gameplay. Não enviar APK sem solicitação expressa. Avisar claramente quando a versão Android de teste completa estiver pronta.
- Nova build acionada após correções: https://github.com/pvchambinho/Tobias-City-A-Terra-do-Nunca/actions/runs/51993791574 — resultado pendente até conclusão.

## 5. Acervo visual da Biblioteca

O manifesto e o catálogo identificam **56 arquivos**:

- 50 capturas do jogo de referência (Cyberika), úteis para estudar leitura visual, interface, exploração, combate e apresentação;
- 4 capturas de fluxos do GitHub;
- 2 materiais suplementares de Tobias City: arte conceitual “Distrito Neon” e captura do projeto em execução.

As referências orientam objetivos visuais e funcionais; não autorizam copiar assets, mapas, modelos, texturas, interface proprietária ou conteúdo protegido. A correspondência individual entre cada referência e cenas/sistemas do jogo ainda precisa ser organizada em uma matriz de rastreabilidade.

Catálogo: `Tobias City/Acervo Visual/Catalogo_Visual_Tobias_City_56_Imagens.pdf`  
Manifesto: `Tobias City/Acervo Visual/Manifesto_Referencias_Visuais.json`

## 6. Sistemas e conteúdos a concluir

1. Captura de pontos territoriais em runtime, persistência de propriedade, disputa/retomada, feedback visual e integração com as oito gangues.
2. Identidade, nomes e ligações dos 16 bairros; posicionamento cartográfico dos pontos entre bairros sem inventar vias ou coordenadas.
3. Variedade e acabamento dos edifícios, fachadas, interiores, lojas, boate, NPCs, patrulhas e conteúdo das quatro zonas.
4. Combate, IA, animações, missões, progressão, economia, equipamentos, crafting, Jogo do Anjo e Passe Premium com testes de integração e limites seguros.
5. Salvamento, backup, recuperação, rollback e migração de saves legados; proteger saves reais em testes Android.
6. HUD, minimapa, controles, áudio, desempenho, acessibilidade e testes em dispositivo físico.
7. Revisão dos materiais visuais e matriz de rastreabilidade entre referências, decisões de design, cenas e assets originais.
8. Build Android de gameplay completa, instalação, teste e critérios de aceite.

## 7. Regras de produção

- Não apresentar porcentagens de progresso. Usar relatórios curtos, objetivos e baseados em evidências atuais.
- Não chamar uma prévia visual de jogo completo ou build final.
- Não misturar Tobias City com Cyberika ModXambex / Cyberika Mod Menu ou Cyberika Local Companion.
- Não renomear ou excluir identificadores, arquivos históricos ou pacotes sem verificar dependências e compatibilidade.
- Não inventar bairros, geometrias, coordenadas ou conexões de rua.
- Não considerar dados declarativos como sistemas jogáveis sem teste funcional.
- Preservar backups e histórico; nunca forçar sincronização da branch `main`.
- Em Tobias City, evitar o termo “auditoria” em títulos, comandos e documentos; usar “validação”, “verificação técnica”, “revisão de código” e “testes de integração”.

## 8. Documentos de referência

- Plano Técnico: https://github.com/pvchambinho/Tobias-City-A-Terra-do-Nunca/blob/development/0.10.1-full-gameplay-integration/docs/0.10.1-plano-tecnico-tobias-city.md
- Plano Conceito: https://github.com/pvchambinho/Tobias-City-A-Terra-do-Nunca/blob/development/0.10.1-full-gameplay-integration/docs/0.10.1-plano-conceito-tobias-city.md
- Classificação de arquivos históricos: https://github.com/pvchambinho/Tobias-City-A-Terra-do-Nunca/blob/development/0.10.1-full-gameplay-integration/docs/classificacao-arquivos-historicos.md
- Atlas territorial: `development/0.10.0/data/world/territorial_atlas.json`
- Roster de facções e gangues: `development/0.10.0/data/world/faction_roster_draft.json`

**Fonte de verdade:** código, dados e cenas da branch de produção; testes e logs do mesmo commit; testes Android físicos; este Plano Mestre para direção e prioridades; documentos técnicos/conceituais como referências estáveis; registros antigos apenas como histórico.

## 9. Protocolo de coordenação entre janelas e agentes

Este protocolo é obrigatório para qualquer pessoa, janela do ChatGPT, agente ou automação que trabalhe neste repositório ou nos documentos do projeto. Seu objetivo é evitar retrabalho, conflitos de edição, perda de decisões e sobrescrita de trabalho em andamento.

### 9.1 Fonte oficial e precedência

- Este Plano Mestre é a referência central para direção, prioridades, decisões e coordenação.
- O GitHub é a fonte oficial do estado versionado: código, dados, cenas, branches, commits, pull requests, workflows e evidências.
- A Biblioteca mantém uma cópia de trabalho/sincronização deste Plano Mestre. Ela não deve ser tratada como mais recente sem comparação explícita com o GitHub.
- O Plano Técnico, o Plano Conceito e documentos especializados complementam este Plano Mestre; não devem ser sobrescritos para resolver divergências sem necessidade.
- Em caso de divergência, comparar datas, versões, commits e conteúdo. Preservar as informações válidas de ambos os lados e registrar a decisão; nunca escolher uma versão apenas por seu nome ou localização.

### 9.2 Consulta obrigatória antes de começar

Antes de editar qualquer arquivo, iniciar implementação ou executar uma tarefa que possa conflitar com outra frente, o agente/janela deve:

1. Ler este Plano Mestre e os documentos técnicos diretamente relacionados à tarefa.
2. Consultar branches, commits recentes, pull requests abertas, revisões e workflows ativos/recém-concluídos.
3. Verificar se há outra tarefa em andamento no mesmo módulo, arquivo, cena, sistema ou conjunto de testes.
4. Identificar alterações ainda não integradas e não presumir que uma PR aberta já esteja incorporada à branch de produção.
5. Registrar no início da tarefa uma declaração curta de escopo, branch de trabalho, arquivos/módulos previstos, dependências e possíveis conflitos.

Se não for possível determinar o estado de outra frente, não sobrescrever os arquivos em disputa: escolher trabalho independente ou solicitar coordenação.

### 9.3 Separação de responsabilidades

- Cada tarefa deve ter um objetivo verificável e limites explícitos de arquivos, módulos ou sistemas.
- Sempre que possível, frentes paralelas devem usar branches próprias e PRs independentes.
- Evitar que duas frentes editem simultaneamente o mesmo arquivo ou a mesma responsabilidade lógica.
- Quando houver dependência, declarar a ordem: bloqueada por, depende de, ou aguardando revisão de.
- Não duplicar uma implementação ou teste que já esteja em andamento; primeiro avaliar se a frente existente pode ser complementada.
- Alterações transversais devem ser combinadas com as frentes afetadas antes de editar interfaces, schemas, identificadores, caminhos ou contratos compartilhados.

### 9.4 Registro de início, progresso e conclusão

- No início, registrar: responsável/agente, objetivo, branch, arquivos/módulos, dependências, conflitos conhecidos e critério de aceite.
- Durante a execução, manter o registro atualizado quando o escopo, os arquivos ou os bloqueios mudarem.
- Ao concluir, registrar: resumo das alterações, arquivos tocados, branch e commit, testes executados e respectivos resultados, links de CI/PR, limitações e pendências.
- Se a tarefa for interrompida, registrar explicitamente o que foi feito, o que falta e como retomar, sem declarar conclusão.
- Relatos devem distinguir fatos observados, hipóteses e itens ainda não verificados.

### 9.5 Regras de edição e integração

- Não editar diretamente main para tarefas de produção ou documentação coordenada; usar branch própria e revisão por PR.
- Não fazer merge, rebase destrutivo, force-push, reset, exclusão ou substituição de arquivos/branches sem autorização explícita aplicável.
- Não sobrescrever alterações de outra frente. Antes de atualizar arquivo existente, recuperar a versão atual e seu SHA; se houver mudança concorrente, comparar e reconciliar.
- Manter PRs abertas e seus estados de revisão/CI visíveis; PR aberta não significa trabalho concluído.
- Não incorporar automaticamente uma PR em outra nem misturar objetivos independentes apenas para simplificar a publicação.
- Executar validações adequadas ao escopo e vincular os resultados ao commit exato avaliado. Não alegar que testes passaram se estiverem pendentes, ignorados ou executados em outro commit.

### 9.6 Sincronização GitHub ↔ Biblioteca

1. Antes de sincronizar, recuperar as duas versões completas e identificar seus commits/versões.
2. Comparar o conteúdo e incorporar apenas as diferenças intencionais, preservando decisões, histórico e registros válidos.
3. Atualizar a Biblioteca a partir de uma versão consolidada e identificável; registrar a versão/commit do GitHub que ela espelha.
4. Publicar no GitHub por branch e PR, preservando a revisão e o histórico.
5. Não usar sincronização cega, substituição integral ou “última gravação vence”.
6. Se a comparação revelar conflito não resolvido, interromper a sincronização e documentar o conflito para decisão.

### 9.7 Encerramento e passagem de contexto

Toda janela/agente deve terminar sua participação com uma nota de passagem contendo estado atual, branch/commit, arquivos alterados, PR/CI, testes, bloqueios e próxima ação recomendada. A próxima janela deve ler essa nota e reconfirmar o estado no GitHub antes de continuar.

### 9.8 Salvaguardas permanentes

- Nenhum merge é autorizado por este protocolo.
- A autorização para uma tarefa documental não autoriza alterações de gameplay, builds, APKs, saves, configurações destrutivas ou repositórios/projetos distintos.
- Preservar identidade independente de Tobias City e não misturar artefatos de Cyberika ModXambex.
- Na dúvida sobre conflito, procedência, compatibilidade ou escopo, preservar o estado atual e pedir esclarecimento em vez de sobrescrever.

**Regra operacional:** começar consultando e registrando; trabalhar em escopo isolado; terminar documentando evidências e passagem de contexto.
