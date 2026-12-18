# Hack and slash steampunk — documento de visão e direção de arte

16 de dezembro de 2026 · Caio Neves

> Cópia em Markdown do documento de visão mantido no Claude Docs
> (<https://claude.ai/artifact/GwGCuGjZNvVm5u1FgBkpZB>), na revisão 21.
> Os três diagramas do original estão aqui como tabelas.
> Decisões registradas só nesta cópia, depois da revisão 21: fechamento da fase 0;
> conjunto inicial de 31 animações e modelo e esforço por fase (17 de dezembro de 2026).
> Leve-as também ao original.

## Visão geral

Um hack and slash 3D rápido e estiloso, numa metrópole steampunk vertical e glamourosa, feito em low poly moderno com filtro de tela retrô. A protagonista é uma garota ágil que dá dash, desliza e corta entre os inimigos, e cada golpe tem peso visível, audível e sentido no controle.

**Experiência-alvo:** o jogador se sente uma tempestade de velocidade e precisão, dentro de uma cidade que é ao mesmo tempo deslumbrante e opressora.

Este documento é a referência obrigatória para todo asset, código, música, fase e prompt do projeto. O que contradiz as regras daqui precisa de uma decisão explícita da equipe antes de entrar no jogo.

| Item | Definição |
| --- | --- |
| Título | Provisório (codinome do projeto: proj\_hackslash) |
| Gênero | Hack and slash 3D, ação de combos, ritmo frenético |
| Câmera | Fixa e de trilho, dirigida pela equipe, no estilo God of War 1, 2 e 3 |
| Estética | Low poly moderno com filtro de tela retrô, no padrão visual de Ultrakill |
| Mundo | Metrópole steampunk vertical: acadêmica e luxuosa no alto, industrial e brutal na base |
| Protagonista | Garota de proporções cartoon (cabeça, mãos e botas grandes), rápida e acrobática |
| Engine | Godot 4.8, renderer Forward+, física Jolt (configuração atual do projeto) |
| Plataforma | PC, com suporte completo a controle |
| Prioridade | Diversão e game feel acima de tudo; depois visão artística e design de gameplay |

## Regras de ouro

Seis regras valem para tudo que entra no jogo. Uma ideia que quebra uma delas volta para a mesa, por mais legal que pareça.

1. **Low poly moderno com filtro retrô.** Formas simples e silhuetas fortes. O detalhe mora na textura de baixa resolução, na luz e no filtro de tela, não em polígonos.
2. **Steampunk glamouroso e opressor.** Toda cena mostra o contraste: ouro, latão e vidro reluzentes em cima; tijolo, ferro, fuligem e vapor por baixo.
3. **Hack and slash frenético.** Movimento rápido, dash, deslize e combos canceláveis. O jogador nunca fica preso numa animação longa sem saída.
4. **Game feel em primeiro lugar.** Todo impacto responde em três canais: imagem (flash, tremor, partículas, luz), som e controle (hit-stop, vibração).
5. **Câmera dirigida.** A equipe posiciona a câmera cena a cena, como diretores e cinegrafistas. O jogador não gira a câmera.
6. **Diversão desempata.** Quando duas regras conflitam, vence a opção mais divertida e mais legível para quem joga.

### Checklist de conformidade

Use antes de aprovar um asset, uma arena, uma música ou um prompt.

- A silhueta é legível na distância da câmera de combate (cerca de 8 a 15 m)?
- A textura respeita a resolução da categoria e usa filtro nearest (pixel nítido, sem borrão)?
- O polycount está dentro do orçamento da categoria?
- Tem pelo menos um elemento steampunk (engrenagem, latão, vapor, relógio, rebite) e um de glamour (ouro, vidro, ornamento)?
- Se é combate: o impacto responde em imagem, som e controle?
- Se é arena: a câmera foi posicionada antes da decoração?
- O vermelho da protagonista continua sendo a cor mais saturada da tela?
- Continua bonito com o filtro retrô no máximo e no mínimo? O jogador poderá ajustá-lo, como em Ultrakill.

### Cabeçalho padrão para prompts

Cole este bloco no início de qualquer prompt do projeto, seja para código, texto ou geração de imagem.

```text
Projeto: hack and slash 3D em Godot 4.8 (Forward+, Jolt).
Arte: low poly moderno no padrão visual de Ultrakill. Geometria simples com chanfros grossos, texturas de baixa resolução com filtro nearest, sem normal maps pesados. Filtro de tela retrô: resolução interna reduzida, dithering, compressão de cor e vertex jitter leve.
Mundo: metrópole steampunk vertical e original. Glamourosa e acadêmica no alto (latão, ouro, vidro, cúpulas, relógios), brutal e industrial na base (tijolo, ferro, fuligem, chaminés, vapor).
Protagonista: garota ágil de proporções cartoon (cabeça, mãos e botas grandes), bandana e lenço vermelhos de bolinhas, capa curta azul-marinho, cabelo preto rebelde.
Gameplay: rápido, com dash, deslize e combos canceláveis. Game feel forte: hit-stop, tremor, flashes, partículas, luz e som de impacto.
Câmera: fixa e de trilho, dirigida pela equipe, estilo God of War 1 a 3.
Prioridade máxima: diversão e legibilidade.
```

## Referências

Cada referência empresta uma coisa específica. Nenhuma é para copiar: o jogo, a cidade e os personagens são originais. As nove imagens de referência estão no projeto, em `docs/referencias/` (ref01 a ref09).

| Referência | O que pegar | O que evitar |
| --- | --- | --- |
| Ultrakill (ref01 a ref03) | Colunas e arcos com chanfros grossos; texturas pixeladas nítidas com manchas e musgo; céus pintados em degradê forte; filtro retrô ajustável no menu (downscaling, dithering, compressão de cor, texture e vertex warping); impacto agressivo | Primeira pessoa; temática infernal; warping tão forte que atrapalha a leitura do combate |
| God of War 1, 2 e 3 | Câmera fixa e de trilho autoral; arenas que trancam até o fim da luta; revelações de escala; combos com finalizadores; ritmo entre travessia e combate | A câmera por cima do ombro de God of War (2018) e Ragnarök; puzzles longos que matam o ritmo |
| Ninja Gaiden Black (Xbox) | Velocidade e precisão; ataque cancelável em esquiva; combate aéreo; corrida na parede; inimigos que cercam e pressionam | A câmera que se perde em salas apertadas; dificuldade punitiva como único modo |
| Concept art próprio (ref04, ref05) | Protagonista pequena contra arquitetura monumental; praça com fonte de esfera armilar; banners azuis e vermelhos com engrenagem dourada; autômatos de latão; cidadãos de cartola; HUD de relógio | O detalhe quase fotográfico: é alvo de clima e composição, não de fidelidade |
| Model sheet da protagonista (ref06) | Proporção cartoon, figurino, paleta e malha de baixa densidade | Textura borrada (o projeto usa filtro nearest); o número de 254 triângulos, irreal para esse detalhe |
| Cidade flutuante, catedral de vidro e torres (ref07 a ref09, Arcane) | Verticalidade; torres ligadas por pontes em arco; cúpulas douradas; estufas de vidro e latão; zepelins; contraluz dourado com névoa; cidade acadêmica e elegante | Nomes, símbolos, tecnologia e lugares reconhecíveis de Piltover ou League of Legends |

## Direção de arte: low poly moderno

Aqui, low poly moderno significa geometria econômica com silhueta forte, textura de baixa resolução bem pintada e um filtro de tela que unifica tudo. A textura tem qualidade e intenção; o que ela não tem é ruído fotográfico nem detalhe microscópico.

| É | Não é |
| --- | --- |
| Formas grandes e claras, chanfros grossos nas quinas | Malha subdividida e lisa |
| Textura pintada ou reduzida, de 64 a 256 px, com filtro nearest | Foto em alta resolução com filtro bilinear borrado |
| Detalhe em cor e valor: manchas, rebites pintados, sujeira | Detalhe em normal map e microgeometria |
| Luz simples e expressiva, cor saturada | PBR realista com reflexos precisos |
| Ornamento sugerido por poucas formas | Ornamento modelado em todo o seu detalhe |

### Modelagem

- Silhueta primeiro: o objeto precisa ser reconhecido só pela sombra.
- Chanfro grosso de um segmento nas quinas visíveis. É ele que dá o acabamento dos pilares de Ultrakill.
- Curvas com poucos lados: arcos com 8 a 12 segmentos, colunas com 6 a 8 lados, cúpulas com 12 a 16 lados.
- Janelas, tijolos, rebites e frisos vão na textura. Grades e gradis usam recorte por alpha (alpha scissor), nunca transparência suave.
- Molduras, cornijas e engrenagens um pouco maiores que o real, para lerem de longe.
- Vertex color para variar a cor e escurecer emendas, no lugar de oclusão cara.
- Kits modulares em grade de 1 m, com peças de 2 e 4 m (detalhes na seção de mundo).

### Texturas

- Filtro nearest com mipmaps: pixel nítido de perto, sem cintilar de longe.
- Densidade de texel de partida: 64 px por metro no cenário e 128 px por metro em personagens e props de destaque.
- Paleta limitada por material, de 4 a 8 tons, com rampas que esquentam na luz e esfriam na sombra.
- Processo: pintar em 2 a 4 vezes a resolução, reduzir com nearest e limpar pixel a pixel. Foto serve de base, desde que reduzida, posterizada e repintada.
- O brilho do metal já vem pintado na textura (reflexos e quinas claras). A luz e o material completam o efeito.
- Importar texturas pequenas sem compressão com perdas, porque os artefatos aparecem muito em baixa resolução.

### Orçamentos iniciais

Valores de partida, a validar na cena de teste de arte (fase 2 do roadmap).

| Categoria | Triângulos | Textura | Observação |
| --- | --- | --- | --- |
| Protagonista | 2.000 a 3.500 | 256² (até 512²) | Rosto pintado na textura; expressões por troca de UV |
| Inimigo comum | 800 a 1.500 | 128² a 256² | Variações por troca de paleta |
| Inimigo elite | 1.500 a 3.000 | 256² | Silhueta única |
| Chefe | 4.000 a 10.000 | 512², em várias partes | Partes destrutíveis separadas |
| NPC civil | 500 a 1.000 | 128² | Corpo base compartilhado |
| Peça modular de cenário | 50 a 500 | Atlas de 256² a 512² | Atlas compartilhado por kit |
| Prop pequeno | 20 a 300 | Atlas | Sem textura própria |

### Paleta e cor

| Uso | Cores | Regra |
| --- | --- | --- |
| Cidade alta | Latão e ouro, mármore creme, verde-cobre, azul-real e carmim nos banners | Brilho e limpeza; o luxo é visível |
| Cidade baixa | Tijolo queimado, ferro escuro, fuligem, laranja de fornalha, vapor branco | Contraste duro de luz e sombra |
| Céu | Degradês fortes: dourado-laranja no pôr do sol, azul-petróleo nas sombras | Cada arena tem um céu próprio |
| Protagonista | Vermelho saturado da bandana e do lenço, azul-marinho, preto | Ninguém no cenário usa vermelho tão saturado |
| Ataques da protagonista | Dourado e branco quente | Proposta |
| Aviso de ataque inimigo | Ciano elétrico para ataques esquiváveis, magenta para ataques que só o dash evita | Proposta; ver decisões em aberto |

## Filtro de tela, iluminação e brilho

O filtro retrô é o que transforma modelos simples num visual coeso. Ele tem cinco etapas, todas ajustáveis no menu como em Ultrakill, e o jogo precisa ficar bonito tanto no máximo quanto no mínimo.

| Ordem | Etapa | O que faz | Valor inicial | Opção do jogador |
| --- | --- | --- | --- | --- |
| 1 | Resolução interna reduzida | Renderiza o 3D em baixa resolução e amplia sem borrar | 640×360 (escala exata para 720p, 1080p e 1440p) | Nativa, 480p, 360p |
| 2 | Vertex jitter | Arredonda os vértices para a grade de pixels; a geometria “treme” levemente | Leve; metade da força na protagonista | Desligado, leve, forte |
| 3 | Texture warping | Mapeamento afim; a textura entorta com a perspectiva | Desligado nos pisos grandes, leve no resto | 0 a 100% |
| 4 | Compressão de cor | Reduz os tons por canal e cria faixas de cor | 32 níveis por canal | 0 a 100% |
| 5 | Dithering ordenado | Matriz Bayer 4×4 que suaviza as faixas | Ligado, no pixel da resolução interna | 0 a 100% |

Aberração cromática, vinheta e distorção só aparecem em eventos (golpe forte, dano recebido, fúria). Nunca ficam ligadas o tempo todo.

### Implementação no Godot

- A cena 3D roda num SubViewport de 640×360 dentro de um SubViewportContainer com filtro nearest. A interface fica num CanvasLayer por cima, em resolução nativa.
- Um shader canvas\_item no container aplica compressão de cor e dithering, calculados no pixel da resolução interna.
- Um shader espacial base (`retro_base`) é usado por todos os materiais. Ele faz o vertex jitter, o warping opcional, o filtro nearest, o flash branco de dano e o fade com dither para oclusão.
- Glow e neblina vêm do WorldEnvironment, antes do filtro, para o brilho também ser pixelado e posterizado.
- Se o shader no container não bastar, a alternativa é um CompositorEffect, mais complexo.

### Iluminação

- Luz principal e ambiente de cada arena bakeados com LightmapGI, em resolução baixa, para sombras suaves e baratas.
- Testar shading por vértice contra shading por pixel na cena de teste de arte. O por vértice dá o visual mais retrô.
- Sombra redonda (blob) sob personagens, sempre visível. Com câmera fixa, ela mostra onde a protagonista vai aterrissar.
- Luzes dinâmicas curtas só para efeitos: impactos, fornalhas, lampiões a gás. Limite de cerca de 8 por arena ao mesmo tempo.
- Neblina de profundidade na cor do horizonte, mais neblina volumétrica para contraluz dourado e vapor.
- Glow com limiar alto: só brilha o que é emissivo ou muito claro (latão ao sol, fornalhas, efeitos).

### Brilho do metal e glamour

O luxo da cidade vem do brilho do latão e do ouro. Em low poly isso se faz com truques baratos, não com PBR.

- Reflexo falso: um matcap ou cubemap de baixa resolução (cerca de 64 px por face) com filtro nearest, multiplicado pela máscara de metal da textura.
- Especular duro (modo toon do material) e rim light dourado nas bordas.
- Cintilações: sprites de poucos pixels piscando nas quinas douradas, como estrelas.
- Emissão em frisos: mostradores de relógio, lampiões, janelas acesas e veios de latão quente.
- Céu pintado em panorama de baixa resolução, com degradê forte, dando a cor dominante de cada arena.

## Mundo e arquitetura urbana

A cidade é coprotagonista: uma metrópole vertical e original, onde o glamour acadêmico do alto se apoia, literalmente, na brutalidade industrial da base. Toda arena mostra essa contradição. O nome da cidade está em aberto.

**Tema:** progresso e ostentação construídos sobre trabalho e fumaça. A arquitetura oprime pela escala e seduz pelo brilho.

![Concept da praça: fonte de esfera armilar, banners, autômatos e cidadãos elegantes](docs/referencias/ref05_concept_praca.jpg)

![Concept da varanda: torres ligadas por pontes em arco, zepelins e névoa](docs/referencias/ref04_concept_varanda.jpg)

Os dois concepts do projeto (ref05 e ref04) são o alvo de clima e composição da cidade. A tradução para low poly segue as regras da direção de arte.

### Estratos da cidade

| Estrato | Função | Arquitetura | Luz e clima |
| --- | --- | --- | --- |
| Cidade alta | Academia, governo, elite | Cúpulas douradas, torres com relógios, estufas de vidro em colmeia, pontes em arco entre torres, docas de zepelim | Sol direto e contraluz dourado acima da fumaça |
| Cidade média | Comércio, praças, transporte | Praças com fontes mecânicas, fachadas de tijolo com ornamento de latão, viadutos, bondes, banners | Fim de tarde filtrado pela fumaça |
| Cidade baixa | Fundições, caldeiras, oficinas | Chaminés, tubulações, guindastes, correntes, passarelas de grade, engrenagens expostas | Penumbra, laranja de fornalha, vapor |
| Coração mecânico (proposta) | O mecanismo que move a cidade | Engrenagens colossais, pistões, interior da torre do relógio | Faíscas e ritmo de máquina |

### Vocabulário arquitetônico

- **Massa:** tijolo e pedra pesados, bases largas, contrafortes. É a brutalidade.
- **Ornamento:** latão e ouro em frisos, cúpulas, estátuas e mostradores. É a ostentação.
- **Vidro:** estufas e coberturas em painéis hexagonais com estrutura de latão (ref08).
- **Verticalidade:** torres altíssimas ligadas por pontes em arco e viadutos (ref04, ref09).
- **Mecânica exposta:** engrenagens girando nas fachadas, pistões, tubos de vapor, correntes, guindastes.
- **Céu ocupado:** zepelins, dirigíveis menores, fumaça de chaminés, pássaros.
- **Motivo do tempo:** relógios por toda parte, o mesmo motivo do HUD. Cada distrito tem um grande relógio visível.
- **Gente elegante:** cidadãos de cartola, sobretudo e vestido longo; guardas autômatos de latão (ref05).

### Tradução para low poly

| Elemento | Como fazer |
| --- | --- |
| Fachada com muitas janelas | Plano com janelas pintadas; recuo em geometria só nas janelas grandes do primeiro plano |
| Engrenagem | 8 a 16 dentes em geometria, girando por script; as do fundo viram cartão com alpha scissor |
| Cúpula | 12 a 16 lados, faixas douradas na textura, reflexo falso |
| Estufa de vidro | Estrutura em geometria; vidro em plano com textura pixelada semitransparente e reflexo falso |
| Fumaça e vapor | Sprites animados de 4 a 8 quadros, baixa resolução e filtro nearest, emitidos por partículas |
| Cidade distante | Camadas de silhuetas em cartões mais o panorama pintado do céu, com parallax |
| Zepelins | Modelos de 300 a 800 triângulos em rotas lentas em loop |
| Multidão | Corpo compartilhado com troca de paleta; impostores ao longe |

### Kit modular

Grade de 1 m, peças de 2 e 4 m e andares de 4 m. Portas têm 3 m de altura: a escala exagerada deixa a arquitetura monumental perto da protagonista.

Peças iniciais do kit: paredes de tijolo e pedra (lisa, com janela, com porta), pilares e colunas, arcos, cornijas e frisos, balaustradas e gradis, escadas, pontes e viadutos, tubos retos e curvos, chaminés, cúpulas e telhados, mostradores de relógio, banners, lampiões a gás com alto-falantes de corneta, bancos, grelhas de bueiro e a fonte de esfera armilar.

### O cenário como personagem

- Todo cenário tem um plano herói: a vista que a câmera revela quando a protagonista chega.
- O cenário se move: engrenagens giram, zepelins passam, bondes cruzam, o vapor explode em ritmo e os sinos dos relógios tocam.
- O cenário reage à luta: civis fogem quando o combate começa, vidros quebram, lampiões balançam com golpes fortes.
- Na travessia, a câmera mostra a protagonista pequena contra a arquitetura. Na arena, ela enquadra a luta.
- Construir para a câmera: só se modela o que a câmera vê, como fachadas de cinema. Com câmera dirigida, isso economiza muito trabalho.

### Ambientes candidatos

Propostas para discutir, não decisões.

| Ambiente | Estrato | Papel no gameplay | Referência |
| --- | --- | --- | --- |
| Praça do Grande Relógio | Média | Arena aberta de tutorial, fonte de esfera armilar no centro | ref05 |
| Varandas e pontes suspensas | Média e alta | Travessia vertical, combate em plataformas estreitas | ref04, ref09 |
| Estufa de vidro da Academia | Alta | Arena com vidro que quebra e luz filtrada | ref08 |
| Docas de zepelim | Alta | Plataformas com vento e veículos em movimento | ref07 |
| Fundições | Baixa | Arenas com perigos: metal fundido, pistões, vapor | Nenhuma ainda |
| Interior da torre do relógio | Coração mecânico | Engrenagens gigantes como plataformas móveis; arena de chefe | Nenhuma ainda |

## Protagonista

Uma garota rápida e acrobática, de proporções cartoon, cuja silhueta e cor se leem de longe mesmo com a câmera afastada. Nome, idade, história e personalidade estão em aberto.

### Visual (model sheet, ref06)

![Model sheet da protagonista: frente, três quartos e wireframe](docs/referencias/ref06_protagonista_model_sheet.webp)

- Cabelo preto rebelde em mechas pontudas, franja longa no rosto.
- Bandana vermelha de bolinhas brancas e lenço igual amarrado no pescoço: a **cor-assinatura**.
- Olhos grandes azul-violeta, pintados na textura.
- Capa curta azul-marinho com botões dourados nos ombros, sobre corpete preto.
- Mangas pretas soltas em formato de sino, separadas do corpo, com luvas sem dedos.
- Cinto marrom com fivela dourada e bolsinhas; shorts bufantes marrons.
- Meias listradas azul-marinho até a coxa, com ligas de fivela.
- Botas enormes marrom-escuras com fivelas, cadarço cruzado e sola grossa.

Sugestão de leitura: lenço de operária, botas de oficina e capa de uniforme sugerem alguém da cidade baixa circulando no mundo de cima. Isso conversa direto com o tema da cidade.

### Proporções e silhueta

- Cabeça, mãos e botas grandes. Com a câmera fixa e distante, isso mantém poses e direção legíveis.
- Botas grandes dão peso a pousos, chutes e deslizes.
- Capa, mangas, lenço e mechas balançam com o movimento. Esse movimento secundário vende a velocidade.
- Altura de jogo proposta: 1,5 m. As portas de 3 m do kit têm o dobro da altura dela.

### Especificação técnica

- **Triângulos:** 2.000 a 3.500. Os 254 do model sheet não comportam capa, mangas, dedos e mechas com essa forma; servem como meta de um LOD distante.
- **Textura:** 256² com filtro nearest, sem o borrado do model sheet. Rosto numa área própria, com expressões por troca de UV (neutro, piscando, raiva, dor, grito).
- **Esqueleto:** perfil humanoide do Godot, para reaproveitar animações, mais ossos extras para capa, mangas, lenço e cabelo.
- **Movimento secundário:** SpringBoneSimulator3D ou animação manual, a decidir no teste.

### Animação

- Poses-chave exageradas: antecipação curta, contato forte, recuperação cancelável.
- Roda suave a 60 fps, mas segura a pose de impacto por 2 a 4 quadros.
- Rastros de malha e efeitos fazem o papel dos smear frames do 2D.
- Lista mínima para a vertical slice: parada, corrida, início e freada, dash no chão e no ar, deslize, pulo (subida, ápice, queda, pouso), 3 a 4 golpes leves, 2 pesados, lançador, 2 aéreos, dano leve e pesado, morte e vitória.

### Animações iniciais

Na fase 1 a protagonista ganhou 31 animações sobre o modelo provisório (`protag.glb`), geradas por código a partir de poses-chave. Elas formam o conjunto inicial e o padrão do projeto: os nomes, os usos e as regras abaixo valem a partir de agora. Na fase 2 as 31 são refeitas no modelo e no esqueleto finais; só depois entram animações novas.

Regras do padrão:

- **Nome:** português, minúsculas, sem acento, palavras separadas por sublinhado (`pulo_duplo`). Golpe no ar começa com `aereo_`. A versão com a outra mão leva o número seguinte da sequência (`corte_2`) ou o sufixo `_esquerdo`.
- **Marcadores:** todo golpe tem na timeline os marcadores `ativo` (o golpe começa a acertar) e `recuperacao` (deixa de acertar). O jogo estica cada trecho até o startup, o active e o recovery do golpe, então mudar o tempo de um golpe nos dados não exige refazer a animação. A pose no marcador `ativo` é a de contato, a que o hit-stop segura.
- **Guarda:** golpes, dash, aparar e dano começam e terminam na guarda (a pose de `parada`), para emendar uns nos outros sem salto.
- **No lugar:** a raiz não se desloca; quem move o corpo é o código (a decisão de root motion segue em aberto).
- **Ciclo:** `parada`, `corrida` e `queda` repetem em ciclo; as outras tocam uma vez e seguram a última pose.
- **Ligação com os golpes:** cada golpe diz nos dados qual animação usa (campo `animation`). Golpes parecidos podem dividir a mesma animação.

| Grupo | Animação | Usada em |
| --- | --- | --- |
| Movimento | `parada` | Parada no chão |
| Movimento | `corrida` | Corrida; o ciclo acelera com a velocidade |
| Movimento | `pulo` | Pulo a partir do chão |
| Movimento | `pulo_duplo` | Pulo duplo, com salto mortal |
| Movimento | `queda` | No ar, caindo |
| Movimento | `pouso` | Tocar o chão sem estar correndo |
| Movimento | `dash` | Dash no chão e no ar |
| Movimento | `deslize` | Deslize |
| Reação | `aparar` | Aparar |
| Reação | `dano` | Dano recebido |
| Reação | `morte` | Derrota |
| Lâminas-ponteiro | `corte_1` | Ponteiro 1 |
| Lâminas-ponteiro | `corte_2` | Ponteiro 2 |
| Lâminas-ponteiro | `corte_3` | Ponteiro 3 |
| Lâminas-ponteiro | `tesoura` | Tesoura (finalizador) |
| Lâminas-ponteiro | `giro` | Giro do ponteiro (finalizador) |
| Lâminas-ponteiro | `estocada` | Estocada |
| Lâminas-ponteiro | `aereo_corte_1` | Aéreo 1 |
| Lâminas-ponteiro | `aereo_corte_2` | Aéreo 2 |
| Lâminas-ponteiro | `aereo_corte_3` | Aéreo final (finalizador) |
| Manoplas de pistão | `soco_1` | Soco 1 |
| Manoplas de pistão | `soco_2` | Soco 2 |
| Manoplas de pistão | `pistao` | Pistão (finalizador) e soco carregado |
| Manoplas de pistão | `pistao_duplo` | Pistão duplo (finalizador) |
| Manoplas de pistão | `lancador_esquerdo` | Gancho duplo (finalizador) |
| Manoplas de pistão | `aereo_soco_1` | Aéreo 1 |
| Manoplas de pistão | `aereo_soco_2` | Aéreo final (finalizador) |
| As duas armas | `lancador` | Lançadores, estocada lançadora e gancho |
| As duas armas | `pesado_duplo` | Pesado 1, martelo de ponteiros e bigorna |
| As duas armas | `batida_chao` | Batida no chão e meteoro |
| As duas armas | `especial` | Rajada de vapor |

Na fase 2:

1. Refazer as 31 no modelo final, com o esqueleto no perfil humanoide do Godot e os ossos extras de capa, mangas, lenço e cabelo. Os nomes e os marcadores continuam os mesmos, para os golpes seguirem apontando para elas sem mudar os dados.
2. Quando as animações refeitas entrarem, o gerador de poses (`characters/player/animacoes/gerador/`) deixa de ser a fonte da biblioteca.
3. Só então fazer as animações novas, começando pelo que falta da lista mínima da vertical slice: início e freada da corrida, ápice do pulo, dash aéreo próprio, dano pesado e vitória, mais o finalizador contextual do inimigo atordoado.

### Movimentação

Valores de partida para ajustar no protótipo. A regra é resposta imediata: virar e acelerar quase sem atraso.

| Ação | Valor inicial | Observação |
| --- | --- | --- |
| Corrida | 9 m/s, velocidade máxima em 0,08 s | Sem inércia pesada |
| Dash | 6 m em 0,18 s; invulnerável por 0,12 s | Cancela a recuperação de qualquer golpe; funciona no ar |
| Deslize | 0,5 s, passa por baixo de inimigos e obstáculos baixos | Encadeia num golpe lançador |
| Pulo | 2,2 m de altura, gravidade maior na queda | Pulo duplo em aberto |
| Coyote time | 0,1 s | Pulo ainda vale logo depois de sair da borda |
| Buffer de comando | 0,15 s | Comando apertado cedo executa assim que possível |

## Gameplay: hack and slash frenético

O jogo alterna travessia, com a câmera acompanhando, e arenas, com câmera fixa, portas trancadas e ondas de inimigos. O combate premia velocidade, variedade e estilo; ficar parado é ficar vulnerável.

### Pilares de combate

- **Velocidade:** a protagonista é mais rápida que qualquer inimigo comum.
- **Fluxo:** tudo cancela em dash. O combo nunca prende o jogador.
- **Leitura:** todo ataque inimigo é avisado por luz, pose e som antes de acertar.
- **Agressividade recompensada:** ficar perto e acertar enche a energia e devolve vida (proposta).
- **Estilo:** variar golpes rende mais pontos e recursos (proposta).

### Loop do jogo

A câmera muda de modo a cada etapa do loop.

| Etapa | Modo de câmera | O que acontece |
| --- | --- | --- |
| 1 · Travessia | Câmera de trilho | Corrida, deslize, vistas |
| 2 · Entrada na arena | Câmera de revelação | Saídas trancam |
| 3 · Ondas de combate | Câmera fixa de arena | 2 a 4 ondas seguidas |
| 4 · Último inimigo | Câmera lenta e zoom | Golpe final em destaque |
| 5 · Recompensa | Câmera volta ao trilho | Saídas abrem, checkpoint |

Limpa a arena, a etapa 3 passa para a 4; depois da recompensa o loop volta à travessia, na próxima área.

Na travessia há plataformas, deslizes e pequenos confrontos. Na entrada da arena, grades e engrenagens trancam as saídas e os inimigos entram; na recompensa, elas abrem e o checkpoint salva.

### Controles propostos

Controle como padrão, com teclado e mouse completos. Nenhum botão controla a câmera.

| Ação | Controle (padrão Xbox) | Teclado e mouse |
| --- | --- | --- |
| Mover | Analógico esquerdo | WASD |
| Golpe leve | X | Clique esquerdo |
| Golpe pesado | Y | Clique direito |
| Pulo | A | Espaço |
| Dash | RT, ou analógico direito na direção (como a esquiva de God of War) | Shift |
| Deslize | B durante a corrida | Ctrl |
| Especial (gasta energia) | RB | E |
| Aparar ou agarrar | LB (em aberto) | Q (em aberto) |

Mira suave em vez de trava: o golpe gira para o inimigo mais próximo na direção do analógico, num cone de cerca de 60° e até 4 m. A trava de mira fica em aberto.

### Sistema de combate

- **Sequências:** cadeias de leve e pesado com variações por pausa (leve, leve, leve, leve; leve, leve, pesado; leve, pausa, leve, leve). Toda cadeia termina num finalizador.
- **Ar:** um golpe lançador joga o inimigo para cima, abre combos aéreos e termina numa batida contra o chão.
- **Cancelamentos:** dash cancela a recuperação de qualquer golpe; pulo cancela golpes no chão; golpe cancela o deslize. As janelas são marcadas na timeline de cada animação.
- **Atordoamento:** cada golpe acumula atordoamento. Inimigo atordoado aceita um finalizador contextual curto, com menos de 1 s.
- **Superarmadura:** elites e chefes não recuam com golpes leves; pedem pesado, lançador ou especial.
- **Energia de vapor (proposta):** enche ao acertar e variar golpes, é gasta em especiais. É a barra azul do HUD.
- **Aparar (proposta):** apertar no instante do golpe inimigo atordoa o atacante ou rebate projéteis, com flash e hit-stop longos.

### Gestão do grupo

- Fichas de ataque: só alguns inimigos atacam ao mesmo tempo (ponto de partida: 2 corpo a corpo e 1 à distância). Os outros cercam e se reposicionam.
- Inimigo fora da tela não ataca sem aviso: um indicador na borda da tela mostra de onde vem o golpe.

### Arma

Em aberto. Critérios: velocidade, alcance médio, fantasia steampunk, leitura a distância, variedade de golpes e custo de animação.

| Candidata | Pontos fortes | Riscos |
| --- | --- | --- |
| Lâminas gêmeas em forma de ponteiros de relógio | Rápidas; ligadas ao motivo do tempo e ao HUD | Menos peso por golpe |
| Manoplas de pistão a vapor | Impacto fortíssimo; combinam com as mãos e botas grandes | Alcance curto |
| Lâmina-corrente mecânica que estende em segmentos | Alcance variável, golpes amplos | Animação e colisão complexas |
| Chave inglesa ou martelo gigante | Contraste entre a garota pequena e a arma enorme | Lenta para um jogo frenético |
| Espada com disparo a vapor | Mistura corpo a corpo e distância | Pode puxar o jogo para tiro |

Recomendação: prototipar duas no greybox, uma rápida (lâminas-ponteiro) e uma pesada (manoplas), e escolher pela sensação no controle. Um gancho de corda como ferramenta secundária combina com o tema e com a mobilidade.

### Inimigos

Em aberto: facção, tipos e quantidade. Princípios fixos:

- Cada tipo exige um verbo: dash, deslize, lançador ou aparar.
- Silhueta única por tipo, legível a 15 m.
- Ataque sempre avisado de 0,4 a 0,8 s antes, com brilho na cor de aviso, pose e som.
- Feitos para apanhar: tremem, piscam e soltam peças, vapor e parafusos. Autômatos dão ótimo feedback de impacto.

| Arquétipo | Exemplo steampunk | Função |
| --- | --- | --- |
| Bucha | Autômato de latão da guarda (ref05) | Vem em bando; dá sensação de poder |
| Atirador | Guarda com rifle a vapor | Força o movimento; projéteis rebatíveis se houver aparar |
| Escudeiro | Autômato com escudo de engrenagem | Pede pesado, lançador ou deslize por trás |
| Voador | Drone-libélula de corda | Pede combate aéreo |
| Bruto | Caldeira ambulante | Superarmadura e golpes de área; pede dash |
| Elite duelista | Agente da Academia | Lê o jogador, bloqueia e contra-ataca |
| Chefe | Máquinas colossais e figuras da elite | Set pieces com câmera de chefe |

### Progressão

Em aberto: golpes novos, melhorias da arma, ranking de estilo por arena (de D a S) e níveis de dificuldade.

## Game feel

Cada golpe responde por cinco canais ao mesmo tempo: tempo (hit-stop), movimento (tremor e recuo), imagem (flash, partículas, luz), som e vibração. Os valores abaixo são o ponto de partida; o ajuste fino é feito com o controle na mão.

### Receita de impacto por intensidade

| Canal | Golpe leve | Golpe pesado ou finalizador | Aparar ou último inimigo |
| --- | --- | --- | --- |
| Hit-stop | 0,04 a 0,06 s | 0,08 a 0,12 s | 0,15 a 0,25 s, seguido de 0,5 s em câmera lenta |
| Tremor do inimigo | 2 a 3 cm por 0,1 s | 5 a 8 cm por 0,2 s | 8 a 12 cm por 0,3 s |
| Tremor da câmera | Nenhum | Médio, 0,15 s | Forte, 0,3 s |
| Flash no inimigo | Branco por 0,05 s | Branco por 0,08 s | Branco com contorno |
| Partículas | Faíscas pequenas | Faíscas, parafusos, vapor | Explosão de peças e vapor |
| Luz | Nenhuma | Luz pontual de 0,1 s | Luz forte, glow e aberração cromática |
| Câmera | Nenhuma | Empurrão de 2° no FOV | Aproximação e câmera lenta |
| Som | Transiente agudo | Camada grave e metálica | Camada extra, com silêncio de um instante antes |
| Vibração | Curta e leve | Média | Forte |

### Técnicas

- **Hit-stop:** pausa só o atacante e o alvo nos golpes comuns. A pausa global do jogo fica para momentos grandes.
- **Tremor do inimigo:** desloca só o modelo visual com ruído, nunca o corpo físico.
- **Flash:** um parâmetro de flash no shader base deixa o modelo branco por alguns quadros.
- **Recuo e lançamento:** impulso proporcional ao golpe; golpes pesados fazem o inimigo quicar na parede.
- **Squash e stretch:** inimigos achatam ao serem atingidos; a protagonista estica no dash e achata no pouso.
- **Tremor de câmera por trauma:** cada impacto soma trauma, o tremor cresce com o quadrado do trauma e decai sozinho. A câmera fixa oscila, mas não sai do lugar.
- **Rastros:** trilhas de malha emissivas e pixeladas, douradas e brancas, em todo golpe.
- **Partículas steampunk:** parafusos, molas, engrenagens, faíscas e jatos de vapor saindo dos inimigos. Óleo preto no lugar de sangue (proposta).
- **Luz como sinal:** todo impacto forte acende uma luz breve que ilumina o cenário em volta e mostra onde a ação está.
- **Dano recebido:** vinheta vermelha rápida, aberração cromática, HUD tremendo e som abafado por um instante.
- **Aviso de ataque:** brilho na cor de aviso e um som agudo curto antes do golpe inimigo, como em Ultrakill.

### Regras do game feel

- O hit-stop nunca engole comandos: o que o jogador aperta durante a pausa fica no buffer.
- Efeito nunca esconde leitura: partícula não cobre a protagonista nem o aviso de ataque.
- Mesmo tipo de golpe, mesma resposta. Os números ficam em recursos de dados (AttackData), não espalhados no código.
- Variação pequena evita repetição: tom do som ±5% e rotação aleatória das partículas.
- Acessibilidade: controles deslizantes para tremor de tela, flashes e vibração, mais um modo com menos flashes.

## Câmera dirigida

A equipe dirige a câmera cena a cena, como em God of War 1, 2 e 3: fixa nas arenas, em trilho na travessia e cinematográfica nas revelações. O jogador nunca gira a câmera; quem decide o que ele vê é a direção.

### Referências de câmera

- **God of War 1, 2 e 3 (modelo principal):** câmeras posicionadas pelos designers em cada trecho. Acompanham o herói por trilhos, recuam para mostrar a escala e travam nas arenas.
- **Ninja Gaiden Black:** câmera mais automática que a de God of War, que segue o personagem e recentraliza num botão. Serve de referência para corredores estreitos e para o ritmo; o defeito dela, perder inimigos em salas apertadas, é o que evitar.
- **God of War (2018) e Ragnarök:** fora do escopo. Nada de câmera por cima do ombro.

### Modos de câmera

| Modo | Quando | Comportamento | Exemplo |
| --- | --- | --- | --- |
| Trilho | Travessia | Corre num caminho (Path3D) acompanhando o avanço da protagonista, com folga na direção do movimento | Câmera lateral acompanhando a corrida pelas pontes |
| Fixa de arena | Combate | Posição definida pela equipe; gira e aproxima pouco para manter todos os combatentes no quadro | Praça do relógio vista do alto, na diagonal |
| Revelação | Entrada em área nova | Movimento roteirizado de 2 a 4 s, como grua ou travelling, sem tirar o controle do jogador | Ao sair do túnel, a câmera sobe e revela a cidade alta |
| Chefe | Luta de chefe | Enquadra protagonista e chefe juntos e recua conforme o tamanho do chefe | Máquina colossal na torre do relógio |
| Cinemática | Cenas de história | Planos com corte, controle travado | Cenas curtas |

### Regras de direção

1. **Leitura primeiro:** a protagonista nunca fica menor que 1/12 da altura da tela, e todo inimigo ativo está no quadro ou tem indicador de borda.
2. **Ângulo alto nas arenas:** inclinação de 30° a 60° para baixo, para ler o chão, as distâncias e as sombras redondas.
3. **Lente:** FOV fechado (35° a 50°) nos planos de escala, que comprime a arquitetura e a deixa monumental. FOV de 55° a 65° nas arenas, para ver o espaço.
4. **Eixo de 180°:** não inverter o lado da câmera sem uma transição suave. Nada de corte seco durante o combate.
5. **Controle estável na troca de câmera:** o movimento é relativo à câmera, mas a direção antiga vale até o jogador soltar ou mudar o analógico. Sem isso, toda troca de plano faz a protagonista virar sozinha.
6. **Transições:** mistura suave de 0,5 a 1,5 s com aceleração e desaceleração. Corte seco só em portas e mudanças de sala.
7. **Oclusão:** o que fica entre a câmera e a protagonista some com fade em dither, que combina com o estilo retrô.
8. **Composição:** regra dos terços, espaço à frente do movimento e um marco da cidade no quadro sempre que possível (relógio, cúpula, zepelim).
9. **Câmera primeiro, cenário depois:** cada arena nasce em greybox com a câmera posicionada. A arte só começa depois que o enquadramento é aprovado.

### Ferramentas para os diretores

- **Zonas de câmera:** volumes (Area3D) com prioridade. Entrar na zona ativa o plano dela.
- **Câmeras virtuais:** cada plano é um nó com posição, alvo, FOV e tempo de transição. Uma única Camera3D real mistura entre eles.
- **Addon Phantom Camera:** já traz câmeras virtuais com prioridade e modos de seguir por caminho, por grupo e com zona morta, para Godot 4.4 ou mais novo ([repositório](https://github.com/ramokz/phantom-camera)). Avaliar no protótipo antes de escrever um sistema próprio.
- **Pré-visualização no editor:** ver o enquadramento de cada zona sem rodar o jogo.
- **Depuração em jogo:** desenhar zonas, trilhos e alvos, com uma tecla para pular entre planos.
- **Checklist por arena:** plano de revelação, enquadramento testado com o número máximo de inimigos, saídas visíveis, oclusões resolvidas, transições de entrada e saída.

## Áudio e música

O som segue a mesma regra da imagem: textura retrô com impacto moderno. A música é energética e mistura instrumentos de época com percussão industrial; os efeitos têm ataque forte e várias camadas.

### Música

- **Direção proposta:** metais (trompetes, tubas), cordas em staccato, órgão a vapor, caixa de música e tique-taque de relógio. Por baixo, percussão industrial (pistões, bigorna, vapor) e batidas rápidas de breakbeat, drum and bass ou metal industrial.
- **Ultrakill** é referência de energia, não de gênero.
- **Toque retrô:** samples com taxa de amostragem reduzida e leve saturação, como o filtro de imagem.
- **Música adaptativa:** camada de exploração, camada de combate que entra quando a arena tranca, intensidade que sobe com o estilo e um final de arena que resolve a tensão. O Godot tem AudioStreamInteractive para transições e AudioStreamSynchronized para camadas em sincronia.
- **Leitmotiv da cidade:** um tema principal variado em cada distrito, também tocado pelos sinos dos relógios.
- **Chefes:** faixa própria para cada um.
- O gênero definitivo está em aberto.

### Efeitos sonoros

- **Golpe em três camadas:** transiente agudo, corpo grave e cauda (metal tilintando, vapor, eco).
- **Autômatos:** metal oco, molas soltando, engrenagens quebrando.
- **Protagonista:** passos de bota pesada, sopro dos golpes com tom variado, dash com assobio de ar e vapor.
- **Avisos de ataque:** som próprio e inconfundível, que nunca se repete em outro contexto.
- **Variação:** 3 a 5 versões por som, mais tom ±5%.
- **Sincronia com o hit-stop:** o impacto toca no início da pausa, não no fim.

### Ambiente sonoro

- Cidade viva: sinos, chiado de vapor, murmúrio de multidão, motores de zepelim ao longe, bondes e máquinas ritmadas na cidade baixa.
- O ambiente abaixa quando o combate começa, para música e impactos dominarem.

### Mixagem no Godot

- Barramentos: Master, Música, Efeitos, Ambiente, Interface e Voz.
- Compressor com sidechain: impactos fortes abaixam a música por um instante.
- Sons 3D posicionais para inimigos fora da tela, para o jogador ouvir de onde vem o perigo.

## UI e HUD

O HUD é mínimo e temático: um relógio de latão com engrenagens no canto, barra vermelha de vida e barra azul de energia, como nos concepts ref04 e ref05. Em combate, só o essencial aparece.

### HUD de combate

- **Relógio de latão** no canto superior esquerdo. Proposta: as engrenagens giram mais rápido conforme o combo cresce, e o ponteiro marca o rank de estilo.
- **Barra vermelha:** vida.
- **Barra azul:** energia de vapor.
- **Combo e rank de estilo** (se aprovados) no lado direito, visíveis só em combate.
- **Indicadores de borda** para inimigos fora da tela.
- **Números de dano:** desligados por padrão; decisão em aberto.
- **HUD vivo:** treme ao receber dano, pisca ao encher a energia, e as engrenagens emperram com vida baixa.

### Estilo visual da interface

- Proposta: pixel art desenhada para 640×360 e ampliada com nearest, para conversar com o 3D.
- Fonte bitmap pixelada, com cara de placa de latão gravada.
- Molduras de latão rebitado, vidro e papel envelhecido nos menus.

### Menus

- Menu principal com a cidade ao fundo e a câmera passando devagar.
- Opções: as cinco etapas do filtro retrô com pré-visualização ao vivo, tremor, flashes, vibração, volume por barramento e controles remapeáveis.
- Pausa com a lista de golpes.

## Arquitetura técnica no Godot

O projeto já está em Godot 4.8 com Forward+, física Jolt e D3D12 no Windows, ainda sem cenas. A arquitetura separa dados (recursos), sistemas globais (autoloads) e cenas, para que a equipe ajuste números e câmeras sem mexer em código.

### Configuração do projeto

- Forward+ fica: ele é necessário para neblina volumétrica e glow de qualidade.
- Meta de 60 fps travados, com física a 60 Hz. Plataforma alvo: PC, com suporte completo a controle.
- Janela base de 1920×1080, com o 3D renderizado num SubViewport de 640×360.
- Input Map com ações nomeadas: mover, golpe\_leve, golpe\_pesado, pulo, dash, deslize, especial, aparar.
- Camadas de física nomeadas: mundo, protagonista, inimigos, hitbox\_jogador, hitbox\_inimigo, hurtbox, zonas\_camera.
- Versionamento: repositório git no GitHub, com Git LFS para modelos, texturas, imagens, áudio e fontes (lista de extensões no `.gitattributes`).

### Sistemas principais

| Sistema | Tipo no Godot | Responsabilidade |
| --- | --- | --- |
| Player | CharacterBody3D com máquina de estados | Movimento, dash, deslize, pulo, combos, buffer de comando, coyote time |
| Combate | Area3D de hitbox e hurtbox, mais o recurso AttackData | Dano, atordoamento, recuo, hit-stop, efeito e som de cada golpe |
| Inimigos | CharacterBody3D com máquina de estados e NavigationAgent3D | Comportamento, aviso de ataque, reação a dano |
| AttackTokens | Autoload | Limita quantos inimigos atacam ao mesmo tempo |
| CameraDirector | Autoload com zonas Area3D e câmeras virtuais (ou Phantom Camera) | Escolhe o plano ativo e faz as transições |
| ArenaManager | Nó em cada arena | Tranca saídas, dispara ondas, detecta o fim, libera e salva |
| Juice | Autoload | Hit-stop, tremor por trauma, câmera lenta, vibração |
| RetroFilter | SubViewport com shaders | Filtro de tela e as opções do jogador |
| VFX | Cenas reutilizáveis de partículas e trilhas | Faíscas, parafusos, vapor, rastros, luzes de impacto |
| Audio | Autoload com barramentos | Música adaptativa, efeitos, ambiente, ducking |
| UI | CanvasLayer | HUD, menus, opções |
| Save | Autoload | Checkpoints e opções |

Um golpe dispara cinco respostas ao mesmo tempo. Quando a hitbox toca a hurtbox do inimigo, o recurso `AttackData` daquele golpe alimenta todas elas:

| Sistema | Resposta |
| --- | --- |
| Inimigo | Dano, atordoamento, recuo, flash |
| Juice | Hit-stop, tremor, vibração |
| VFX | Faíscas, parafusos, vapor, luz |
| Audio | Transiente, corpo e cauda |
| UI | Combo e energia de vapor |

Como todos os números saem do AttackData, ajustar o peso de um golpe é editar dados, não código.

### Shaders

- **retro\_base** (espacial): vertex jitter, warping opcional, filtro nearest, flash de dano, fade em dither para oclusão e reflexo falso pela máscara de metal.
- **retro\_post** (canvas\_item): compressão de cor e dithering.
- **vfx\_trail e vfx\_spark:** rastros e faíscas emissivos.
- **sky\_gradient:** céu em degradê com panorama pintado.

### Estrutura de pastas proposta

```text
res://
  assets/      modelos .glb, texturas, sons, músicas, fontes
  characters/  protagonista e inimigos: cena, script, dados
  combat/      hitbox, hurtbox, AttackData, fichas de ataque
  camera/      diretor, zonas, câmeras virtuais
  levels/      arenas e travessias, uma pasta por fase
  vfx/         partículas, trilhas, shaders de efeito
  shaders/     retro_base, retro_post, céu
  ui/          HUD, menus, temas
  autoload/    Juice, Audio, Save, AttackTokens
  docs/        referências (ignorada pelo Godot via .gdignore)
```

### Pipeline de assets

1. Modelar no Blender respeitando o orçamento e a grade de 1 m.
2. Exportar em glTF binário (.glb), com 1 unidade igual a 1 m.
3. Texturas em PNG, importadas sem compressão com perdas; filtro nearest com mipmaps no material.
4. Um script de pós-importação aplica o material retro\_base. Colisões saem dos sufixos de nome do Godot (-col, -colonly).
5. Animações no mesmo .glb ou numa biblioteca separada, reaproveitadas pelo perfil humanoide.
6. Todo asset passa pelo checklist de conformidade antes de entrar numa cena.

## Roadmap

O caminho tem sete fases, e cada uma só termina quando passa pelo seu portão. A ordem protege a prioridade do projeto: primeiro provar que bater em cubos já é divertido, depois provar o visual, e só então produzir em escala. As fases não têm datas ainda.

Cada fase só avança quando passa pelo seu portão. As fases ainda não têm datas.

| Fase | O que entrega | Portão para a próxima |
| --- | --- | --- |
| **Fase 0 · Pré-produção** (concluída em 17 de dezembro de 2026) | Documento de visão aprovado pela equipe; plataforma alvo definida; repositório git com LFS | Regras de ouro aprovadas pela equipe |
| **Fase 1 · Protótipo de gameplay** (greybox, sem arte; etapa atual: código pronto, falta o playtest do portão) | Cápsula com corrida, dash, deslize e pulo; combo leve e pesado; boneco de treino e um inimigo; hit-stop, tremor, flash e som provisórios; uma câmera fixa simples; as 31 animações iniciais no modelo provisório | Bater em cubos já é divertido |
| **Fase 2 · Teste de arte** | Filtro retrô completo e shader retro\_base; kit modular mínimo de 10 a 15 peças; protagonista modelada, texturizada e animada, com as 31 animações iniciais refeitas no modelo final; uma esquina da praça com luz bakeada e céu | Uma captura de tela que já parece o jogo final |
| **Fase 3 · Câmera e fases** | Diretor de câmera com zonas, trilho, arena fixa e revelação; ArenaManager com ondas; greybox de um trecho com duas arenas e uma travessia | O trecho inteiro joga bem sem a câmera atrapalhar |
| **Fase 4 · Vertical slice** | 10 a 15 minutos com arte final, arma escolhida, três inimigos e um elite ou minichefe; uma faixa de música adaptativa, HUD completo e game feel polido | Jogadores de fora acham divertido, legível e bonito |
| **Fase 5 · Produção** | Kits, fases, inimigos e chefes em escala; progressão, história e níveis de dificuldade | O jogo completo, do início ao fim |
| **Fase 6 · Polimento e lançamento** | Desempenho, acessibilidade e idiomas; testes com jogadores e build final | — |

O portão da fase 1 é o mais importante: se o combate não diverte com cubos, nenhuma arte vai salvá-lo.

### Modelo e esforço por fase

Qual modelo do Claude e qual nível de esforço (effort) rendem mais em cada fase, para quem usa o Claude no projeto pelo Claude Code ou pela API, onde os dois se escolhem. O esforço regula quanto o modelo raciocina antes de agir: mais esforço resolve problemas mais difíceis, mas gasta mais tokens e demora mais. Os níveis, do menor ao maior, são `low`, `medium`, `high`, `xhigh` e `max`.

A regra é usar o menor nível que entrega a tarefa pronta, contando o custo por tarefa concluída, não por mensagem: uma resposta barata que precisa de três tentativas sai mais cara que uma certa de primeira.

| Fase | Trabalho principal | Tarefas leves | Por quê |
| --- | --- | --- | --- |
| **Fase 0 · Pré-produção** | Opus 5.5 · `high` | Sonnet 5.5 · `medium` | O documento de visão e as decisões amarram todo o resto; pesquisar referências é leve |
| **Fase 1 · Protótipo de gameplay** | Opus 5.5 · `xhigh` | Sonnet 5.5 · `medium` | Máquinas de estado, hit-stop, IK das animações e cenas editadas à mão têm armadilhas sutis; ajustar números de golpe é leve |
| **Fase 2 · Teste de arte** | Opus 5.5 · `high` | Sonnet 5.5 · `medium` | Shaders, pipeline de importação, as 31 animações refeitas e a avaliação de capturas contra as regras de arte; os prompts de arte seguem o cabeçalho padrão |
| **Fase 3 · Câmera e fases** | Opus 5.5 · `xhigh` | Sonnet 5.5 · `medium` | O diretor de câmera mistura matemática 3D e direção, e o erro só aparece jogando; montar o greybox das fases é repetitivo |
| **Fase 4 · Vertical slice** | Fable 5.2 · `high` | Opus 5.5 · `high` | Integrar todos os sistemas e caçar bugs entre eles é trabalho longo e difícil, o caso do modelo mais capaz; o resto continua no Opus |
| **Fase 5 · Produção** | Sonnet 5.5 · `medium` | Haiku 5.5 · `low` | Inimigos, fases e dados em escala seguem padrões já prontos; checagens e conversões em massa saem baratas no Haiku. Sistemas novos (progressão, dificuldade) voltam ao Opus 5.5 · `high` |
| **Fase 6 · Polimento e lançamento** | Opus 5.5 · `xhigh` | Haiku 5.5 · `low` | Desempenho e bugs raros pedem investigação funda; triar relatos de playtest é volume simples. Traduções ficam no Sonnet 5.5 · `medium` |

- **Custo relativo:** na API, por milhão de tokens de entrada e de saída, em dezembro de 2026: Fable 5.2, US$ 8 e US$ 40; Opus 5.5, US$ 4 e US$ 20; Sonnet 5.5, US$ 2 e US$ 10; Haiku 5.5, US$ 0,10 e US$ 0,50.
- **Quando subir:** se uma tarefa falha duas vezes no nível recomendado, suba um nível de esforço antes de trocar de modelo. `max` só quando acertar importa mais que tempo e custo.
- **Opus 5.5 começa em `medium`:** escolha o nível explicitamente, senão o trabalho principal roda abaixo do recomendado.
- **Fable 5.2:** acima de `high` o ganho é irregular. Numa tarefa difícil ele pode trabalhar vários minutos seguidos, então entregue a tarefa inteira de uma vez.
- **Revisão:** refaçam esta tabela quando sair um modelo novo ou quando uma fase mostrar, na prática, que outro par rende mais.

### Próximos passos

O que dá para começar agora, na ordem.

- [x] Equipe lê e aprova as regras de ouro deste documento
- [x] Definir a plataforma alvo (PC, com suporte completo a controle)
- [x] Iniciar o repositório git com Git LFS
- [x] Configurar o Input Map e as camadas de física
- [x] Criar a protagonista em greybox (uma cápsula) com corrida, dash, deslize e pulo
- [x] Criar um boneco de treino com hurtbox, flash e tremor
- [x] Implementar o autoload Juice com hit-stop e tremor por trauma
- [x] Montar a primeira câmera fixa e uma zona de troca de câmera
- [x] Prototipar o SubViewport de 640×360 com o shader retro\_post
- [x] Escolher as duas armas que vão para o protótipo (lâminas-ponteiro e manoplas de pistão)
- [x] Criar as 31 animações iniciais da protagonista no modelo provisório (geradas por código)
- [ ] Playtest com controle: o portão da fase 1
- [ ] Fechar no playtest as decisões em aberto com prazo na fase 1

## Decisões em aberto

Vinte e três decisões, ordenadas pela fase em que precisam estar fechadas; a da fase 0 já foi tomada e as outras 22 ainda dependem da equipe. A recomendação é só um ponto de partida; atualizem o status conforme decidirem.

| Decisão | Opções | Recomendação | Prazo | Status |
| --- | --- | --- | --- | --- |
| Plataforma alvo | PC (Steam), Steam Deck, consoles | PC e Steam Deck primeiro | Fase 0 | Decidida: PC, com suporte completo a controle |
| Arma principal | Lâminas-ponteiro, manoplas de pistão, lâmina-corrente, chave ou martelo, espada a vapor | Prototipar lâminas-ponteiro e manoplas; escolher pela sensação | Fase 1 | Aberta |
| Aparar (parry) | Sim ou não | Sim; testar no protótipo | Fase 1 | Aberta |
| Trava de mira | Só mira suave, ou trava opcional | Só mira suave, a menos que os testes peçam trava | Fase 1 | Aberta |
| Mobilidade extra | Pulo duplo, corrida na parede, dash aéreo múltiplo | Pulo duplo agora; corrida na parede depois | Fase 1 | Aberta |
| Cura e recursos | Agressividade cura, itens, só checkpoints | Finalizadores devolvem vida | Fase 1 | Aberta |
| Root motion | Movimento por código ou root motion | Código na locomoção; root motion opcional nos golpes | Fase 1 | Aberta |
| Polígonos da protagonista | 254 do model sheet, ou 2.000 a 3.500 | 2.000 a 3.500; 254 como LOD distante | Fase 2 | Aberta |
| Resolução interna padrão | 480×270, 640×360, 960×540 | 640×360 | Fase 2 | Aberta |
| Força do jitter e do warping | Desligado, leve, forte | Jitter leve; warping desligado nos pisos | Fase 2 | Aberta |
| Shading | Por vértice ou por pixel | Testar os dois na cena de arte | Fase 2 | Aberta |
| Estilo do HUD | Pixel art ou vetor nítido | Pixel art | Fase 2 | Aberta |
| Cores de aviso de ataque | Ciano e magenta, ou outro par | Ciano e magenta, testados contra o cenário | Fase 2 | Aberta |
| Sistema de câmera | Phantom Camera ou sistema próprio | Avaliar Phantom Camera primeiro | Fase 3 | Aberta |
| Ferramenta secundária | Gancho de corda, pistola a vapor, nenhuma | Gancho de corda | Fase 3 | Aberta |
| Facção e tipos de inimigo | Autômatos, guardas humanos, criaturas da cidade baixa, mistura | Autômatos como base | Fase 3 | Aberta |
| Violência | Óleo e peças, ou sangue | Óleo e peças | Fase 3 | Aberta |
| Estrutura do jogo | Fases lineares ou hub | Fases lineares em capítulos | Fase 3 | Aberta |
| Ranking de estilo e números de dano | Cada um sim ou não | Ranking sim (D a S); números de dano não | Fase 4 | Aberta |
| Gênero musical | Orquestral, industrial, eletrônico, mistura | Metais e percussão industrial com batida rápida | Fase 4 | Aberta |
| Nomes | Título, cidade, protagonista | Nenhuma ainda | Fase 4 | Aberta |
| História e narrativa | Cenas no motor, diálogos curtos, narrativa pelo cenário | Cenas curtas no motor e muita narrativa pelo cenário | Fase 4 | Aberta |
| Progressão e dificuldade | Golpes novos, melhorias, árvore de habilidades; níveis de dificuldade | Golpes e melhorias compráveis; três níveis | Fase 5 | Aberta |

## Glossário

| Termo | Significado |
| --- | --- |
| Alpha scissor | Transparência de corte seco: cada pixel é visível ou invisível, sem meio-termo. Usada em grades e gradis |
| Atlas | Uma textura única compartilhada por várias peças de um kit |
| Autoload | Script ou cena global do Godot, sempre carregado |
| Buffer de comando | Guarda por alguns instantes um botão apertado cedo e o executa assim que possível |
| Câmera de trilho | Câmera presa a um caminho, que avança conforme o personagem avança |
| Câmera virtual | Um plano definido pela equipe; a câmera real mistura entre os planos ativos |
| Cancelamento | Interromper a recuperação de um golpe com outra ação, como o dash |
| Compressão de cor | Redução do número de tons por canal, que cria faixas de cor |
| Coyote time | Tolerância que permite pular logo depois de sair da borda |
| Densidade de texel | Quantos pixels de textura cabem em 1 m de superfície |
| Dithering | Padrão de pontos que simula tons intermediários e suaviza faixas de cor |
| Filtro nearest | Amplia a textura sem borrar: cada pixel vira um bloco nítido |
| Fichas de ataque | Limite de quantos inimigos podem atacar ao mesmo tempo |
| Game feel | A sensação física de controlar o jogo: resposta, peso e impacto |
| Greybox | Fase ou cena montada com blocos cinza, sem arte, para testar jogabilidade e câmera |
| Hit-stop | Congelamento de poucos centésimos de segundo no impacto, que dá peso ao golpe |
| Invulnerabilidade (i-frames) | Quadros em que a protagonista não recebe dano, como no início do dash |
| Lançador | Golpe que joga o inimigo para o ar e abre combos aéreos |
| Lightmap | Iluminação calculada antes e gravada numa textura; bonita e barata |
| LOD | Versão mais simples de um modelo, usada quando ele está longe |
| Low poly | Estilo de modelos com poucos polígonos, silhueta forte e detalhe na textura |
| Matcap | Textura esférica que simula reflexo e brilho de forma barata |
| Mipmap | Versões menores da textura usadas à distância, para não cintilar |
| Superarmadura | Estado em que o inimigo recebe dano mas não interrompe o próprio ataque |
| Texture warping | Distorção da textura com a perspectiva (mapeamento afim), típica do PlayStation 1 |
| Vertex jitter | Vértices presos a uma grade de pixels, que fazem a geometria tremer levemente |
| Vertical slice | Trecho curto do jogo com qualidade final, que prova a visão inteira |
