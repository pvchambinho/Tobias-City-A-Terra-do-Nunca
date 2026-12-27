# Tobias City — A Terra do Nunca
# Plano Mestre do Projeto — versão consolidada corrigida 2.1

**Data-base da consolidação:** 26/12/2026  
**Estado deste documento:** versão 2.1 aprovada pelo titular e publicada como referência oficial do projeto  
**Repositório oficial:** https://github.com/pvchambinho/Tobias-City-A-Terra-do-Nunca  
**Titular do projeto:** conta GitHub `pvchambinho`  
**Branch de produção:** `development/0.10.1-full-gameplay-integration`  
**Projeto Godot:** `development/0.10.0/` — Godot 4.3 — Android

> Este Plano Mestre é o documento central de direção, organização, decisões, prioridades e estado consolidado. O Plano Conceito e o Plano Técnico são referências complementares. Código, dados, cenas, testes e workflows do commit identificado são as evidências do que está efetivamente implementado.

---

## 1. Visão e objetivo final

Construir **Tobias City — A Terra do Nunca**, um jogo mobile de ação e RPG cyberpunk isométrico em 3D, com identidade própria e ambientação inspirada em Tobias Barreto, Sergipe.

Cyberika serve como referência de experiência, leitura visual, exploração e sistemas. Não é fonte de código, assets, mapas, personagens, modelos, texturas, interface proprietária, áudio ou conteúdo protegido. Tobias City deve ter identidade, conteúdo e recursos originais.

O objetivo não é entregar apenas uma demonstração visual, uma cena bonita ou um APK que apenas abre. O objetivo é um jogo funcional, consistente e jogável, instalável e testável em um aparelho Android.

### Resultado que queremos alcançar

- Cidade cyberpunk contínua, caminhável e reconhecível, com Centro, 16 bairros, ruas, interiores, estabelecimentos e pontos de interesse.
- Protagonista controlável, com movimentação, combate, animações, equipamentos, evolução e interações.
- Residência explorável na região da Lagoa da Porta.
- Campanha, missões, contratos, NPCs, facções e gangues com conteúdo original.
- Comércio, inventário, armas, proteções, crafting, consumíveis, economia e serviços.
- Boate do Anjo em Downtown e atividade Jogo do Anjo integrada à ficção.
- Passe Premium local, salvamento, backup e recuperação da progressão.
- HUD, minimapa, controles táteis, áudio, efeitos, desempenho e acessibilidade adequados ao Android.

## 2. Identidade, titularidade e limites entre projetos

- **Tobias City — A Terra do Nunca** é o projeto deste repositório: `pvchambinho/Tobias-City-A-Terra-do-Nunca`.
- A conta `pvchambinho` apoia a conta `danielchambinho`; essa relação não autoriza transferir, mover, excluir ou alterar conteúdo em repositórios da conta Cyberika.
- **ModXambex** é uma identidade histórica. Arquivos com esse nome devem ser classificados pela origem e pelo conteúdo, não apenas pelo nome.
- **Cyberika ModXambex / Cyberika Mod Menu** é projeto separado. Não misturar códigos, pacotes, APKs, workflows, documentação, issues, assets ou requisitos com Tobias City.
- **Cyberika Local Companion** é ferramenta auxiliar do projeto Cyberika Mod Menu, não projeto principal independente e não parte de Tobias City.
- A presença de identificadores internos históricos, como `com.modxambex.tobiascity`, não altera a identidade do jogo. Preservá-los até que exista análise de dependências e plano seguro de migração.
- Antes de qualquer consulta, edição, build ou publicação, conferir proprietário e nome exato do repositório. Durante tarefas de Tobias City, usar exclusivamente o repositório oficial acima.
- Não importar requisitos, funcionalidades, assets, scripts, workflows, APKs, issues ou decisões do projeto Cyberika. Exceções exigem solicitação explícita e registro prévio.
- A funcionalidade **loja fantasma** está expressamente excluída de Tobias City e pertence exclusivamente ao projeto Cyberika Mod APF / Cyberika ModXambex. Se aparecer em contexto, arquivos ou instruções deste jogo, tratá-la como contaminação documental e removê-la do escopo de Tobias City, sem alterar o projeto de origem.
- O ZIP histórico `Cyberika_ModXambex_Android_Project_0.3.1.zip` foi identificado no inventário como app Gradle/WebView com package path `com.modxambex.neondistrict`; não é o projeto Godot Tobias City. Mantê-lo isolado, não utilizar e não modificar até confirmação de destino pelo titular do projeto correspondente. Consultar `docs/classificacao-arquivos-historicos.md`.

## 3. Identidade e limites do produto

1. O produto é **Tobias City — A Terra do Nunca**, independente dos projetos Cyberika.
2. O jogo é predominantemente offline e single-player. Ranking, rivais e metas compartilhadas do Jogo do Anjo são simulações locais; não apresentar como multiplayer, sincronização online ou serviço de servidor.
3. Cyberika é referência de experiência e linguagem visual, não fonte de assets. Não copiar modelos, texturas, mapas, áudio, marcas, interface proprietária ou conteúdo protegido.
4. Tobias Barreto é matriz geográfica, histórica e cultural. Fatos documentados devem ser separados de personagens, facções, territórios e acontecimentos ficcionais.
5. Não inventar limites de bairros, coordenadas, geometrias, ligações viárias ou atribuições territoriais reais sem evidência cartográfica verificável.
6. O deslocamento principal deve ser físico e contínuo. Não transformar a navegação entre bairros em seleção de botões com teletransporte.
7. A residência permanece na região da Lagoa da Porta. A referência à Travessa Maria Alves de Menezes/Maria Mulata é apenas auxílio cartográfico, sem homenagem ou foco narrativo associado.
8. O Anjo é proprietário da boate em Downtown. O Jogo do Anjo deve manter coerência com esse local e personagem.
9. O recurso de assistência deve ser opcional, flutuante e reativável; não pode ser obrigatório para a progressão.
10. Não enviar APK ou artefato ao usuário sem solicitação expressa. Avisar claramente quando a build Android completa de teste estiver pronta.

## 4. Organização oficial do repositório

**Repositório oficial:**  
https://github.com/pvchambinho/Tobias-City-A-Terra-do-Nunca

### Estrutura atual e função de cada área

| Caminho | Função | Tratamento |
|---|---|---|
| `.github/workflows/` | Builds, validações e geração de assets | Manter junto do código e revisar quando o pipeline mudar |
| `development/0.10.0/` | Projeto Godot usado pela branch de produção atual | Código, cenas, dados, modelos e recursos ativos |
| `development/0.9.3/` | Base funcional legada e referência de migração | Preservar; não substituir nem apagar |
| `development/0.9.2/` | Histórico anterior de progressão e salvamento | Preservar como legado |
| `tools/cartography/` | Ferramentas e testes de processamento cartográfico | Manter como ferramenta técnica |
| `docs/` | Plano Mestre e documentos de referência | Manter organizado; evitar documentos paralelos de estado |
| Release `visual-references-56` | Acervo visual oficial de 56 imagens, catálogo PDF e ZIP | Manter como pacote de referência; não duplicar arquivos pesados no código |
| ZIPs históricos na raiz | Pacotes antigos 0.3.1 e snapshot 0.8.0 | Classificar como legado; não apagar antes de conferir conteúdo e dependências |

### Estrutura documental desejada

- **Plano Mestre:** único documento vivo, com visão, estado atual, prioridades, decisões e próximos marcos.
- **Referências permanentes:** conceito e direção de arte, atlas histórico-territorial, evidências cartográficas, especificações de sistemas, contrato de salvamento/migração, critérios de aceite e catálogo visual.
- **Histórico:** documentos de versões anteriores, medições antigas, registros de integração e evidências de CI que não representam mais o estado atual.
- **Código e testes:** fonte definitiva para saber o que está implementado; documentos não devem duplicar listas extensas de funções e arquivos.

Não mover, renomear ou excluir diretórios do projeto Godot nesta consolidação documental. A pasta continua chamada `development/0.10.0/` enquanto não houver migração técnica planejada e validada.

## 5. Como os documentos devem funcionar e qual é a fonte de verdade

### 5.1 Documento vivo

Este Plano Mestre é o ponto de consulta para objetivo, limites, branch de produção, bases preservadas, estado confirmado, marcos, prioridades, dependências e decisões estruturais.

Atualizar quando um marco importante for validado, uma prioridade mudar, uma decisão for aprovada ou uma entrega for aceita. Não atualizar por cada commit, pequeno ajuste, execução isolada de workflow ou alteração de asset.

### 5.2 Referências estáveis

Documentos técnicos, cartográficos, conceituais e de critérios guardam conhecimento que não muda a cada ciclo. Corrigir erros factuais, links quebrados, contradições ou decisões formalmente substituídas.

### 5.3 Histórico

Registros de versões e testes antigos permanecem para rastreabilidade, mas não representam o estado atual. Percentuais antigos e regras de produção substituídas são apenas históricos, não metas nem indicadores vigentes.

### 5.4 Ordem de precedência para verificar o estado

1. Código, dados e cenas da branch de produção identificada.
2. Testes automatizados e logs executados no mesmo commit.
3. Testes documentados em aparelho Android físico.
4. Este Plano Mestre para direção, prioridades e estado consolidado.
5. Documentos de referência para regras e decisões permanentes.
6. Documentos históricos apenas como contexto da evolução.

A existência de script, cena, modelo, tela ou arquivo não prova que a funcionalidade esteja concluída. Exigir teste funcional adequado e, quando aplicável, validação visual e em aparelho.

## 6. Base técnica, versões e branches preservadas

### 6.1 Linha de evolução

- **0.3.1:** pacote Android histórico com identidade ModXambex; classificado separadamente do projeto Godot atual.
- **0.8.0:** versão Android anteriormente testada pelo usuário, simples, mas funcional.
- **0.9.2:** evolução intermediária de sistemas e salvamento.
- **0.9.3:** referência funcional legada para progressão e migração de saves.
- **0.10.0:** reconstrução técnica em Godot 4.3, com fundação 3D, mundo, cenas e sistemas.
- **0.10.1:** etapa de integração, ampliação de conteúdo, estabilização, acabamento e preparação da build Android completa de teste.

### 6.2 Branches conhecidas

- `development/0.10.1-full-gameplay-integration`: branch ativa de produção.
- `development/0.9.3-save-progression`: referência funcional e base legada para migração.
- `development/0.9.2-weekly-save-fixes`: histórico anterior.
- `development/0.10.0-visual-world-apartment`: histórico da fundação visual.
- `build/0.8.0-first-test`: histórico da versão de teste 0.8.0.
- `development/tobias-city-full-game`: branch histórica com plano anterior; não é a branch de produção atual.
- `main`: branch padrão do repositório, não deve ser confundida automaticamente com a branch de produção.

A branch de produção e `main` estavam divergentes na comparação consultada em 26/12/2026. Antes de sincronizar ou integrar, comparar commits e preservar alterações de ambos os lados. Não forçar atualização de referência nem sobrescrever a branch padrão.

### 6.3 Arquitetura atual conhecida

- Godot 4.3.
- Renderizador GL Compatibility.
- Viewport de referência 1280×720.
- Cena principal: `res://scenes/visual_foundation.tscn`.
- Projeto fonte em `development/0.10.0/`.
- Serviços/autoloads identificados: AudioManager, SaveManager, BackupManager, EconomyManager, EquipmentManager, AngelGameManager, MissionManager e PremiumPassManager.

## 7. Inventário funcional e limites conhecidos

A branch de produção contém uma base significativa de código, dados e cenas. A classificação abaixo indica fundação presente, não aceite final automático.

### 7.1 Sistemas e gameplay

- Movimento do protagonista, controles móveis, interação e corrida.
- Combate do jogador, IA de inimigos, ataques melee/ranged, dano, hit-stun e animações.
- Progressão, XP, recompensas, inventário e catálogo de itens.
- Equipamentos, armas, proteções e atributos.
- Economia, mercado, crafting, clínica e consumíveis.
- Missões e contratos orientados a dados.
- Salvamento local, backups, recuperação e migração inicial do formato legado 0.9.3.
- Jogo do Anjo offline, com pontuação, metas, ciclo semanal, ranking simulado e recompensas.
- Passe Premium com estrutura de níveis e recompensas.
- Tobias City Assist como decisão de identidade; implementação e migração devem ser confirmadas separadamente.
- Fluxo de morte e recuperação: permitir renascimento na residência do protagonista ou revive por meio de Hypercoin, com custos, confirmação e persistência validados antes da aceitação.
- Comércio com inventário mais amplo e preços acessíveis; a diretriz de balanceamento é manter os preços de itens comuns abaixo de 20.000 créditos, salvo itens especiais com justificativa de design.
- Passe Premium com recompensas resgatáveis pelo jogador; cada recompensa deve ter estado de resgate persistente e proteção contra resgate duplicado.

### 7.2 Mundo, personagens e apresentação

- Fundação de mundo contínuo graybox, com Centro e quatro zonas.
- Estrutura territorial aprovada: 16 bairros em quatro zonas; oito gangues, duas por zona, disputam pontos estratégicos entre bairros.
- Modelos 3D do protagonista e inimigos, com controlador de animação.
- Módulos de rua, fachadas, mobiliário, sinalização e infraestrutura urbana.
- Residência explorável na região da Lagoa da Porta.
- Boate do Anjo em Downtown e primeiros interiores.
- Contatos iniciais de rua, incluindo Maya, Dr. Ícaro e Razor.
- HUD, minimapa, painéis de sistemas e áudio com buses e efeitos originais em evolução.

### 7.3 Limites conhecidos

- O mundo ainda contém graybox e módulos que precisam de acabamento artístico, variedade e inspeção visual.
- O mapa aproximado 150×150 é fundação de produção, não representação final da sede municipal.
- O estudo territorial da UFS (2022) descreve uma classificação real que inclui Centro, bairros nomeados e Zona de Expansão. Essa classificação é referência geográfica e histórica para compreender a cidade, não uma lista obrigatória nem uma estrutura de gameplay. O desenho ficcional aprovado para Tobias City permanece fixo em 16 bairros de jogo distribuídos por quatro zonas e oito gangues (duas por zona), que disputam pontos estratégicos entre bairros. Nomes, limites e conexões jogáveis podem ser adaptados à ficção, sem apresentar essa geografia inventada como classificação municipal oficial. Fonte de contexto UFS (2022): https://ri.ufs.br/bitstream/riufs/18650/2/KAROLAINE_SANTOS_SILVA.pdf
- Campanha, diálogos, NPCs, interiores, estabelecimentos, patrulhas e conteúdo de cada zona ainda precisam de expansão e integração.
- Jogo do Anjo e seus rankings/metas compartilhadas são locais e simulados.
- Migração do save 0.9.3 possui implementação e testes por fixtures, mas precisa continuar protegida e ser validada com cópias reais e em Android.
- A prévia Android existente é prévia visual/debug; não equivale à build completa de gameplay.

## 8. Mundo e identidade territorial

A cidade é uma reimaginação cyberpunk ficcional da sede de Tobias Barreto, mantendo a geografia real como matriz espacial e cultural, sem limitar a organização territorial do jogo à nomenclatura administrativa de uma fonte específica.

### 8.1 Estrutura territorial aprovada

- **16 bairros** compõem o território urbano jogável.
- Os 16 bairros são organizados em **quatro zonas**, quatro por zona.
- Existem **oito gangues**, duas em cada zona.
- As gangues disputam e controlam **oito pontos estratégicos**, dois por zona, conceitualmente situados entre bairros.
- Não existe correspondência de uma gangue para cada bairro.
- O **Centro** funciona como núcleo urbano, comercial e narrativo conectado; não deve ser contado como 17º bairro sem decisão explícita.

### 8.2 Estado estrutural conhecido

- O atlas declara 16 slots de gameplay (`bairro_01` a `bairro_16`), quatro por zona.
- O roster de dados contém quatro facções e oito gangues, duas por zona.
- O atlas contém oito pontos de controle iniciais, dois por zona, cada um associado a uma gangue e ligado conceitualmente a um par de bairros.
- Nomes e correspondência geográfica dos 16 slots ainda são provisórios; os pares dos pontos não representam coordenadas validadas.
- A captura de pontos é modelo de dados; a mecânica runtime, persistência de domínio, disputa/retomada e feedback jogável ainda não estão concluídos.
- A fundação visual instancia 16 edifícios a partir do módulo `zone_residential_block.glb`, com 16 colisores independentes. Isso confirma instâncias e estrutura física, não 16 modelos arquitetônicos únicos.
- A avenida central tem seis edifícios originais com envelopes de colisão conferidos. O Centro valida 16 módulos de pavimentação e fachadas prioritárias da clínica e feira têxtil.
- O validador territorial teve corrigida a chave: o código procurava `keep_real_cartography_separate_from_gameplay`, enquanto o JSON declara `keep_real_cartography_separate_from_gameplay_slots`.
- O validador exige oito pontos únicos, dois por zona, bairros distintos e pertencentes à própria zona, e proprietário associado à zona correta. A aprovação atual deve ser atribuída somente aos workflows que executaram esse validador no commit identificado.
- A fundação de mundo contém graybox e módulos repetidos; faltam variedade arquitetônica, identidade por bairro, detalhes, interiores, conteúdo e medição em aparelho.

### 8.3 Referências culturais e urbanas

O atlas existente reúne referências como Igreja Matriz, Praça do Cruzeiro, Avenida 7 de Junho, Memorial de Tobias Barreto, Praça Coronel Luís Antônio, Feira da Coruja, Parque Municipal Lagoa da Porta, Praça Tomé Dantas e a tradição local de bordados e confecções.

Usar essas referências com respeito, distinguindo dados reais de adaptações ficcionais. Não atribuir crimes, corrupção, tragédias ou condutas negativas a pessoas reais.

### 8.4 Cartografia — regra de validação

Priorizar cartografia municipal atual e arquivos geoespaciais oficiais. IBGE, UFS e SEPLAN/Observatório de Sergipe são fontes complementares, com finalidades e escalas distintas. Mapas de setores censitários não são limites de bairros. Posições aproximadas descritas em texto não são coordenadas nem polígonos.

Antes de fechar a camada de inspiração geográfica:

1. Obter ou confirmar a base municipal de bairros e logradouros.
2. Conferir malha viária, quadras, drenagem e acessos.
3. Registrar sistema de coordenadas, data, escala, fonte e licença.
4. Validar visualmente a geometria antes de criar setores jogáveis.
5. Sobrepor a organização ficcional das quatro zonas, 16 bairros e pontos de controle das oito gangues sem confundir regras de gameplay com limites administrativos oficiais.

As 15 referências cartográficas reais são contexto para o mundo ficcional, não limite para a quantidade de bairros de gameplay.

## 9. Sistemas e regras permanentes

### 9.1 Salvamento e migração

- Preservar a branch 0.9.3 e os saves de referência.
- Criar backup antes de conversão ou gravação.
- Manter versão explícita do schema e migração idempotente.
- Não duplicar recompensas nem perder moedas, inventário, equipamento, missões, contratos, interiores ou progresso semanal.
- Bloquear gravação quando leitura/migração falhar sem backup recuperável.
- Testar save novo, parcial, avançado, arquivo corrompido, versão desconhecida, restauração e rollback.
- Proteger saves reais em testes Android; reinstalação de app de teste não deve ser confundida com autorização para descartar dados de usuário sem backup.

### 9.2 Economia e progressão

- Créditos: moeda comum.
- Hypercoins: moeda/itens especiais.
- Fichas do Arcanjo: vinculadas ao Jogo do Anjo.
- Validar custos, saldo, materiais, recompensas, resgates únicos, crafting, consumo e persistência.
- Diretriz de comércio: ampliar o inventário das lojas e manter preços acessíveis, com alvo abaixo de 20.000 créditos para itens comuns. Itens especiais podem fugir desse alvo quando houver justificativa de design e custo claramente identificado.
- Passe Premium: recompensas devem poder ser resgatadas pelo jogador quando desbloqueadas; registrar resgates no save e impedir duplicação após reinício, restauração ou migração.
- Morte e recuperação: oferecer escolha entre renascer na residência e utilizar Hypercoin para revive, conforme regras de custo e confirmação a serem validadas na implementação.
- Valores de sandbox ou testes não são balanceamento final.
- Evitar limites inválidos, overflow, quantidades negativas, duplicação de recompensa ou progressão sem persistência.

### 9.3 Jogo do Anjo

- Atividade offline e single-player.
- Busca em contentores/lixeiras, eliminação de inimigos, pontuação, metas, ranking local simulado, ciclos semanais e recompensas.
- O Anjo permanece associado à boate de Downtown.
- Não anunciar multiplayer, ranking online ou metas sincronizadas sem decisão futura explícita e implementação real.

### 9.4 Tobias City Assist

- Nome visível aprovado editorialmente para a experiência futura: **Tobias City Assist**.
- Namespace novo sugerido: `tobias_city_assist`.
- Migrar a preferência legada `mod_assist_enabled` para o novo namespace sem perda de estado.
- Preservar identificadores antigos de save apenas para compatibilidade/migração.
- Manter o package ID Android `com.modxambex.tobiascity` temporariamente; não renomear sem plano de migração Android.
- Assist deve ser opcional, flutuante e reativável, nunca requisito de progressão.
- A PR #7 propõe parte dessa mudança, mas está aberta para `main`, não integrada à branch de produção. O rótulo `MX` do botão também precisa ser revisto.
- Esta decisão documental não declara implementação ou migração concluída.

### 9.5 Funcionalidades explicitamente fora do escopo

A funcionalidade **loja fantasma** não pertence a Tobias City — A Terra do Nunca. Pertence exclusivamente ao projeto separado Cyberika Mod APF / Cyberika ModXambex. Não implementar, documentar como requisito, testar, incluir em builds ou associar a sistema, loja, cena ou fluxo de Tobias City. Esta exclusão prevalece sobre qualquer registro antigo ou texto importado em sentido contrário.

## 10. Critério de entrega Android testável

A versão Android completa de teste só deve ser anunciada como pronta quando os pontos aplicáveis abaixo estiverem comprovados na mesma build:

1. Projeto Godot importa e inicia sem erros bloqueadores.
2. Regressão automatizada relevante passa no commit que originou a build.
3. APK de gameplay é exportado e sua integridade, pacote, arquitetura e assinatura são verificados.
4. Inicialização, cena jogável, protagonista, controles táteis e HUD estão conectados.
5. Movimento, combate, interações, missões e sistemas essenciais funcionam juntos.
6. Salvamento, carregamento, backup e retomada funcionam sem perda de progresso.
7. Não há falhas conhecidas bloqueadoras nos sistemas integrados.
8. Limitações que ainda exigem teste físico ficam explicitamente registradas.
9. Roteiro de instalação e teste está preparado e os resultados de teste físico são registrados quando executados.

CI e exportação não provam sozinhos qualidade visual, FPS, aquecimento, memória, estabilidade prolongada, legibilidade ou funcionamento em aparelho real. A validação física deve registrar aparelho, versão Android, duração e resultados. Uma prévia visual/debug não é build completa de gameplay.

## 11. Plano de produção por marcos

O projeto avança por dependências reais, permitindo trabalho paralelo quando não houver conflito. Não usar percentuais como indicador ou bloqueio.

### Marco A — consolidar a base de gameplay

- Confirmar protagonista, movimento, combate, IA, dano, hit-stun e animações.
- Integrar progressão, inventário, equipamento, economia, crafting e clínica.
- Conectar missões, contratos, NPCs e recompensas.
- Validar Jogo do Anjo e Passe Premium em fluxo jogável.

### Marco B — consolidar mundo e conteúdo

- Validar integração de edifícios e módulos de rua no mundo.
- Evoluir Centro, 16 bairros e quatro zonas com geografia de referência verificada e organização de jogo coerente.
- Definir e integrar pontos de controle e áreas de influência das oito gangues.
- Finalizar residência, boate, lojas, interiores e entradas físicas.
- Ampliar personagens, facções, gangues, patrulhas, veículos e atividades.
- Substituir graybox prioritário por arte final ou módulos de qualidade aprovada.

### Marco C — integração e preservação

- Integrar sistemas em uma única experiência, sem painéis isolados que não conversem com o mundo.
- Validar save/load, migração, backup, recuperação e prevenção de duplicidade.
- Executar regressão depois de alterações relevantes e corrigir regressões antes de ampliar escopo dependente.
- Verificar captura territorial runtime, persistência e feedback quando implementados.

### Marco D — acabamento e Android

- Finalizar HUD, minimapa, áudio, efeitos, iluminação, materiais e acessibilidade.
- Medir e otimizar desempenho no renderer escolhido.
- Gerar APK completo de gameplay e validar pacote, arquitetura, integridade e assinatura.
- Preparar instruções de instalação e roteiro de teste físico.
- Avisar explicitamente quando a versão Android completa de teste estiver pronta; não enviar APK sem pedido.

## 12. Estado consolidado e evidências em 26/12/2026

### 12.1 Identificação e estrutura

- Repositório oficial: `pvchambinho/Tobias-City-A-Terra-do-Nunca`.
- Branch de produção consultada: `development/0.10.1-full-gameplay-integration`.
- Ponta da branch de produção na consulta de 26/12/2026: `ac5fb517415c0af291cd81b59e5ede0f635418fd`. Este é o SHA do commit da branch, não o SHA do blob do Plano Mestre.
- Projeto Godot em `development/0.10.0/`.
- `main` é branch padrão e diverge da branch de produção; não sincronizar à força.
- O acervo visual está publicado na Release `visual-references-56`.

### 12.2 Workflows recentes confirmados

| Workflow | Resultado observado | Commit avaliado | O que comprova | O que não comprova |
|---|---|---|---|---|
| `51993791577` | `completed / success` | `ecf08241fb134507b7a4739708a5f6ca7587796c` | Gates automatizados de mundo e sistemas cobertos por esse workflow, incluindo estrutura territorial | Gameplay completo em aparelho, desempenho físico ou ausência de todos os defeitos |
| `51993791574` | `completed / success` | mesmo commit | Exportação do artefato de prévia visual/debug Android e verificações do workflow | Build completa de gameplay ou instalação/teste físico |

Links:
- https://github.com/pvchambinho/Tobias-City-A-Terra-do-Nunca/actions/runs/51993791577
- https://github.com/pvchambinho/Tobias-City-A-Terra-do-Nunca/actions/runs/51993791574

Os dois workflows `51993791577` e `51993791574` executaram sobre o commit de código `ecf08241fb134507b7a4739708a5f6ca7587796c`. Commits posteriores referidos nesta revisão são documentais; não atribuir a eles os resultados desses workflows.

A prévia Android gerada tem identificação `Tobias-City-0.10.0-visual-preview-Android-debug` e tamanho aproximado de 31,7 MB. É artefato de prévia visual/debug, não versão completa de gameplay. Não enviar sem solicitação.

### 12.3 Evidências históricas complementares

| Workflow | Resultado histórico registrado | Commit associado | Escopo conhecido |
|---|---|---|---|
| `51988570996` | `success` | `c300b0aa85c409384123d6cf8caf517be9a2301e` | Validação da fundação visual em renderização por software na branch de produção |
| `51981286163` | `success` | `00222ef28a2213bef4999efa0646d46ef1bc0c5c` | Verificações de controles/áudio |
| `51981700304` | `success` | `a404ffa9c979ce1bcd29794f030c2f59912f7b48` | Efeitos sonoros |
| `51981700221` | `success` | mesmo commit | Exportação de prévia visual Android |
| `51991740244` | `completed / success` | `33b90cf88fce7b57ff8b451e03b1c45aa92f2295` | Exportação histórica de prévia visual/debug Android; não comprova gameplay completo nem teste físico |
| `51979704767` | falha histórica | commit anterior | Não representa o estado do commit mais recente |
| `51979767007` | falha histórica | commit anterior | Não representa o estado do commit mais recente |
| `51991437728` | falhou em etapa posterior | histórico anterior | Transição rua→residência→rua passou; a execução falhou depois na política do atlas |

Registro do workflow `51988570996`: https://github.com/pvchambinho/Tobias-City-A-Terra-do-Nunca/actions/runs/51988570996

Falhas históricas permanecem no histórico. Uma execução posterior só as supera para o commit e para os testes que efetivamente cobriu; não apagar nem generalizar seus resultados.

### 12.4 Avisos e limites ainda abertos

- O smoke test Godot registrou `ObjectDB instances leaked at exit`. Não impediu o CI, mas requer investigação do ciclo de vida/liberação de objetos.
- CI não comprova instalação física, FPS, temperatura, consumo de memória, estabilidade prolongada, suspensão/retomada ou experiência completa em aparelho.
- A captura territorial runtime ainda não está implementada.
- Os 16 edifícios territoriais reutilizam o mesmo módulo GLB; falta variedade arquitetônica e acabamento.
- Nomes e posições cartográficas dos slots/pontos permanecem provisórios.
- A matriz individual das 56 referências ainda precisa ser concluída.

### 12.5 Pull requests abertas — não integradas

- **PR #6:** `validation/zone-block-buildings-0.10.1`, destinada à branch de produção. Trata da verificação de fachadas/16 edifícios. Na comparação consultada em 26/12/2026, a branch da PR estava **2 commits à frente e 23 commits atrás** da branch de produção, com estado `diverged`. A execução histórica `51988570996` na branch de produção concluiu com sucesso no commit `c300b0aa85c409384123d6cf8caf517be9a2301e`, mas não valida automaticamente os commits próprios da PR. Uma execução da PR falhou em uma checagem antiga de identidade do atlas antes de concluir os novos testes. Não declarar os novos testes aprovados nem considerar a PR integrada.  
  https://github.com/pvchambinho/Tobias-City-A-Terra-do-Nunca/pull/6
- **PR #7:** `cleanup/project-identity-separation`, destinada a `main`. Propõe identidade Tobias City Assist e migração de preferência. Está aberta, não integrada à produção; o rótulo `MX` ainda precisa revisão.  
  https://github.com/pvchambinho/Tobias-City-A-Terra-do-Nunca/pull/7
- **PR #8:** `docs/coordination-protocol-master-plan`, destinada à branch de produção. Propõe incorporar protocolo de coordenação ao Plano Mestre GitHub. Está aberta e não integrada.  
  https://github.com/pvchambinho/Tobias-City-A-Terra-do-Nunca/pull/8

Nenhuma PR aberta deve ser descrita como incorporada. Não fazer merge como parte desta revisão documental.

**Próxima prioridade consolidada:** continuar integração funcional e visual na branch de produção, resolver a validação das fachadas/edifícios, manter regressões ligadas ao commit correto e avançar para build Android completa de gameplay. A prévia visual não é entrega final.

## 13. Referências oficiais, documentos e acervo

Os documentos abaixo devem ser preservados e tratados como referências ou histórico, não como planos paralelos que precisam de atualização a cada avanço.

### 13.1 Conceito e direção

- `docs/0.10.1-plano-conceito-tobias-city.md` — visão do produto e direção estratégica.
- `docs/0.10.0-plano-mestre-visual-e-producao.md` — plano de reconstrução visual da versão 0.10.0; referência histórica.

### 13.2 Território e cartografia

- `docs/0.10.0-atlas-territorial-historico.md` — atlas histórico e narrativo.
- `docs/0.10.1-cartographic-evidence.md` — fontes e evidências cartográficas.
- `development/0.10.0/data/world/territorial_atlas.json` — atlas declarativo.
- `development/0.10.0/data/world/faction_roster_draft.json` — roster de facções e gangues.

### 13.3 Sistemas, integração e critérios

- `docs/0.10.1-plano-tecnico-tobias-city.md` — inventário e especificação técnica detalhada; consultar como referência, não como segundo plano vivo.
- `docs/0.10.0-registro-integracao-0.9.3.md` — histórico de integração e migração dos sistemas legados.
- `docs/0.10.1-finalization-gates.md` — critérios técnicos de aceite e histórico de evidências de validação.

### 13.4 Histórico de produção

- `docs/0.10.0-registro-validacao-visual-etapa-2.md` — registro histórico de maturidade visual; percentuais e gates antigos não estão vigentes.
- `docs/0.10.1-registro-medicao-historica.md` — registro histórico; não usar percentuais como status atual.
- `docs/0.10.1-production-charter.md` — diretriz de produção incorporada a este Plano Mestre.
- `docs/classificacao-arquivos-historicos.md` — classificação de artefatos Tobias City e arquivos de identidade ModXambex.

### 13.5 Acervo visual

- 56 arquivos: 50 capturas de referência Cyberika, quatro capturas de fluxos GitHub e dois materiais suplementares Tobias City (arte “Distrito Neon” e captura do projeto em execução).
- Release oficial: https://github.com/pvchambinho/Tobias-City-A-Terra-do-Nunca/releases/tag/visual-references-56
- Tag: `visual-references-56`.
- Catálogo PDF: `Catalogo_Visual_Tobias_City_56_Imagens.pdf`.
- Manifesto JSON da Biblioteca: `Tobias City/Acervo Visual/manifestoreferenciasvisuais.json`.
- Pacote ZIP: `Tobias_City_Acervo_Visual_56_Imagens.zip`.
- Na Biblioteca, catálogo e manifesto estão na pasta `Tobias City/Acervo Visual/`; o ZIP agregado ainda não está armazenado ali devido ao limite de espaço. Não afirmar que Release e Biblioteca contêm os mesmos artefatos.
- A matriz individual deve relacionar ID/arquivo, observação, sistema/ambiente, decisão de design, cena/asset original e estado (analisada, aplicada, aguardando produção ou não aplicável).
- As referências Cyberika orientam estudo de experiência e leitura visual; não autorizam cópia de assets ou conteúdo protegido.

### 13.6 Fontes cartográficas e históricas

- IBGE — Mapa Municipal Estatístico de Tobias Barreto, Censo 2022: https://geoftp.ibge.gov.br/cartas_e_mapas/mapas_para_fins_de_levantamentos_estatisticos/censo_demografico_2022/mapas_municipais_estatisticos/SE/tobias_barreto_2807402/tobias_barreto_2807402_mme_a0.pdf
- Prefeitura de Tobias Barreto — História: https://tobiasbarreto.se.gov.br/site/cidade/historia
- Prefeitura de Tobias Barreto — Geografia: https://tobiasbarreto.se.gov.br/site/cidade/geografia
- Prefeitura de Tobias Barreto — Turismo: https://tobiasbarreto.se.gov.br/site/cidade/turismo
- UFS — estudo territorial citado no atlas: https://ri.ufs.br/bitstream/riufs/18650/2/KAROLAINE_SANTOS_SILVA.pdf
- SEPLAN/Observatório de Sergipe — Cartas Imagem: https://observatorio.se.gov.br/cartas-imagem/
- SEPLAN/Observatório de Sergipe — Base Cartográfica de Sergipe: https://observatorio.se.gov.br/base-cartografica-de-sergipe/

## 14. Regras de manutenção deste Plano Mestre

- Atualizar somente quando houver mudança real de direção, prioridade, decisão, marco validado ou estado geral relevante.
- Não inserir diário de commits nem listas extensas de execuções; apontar para evidências específicas quando necessário.
- Não manter percentuais de progresso como indicador atual.
- Não repetir integralmente o conteúdo dos documentos de referência.
- Não criar outro Plano Mestre ou Plano Técnico paralelo para o mesmo objetivo.
- Preservar documentos e branches antigos até que necessidade de arquivamento, remoção ou migração seja analisada.
- Manter este arquivo como referência central do projeto e sincronizar sua cópia de trabalho na Biblioteca quando essa cópia for atualizada.
- Usar termos claros como revisão, validação, verificação técnica e testes de integração nos documentos, comandos e relatórios.

## 15. Protocolo de coordenação entre janelas e agentes

Este protocolo é obrigatório para qualquer pessoa, janela do ChatGPT, agente ou automação que trabalhe neste repositório ou nos documentos do projeto. Seu objetivo é evitar retrabalho, conflitos de edição, perda de decisões e sobrescrita de trabalho em andamento.

### 15.1 Fonte oficial e precedência

- Este Plano Mestre é a referência central para direção, prioridades, decisões e coordenação.
- O GitHub é a fonte oficial do estado versionado: código, dados, cenas, branches, commits, pull requests, workflows e evidências.
- A Biblioteca mantém uma cópia de trabalho/sincronização deste Plano Mestre. Ela não deve ser tratada como mais recente sem comparação explícita com o GitHub.
- O Plano Técnico, o Plano Conceito e documentos especializados complementam este Plano Mestre; não devem ser sobrescritos para resolver divergências sem necessidade.
- Em caso de divergência, comparar datas, versões, commits e conteúdo. Preservar informações válidas de ambos os lados e registrar a decisão; nunca escolher uma versão apenas por seu nome ou localização.

### 15.2 Consulta obrigatória antes de começar

Antes de editar qualquer arquivo, iniciar implementação ou executar tarefa que possa conflitar com outra frente, o agente/janela deve:

1. Ler este Plano Mestre e os documentos técnicos diretamente relacionados à tarefa.
2. Consultar branches, commits recentes, pull requests abertas, revisões e workflows ativos ou recém-concluídos.
3. Verificar se há outra tarefa em andamento no mesmo módulo, arquivo, cena, sistema ou conjunto de testes.
4. Identificar alterações ainda não integradas e não presumir que uma PR aberta já esteja incorporada à branch de produção.
5. Registrar no início da tarefa uma declaração curta de escopo, branch de trabalho, arquivos/módulos previstos, dependências e possíveis conflitos.

Se não for possível determinar o estado de outra frente, não sobrescrever arquivos em disputa: escolher trabalho independente ou solicitar coordenação.

### 15.3 Separação de responsabilidades

- Cada tarefa deve ter objetivo verificável e limites explícitos de arquivos, módulos ou sistemas.
- Sempre que possível, frentes paralelas devem usar branches próprias e PRs independentes.
- Evitar que duas frentes editem simultaneamente o mesmo arquivo ou a mesma responsabilidade lógica.
- Quando houver dependência, declarar a ordem: bloqueada por, depende de ou aguardando revisão de.
- Não duplicar implementação ou teste que já esteja em andamento; primeiro avaliar se a frente existente pode ser complementada.
- Alterações transversais devem ser combinadas com as frentes afetadas antes de editar interfaces, schemas, identificadores, caminhos ou contratos compartilhados.

### 15.4 Registro de início, progresso e conclusão

- No início, registrar responsável/agente, objetivo, branch, arquivos/módulos, dependências, conflitos conhecidos e critério de aceite.
- Durante a execução, atualizar o registro quando escopo, arquivos ou bloqueios mudarem.
- Ao concluir, registrar resumo das alterações, arquivos tocados, branch e commit, testes executados e resultados, links de CI/PR, limitações e pendências.
- Se a tarefa for interrompida, registrar explicitamente o que foi feito, o que falta e como retomar, sem declarar conclusão.
- Relatos devem distinguir fatos observados, hipóteses e itens ainda não verificados.

### 15.5 Regras de edição e integração

- Não editar diretamente `main` para tarefas de produção ou documentação coordenada; usar branch própria e revisão por PR.
- Não fazer merge, rebase destrutivo, force-push, reset, exclusão ou substituição de arquivos/branches sem autorização explícita aplicável.
- Não sobrescrever alterações de outra frente. Antes de atualizar arquivo existente, recuperar a versão atual e seu SHA; se houver mudança concorrente, comparar e reconciliar.
- Manter PRs abertas e seus estados de revisão/CI visíveis; PR aberta não significa trabalho concluído.
- Não incorporar automaticamente uma PR em outra nem misturar objetivos independentes apenas para simplificar publicação.
- Executar validações adequadas ao escopo e vincular resultados ao commit exato avaliado. Não alegar que testes passaram se estiverem pendentes, ignorados ou executados em outro commit.

### 15.6 Sincronização GitHub ↔ Biblioteca

1. Antes de sincronizar, recuperar as duas versões completas e identificar seus commits/versões.
2. Comparar conteúdo e incorporar apenas diferenças intencionais, preservando decisões, histórico e registros válidos.
3. Atualizar a Biblioteca a partir de uma versão consolidada e identificável; registrar a versão/commit GitHub que ela espelha.
4. Publicar no GitHub por branch e PR, preservando revisão e histórico.
5. Não usar sincronização cega, substituição integral ou “última gravação vence”.
6. Se a comparação revelar conflito não resolvido, interromper sincronização e documentar o conflito para decisão.
7. Para o Plano Mestre, não substituir cegamente o documento da Biblioteca: reconciliar o corpo integral, manter uma única cópia canônica na Biblioteca e preservar histórico de versão.
8. Conferir as duas cópias após a atualização. Se uma plataforma falhar, registrar sincronização parcial, sem afirmar que estão sincronizadas.

### 15.7 Encerramento e passagem de contexto

Toda janela/agente deve terminar sua participação com nota de passagem contendo estado atual, branch/commit, arquivos alterados, PR/CI, testes, bloqueios e próxima ação recomendada. A próxima janela deve ler essa nota e reconfirmar o estado no GitHub antes de continuar.

### 15.8 Salvaguardas permanentes

- Nenhum merge é autorizado por este protocolo.
- Autorização para tarefa documental não autoriza alterações de gameplay, builds, APKs, saves, configurações destrutivas ou repositórios/projetos distintos.
- Preservar identidade independente de Tobias City e não misturar artefatos de Cyberika ModXambex.
- Na dúvida sobre conflito, procedência, compatibilidade ou escopo, preservar o estado atual e pedir esclarecimento em vez de sobrescrever.

**Regra operacional:** começar consultando e registrando; trabalhar em escopo isolado; terminar documentando evidências e passagem de contexto.

## 16. Histórico de reconciliação e sincronização documental

### 16.1 Diferenças identificadas em 26/12/2026

- O Plano Mestre da Biblioteca possuía 205 linhas e incluía o protocolo de coordenação na seção 9, além de notas de sincronização e isolamento entre projetos.
- O Plano Mestre do GitHub na branch de produção possuía 385 linhas e continha estrutura de repositório, linha de versões, branches, arquitetura, inventário, cartografia, regras de sistemas, critérios Android, marcos, estado e referências.
- As duas cópias não eram equivalentes; os números de linhas indicavam diferença de extensão, não equivalência de conteúdo.
- A PR #8 propõe levar o protocolo ao GitHub, mas está aberta e não integrada. O rascunho consolidado incorpora o protocolo para revisão documental, sem declarar a PR integrada. O commit documental histórico associado à PR #8 é `a3bcc711e1c7022f9f97bf345e9d5163d409356a`; esse identificador não representa o commit atual da branch de produção.
- O workflow histórico `51991740244` concluiu com `completed / success` no commit `33b90cf88fce7b57ff8b451e03b1c45aa92f2295` e gerou uma prévia visual/debug Android; não equivale à build completa de gameplay nem comprova teste físico.
- Os workflows `51993791577` e `51993791574` estavam descritos como pendentes na cópia antiga da Biblioteca; foram corrigidos neste rascunho para `completed/success`, com o commit exato e os limites do que comprovaram.
- Os registros antigos de workflow, falhas e percentuais foram preservados como histórico, não como estado atual.
- A Release GitHub `visual-references-56` contém pacote ZIP e catálogo; a Biblioteca possui catálogo e manifesto na pasta Acervo Visual, mas não o ZIP agregado. Não afirmar equivalência integral dos acervos.

### 16.2 Estado das cópias e proteção dos originais

Esta versão 2.1 foi aprovada pelo titular e passa a ser a referência oficial do Plano Mestre. A cópia canônica da Biblioteca e o arquivo `docs/plano-mestre-tobias-city.md` na branch de produção devem refletir este conteúdo. O histórico anterior permanece preservado pelas versões da Biblioteca e pelos commits do GitHub.

Referências dos originais consultados:
- Biblioteca: `/Tobias City/Plano_Mestre_Tobias_City.md` — versão recuperada com 205 linhas.
- GitHub: `docs/plano-mestre-tobias-city.md` — branch `development/0.10.1-full-gameplay-integration`, blob SHA `42bc10564980f8ac32fe950c865e81c828f2d184`.
- PR #8: https://github.com/pvchambinho/Tobias-City-A-Terra-do-Nunca/pull/8

**Estado desta versão:** Plano Mestre 2.1 aprovado e destinado à sincronização documental na Biblioteca e no GitHub. Esta publicação altera somente a documentação; nenhuma PR é integrada e nenhum código, cena, dado de jogo, build ou gameplay é alterado.