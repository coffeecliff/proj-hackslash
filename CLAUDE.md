# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Projeto

Hack and slash 3D steampunk em **Godot 4.8** (Forward+, física Jolt, D3D12 no Windows), feito por uma equipe brasileira: responda e escreva comentários em **pt-BR**. Identificadores de código em inglês; comentários de documentação (`##`), nomes de ações do Input Map, de nós da cena, de camadas de física, de arquivos de recurso e textos de interface em português. `.editorconfig`/`.gitattributes`: UTF-8, fim de linha LF. Binários de arte e áudio (`.glb`, `.blend`, imagens, `.wav`/`.ogg`/`.mp3`, fontes) vão para o Git LFS pelo `.gitattributes`; quem clona precisa do `git lfs` instalado. Arquivos `.import`, `.tscn`, `.tres` e `.svg` são texto e ficam fora do LFS. `.godot/` é ignorada.

O documento de visão (regras de ouro, direção de arte, game feel, câmera, roadmap, decisões em aberto) é a referência obrigatória para todo código, asset e design: `Visao.md`, na raiz do repositório. Ele é uma cópia em Markdown do original no Claude Docs (https://claude.ai/artifact/GwGCuGjZNvVm5u1FgBkpZB), que nem toda conta da equipe consegue abrir; leia sempre a cópia do repositório e, quando o original mudar, atualize-a. Imagens de referência em `docs/referencias/` (pasta ignorada pelo Godot via `.gdignore`). Resumo das regras inegociáveis:

- Low poly moderno no padrão visual de Ultrakill, texturas pequenas com filtro nearest, filtro de tela retrô ajustável.
- Câmera fixa/de trilho dirigida pela equipe (God of War 1–3). Nunca over-the-shoulder; o jogador não gira a câmera.
- Game feel em primeiro lugar: todo impacto responde em imagem, som e controle.
- O vermelho saturado é exclusivo da protagonista.
- Diversão desempata conflitos.

Estado atual: **Fase 0 (pré-produção)** concluída: regras de ouro aprovadas, plataforma alvo PC com suporte completo a controle (todo comando precisa funcionar no controle e no teclado e mouse), repositório com Git LFS. **Fase 1 (protótipo de gameplay em greybox)** concluída em código; o portão da fase é um playtest humano com controle.

`addons/godot_ai/` é um plugin MCP de terceiros (Godot AI, MIT) vendorizado, ativado como plugin de editor e que adiciona o autoload `_mcp_game_helper`. Permite que clientes MCP controlem o editor aberto (inspecionar/editar cenas, rodar o jogo, ler logs). Não o modifique como parte do trabalho no jogo.

## Comandos

Não há build, lint nem testes unitários. Validação é feita rodando o Godot. O editor nem sempre está aberto (sem ele, as ferramentas MCP `godot-ai` falham com PLUGIN_DISCONNECTED); use o executável console:

```sh
GD="/c/Users/Meu Computador/Downloads/Godot_v4.8-stable_win64.exe/Godot_v4.8-stable_win64_console.exe"

"$GD" --headless --path . --import                 # registra class_name e mostra erros de script
"$GD" --headless --path . --quit-after 300         # roda a cena principal por 300 quadros
"$GD" --headless --path . --script res://characters/player/animacoes/gerador/generator.gd   # regera as animações da protagonista
```

No jogo: `reiniciar` (R) recarrega a fase, `alternar_filtro` (F1) alterna a resolução do filtro retrô (640×360, 960×540, nativa sem filtro).

Playtest automatizado: `--script` compila o script antes dos autoloads existirem, então referências a `Juice`/`Audio`/`AttackTokens` (inclusive indiretas, via `Player`/`Enemy`) dão "Identifier not found". Use um boot mínimo `extends SceneTree` que, em `_initialize`, faz `load()` de um script de nó com o teste e o adiciona ao `root`; rode com `--fixed-fps 60` e injete comandos com `Input.action_press/release` aguardando `get_tree().physics_frame`. Para capturas, rode sem `--headless` e salve `get_viewport().get_texture().get_image()` depois de `RenderingServer.frame_post_draw`. Mantenha esses scripts fora do projeto (scratchpad).

## Arquitetura

**Cena principal** (`main.tscn`/`main.gd`): o 3D roda num `SubViewport` 640×360 dentro de um `SubViewportContainer` (`RetroScreen`, `stretch_shrink` 3/2/1, filtro nearest + shader `shaders/retro_post.gdshader`: compressão de cor e dithering Bayer). O HUD (`ui/hud.gd`, construído em código) fica num `CanvasLayer` em resolução nativa. `main.gd` instancia a fase (`levels/prototipo/greybox_arena.tscn`) dentro do SubViewport, liga o HUD à protagonista (grupo `player`) e recarrega a fase ao morrer/reiniciar, chamando antes `Juice.reset()` e `AttackTokens.clear()`. Nós 3D (partículas, sons posicionais) precisam ser adicionados dentro do mundo do SubViewport — por isso o código usa `target.get_parent()`, nunca `get_tree().current_scene`.

**Autoloads** (`autoload/`): `Juice` (hit-stop local e global via `Engine.time_scale`, trauma de câmera com tremor = trauma², empurrão de FOV, câmera lenta, vibração, escalas de acessibilidade; `Juice.impact(attack, attacker, target, point, color)` é a receita completa de impacto, chamada tanto pela protagonista quanto pelos inimigos), `Audio` (efeitos com ±5% de tom, barramento `Efeitos`), `AttackTokens` (no máximo `max_melee` = 2 inimigos atacando ao mesmo tempo; `request`/`release`). `_mcp_game_helper` é do plugin godot-ai.

**Combate orientado a dados**: todo número de golpe vive em `AttackData` (`combat/attack_data.gd`): tempos (startup/active/recovery/janela de combo), avanço, tamanho/offset da hitbox, dano/stun/knockback/lançamento e todos os parâmetros de feel (hitstop, tremor, trauma, faíscas, vibração, sons). Ajustar um golpe é editar o `.tres` (`combat/armas/`, `combat/ataques/`, `combat/inimigos/`), não código. `WeaponData` aponta os inícios de cadeia (leve, pesado, lançador, aéreo, batida no chão, especial); as sequências seguem pelos campos `next_light`, `next_heavy` e `next_light_after_pause` de cada golpe. As armas (`combat/armas/*.tres`) guardam os golpes como sub-recursos; o especial é compartilhado (`combat/ataques/especial_vapor.tres`).

**Hitbox/Hurtbox**: `Hitbox` não usa sinais de Area3D; faz `intersect_shape` contra `Layers.HURTBOX` a cada quadro ativo, chamado pelo dono via `sweep()` só quando não está congelado — assim respeita o hit-stop do dono e acerta no quadro em que liga. `Hurtbox.receive()` chama `take_hit(attack, source, direction) -> bool` no nó pai. Times: 0 protagonista, 1 inimigos; golpes do mesmo time são ignorados. Camadas de física nomeadas em `combat/layers.gd` (`MUNDO`, `PROTAGONISTA`, `INIMIGOS`, `HITBOX_JOGADOR`, `HITBOX_INIMIGO`, `HURTBOX`, `ZONAS_CAMERA`, espelham `project.godot`); cada script define suas camadas/máscaras em `_ready()`.

**Personagens**: `CombatBody` (`characters/combat_body.gd`, estende `CharacterBody3D`) é a base de `Player` e `Enemy`: time, hit-stop local (`freeze`/`tick_freeze`, que `_physics_process` deve checar primeiro), flash e tint via `material_overlay`, tremor e squash só no nó `Visual`. Estrutura de cena exigida: `Facing` (gira para a frente; usar `face_direction`, que grava rotação **global** porque instâncias podem estar giradas na fase), `Facing/Visual`, `Facing/Hitbox`, `Hurtbox`.
- `Player` (`characters/player/player.gd`): máquina de estados num só script (MOVE, DASH, SLIDE, ATTACK, PARRY, HURT, DEAD), mantida assim de propósito enquanto o protótipo muda. Buffer de comando lido antes do hit-stop (comandos nunca se perdem durante a pausa) e "controle estável" na troca de câmera (a base de movimento só se atualiza quando o analógico solta ou muda bastante). Parâmetros de movimento são `@export` para ajuste no inspetor; velocidade de pulo e gravidade derivam de `jump_height` e `time_to_apex`. Emite `health_changed`, `energy_changed`, `weapon_changed`, `damaged`, `died` para HUD/Main.
- `PlayerAnimator` (`characters/player/player_animator.gd`, estende `AnimationPlayer`, nó `Facing/Visual/Animacao`, `root_node` = `../Modelo`): escolhe a animação pelo estado da `Player` e só avança quando ela chama `tick()` (processo manual), então o hit-stop segura a pose. Golpes usam `AttackData.animation` (vazio cai numa padrão por `kind`) e a timeline é esticada até o golpe: os marcadores `ativo` e `recuperacao` da animação caem no fim do startup e no fim do active. Também instancia `WeaponData.hand_model` (feito em metros, +Y para a frente da mão) nas `BoneAttachment3D` `MaoDireita`/`MaoEsquerda` do esqueleto. Biblioteca em `characters/player/animacoes/protagonista.tres` (inclui `RESET`).
- `Enemy` (`characters/enemies/enemy.gd`): máquina de estados (IDLE, CHASE, CIRCLE, TELEGRAPH, ATTACK, RECOVER, HITSTUN, STUNNED, DEAD). Ataques sempre telegrafados com tint ciano. Medidor de stun, super armor (quebrada por golpes com stun ≥ `HEAVY_STUN`), ricochete na parede, reação a aparar. Serve também de boneco de treino (`training_dummy.tscn`: `ai_enabled = false`, `immortal = true`).

**Câmera dirigida** (`camera/`): `VirtualCamera` (`@tool`, estende `Camera3D` para usar o Preview do editor, nunca fica current) é um plano com pesos de acompanhamento e giro; `CameraZone` (Area3D, grupo `camera_zones`) ativa um plano; `CameraRig` é a única câmera real, escolhe a zona de maior prioridade que contém a protagonista (senão `default_camera`), mistura planos e aplica tremor por `h_offset`/`v_offset`/roll (oscila sem sair do lugar), em tempo real para continuar durante o hit-stop global.

**Grupos usados para busca**: `player`, `enemies`, `camera_zones`. O script da fase (`greybox_arena.gd`) dispara câmera lenta quando morre o último inimigo não imortal dentro de `GROUP_RADIUS`.

## Armadilhas ao editar cenas à mão

- `Transform3D(...)` no `.tscn` serializa o basis **por linhas**: `x.x, y.x, z.x, x.y, y.y, z.y, x.z, y.z, z.z, origem`.
- Propriedades exportadas do tipo nó (`default_camera`, `camera`) exigem `node_paths=PackedStringArray("...")` no cabeçalho do nó; sem isso ficam nulas sem erro.
- Arrays tipados de recursos customizados: `Array[ExtResource("<id do script>")]([...])`.
- A fase `levels/prototipo/greybox_arena.tscn`, os `.tres` de golpes e os sons/textura em `assets/` foram gerados por scripts Python que não estão no repositório; edite os arquivos diretamente (ou pelo editor).
- `characters/player/animacoes/protagonista.tres` sai do gerador em `characters/player/animacoes/gerador/`: as poses-chave ficam em `poses.gd` (vocabulário documentado em `pose_rig.gd`), e `generator.gd` as assa a 60 fps com IK e reduz as chaves. Ajuste as poses lá e regere; o `.tres` é sobrescrito inteiro, então edições feitas nele pelo editor se perdem. Com `-- --out=<caminho>` o gerador grava uma prévia em outro lugar. As trilhas são rotações de osso em `Armature/Skeleton3D:<osso>` mais a posição da pelve. No rig do `protag.glb`, a perna direita tem nomes deslocados: `Bone.foot.R` é a canela e `Bone.009.R` é o pé; renomear ossos quebra as trilhas.
