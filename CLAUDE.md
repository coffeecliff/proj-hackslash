# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Projeto

Hack and slash 3D steampunk em **Godot 4.8** (Forward+, física Jolt, D3D12 no Windows), feito por uma equipe brasileira: responda e escreva comentários em **pt-BR**. Identificadores de código em inglês, nomes de ações do Input Map e de nós da cena em português.

O documento de visão (regras de ouro, direção de arte, game feel, câmera, roadmap, decisões em aberto) é a referência obrigatória para todo código, asset e design: https://claude.ai/artifact/GwGCuGjZNvVm5u1FgBkpZB (Claude Docs, leia com as ferramentas de docs). Imagens de referência em `docs/referencias/` (pasta ignorada pelo Godot via `.gdignore`). Resumo das regras inegociáveis:

- Low poly moderno no padrão visual de Ultrakill, texturas pequenas com filtro nearest, filtro de tela retrô ajustável.
- Câmera fixa/de trilho dirigida pela equipe (God of War 1–3). Nunca over-the-shoulder; o jogador não gira a câmera.
- Game feel em primeiro lugar: todo impacto responde em imagem, som e controle.
- O vermelho saturado é exclusivo da protagonista.
- Diversão desempata conflitos.

Estado atual: **Fase 1 (protótipo de gameplay em greybox)** concluída em código; o portão da fase é um playtest humano com controle.

## Comandos

Não há build, lint nem testes unitários. Validação é feita rodando o Godot. O editor nem sempre está aberto (sem ele, as ferramentas MCP `godot-ai` falham com PLUGIN_DISCONNECTED); use o executável console:

```sh
GD="/c/Users/Meu Computador/Downloads/Godot_v4.8-stable_win64.exe/Godot_v4.8-stable_win64_console.exe"

"$GD" --headless --path . --import                 # registra class_name e mostra erros de script
"$GD" --headless --path . --quit-after 300         # roda a cena principal por 300 quadros
```

Playtest automatizado: `--script` compila o script antes dos autoloads existirem, então referências a `Juice`/`Audio`/`AttackTokens` (inclusive indiretas, via `Player`/`Enemy`) dão "Identifier not found". Use um boot mínimo `extends SceneTree` que, em `_initialize`, faz `load()` de um script de nó com o teste e o adiciona ao `root`; rode com `--fixed-fps 60` e injete comandos com `Input.action_press/release` aguardando `get_tree().physics_frame`. Para capturas, rode sem `--headless` e salve `get_viewport().get_texture().get_image()` depois de `RenderingServer.frame_post_draw`. Mantenha esses scripts fora do projeto (scratchpad).

## Arquitetura

**Cena principal** (`main.tscn`/`main.gd`): o 3D roda num `SubViewport` 640×360 dentro de um `SubViewportContainer` (filtro nearest + shader `shaders/retro_post.gdshader`: compressão de cor e dithering Bayer). O HUD (`ui/hud.gd`, construído em código) fica num `CanvasLayer` em resolução nativa. `main.gd` instancia a fase dentro do SubViewport, liga o HUD à protagonista e recarrega a fase ao morrer/reiniciar. Nós 3D (partículas, sons posicionais) precisam ser adicionados dentro do mundo do SubViewport — por isso o código usa `target.get_parent()`, nunca `get_tree().current_scene`.

**Autoloads**: `Juice` (hit-stop local e global, trauma de câmera com tremor = trauma², empurrão de FOV, câmera lenta, vibração; `Juice.impact()` é a receita completa de impacto), `Audio` (efeitos com ±5% de tom, barramento `Efeitos`), `AttackTokens` (no máximo 2 inimigos atacando ao mesmo tempo). `_mcp_game_helper` é do plugin godot-ai.

**Combate orientado a dados**: todo número de golpe vive em `AttackData` (`combat/attack_data.gd`); ajustar um golpe é editar o `.tres`, não código. `WeaponData` aponta os inícios de cadeia (leve, pesado, lançador, aéreo, batida no chão, especial); as sequências seguem pelos campos `next_light`, `next_heavy` e `next_light_after_pause` de cada golpe. As armas (`combat/armas/*.tres`) guardam os golpes como sub-recursos; o especial é compartilhado (`combat/ataques/especial_vapor.tres`).

**Hitbox/Hurtbox**: `Hitbox` não usa sinais de Area3D; faz `intersect_shape` a cada quadro ativo, chamado pelo dono via `sweep()` — assim respeita o hit-stop do dono e acerta no quadro em que liga. `Hurtbox.receive()` chama `take_hit(attack, source, direction)` no nó pai. Times: 0 protagonista, 1 inimigos. Camadas de física nomeadas em `combat/layers.gd` (espelham `project.godot`).

**Personagens**: `CombatBody` (`characters/combat_body.gd`) é a base de `Player` e `Enemy`: hit-stop local (`freeze`/`tick_freeze`), flash e tint via `material_overlay`, tremor e squash só no nó `Visual`. Estrutura de cena exigida: `Facing` (gira para a frente; usar `face_direction`, que grava rotação **global** porque instâncias podem estar giradas na fase), `Facing/Visual`, `Facing/Hitbox`, `Hurtbox`. `Player` é uma máquina de estados num só script, com buffer de comando lido antes do hit-stop (comandos nunca se perdem durante a pausa) e "controle estável" na troca de câmera (a base de movimento só se atualiza quando o analógico solta ou muda bastante). `Enemy` serve também de boneco de treino (`ai_enabled = false`, `immortal = true`).

**Câmera dirigida** (`camera/`): `VirtualCamera` (`@tool`, estende `Camera3D` para usar o Preview do editor) é um plano com pesos de acompanhamento e giro; `CameraZone` (Area3D, grupo `camera_zones`) ativa um plano; `CameraRig` é a única câmera real, escolhe a zona de maior prioridade, mistura planos e aplica tremor por `h_offset`/`v_offset` (oscila sem sair do lugar).

## Armadilhas ao editar cenas à mão

- `Transform3D(...)` no `.tscn` serializa o basis **por linhas**: `x.x, y.x, z.x, x.y, y.y, z.y, x.z, y.z, z.z, origem`.
- Propriedades exportadas do tipo nó (`default_camera`, `camera`) exigem `node_paths=PackedStringArray("...")` no cabeçalho do nó; sem isso ficam nulas sem erro.
- Arrays tipados de recursos customizados: `Array[ExtResource("<id do script>")]([...])`.
- A fase `levels/prototipo/greybox_arena.tscn`, os `.tres` de golpes e os sons/textura em `assets/` foram gerados por scripts Python que não estão no repositório; edite os arquivos diretamente (ou pelo editor).
