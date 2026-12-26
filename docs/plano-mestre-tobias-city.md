# Tobias City — A Terra do Nunca
# Plano Mestre do Projeto

**Documento central de direção, organização e acompanhamento da produção**  
**Data da consolidação inicial:** 26/12/2026  
**Repositório oficial:** https://github.com/pvchambinho/Tobias-City-A-Terra-do-Nunca
**Titular do projeto:** conta GitHub `pvchambinho` (conta de apoio à `danielchambinho`; não autoriza misturar projetos ou alterar repositórios da conta principal de Cyberika).  
**Branch de produção:** `development/0.10.1-full-gameplay-integration`  
**Projeto Godot atual:** `development/0.10.0/`  
**Engine:** Godot 4.3  
**Plataforma-alvo:** Android

> Este é o documento vivo do projeto. É o único documento que deve receber atualizações frequentes de direção, prioridades e estado geral. Os demais documentos e materiais são referências estáveis, especificações ou registros históricos; só devem ser alterados quando uma decisão estrutural ou uma correção documental realmente exigir.

---

## 1. Visão e objetivo final

Construir **Tobias City — A Terra do Nunca**, um jogo mobile de ação e RPG cyberpunk isométrico em 3D, com identidade própria e ambientação inspirada na cidade de Tobias Barreto, Sergipe.

A referência de experiência é a categoria de qualidade, leitura visual, exploração e sistemas encontrada em jogos como Cyberika, mas o produto deve ter identidade, mapas, personagens, modelos, texturas, interface, áudio, narrativa e conteúdo originais.

O objetivo não é entregar apenas uma demonstração visual, uma cena bonita ou um APK que apenas abre. O objetivo é chegar a um jogo funcional, consistente e jogável, instalável e testável em um aparelho Android.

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

- Tobias City é o projeto principal da conta GitHub `pvchambinho`.
- A conta `pvchambinho` apoia a conta `danielchambinho`; propriedade e autorização continuam específicas de cada repositório. Não transferir, mover, excluir ou alterar conteúdo em repositórios da conta `danielchambinho` durante o trabalho de Tobias City.
- **ModXambex** é uma identidade histórica. Seus arquivos devem ser classificados pela origem e pelo conteúdo, não apenas pelo nome.
- **Cyberika ModXambex / Cyberika Mod Menu** é um projeto separado, principal da conta `danielchambinho`. Não misturar seus códigos, pacotes, APKs, workflows ou documentação com Tobias City.
- **Cyberika Local Companion** é ferramenta auxiliar do projeto Cyberika Mod Menu, não um projeto principal e não parte de Tobias City.
- A presença de um nome histórico ModXambex no código de Tobias City não altera a identidade do jogo; preservar identificadores internos até análise de dependências.
- O repositório contém um ZIP Android histórico chamado `Cyberika_ModXambex_Android_Project_0.3.1.zip`, cujo inventário interno é de um app Gradle/WebView com package path `com.modxambex.neondistrict`. Ele não é o projeto Godot Tobias City. Está classificado como isolado/não utilizar/não modificar até confirmação de destino pelo titular do projeto Cyberika. Ver `docs/classificacao-arquivos-historicos.md`.

## 3. Identidade e limites do produto

1. O produto é **Tobias City — A Terra do Nunca**. Tobias City é independente de Cyberika Mod Menu e de Cyberika Local Companion.
2. O jogo é predominantemente offline e single-player. Ranking, rivais e metas compartilhadas do Jogo do Anjo são simulações locais; não devem ser apresentados como multiplayer ou sincronização com servidor.
3. Cyberika é referência de experiência e linguagem visual, não fonte de assets. Não copiar modelos, texturas, mapas, áudio, marcas ou conteúdo protegido.
4. Tobias Barreto é a matriz geográfica, histórica e cultural. Fatos documentados devem ser separados de personagens, facções e acontecimentos ficcionais.
5. Não inventar limites de bairros, coordenadas, geometrias, ligações viárias ou atribuições territoriais sem evidência cartográfica verificável.
6. O deslocamento principal é físico e contínuo. Não transformar a navegação entre bairros em seleção de botões com teletransporte.
7. A residência permanece na região da Lagoa da Porta. A referência à Travessa Maria Alves de Menezes/Maria Mulata é apenas auxílio cartográfico, sem homenagem ou foco narrativo associado.
8. O Anjo é proprietário da boate em Downtown. O Jogo do Anjo deve manter coerência com esse local e personagem.
9. O ModXambex Assist permanece como recurso opcional, flutuante e reativável; não pode ser obrigatório para a progressão.
10. Não enviar APK ou artefato ao usuário sem solicitação expressa. Avisar claramente quando uma build Android completa de teste estiver pronta.

## 4. Organização oficial do repositório

Repositório oficial:  
https://github.com/pvchambinho/Tobias-City-A-Terra-do-Nunca

### Estrutura atual e função de cada área

| Caminho | Função | Tratamento |
|---|---|---|
| `.github/workflows/` | Builds, validações e geração de assets | Manter junto do código e revisar quando o pipeline mudar |
| `development/0.10.0/` | Projeto Godot usado pela branch de produção atual | Código, cenas, dados, modelos e recursos ativos |
| `development/0.9.3/` | Base funcional legada e referência de migração | Preservar; não substituir nem apagar |
| `development/0.9.2/` | Histórico anterior de progressão e salvamento | Preservar como legado |
| `tools/cartography/` | Ferramentas e testes de processamento cartográfico | Manter como ferramenta técnica |
| `docs/` | Plano Mestre e documentos de referência | Manter organizado; evitar documentos paralelos de status |
| GitHub Release `visual-references-56` | Acervo visual oficial de 56 imagens, catálogo PDF e ZIP | Manter como pacote de referência; não duplicar os arquivos pesados no código |
| ZIPs históricos na raiz | Pacotes antigos 0.3.1 e snapshot 0.8.0 | Classificar como legado; não apagar antes de conferir conteúdo e dependências |

### Estrutura documental desejada

A organização documental deve convergir para esta lógica, preservando os arquivos existentes até que sua classificação e conteúdo sejam conferidos:

- **Plano Mestre:** único documento vivo, com visão, estado atual, prioridades, decisões e próximos marcos.
- **Referências permanentes:** conceito e direção de arte, atlas histórico-territorial, evidências cartográficas, especificações de sistemas, contrato de salvamento/migração, critérios de aceite e catálogo de referências visuais.
- **Histórico:** documentos de versões anteriores, medições antigas, registros de integração e evidências de CI que não representam mais o estado atual.
- **Código e testes:** fonte definitiva para saber o que está implementado; documentos não devem duplicar listas extensas de funções e arquivos.

Não mover, renomear ou excluir diretórios do projeto Godot nesta consolidação documental. Em particular, a pasta do projeto continua chamada `development/0.10.0/` enquanto não houver uma migração técnica planejada para renomeá-la com segurança.

## 5. Como os documentos devem funcionar

### 4.1 Documento vivo

Este Plano Mestre é o ponto de consulta para:
- objetivo e limites do produto;
- branch de produção e bases preservadas;
- estado geral confirmado;
- marcos concluídos e pendentes;
- prioridades atuais e dependências;
- decisões novas que alterem o rumo do projeto;
- links para código, referências e evidências relevantes.

Atualizar este documento quando um marco importante for validado, uma prioridade mudar, uma decisão for aprovada ou uma entrega for aceita. Não atualizar por cada commit, pequeno ajuste, execução de workflow ou alteração de asset.

### 4.2 Referências estáveis

Os documentos técnicos, cartográficos, conceituais e de critérios devem guardar conhecimento que não muda a cada ciclo. Corrigir apenas erros factuais, links quebrados, contradições ou decisões que tenham sido formalmente substituídas.

### 4.3 Histórico

Registros de versões e testes antigos devem permanecer preservados para rastreabilidade, mas não podem ser tratados como status atual. Percentuais antigos e regras de produção já substituídas são históricos, não metas nem indicadores vigentes.

### 4.4 Fonte de verdade

Em caso de divergência, usar esta ordem:
1. Código, dados e cenas da branch de produção atual.
2. Testes automatizados e logs dos workflows executados no mesmo commit.
3. Testes documentados em aparelho Android físico.
4. Este Plano Mestre para direção, prioridades e estado consolidado.
5. Documentos de referência para regras e decisões permanentes.
6. Documentos históricos apenas como contexto da evolução.

A existência de um script, cena, modelo, tela ou arquivo não prova que a funcionalidade esteja concluída. Exigir teste funcional adequado e, quando aplicável, validação visual e em aparelho.

## 6. Base técnica e versões preservadas

### Linha de evolução

- **0.3.1:** pacote Android histórico ModXambex, mantido como referência antiga.
- **0.8.0:** versão Android anteriormente testada pelo usuário e considerada simples, mas funcional.
- **0.9.2:** evolução intermediária de sistemas e salvamento.
- **0.9.3:** referência funcional legada para progressão e migração de saves.
- **0.10.0:** reconstrução técnica em Godot 4.3, com fundação 3D, mundo, cenas e sistemas.
- **0.10.1:** etapa de integração, ampliação de conteúdo, estabilização, acabamento e preparação da build Android completa de teste.

### Branches

- `development/0.10.1-full-gameplay-integration`: branch ativa de produção.
- `development/0.9.3-save-progression`: referência funcional e base legada para migração.
- `development/0.9.2-weekly-save-fixes`: histórico anterior.
- `development/0.10.0-visual-world-apartment`: histórico da fundação visual.
- `build/0.8.0-first-test`: histórico da versão de teste 0.8.0.
- `development/tobias-city-full-game`: branch histórica com plano anterior; não é a branch de produção atual.
- `main`: branch padrão do repositório, não deve ser confundida automaticamente com a branch de produção.

A branch de produção e a branch `main` estavam divergentes na comparação consultada em 26/12/2026. Antes de qualquer sincronização ou merge, comparar os commits e preservar as alterações de ambos os lados. Não forçar atualização de referência nem sobrescrever a branch principal.

### Arquitetura atual conhecida

- Godot 4.3.
- Renderizador GL Compatibility.
- Viewport de referência 1280×720.
- Cena principal: `res://scenes/visual_foundation.tscn`.
- Projeto fonte atualmente em `development/0.10.0/`.
- Serviços/autoloads identificados: AudioManager, SaveManager, BackupManager, EconomyManager, EquipmentManager, AngelGameManager, MissionManager e PremiumPassManager.

## 7. Inventário funcional — leitura consolidada

A branch de produção contém uma base significativa de código, dados e cenas. A classificação abaixo indica fundação presente, não aceite final automático.

### Sistemas e gameplay

- Movimento do protagonista, controles móveis, interação e corrida.
- Combate do jogador, IA de inimigos, ataques melee/ranged, dano, hit-stun e animações.
- Progressão, XP, recompensas, inventário e catálogo de itens.
- Equipamentos, armas, proteções e atributos.
- Economia, mercado, crafting, clínica e consumíveis.
- Missões e contratos orientados a dados.
- Salvamento local, backups, recuperação e migração inicial do formato legado 0.9.3.
- Jogo do Anjo offline, com pontuação, metas, ciclo semanal, ranking simulado e recompensas.
- Passe Premium com estrutura de níveis e recompensas.
- ModXambex Assist opcional.

### Mundo, personagens e apresentação

- Fundação de mundo contínuo graybox, com Centro e quatro zonas.
- Estrutura territorial de jogo aprovada: 16 bairros distribuídos entre quatro zonas; oito gangues no total, duas por zona, disputam e controlam pontos estratégicos entre bairros.
- Modelos 3D do protagonista e inimigos, com controlador de animação.
- Módulos de rua, fachadas, mobiliário, sinalização e infraestrutura urbana.
- Residência explorável na região da Lagoa da Porta.
- Boate do Anjo em Downtown e primeiros interiores.
- Contatos iniciais de rua, incluindo Maya, Dr. Ícaro e Razor.
- HUD, minimapa, painéis de sistemas e áudio com buses e efeitos originais em evolução.

### Limites conhecidos

- A base do mundo ainda contém graybox e módulos que precisam de acabamento artístico, variedade e inspeção visual.
- O mapa 150×150 é uma fundação de produção, não a representação final da sede municipal.
- A referência acadêmica da UFS (2022) descreve uma classificação territorial real com Centro, bairros nomeados e Zona de Expansão. Essa classificação é contexto cartográfico e histórico, não regra para a estrutura de gameplay. O desenho ficcional aprovado para Tobias City é fixo: 16 bairros de jogo distribuídos em quatro zonas e oito gangues (duas por zona) que controlam pontos estratégicos entre bairros. A nomenclatura e os limites jogáveis podem ser adaptados à ficção, mantendo separados os fatos reais e a geografia inventada. Fonte de contexto: https://ri.ufs.br/bitstream/riufs/18650/2/KAROLAINE_SANTOS_SILVA.pdf
- A campanha, diálogos, NPCs, interiores, estabelecimentos, patrulhas e conteúdo de cada zona ainda precisam de expansão e integração.
- O Jogo do Anjo e seus rankings/metas compartilhadas são locais e simulados.
- A migração do save 0.9.3 já tem implementação e testes por fixture, mas precisa continuar protegida e ser validada com cópias reais de saves e em Android.
- A prévia Android existente é uma prévia visual/debug; não equivale à build completa de gameplay.

## 8. Mundo e identidade territorial

A cidade deve ser uma reimaginação cyberpunk ficcional da sede de Tobias Barreto, mantendo a geografia real como matriz espacial e cultural, sem limitar a organização territorial do jogo à nomenclatura administrativa encontrada em uma fonte específica.

### Estrutura territorial de jogo aprovada

- **16 bairros** compõem o território urbano jogável.
- Os 16 bairros são organizados em **quatro zonas**.
- Existem **oito gangues**, com **duas gangues em cada zona**.
- As gangues disputam e controlam **pontos estratégicos entre os bairros**. O controle territorial acontece por esses pontos e suas conexões; não é uma divisão simples de uma gangue para cada bairro.

### Estado atual comprovado no repositório

- O atlas já declara 16 slots de gameplay (`bairro_01` a `bairro_16`), distribuídos quatro por zona.
- O roster de dados já contém quatro facções e oito gangues, duas por zona.
- O atlas contém oito pontos de controle iniciais, dois por zona, cada um associado a uma gangue e ligado conceitualmente a um par de bairros.
- Os nomes e a correspondência geográfica dos 16 slots ainda são provisórios; os pares dos pontos ainda não representam coordenadas validadas.
- A captura de pontos está descrita como modelo de dados, mas a mecânica de captura em tempo de execução ainda não está implementada. Portanto, estrutura de dados existente não deve ser anunciada como domínio territorial jogável concluído.
- O **Centro** funciona como núcleo urbano, comercial e narrativo, conectado aos bairros e às zonas. Não deve ser contado como um 17º bairro sem uma decisão explícita de design.

### Verificação estrutural recente — 26/12/2026

- O teste integrado da cena principal verifica **16 quadras/edifícios territoriais** instanciados a partir do módulo original `zone_residential_block.glb`, com 16 colisores independentes e distribuição entre as quatro zonas. Isso confirma a quantidade de instâncias e sua estrutura física; não significa 16 modelos arquitetônicos únicos — o mesmo módulo é reutilizado.
- A avenida central tem seis edifícios originais com envelopes de colisão conferidos pelo teste da cena. O Centro também verifica 16 módulos de pavimentação, além de fachadas prioritárias da clínica e da feira têxtil.
- A revisão do atlas encontrou uma chave divergente no validador: o código procurava `keep_real_cartography_separate_from_gameplay`, mas o JSON declara `keep_real_cartography_separate_from_gameplay_slots`. A chave foi corrigida no validador.
- O validador territorial agora exige exatamente oito pontos de controle, dois por zona, com dois bairros distintos pertencentes à própria zona e proprietário associado à zona correta. A execução de CI iniciada após essa correção ainda precisa concluir antes de registrar aprovação.
- O acervo visual da Biblioteca foi conferido pelo manifesto e pelo catálogo: 56 arquivos no total, sendo 50 capturas de referência do jogo, quatro capturas de fluxos GitHub e dois materiais suplementares de Tobias City. As capturas de Cyberika são referências de experiência/interface, não assets para copiar. O material suplementar inclui a arte conceitual Distrito Neon e uma captura do Tobias City em execução.
- O catálogo não substitui a revisão individual de cada imagem e sua associação a sistemas/cenas. Essa rastreabilidade visual permanece como tarefa de acabamento.

- A distribuição de bairros, fronteiras de zona, pontos de controle, rotas e áreas de influência deve ser definida de forma coerente com a geografia e com a jogabilidade. Não inventar nomes ou limites reais; quando a organização for ficcional, identificá-la como tal.
- Ruas, quadras e setores conectados; transições discretas de carregamento são permitidas, teletransporte como navegação principal não.
- Residência do protagonista na região da Lagoa da Porta.
- Boate do Anjo localizada em Downtown.

### Referências culturais e urbanas

O atlas existente reúne referências como Igreja Matriz, Praça do Cruzeiro, Avenida 7 de Junho, Memorial de Tobias Barreto, Praça Coronel Luís Antônio, Feira da Coruja, Parque Municipal Lagoa da Porta, Praça Tomé Dantas e a tradição local de bordados e confecções.

Usar essas referências com respeito, distinguindo dados reais de adaptações ficcionais. Não atribuir crimes, corrupção, tragédias ou condutas negativas a pessoas reais.

### Cartografia — regra de validação

Priorizar cartografia municipal atual e arquivos geoespaciais oficiais. IBGE, UFS e SEPLAN/Observatório de Sergipe são fontes complementares com finalidades e escalas distintas. Mapas de setores censitários não são limites de bairros. Posições aproximadas descritas em texto não são coordenadas nem polígonos.

Antes de fechar a camada de inspiração geográfica:
1. obter ou confirmar a base municipal de bairros e logradouros;
2. conferir malha viária, quadras, drenagem e acessos;
3. registrar sistema de coordenadas, data, escala, fonte e licença;
4. validar visualmente a geometria antes de criar setores jogáveis;
5. sobrepor a organização ficcional das quatro zonas, 16 bairros e pontos de controle das oito gangues sem confundir essas regras de gameplay com limites administrativos oficiais.

## 9. Sistemas e regras permanentes

### Salvamento e migração

- Preservar a branch 0.9.3 e os saves de referência.
- Criar backup antes de conversão ou gravação.
- Manter versão explícita do schema e migração idempotente.
- Não duplicar recompensas nem perder moedas, inventário, equipamento, missões, contratos, interiores ou progresso semanal.
- Bloquear gravação quando a leitura/migração falhar sem backup recuperável.
- Testar save novo, save parcial, save avançado, arquivo corrompido, versão desconhecida, restauração e rollback.

### Economia e progressão

- Créditos: moeda comum.
- Hypercoins: moeda/itens especiais.
- Fichas do Arcanjo: vinculadas ao Jogo do Anjo.
- Validar custos, saldo, materiais, recompensas, resgates únicos, crafting, consumo e persistência.
- Valores de sandbox ou testes não devem ser tratados como balanceamento final.

### Jogo do Anjo

- Atividade offline e single-player.
- Busca em lixeiras/contentores, eliminação de inimigos, pontuação, metas, ranking local simulado, ciclos semanais e recompensas.
- O Anjo permanece associado à boate de Downtown.
- Não anunciar multiplayer, ranking online ou metas sincronizadas sem uma decisão futura explícita e uma implementação real.

### Loja fantasma

Quando o jogador usar a entrada da loja padrão, o acesso original deve ser interceptado e encaminhado para a loja fantasma. A loja fantasma deve funcionar como substituta da loja padrão, preservando o fluxo natural de entrada e as interações esperadas, sem exigir que o jogador escolha uma entrada alternativa.

## 10. Critério de entrega Android testável

A versão Android de teste só deve ser anunciada como pronta quando os pontos aplicáveis abaixo estiverem comprovados na mesma build:

1. Projeto Godot importa e inicia sem erros bloqueadores.
2. Regressão automatizada relevante passa no commit que originou a build.
3. APK debug é exportado e sua integridade, pacote e assinatura são verificados.
4. Inicialização, cena jogável, protagonista, controles táteis e HUD estão conectados.
5. Movimento, combate, interações, missões e sistemas essenciais funcionam juntos.
6. Salvamento, carregamento, backup e retomada funcionam sem perda de progresso.
7. Não há falhas conhecidas bloqueadoras nos sistemas integrados.
8. Limitações que ainda exigem teste físico ficam explicitamente registradas.

A build gerada pelo CI não prova sozinha qualidade visual, FPS, aquecimento, memória, estabilidade prolongada, legibilidade ou funcionamento em aparelho real. A validação física deve registrar aparelho, versão Android, duração e resultados.

## 11. Plano de produção por marcos

O projeto avança por dependências reais, permitindo trabalho paralelo. Não usar percentuais como indicador nem como bloqueio.

### Marco A — consolidar a base de gameplay
- Confirmar protagonista, movimento, combate, IA, dano, hit-stun e animações.
- Integrar progressão, inventário, equipamento, economia, crafting e clínica.
- Conectar missões, contratos, NPCs e recompensas.
- Validar Jogo do Anjo e Passe Premium em fluxo jogável.

### Marco B — consolidar mundo e conteúdo
- Validar a integração dos edifícios e módulos de rua no mundo.
- Evoluir Centro, 16 bairros e quatro zonas com geografia de referência verificada e organização de jogo coerente.
- Definir e integrar os pontos de controle e as áreas de influência das oito gangues.
- Finalizar residência, boate, lojas, interiores e entradas físicas.
- Ampliar personagens, facções, gangues, patrulhas, veículos e atividades.
- Substituir graybox prioritário por arte final ou por módulos de qualidade aprovada.

### Marco C — integração e preservação
- Integrar sistemas em uma única experiência, sem painéis isolados que não conversem com o mundo.
- Validar save/load, migração, backup, recuperação e prevenção de duplicidade.
- Executar regressão depois de alterações relevantes e corrigir regressões antes de ampliar escopo dependente.

### Marco D — acabamento e Android
- Finalizar HUD, minimapa, áudio, efeitos, iluminação, materiais e acessibilidade.
- Medir e otimizar desempenho no renderer escolhido.
- Gerar APK completo de gameplay, validar pacote e assinatura.
- Preparar instruções de instalação e roteiro de teste físico.
- Avisar o usuário explicitamente quando a versão Android de teste estiver pronta; não enviar o APK sem pedido.

## 12. Estado confirmado na consolidação de 26/12/2026

- Repositório oficial identificado como `pvchambinho/Tobias-City-A-Terra-do-Nunca`.
- Branch de produção consultada: `development/0.10.1-full-gameplay-integration`.
- A branch de produção contém o projeto Godot em `development/0.10.0/`, documentação, workflows e ferramentas cartográficas.
- A Release `visual-references-56` contém o catálogo PDF e o ZIP das 56 imagens de referência.
- Execução de validação `51981700304`: concluída com sucesso.
- Execução de prévia Android `51981700221`: concluída com sucesso; trata-se de prévia visual/debug, não de build completa de gameplay nem de teste físico.
- As execuções `51979704767` e `51979767007` aparecem como falhas históricas em commits anteriores; não devem ser confundidas com as execuções mais recentes bem-sucedidas. Falhas antigas não são apagadas da história, e uma execução posterior só as supera para o commit e os testes que efetivamente cobriu.
- A comparação consultada entre `main` e a branch de produção indicou divergência. Sincronizações devem ser feitas por comparação e merge cuidadoso, sem force push.

**Próxima prioridade consolidada:** continuar a integração funcional e visual no branch de produção, conferir a integração dos edifícios no commit atual, manter a regressão verde e avançar para uma build Android completa de gameplay. A prévia visual não deve ser apresentada como entrega final.

## 13. Referências oficiais e documentos existentes

Os documentos abaixo devem ser preservados e tratados como referências ou histórico, não como planos paralelos que precisam de atualização a cada avanço:

### Conceito e direção
- `docs/0.10.1-plano-conceito-tobias-city.md` — visão do produto e direção estratégica.
- `docs/0.10.0-plano-mestre-visual-e-producao.md` — plano de reconstrução visual da versão 0.10.0; referência histórica.

### Território e cartografia
- `docs/0.10.0-atlas-territorial-historico.md` — atlas histórico e narrativo.
- `docs/0.10.1-cartographic-evidence.md` — fontes e evidências cartográficas.

### Sistemas, integração e critérios
- `docs/0.10.1-plano-tecnico-tobias-city.md` — inventário e especificação técnica detalhada; contém registros históricos e deve ser consultado como referência, não como segundo plano vivo.
- `docs/0.10.0-registro-integracao-0.9.3.md` — histórico de integração e migração dos sistemas legados.
- `docs/0.10.1-finalization-gates.md` — critérios técnicos de aceite e histórico de evidências de validação.

### Histórico de produção
- `docs/0.10.0-registro-validacao-visual-etapa-2.md` — registro histórico de maturidade visual; percentuais e gates antigos não estão vigentes.
- `docs/0.10.1-registro-medicao-historica.md` — registro histórico de medição; não usar percentuais como status atual.
- `docs/0.10.1-production-charter.md` — diretriz de produção incorporada a este Plano Mestre.

### Acervo visual
- GitHub Release: https://github.com/pvchambinho/Tobias-City-A-Terra-do-Nunca/releases/tag/visual-references-56

### Classificação de arquivos históricos
- `docs/classificacao-arquivos-historicos.md` — identifica artefatos Tobias City e arquivos de identidade ModXambex que não devem ser confundidos com Cyberika ModXambex.
- Catálogo: `Catalogo_Visual_Tobias_City_56_Imagens.pdf`
- Pacote: `Tobias_City_Acervo_Visual_56_Imagens.zip`

### Fontes cartográficas e históricas
- IBGE — Mapa Municipal Estatístico de Tobias Barreto, Censo 2022: https://geoftp.ibge.gov.br/cartas_e_mapas/mapas_para_fins_de_levantamentos_estatisticos/censo_demografico_2022/mapas_municipais_estatisticos/SE/tobias_barreto_2807402/tobias_barreto_2807402_mme_a0.pdf
- Prefeitura de Tobias Barreto — História: https://tobiasbarreto.se.gov.br/site/cidade/historia
- Prefeitura de Tobias Barreto — Geografia: https://tobiasbarreto.se.gov.br/site/cidade/geografia
- Prefeitura de Tobias Barreto — Turismo: https://tobiasbarreto.se.gov.br/site/cidade/turismo
- UFS — estudo territorial citado no atlas: https://ri.ufs.br/bitstream/riufs/18650/2/KAROLAINE_SANTOS_SILVA.pdf
- SEPLAN/Observatório de Sergipe — Cartas Imagem: https://observatorio.se.gov.br/cartas-imagem/
- SEPLAN/Observatório de Sergipe — Base Cartográfica de Sergipe: https://observatorio.se.gov.br/base-cartografica-de-sergipe/

---

## 14. Regras de manutenção deste Plano Mestre

- Atualizar somente quando houver mudança real de direção, prioridade, decisão, marco validado ou estado geral relevante.
- Não inserir diário de commits nem listas extensas de execuções; apontar para evidências específicas quando necessário.
- Não manter percentuais de progresso.
- Não repetir o conteúdo integral dos documentos de referência.
- Não criar outro plano mestre ou plano técnico paralelo para o mesmo objetivo.
- Preservar documentos e branches antigos até que a necessidade de arquivamento, remoção ou migração seja analisada.
- Manter este arquivo como a referência central do projeto e sincronizar sua cópia de trabalho na Biblioteca do ChatGPT quando essa cópia for atualizada.


## 15. Protocolo de coordenação entre janelas e agentes

Este protocolo é obrigatório para qualquer pessoa, janela do ChatGPT, agente ou automação que trabalhe neste repositório ou nos documentos do projeto. Seu objetivo é evitar retrabalho, conflitos de edição, perda de decisões e sobrescrita de trabalho em andamento.

### 15.1 Fonte oficial e precedência

- Este Plano Mestre é a referência central para direção, prioridades, decisões e coordenação.
- O GitHub é a fonte oficial do estado versionado: código, dados, cenas, branches, commits, pull requests, workflows e evidências.
- A Biblioteca mantém uma cópia de trabalho/sincronização deste Plano Mestre. Ela não deve ser tratada como mais recente sem comparação explícita com o GitHub.
- O Plano Técnico, o Plano Conceito e documentos especializados complementam este Plano Mestre; não devem ser sobrescritos para resolver divergências sem necessidade.
- Em caso de divergência, comparar datas, versões, commits e conteúdo. Preservar as informações válidas de ambos os lados e registrar a decisão; nunca escolher uma versão apenas por seu nome ou localização.

### 15.2 Consulta obrigatória antes de começar

Antes de editar qualquer arquivo, iniciar implementação ou executar uma tarefa que possa conflitar com outra frente, o agente/janela deve:

1. Ler este Plano Mestre e os documentos técnicos diretamente relacionados à tarefa.
2. Consultar branches, commits recentes, pull requests abertas, revisões e workflows ativos/recém-concluídos.
3. Verificar se há outra tarefa em andamento no mesmo módulo, arquivo, cena, sistema ou conjunto de testes.
4. Identificar alterações ainda não integradas e não presumir que uma PR aberta já esteja incorporada à branch de produção.
5. Registrar no início da tarefa uma declaração curta de escopo, branch de trabalho, arquivos/módulos previstos, dependências e possíveis conflitos.

Se não for possível determinar o estado de outra frente, não sobrescrever os arquivos em disputa: escolher trabalho independente ou solicitar coordenação.

### 15.3 Separação de responsabilidades

- Cada tarefa deve ter um objetivo verificável e limites explícitos de arquivos, módulos ou sistemas.
- Sempre que possível, frentes paralelas devem usar branches próprias e PRs independentes.
- Evitar que duas frentes editem simultaneamente o mesmo arquivo ou a mesma responsabilidade lógica.
- Quando houver dependência, declarar a ordem: bloqueada por, depende de, ou aguardando revisão de.
- Não duplicar uma implementação ou teste que já esteja em andamento; primeiro avaliar se a frente existente pode ser complementada.
- Alterações transversais devem ser combinadas com as frentes afetadas antes de editar interfaces, schemas, identificadores, caminhos ou contratos compartilhados.

### 15.4 Registro de início, progresso e conclusão

- No início, registrar: responsável/agente, objetivo, branch, arquivos/módulos, dependências, conflitos conhecidos e critério de aceite.
- Durante a execução, manter o registro atualizado quando o escopo, os arquivos ou os bloqueios mudarem.
- Ao concluir, registrar: resumo das alterações, arquivos tocados, branch e commit, testes executados e respectivos resultados, links de CI/PR, limitações e pendências.
- Se a tarefa for interrompida, registrar explicitamente o que foi feito, o que falta e como retomar, sem declarar conclusão.
- Relatos devem distinguir fatos observados, hipóteses e itens ainda não verificados.

### 15.5 Regras de edição e integração

- Não editar diretamente a branch main para tarefas de produção ou documentação coordenada; usar branch própria e revisão por PR.
- Não fazer merge, rebase destrutivo, force-push, reset, exclusão ou substituição de arquivos/branches sem autorização explícita aplicável.
- Não sobrescrever alterações de outra frente. Antes de atualizar arquivo existente, recuperar a versão atual e seu SHA; se houver mudança concorrente, comparar e reconciliar.
- Manter PRs abertas e seus estados de revisão/CI visíveis; PR aberta não significa trabalho concluído.
- Não incorporar automaticamente uma PR em outra nem misturar objetivos independentes apenas para simplificar a publicação.
- Executar validações adequadas ao escopo e vincular os resultados ao commit exato avaliado. Não alegar que testes passaram se estiverem pendentes, ignorados ou executados em outro commit.

### 15.6 Sincronização GitHub ↔ Biblioteca

1. Antes de sincronizar, recuperar as duas versões completas e identificar seus commits/versões.
2. Comparar o conteúdo e incorporar apenas as diferenças intencionais, preservando decisões, histórico e registros válidos.
3. Atualizar a Biblioteca a partir de uma versão consolidada e identificável; registrar a versão/commit do GitHub que ela espelha.
4. Publicar no GitHub por branch e PR, preservando a revisão e o histórico.
5. Não usar sincronização cega, substituição integral ou “última gravação vence”.
6. Se a comparação revelar conflito não resolvido, interromper a sincronização e documentar o conflito para decisão.

### 15.7 Encerramento e passagem de contexto

Toda janela/agente deve terminar sua participação com uma nota de passagem contendo estado atual, branch/commit, arquivos alterados, PR/CI, testes, bloqueios e próxima ação recomendada. A próxima janela deve ler essa nota e reconfirmar o estado no GitHub antes de continuar.

### 15.8 Salvaguardas permanentes

- Nenhum merge é autorizado por este protocolo.
- A autorização para uma tarefa documental não autoriza alterações de gameplay, builds, APKs, saves, configurações destrutivas ou repositórios/projetos distintos.
- Preservar identidade independente de Tobias City e não misturar artefatos de Cyberika ModXambex.
- Na dúvida sobre conflito, procedência, compatibilidade ou escopo, preservar o estado atual e pedir esclarecimento em vez de sobrescrever.

**Regra operacional:** começar consultando e registrando; trabalhar em escopo isolado; terminar documentando evidências e passagem de contexto.
