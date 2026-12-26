# Classificação de arquivos históricos e fronteiras de projeto

**Escopo:** repositório Tobias City — A Terra do Nunca, conta GitHub `pvchambinho`.

Este registro impede que arquivos históricos com nomes semelhantes sejam confundidos com projetos atuais.

## Identidades

| Nome | Classificação | Regra |
|---|---|---|
| Tobias City — A Terra do Nunca | Projeto principal deste repositório | Desenvolver e manter aqui |
| ModXambex | Identidade histórica | Classificar cada artefato individualmente pela origem e conteúdo |
| Cyberika ModXambex | Projeto distinto, principal da conta `danielchambinho` | Não incorporar, renomear, compilar ou alterar neste repositório |
| Cyberika Mod Menu | Projeto principal associado a Cyberika ModXambex | Não confundir com Tobias City |
| Cyberika Local Companion | Ferramenta auxiliar estudada/desenvolvida dentro do Cyberika Mod Menu | Não é projeto principal e não pertence a Tobias City |

A conta `pvchambinho` é apoio à conta `danielchambinho`. Essa relação não significa que os repositórios tenham o mesmo titular, escopo ou autorização de alteração. Toda operação deve ser limitada ao repositório explicitamente correto.

## Inventário inicial de arquivos ambíguos encontrados na raiz

### `Cyberika_ModXambex_Android_Project_0.3.1.zip`

- Tamanho no Git: 18.234 bytes.
- Inventário ZIP identificado: projeto Gradle Android com `app/build.gradle.kts`, manifesto Android, `MainActivity.kt`, workflow próprio e um `assets/index.html`.
- Caminho Kotlin interno: `com/modxambex/neondistrict/MainActivity.kt`.
- Não corresponde ao projeto Godot atual de Tobias City, que fica em `development/0.10.0/`.
- O nome e a estrutura indicam um artefato Android histórico separado; a propriedade e o destino corretos ainda precisam ser confirmados com o titular do projeto Cyberika.
- **Status: isolado / não utilizar / não compilar / não modificar neste repositório.**
- **Ação segura:** preservar intacto até confirmar se há cópia e destino autorizado na conta `danielchambinho`. Não excluir nem transferir automaticamente.

### `Tobias_City_0.8.0_GitHub_Root.zip`

- Tamanho no Git: 18.568 bytes.
- Inventário ZIP: `project.godot`, `scripts/main.gd`, `scripts/touch_joystick.gd`, `scenes/main.tscn`, changelogs e workflow Android.
- Conteúdo compatível com a linha histórica do jogo Tobias City 0.8.0.
- **Status: arquivo legado de Tobias City; preservar como histórico, sem usar como fonte de produção atual.**

### `development/0.10.0/scripts/modxambex_menu.gd`

- Código interno do projeto Godot atual relacionado ao menu/assistente opcional ModXambex.
- O nome histórico não altera a identidade do jogo: o produto continua sendo Tobias City.
- **Status: manter até revisar dependências e referências no código; não renomear isoladamente.**

## Procedimento obrigatório para outros arquivos ModXambex

1. Identificar caminho, tamanho, tipo e commit de origem.
2. Inspecionar o conteúdo real, não confiar apenas no nome.
3. Verificar referências no código, workflows, documentação e histórico.
4. Classificar como: Tobias City, Cyberika ModXambex, identidade histórica compartilhada/ambígua ou não relacionado.
5. Preservar o original e o histórico.
6. Só então propor arquivamento, remoção, transferência ou renomeação; operações entre contas exigem confirmação do destino e autorização adequada.

Nenhum arquivo deve ser transferido para a conta `danielchambinho` por inferência. Nenhum arquivo do projeto Cyberika deve ser usado para gerar builds de Tobias City.
