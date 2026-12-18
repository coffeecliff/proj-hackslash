# Prompts de arte conceitual: 20 imagens

Este arquivo contém **20 prompts numerados, de 01 a 20. Devem ser geradas exatamente 20 imagens, uma para cada prompt.** Não combine prompts, não pule nenhum e não gere variações no lugar de um prompt que falta.

## Como usar no Gemini (Nano Banana)

O Nano Banana gera **uma imagem por mensagem**. As 20 imagens saem de 20 mensagens, uma para cada prompt, enviadas na ordem de 01 a 20. Não cole os 20 prompts de uma vez.

1. Abra uma conversa nova no Gemini com a criação de imagens ativada e use essa mesma conversa para as 20 imagens. Isso ajuda a manter o estilo e a protagonista.
2. Em cada mensagem, anexe `docs/referencias/ref06_protagonista_model_sheet.webp` (a protagonista). Se o campo **Referências** do prompt citar um arquivo `ref0X`, anexe esse também. Fique em até 3 imagens anexadas por mensagem; a versão Pro aceita mais.
3. Na mesma mensagem, cole o **Bloco base** inteiro e, logo depois, o prompt da imagem (de "Imagem NN de 20" até o fim da ficha). Repita o Bloco base em todas as mensagens, mesmo dentro da mesma conversa, para o estilo não derivar.
4. Se o resultado sair fora do estilo, não gere de novo do zero: responda na conversa com uma das frases de correção abaixo. O Nano Banana edita a imagem anterior.
5. Os planos do Gemini têm limite diário de imagens. Com as correções, 20 imagens podem não caber em um dia no plano gratuito; confira o limite do seu plano antes de começar.

### Frases de correção

- **Saiu limpo ou detalhado demais:** "Mantenha a composição exatamente igual. Refaça como captura de tela de PlayStation 1: menos polígonos, silhuetas facetadas, texturas de 64x64 com pixels visíveis, bordas serrilhadas, resolução de 640x360 ampliada."
- **Saiu como ilustração 2D:** "Mantenha a cena e a composição. Refaça como ambiente 3D em perspectiva, com profundidade real e modelos poligonais, como um jogo de PlayStation 1."
- **A protagonista mudou:** "Mantenha tudo igual, mas corrija a protagonista para ficar idêntica à imagem de referência anexada: mesmo cabelo preto espetado, faixa e lenço vermelhos de bolinhas, capa azul curta, bermuda marrom e botas gigantes."
- **Apareceu texto, interface ou moldura:** "Mantenha tudo igual e remova todo texto, interface e moldura. A cena do jogo ocupa a imagem de borda a borda."
- **Um inimigo saiu errado:** "Mantenha tudo igual, mas corrija o [nome do inimigo] para seguir esta descrição:" e cole a descrição dele do Bloco base.

Todos os prompts têm a mesma ficha de 15 campos, na mesma ordem: momento, o que é o lugar, história do lugar, arquitetura, objetos, iluminação, temperatura, ambientação, sentimento, protagonista, inimigos, texturas, paleta, detalhes técnicos e referências.

Sobre o que é do protótipo e o que é proposta: a protagonista, as lâminas-ponteiro, as manoplas de pistão, o autômato bucha e as quatro cores de combate já existem no jogo. Os outros inimigos, os lugares, os nomes e as histórias de fundo são propostas desta visão artística.

---

## Bloco base (colar antes de todos os prompts)

**Tarefa.** Gere uma única imagem, em formato paisagem 16:9, que pareça uma captura de tela real de um jogo 3D de ação hack and slash para PlayStation 1, lançado entre 1997 e 1999. Esta imagem faz parte de um conjunto de exatamente 20 imagens do mesmo jogo, geradas uma por mensagem; mantenha o mesmo estilo, a mesma protagonista e os mesmos inimigos em todas.

**Imagens anexadas.** A imagem anexada com a ficha de modelo da personagem define a protagonista: reproduza exatamente o mesmo rosto, cabelo, roupas, cores e proporções, como um modelo 3D de baixo polígono. Se houver uma segunda imagem anexada, use-a só como referência de composição, arquitetura e luz do cenário, e refaça tudo no estilo low-poly de PS1 descrito abaixo. Não copie texto, logotipos nem interface das imagens anexadas.

**Regras de estilo que não podem ser quebradas.**

- **3D em perspectiva.** A cena é um ambiente tridimensional visto por uma câmera com perspectiva real, com profundidade, pontos de fuga e objetos em vários planos. Não é ilustração 2D, não é pixel art lateral, não é pintura, não é desenho de linha, não é isométrico chapado.
- **Low-poly de PS1.** Toda a geometria é facetada e econômica. Cilindros e torres têm de 6 a 8 lados. Arcos têm de 5 a 7 segmentos. Cúpulas são leques de triângulos visíveis. Personagens têm de 250 a 500 triângulos; o cenário visível inteiro tem poucos milhares. Nada de superfícies lisas subdivididas, nada de chanfros finos, nada de escultura de alta resolução.
- **Texturas pequenas e sem filtro.** Texturas de 32x32, 64x64 e no máximo 128x128 pixels, com amostragem por vizinho mais próximo. De perto os pixels da textura são visíveis. A repetição em azulejo é perceptível em paredes e pisos. Há leve distorção afim nas texturas de superfícies inclinadas, como no PS1.
- **Iluminação antiga.** Luz por vértice (Gouraud) e luz pintada nas próprias texturas. Sombras de personagem são um disco escuro simples no chão. Todas as superfícies são foscas e chapadas: a cor vem só da textura e do sombreamento por vértice, inclusive em metal e vidro. A imagem inteira está em foco, do primeiro plano ao fundo, parada e nítida, com bordas duras. Fumaça, vapor, faíscas e raios de luz são planos semitransparentes simples ou sprites. Nada de recursos gráficos modernos: sem reflexos realistas, sem sombras suaves, sem brilho difuso, sem desfoque de fundo, sem desfoque de movimento.
- **Distância.** Névoa colorida esconde o fundo, como nos jogos da época. O céu é uma cúpula pintada em baixa resolução.
- **Resolução baixa.** Renderizado em 640x360 e ampliado para 1920x1080 por vizinho mais próximo. Serrilhado visível nas bordas, sem anti-aliasing. Cor de 15 bits com dithering ordenado visível nos degradês do céu e da névoa.
- **Formato.** 16:9, sem HUD, sem texto, sem legenda, sem marca d'água, sem moldura.
- **Câmera.** Fixa e dirigida, posicionada como um plano de cinema escolhido pelo level designer. O jogador nunca gira a câmera neste jogo.

**Mundo.** Uma cidade vertical steampunk que flutua acima de um mar de nuvens. É feita de tijolo vermelho, pedra dourada, latão, cobre e vidro. Há relógios, engrenagens, canos de vapor e pontes em arco por toda parte, e dirigíveis no céu. A cidade é mantida e patrulhada por autômatos a vapor.

**Linguagem de cor do combate.** Rastro dos golpes da protagonista: dourado `#FFD973`. Aviso de que um inimigo vai atacar: ciano elétrico `#33F2FF`, piscando sobre o corpo do inimigo. Inimigo atordoado: amarelo `#FFE64D`. Impacto de golpe inimigo: laranja `#FF8C4D`.

**Protagonista (igual em todas as imagens).** Uma garota jovem em proporção de desenho animado: cabeça grande, mãos grandes, botas gigantes, corpo pequeno. Cabelo preto espetado, na altura dos ombros. Faixa vermelha com bolinhas brancas amarrada na cabeça, com o nó e as pontas para um lado. Olhos azuis grandes, em estilo anime, pintados na textura do rosto. Lenço vermelho de bolinhas brancas no pescoço. Capa curta azul-marinho sobre os ombros, com botões de latão. Blusa preta de mangas em sino. Luvas pretas sem dedos. Bermuda marrom bufante com cinto de couro, fivela de latão e duas bolsas. Ligas pretas, meias azuis listradas. Botas marrom-escuras enormes, com tiras e fivelas douradas. Modelo de cerca de 254 triângulos, com texturas de 32x32 e 64x64. Ela usa uma destas duas armas:

- **Lâminas-ponteiro:** um par de lâminas em forma de ponteiros de relógio. Cabo escuro, uma argola dourada vazada perto do cabo, lâmina de aço em forma de folha com um filete dourado no centro. Uma é mais longa (ponteiro dos minutos), a outra mais curta (ponteiro das horas).
- **Manoplas de pistão:** dois punhos de latão superdimensionados, com um cilindro de pistão de aço no antebraço, juntas rebitadas e um núcleo que brilha em âmbar.

**Inimigos (iguais em todas as imagens em que aparecem).**

- **Bucha:** autômato de latão da altura da protagonista e mais largo que ela. Corpo de barril octogonal com cintas rebitadas, fornalha gradeada que brilha em laranja no peito, um manômetro, cabeça em cúpula com uma fenda escura e um único olho âmbar, chaminé pequena na cabeça, chave de corda nas costas, pernas curtas e punhos de ferro em bloco. Cerca de 300 triângulos.
- **Sentinela-escudo:** autômato esguio com o dobro da altura da protagonista. Elmo pontudo em forma de mitra, tanque de pressão nas costas, um escudo redondo que é uma engrenagem enorme de latão e uma alabarda cuja lâmina é um ponteiro de relógio.
- **Artilheiro de válvula:** atirador sobre tripé. Corpo de caldeira horizontal, uma luneta de lente ciano no lugar da cabeça, cano longo de ferro com anéis de latão e um cinto de rebites como munição.
- **Zangão relojoeiro:** esfera facetada de latão do tamanho de uma cabeça grande, com um único olho âmbar, um rotor no topo, duas aletas vermelhas e uma garra de aço pendurada embaixo. Voa em enxame.
- **O Carrilhão:** chefe com cinco vezes a altura da protagonista. O corpo é um sino de bronze, com um mostrador de relógio no peito, uma coroa de tubos de órgão na cabeça e um pêndulo com disco dentado usado como maça.

---

## Imagem 01 de 20: Oficina da protagonista

- **Momento:** exploração, início da jornada.
- **O que é o lugar:** o sótão onde a protagonista mora e constrói as próprias armas, no último andar de um prédio de tijolo do Bairro Alto.
- **História do lugar:** foi a oficina do relojoeiro que dava corda nos relógios públicos. Quando os autômatos assumiram a manutenção da cidade, a guilda dos relojoeiros foi dissolvida e o velho sumiu. A protagonista, aprendiz dele, ficou com as ferramentas e com a pergunta do que aconteceu.
- **Arquitetura:** sótão de teto inclinado, com vigas de madeira aparentes feitas de prismas de 4 lados. Paredes de tijolo vermelho. Na parede do fundo, uma grande janela redonda que é um mostrador de relógio sem ponteiros, com armação de latão de 12 raios. Uma porta aberta à direita leva à varanda.
- **Objetos:** bancada de madeira com morsa e torno; as lâminas-ponteiro sobre um pano; uma manopla de pistão desmontada, com o pistão ao lado; plantas azuis pregadas na parede; seis relógios de parede parados em horas diferentes; estante com engrenagens de vários tamanhos; fogão a carvão com chaleira; rede de dormir; lampião a óleo; caixotes. Na parede, dois protótipos pendurados: um martelo com cabeça de pêndulo e uma serra circular dentada presa a um cabo longo.
- **Iluminação:** um feixe de luz da manhã entra pela janela redonda e projeta no piso a sombra dos 12 raios, pintada na textura do chão. O lampião dá uma luz âmbar local sobre a bancada, por vértice. O resto fica em penumbra quente.
- **Temperatura:** aconchegante, cerca de 20 °C, com o fogão aceso. Luz do lampião quente, em torno de 3000 K; luz da janela neutra, em torno de 5500 K.
- **Ambientação:** silêncio, poeira parada no feixe de luz (alguns pontos claros simples), cheiro de óleo e carvão, tique-taque de um único relógio que ainda funciona.
- **Sentimento:** refúgio e intimidade. A calma antes de sair para um mundo grande e hostil, e a saudade de quem trabalhava ali.
- **Protagonista:** de pé diante da bancada, em três quartos de costas para a câmera, apertando um parafuso da manopla com uma chave. Ocupa cerca de um quarto da altura da imagem, no terço esquerdo.
- **Inimigos:** nenhum ativo. Num canto há um Bucha desligado e sem um braço, usado como manequim de treino, com o olho apagado e marcas de golpes no latão.
- **Texturas:** tábuas de madeira 64x64 com veios pintados; tijolo 64x64 com rejunte escuro; papel de planta azul 32x32 com linhas brancas; latão rebitado 64x64; pano xadrez 32x32.
- **Paleta:** madeira `#7A5638`, tijolo `#8F5540`, latão `#B98A3C`, azul da capa `#40528C`, luz do lampião `#FFD98A`, sombra violeta-escura `#2A2230`, papel de planta `#1D2742`.
- **Detalhes técnicos:** câmera fixa no canto alto do cômodo, olhando cerca de 25 graus para baixo, campo de visão de 55 graus. Interior pequeno, com cerca de 1.500 triângulos visíveis. Sem névoa; o fundo escurece por vértice.
- **Referências:** `ref06_protagonista_model_sheet.webp` para a personagem. Interiores de Mega Man Legends e de Vagrant Story (PS1) pela luz pintada por vértice.

---

## Imagem 02 de 20: Varanda da oficina

- **Momento:** contemplação.
- **O que é o lugar:** a varanda de pedra e ferro do lado de fora da oficina, o primeiro mirante do jogo.
- **História do lugar:** era de onde o relojoeiro conferia, de luneta, se os relógios das torres estavam certos. Hoje todos marcam a mesma hora, acertados pelos autômatos, e ninguém mais sobe ali para olhar.
- **Arquitetura:** varanda de piso de lajotas, com gradil de ferro trabalhado. Ela fica entre duas fachadas altas de tijolo vermelho, com janelas em arco ogival, uma rosácea de pedra e correntes penduradas. À frente, uma torre central cilíndrica de 8 lados, coberta de maquinário, liga-se a outras torres por pontes em arco com fileiras de janelas. Ao fundo, cúpulas douradas e torres menores.
- **Objetos:** gradil; um vaso com planta; uma luneta de latão num tripé; um dirigível bege de gôndola de madeira passando entre as torres; um segundo dirigível pequeno e distante; um relógio de rua dourado numa fachada abaixo; bandeirolas vermelhas no topo de uma torre.
- **Iluminação:** sol da manhã vindo de cima e da esquerda. Feixes de luz descem entre as torres como planos semitransparentes claros. As fachadas voltadas para o sol são quentes; as outras caem para um marrom-arroxeado, por vértice.
- **Temperatura:** manhã fresca de altitude, cerca de 14 °C, com brisa. Luz do sol em torno de 5200 K, sombras frias e azuladas.
- **Ambientação:** mar de nuvens brancas lá embaixo, entre os prédios. Névoa clara engole a base das torres. Pássaros são alguns triângulos escuros ao longe.
- **Sentimento:** vertigem boa e vontade de ir. O jogador vê de uma vez o tamanho da cidade e os lugares aonde vai chegar.
- **Protagonista:** de costas para a câmera, parada junto ao gradil, olhando a cidade, com as mãos soltas e sem arma. Fica no centro, um pouco à esquerda, ocupando cerca de um terço da altura da imagem.
- **Inimigos:** nenhum por perto. Na ponte distante, três Buchas minúsculos em fila, de patrulha, quase silhuetas.
- **Texturas:** tijolo vermelho 64x64; lajota de pedra 64x64; ferro escuro do gradil 32x32 com transparência recortada; metal rebitado cinza da torre 64x64; lona bege do dirigível 64x64 com costuras.
- **Paleta:** céu `#3A72B6` no alto até `#E4EDF0` no horizonte, tijolo `#8F5540`, pedra de acabamento `#C9B18A`, torre central `#6F6660`, cúpulas `#C99A3A`, dirigível `#D9C9A0`, névoa `#CFE0EA`.
- **Detalhes técnicos:** câmera fixa atrás e um pouco acima da protagonista, na altura dos ombros dela, olhando levemente para baixo, com campo de visão de 60 graus para caber a torre central inteira. Névoa de distância azul-clara forte: os prédios do fundo quase somem nela. Cerca de 3.000 triângulos visíveis.
- **Referências:** `ref04_concept_varanda.jpg` (composição e arquitetura) e `ref09_torres_pontes.jpg` (torre e pontes). Lindblum de Final Fantasy IX pela ideia de cidade de dirigíveis.

---

## Imagem 03 de 20: Mercado das Engrenagens

- **Momento:** exploração.
- **O que é o lugar:** uma rua estreita de comércio entre prédios altos, onde se vendem peças de relógio, canos e ferramentas.
- **História do lugar:** era a rua da guilda dos relojoeiros, cheia de oficinas. Com a guilda dissolvida, sobraram barracas de peças usadas, e metade das portas tem tábuas pregadas. Os autômatos passam ali para confiscar peças que não levam o selo da prefeitura.
- **Arquitetura:** rua em leve subida, com 4 metros de largura, espremida entre fachadas de tijolo de quatro andares que se inclinam uma para a outra. Passarelas de ferro cruzam no alto. Canos de cobre correm pelas paredes e atravessam a rua. No fim da rua, um arco de pedra deixa ver um pedaço de céu e a Torre do Relógio.
- **Objetos:** barracas com toldos listrados de vermelho e creme; mesas com engrenagens, molas e mostradores; relógios de pêndulo encostados na parede; varais com roupa entre as janelas; lampiões pendurados; uma placa em forma de engrenagem sobre uma porta; caixotes e barris; uma válvula de rua soltando vapor; quatro moradores low-poly de sobretudo e chapéu-coco, de 150 triângulos cada.
- **Iluminação:** a rua fica na sombra. Só uma faixa de sol desce pelo vão entre os prédios e marca o chão e um toldo. Os lampiões dão pontos de luz âmbar por vértice.
- **Temperatura:** abafado e morno, cerca de 22 °C, pelo vapor preso entre as paredes. Sombras quentes, marrons; a faixa de sol em torno de 5000 K.
- **Ambientação:** vapor branco saindo de grades no chão (sprites semitransparentes), névoa quente ao fundo, rua viva mas contida, com gente falando baixo.
- **Sentimento:** curiosidade e um desconforto leve. É um lugar acolhedor que está sendo vigiado.
- **Protagonista:** caminhando rua acima, de costas em três quartos, com a cabeça virada para uma barraca à direita. Lâminas-ponteiro presas às costas. Fica no terço inferior, no centro, ocupando um quarto da altura.
- **Inimigos:** dois Buchas de patrulha andando rua abaixo, no plano médio, com uma faixa azul pintada no peito. Ainda não são hostis: olho âmbar firme, sem ciano. Um deles segura uma engrenagem confiscada.
- **Texturas:** tijolo escurecido de fuligem 64x64; paralelepípedo 64x64; toldo listrado 32x32; cobre com verdete 64x64; madeira de caixote 32x32; vitrines pintadas como textura plana 64x64.
- **Paleta:** tijolo sujo `#7A4A40`, paralelepípedo `#857868`, cobre `#A8623A`, verdete `#4FA89A`, toldo `#B8323A` e `#EFE2BD`, lampião `#FFC46A`, sombra `#3A2A30`.
- **Detalhes técnicos:** câmera fixa no meio da rua, baixa, na altura da cintura da protagonista, olhando rua acima, com campo de visão de 50 graus para comprimir as fachadas. Ponto de fuga único no arco do fundo. Névoa morna bege. Cerca de 2.500 triângulos visíveis.
- **Referências:** `ref05_concept_praca.jpg` pelos moradores e pelo tijolo. As ruas da cidade de Mega Man Legends e de Threads of Fate (PS1).

---

## Imagem 04 de 20: Praça do Relógio, de dia

- **Momento:** exploração, apresentação de uma arena.
- **O que é o lugar:** a praça central da cidade, diante da prefeitura, e a primeira grande arena de combate.
- **História do lugar:** os relojoeiros acertavam aqui o relógio-mestre uma vez por ano, numa festa. A fonte da esfera armilar foi presente da guilda à cidade. Hoje os alto-falantes dos postes repetem avisos da prefeitura e autômatos dourados guardam o portão.
- **Arquitetura:** praça larga de paralelepípedo, com uma engrenagem enorme de latão embutida no piso. À direita, a fachada alta da prefeitura, em tijolo com acabamento de pedra, portão em arco com grade, um grande relógio na torre e uma águia de bronze no topo. À esquerda, uma balaustrada de pedra na beira da praça, com vista para o vazio, uma ponte pênsil distante e um guindaste.
- **Objetos:** fonte de pedra com esfera armilar dourada sustentada por figuras de bronze; estandartes vermelhos e azuis com emblema de engrenagem dourada; postes de latão com três alto-falantes em corneta; bancos de madeira e ferro; grades de ventilação de latão no chão; um dirigível ao fundo; cinco moradores de sobretudo.
- **Iluminação:** sol alto da manhã, vindo da esquerda. A prefeitura joga uma sombra diagonal sobre metade do piso, pintada por vértice. Feixes de luz claros descem do céu à esquerda.
- **Temperatura:** dia claro e ameno, cerca de 18 °C. Luz em torno de 5500 K, sombras levemente azuladas.
- **Ambientação:** espaço aberto e ordenado, ar limpo, som abafado dos alto-falantes, água da fonte como plano animado simples.
- **Sentimento:** amplitude e ordem imposta. É bonito, mas o jogador repara que o chão é plano e sem obstáculos, como uma arena.
- **Protagonista:** de costas, no centro inferior, parada sobre a engrenagem do piso, olhando para o portão. Sem arma na mão. Ocupa um terço da altura da imagem.
- **Inimigos:** dois Buchas da guarda, pintados de dourado claro, imóveis de cada lado do portão. Um Sentinela-escudo parado no alto da escadaria, ao fundo, pequeno. Todos com olho âmbar, sem ciano.
- **Texturas:** paralelepípedo 64x64 em dois tons; tijolo 64x64; pedra clara de acabamento 64x64; latão polido 32x32; tecido dos estandartes 32x64 com o emblema pintado; água azul 32x32.
- **Paleta:** céu `#3A72B6` a `#E6EEF0`, tijolo `#96593F`, pedra `#C9B18A`, piso `#8A7C6C`, latão `#B98A3C`, estandarte vermelho `#B8323A`, estandarte azul `#40528C`, água `#5F9FB8`.
- **Detalhes técnicos:** câmera fixa alta, atrás da protagonista, a cerca de 4 metros do chão, olhando 15 graus para baixo, com campo de visão de 60 graus. A fonte fica no terço direito e a vista aberta no terço esquerdo. Névoa azul-clara ao fundo. Cerca de 3.500 triângulos visíveis.
- **Referências:** `ref05_concept_praca.jpg` (composição quase igual, em versão low-poly) e `ref02_ultrakill_patio.webp` pela leitura limpa de um pátio retrô.

---

## Imagem 05 de 20: Praça do Relógio, à noite

- **Momento:** combate. Cerco e defesa no instante certo.
- **O que é o lugar:** a mesma Praça do Relógio, depois do toque de recolher.
- **História do lugar:** à noite a praça é fechada e a guarda de autômatos solta as patrulhas. Quem é pego ali depois da nona badalada é tratado como invasor.
- **Arquitetura:** a mesma praça, vista de mais perto e mais baixa. A arcada de tijolo do fundo tem cinco arcos escuros. O relógio da prefeitura marca nove horas e está iluminado por dentro.
- **Objetos:** lampiões de rua acesos em fila; a fonte ao fundo, desligada; estandartes escuros; a engrenagem do piso; faíscas e linhas de impacto em volta do ponto de contato.
- **Iluminação:** noite azul-violeta, com poças de luz âmbar sob cada lampião. A luz mais forte da cena é o clarão branco-ciano do instante em que a lâmina da protagonista encontra o punho do inimigo: uma estrela de quatro pontas feita de planos claros, com faíscas ciano.
- **Temperatura:** noite fria, cerca de 8 °C. Ambiente em tons frios; lampiões em torno de 2800 K.
- **Ambientação:** praça vazia, silêncio cortado pelo chiado das fornalhas dos autômatos, vapor saindo das chaminés deles.
- **Sentimento:** pressão e controle. O jogador está cercado, mas entende a regra: só um ataca por vez, e o que vai atacar avisa.
- **Protagonista:** no centro, de frente em três quartos, joelhos dobrados, com uma lâmina-ponteiro erguida bloqueando o golpe e a outra recolhida junto ao corpo. Ocupa cerca de 40% da altura da imagem.
- **Inimigos:** quatro Buchas em volta dela. O que está à direita, em primeiro plano, ataca: o corpo inteiro pisca em ciano `#33F2FF`, a fornalha do peito está ciano e o punho desce contra a lâmina. Os outros três esperam a alguns passos, em guarda, com olho âmbar e sem ciano: um à esquerda, um ao fundo, um meio escondido atrás de um lampião.
- **Texturas:** paralelepípedo 64x64 escurecido; tijolo noturno 64x64; latão do Bucha 64x64 com rebites pintados; brilho dos lampiões como sprite circular com dithering.
- **Paleta:** céu `#232A52`, tijolo `#5A3A3C`, piso `#5F566A`, lampião `#FFC46A`, ciano de aviso `#33F2FF`, clarão `#EAFFFF`, latão `#B98A3C`, dourado do golpe `#FFD973`.
- **Detalhes técnicos:** câmera fixa na altura do peito da protagonista, a 6 metros, com campo de visão de 50 graus e leve inclinação de 5 graus, para tensão. Vinheta escura nas bordas feita pela névoa noturna. Cerca de 2.500 triângulos visíveis.
- **Referências:** `ref05_concept_praca.jpg` pelo lugar. Câmera fixa de ação de Devil May Cry e a leitura de aviso de ataque de jogos de ação de arena.

---

## Imagem 06 de 20: Telhados do Bairro Alto

- **Momento:** combate à distância, com movimento.
- **O que é o lugar:** o caminho por cima dos telhados entre o Bairro Alto e a Torre do Relógio.
- **História do lugar:** os limpadores de chaminé usavam essas passarelas. Quando a prefeitura fechou as ruas de baixo, os telhados viraram a rota de quem não quer ser visto, e por isso ganharam atiradores.
- **Arquitetura:** telhados inclinados de ardósia azul-acinzentada em alturas diferentes, com cumeeiras de latão, chaminés de tijolo, águas-furtadas e pranchas de madeira ligando um prédio ao outro. Ao fundo, torres e uma ponte em arco.
- **Objetos:** chaminés soltando vapor; cata-ventos em forma de ponteiro; antenas de latão; uma claraboia de vidro; varais; pombos (triângulos claros); pranchas e cordas entre telhados.
- **Iluminação:** fim de tarde. Sol baixo, alaranjado, por trás e à direita. As faces dos telhados voltadas para o sol ficam douradas e as outras, azul-escuras. A linha de mira ciano corta a imagem na diagonal.
- **Temperatura:** vento frio de fim de tarde, cerca de 11 °C. Luz do sol em torno de 3500 K, sombras azul-violeta.
- **Ambientação:** névoa rosada entre os prédios, vapor das chaminés levado pelo vento, sensação de altura e de exposição.
- **Sentimento:** urgência. O jogador está na mira e precisa se mover antes do disparo.
- **Protagonista:** em pleno dash sobre a cumeeira de um telhado no plano médio, corpo inclinado para a frente, lâminas-ponteiro para trás, com três silhuetas dela mais apagadas atrás marcando o deslocamento. Ocupa cerca de um quinto da altura da imagem, no terço direito.
- **Inimigos:** um Artilheiro de válvula em primeiro plano, à esquerda, de costas para a câmera, em cima de um telhado, com o tripé aberto. Do cano dele sai uma linha fina ciano `#33F2FF` que atravessa a cena até a protagonista, e a boca do cano brilha em ciano. Um segundo Artilheiro, pequeno, numa torre ao fundo, com a própria linha ciano. Dois Zangões relojoeiros circulam longe.
- **Texturas:** ardósia em escamas 64x64; tijolo de chaminé 32x32; latão da cumeeira 32x32; madeira de prancha 32x32; vidro de claraboia 32x32 com armação dourada.
- **Paleta:** céu `#2C3F73` no alto, `#7F8FC0` no meio, `#F0C9A0` no horizonte; ardósia `#3F4A58`; tijolo `#7A4A40`; latão `#B98A3C`; névoa `#E9D2C4`; mira `#33F2FF`.
- **Detalhes técnicos:** câmera fixa por cima do ombro do Artilheiro em primeiro plano, que ocupa o canto inferior esquerdo, olhando ao longo do cano. Campo de visão de 55 graus. A linha de mira guia o olho até a protagonista. Cerca de 3.000 triângulos visíveis.
- **Referências:** `ref09_torres_pontes.jpg` pelo fundo de torres. Fases de telhado de jogos de plataforma 3D do PS1.

---

## Imagem 07 de 20: Face da Torre do Relógio

- **Momento:** combate aéreo.
- **O que é o lugar:** os andaimes do lado de fora da Torre do Relógio, na altura do mostrador.
- **História do lugar:** a torre abriga o relógio-mestre que acerta todos os outros. Os andaimes são da última reforma, abandonada no meio quando os operários foram trocados por Zangões, que hoje fazem a manutenção e atacam quem se aproxima.
- **Arquitetura:** torre quadrada de tijolo com um mostrador de relógio enorme, de 8 metros de diâmetro, em creme com algarismos romanos e aro dentado de latão. Andaimes de madeira e ferro em três níveis, com escadas, na frente do mostrador. Um telhado pontudo de ardósia acima. O ponteiro dos minutos é uma viga de aço de 4 metros.
- **Objetos:** pranchas, cordas e roldanas; baldes de tinta; um guincho com gancho; lanternas de operário; a ponta do ponteiro gigante passando por trás de uma plataforma; bandeirolas.
- **Iluminação:** meio-dia limpo, sol alto e forte. O mostrador reflete luz clara por trás da ação, e os personagens ficam bem recortados contra ele. Sombras curtas pintadas nas pranchas.
- **Temperatura:** sol forte e vento de altitude, cerca de 15 °C. Luz em torno de 6000 K.
- **Ambientação:** céu aberto por todos os lados, mar de nuvens muito abaixo, madeira rangendo, zumbido de rotores.
- **Sentimento:** leveza e risco. É o lugar onde o jogador aprende a lutar no ar sem olhar para baixo.
- **Protagonista:** no ar, a 2 metros acima da plataforma mais alta, girando com as lâminas-ponteiro abertas. Um arco dourado `#FFD973` em forma de meia-lua marca o golpe. Fica no centro, ocupando um quarto da altura, com o mostrador atrás.
- **Inimigos:** seis Zangões relojoeiros. Um é atingido pelo golpe, piscando em branco, com faíscas douradas. Um, à direita, pisca em ciano e avança com a garra aberta. Três circulam em formação mais longe. Um está pousado no andaime, com o rotor parado.
- **Texturas:** mostrador 128x128 com algarismos pintados; tijolo 64x64; madeira de andaime 32x32; ferro 32x32; ardósia 64x64; rotor dos Zangões como disco semitransparente 32x32.
- **Paleta:** céu `#3F76B8` a `#EAF1EE`, mostrador `#EFE2BD`, latão `#B88A3A`, tijolo `#8F5540`, madeira `#7A5638`, aletas dos Zangões `#A8483A`, golpe `#FFD973`, aviso `#33F2FF`.
- **Detalhes técnicos:** câmera fixa afastada da torre, como se estivesse numa grua, na altura do mostrador, olhando de frente com leve ângulo de baixo para cima, campo de visão de 50 graus. O mostrador ocupa o centro e a ação acontece na frente dele. Cerca de 2.500 triângulos visíveis.
- **Referências:** torres de relógio de jogos de aventura do fim dos anos 90. `ref04_concept_varanda.jpg` pelo relógio dourado de rua e pelo céu.

---

## Imagem 08 de 20: Sala das Engrenagens

- **Momento:** exploração, com plataforma.
- **O que é o lugar:** o interior da Torre do Relógio, atrás do mostrador, onde fica o mecanismo do relógio-mestre.
- **História do lugar:** é o coração do ofício dos relojoeiros. O mecanismo foi projetado para precisar de mãos humanas uma vez por dia. Alguém o adaptou para girar sozinho, e as marcas dessa adaptação, com soldas grosseiras e canos de vapor, estão por toda parte.
- **Arquitetura:** poço vertical de tijolo, com 12 metros de largura e muitos andares de altura. Engrenagens gigantes de latão, de 2 a 6 metros de diâmetro, giram na horizontal e na vertical e servem de plataforma. Um pêndulo enorme balança no centro. Passarelas de ferro e escadas em caracol sobem pelas paredes. Numa parede inteira, o mostrador do relógio visto por trás, translúcido, com os algarismos invertidos.
- **Objetos:** eixos de aço; correntes com contrapesos; um sino pequeno; lanternas; caixas de ferramentas abandonadas; um casaco de relojoeiro pendurado num gancho; canos de vapor soldados sobre o mecanismo antigo.
- **Iluminação:** a única luz forte vem do mostrador translúcido: um clarão leitoso creme que desenha silhuetas das engrenagens. Feixes de luz passam entre os dentes. O fundo do poço some no escuro.
- **Temperatura:** fresco e seco, cerca de 13 °C, com correntes de ar. Luz do mostrador em torno de 4500 K; sombras marrom-escuras.
- **Ambientação:** tique-taque grave e contínuo, poeira no ar como pontos claros, sensação de estar dentro de uma máquina viva.
- **Sentimento:** espanto e cuidado. Tudo se move num ritmo, e o jogador precisa entrar nesse ritmo.
- **Protagonista:** de pé sobre uma engrenagem horizontal grande, no terço inferior esquerdo, olhando para cima, para o pêndulo, com uma mão na faixa da cabeça. Pequena na imagem: um sexto da altura, para dar escala ao mecanismo.
- **Inimigos:** oito Zangões relojoeiros adormecidos, pendurados pela garra sob uma viga alta, como morcegos, com rotores parados e olhos apagados. Um deles está com o olho âmbar aceso, acordando.
- **Texturas:** latão escovado 64x64 com dentes pintados nas bordas; tijolo escuro 64x64; ferro de passarela 32x32 com recorte de grade; mostrador invertido 128x128; corrente 16x32 em faixa recortada.
- **Paleta:** latão `#B98A3C` e `#8A6A2C`, aço `#7D8790`, tijolo `#4A3A34`, luz do mostrador `#F3E6C0`, escuro do poço `#14121A`, olho âmbar `#FFB03A`.
- **Detalhes técnicos:** câmera fixa baixa, olhando 35 graus para cima, com campo de visão de 65 graus, para exagerar a altura do poço. Névoa escura fecha o topo e o fundo. Cerca de 3.000 triângulos visíveis, a maior parte nas engrenagens.
- **Referências:** fases de torre de relógio de jogos de ação 3D dos anos 90. Interiores de Vagrant Story (PS1) pela luz. O relógio dourado de `ref04_concept_varanda.jpg`.

---

## Imagem 09 de 20: Ponte das Torres, em contraluz

- **Momento:** grandiosidade e contemplação.
- **O que é o lugar:** a maior das pontes em arco, que liga a torre central ao bairro da Catedral.
- **História do lugar:** foi construída quando as duas metades da cidade ainda eram ilhas separadas. A inauguração foi o dia em que a cidade virou uma só. Hoje serve de posto de controle, e as pessoas comuns evitam atravessar.
- **Arquitetura:** uma torre enorme e escura, de 8 lados, coberta de canos e maquinário, ocupa a esquerda da imagem de cima a baixo. Dela sai uma ponte em arco com uma fileira de janelas, que atravessa a imagem até outra torre, à direita. Uma segunda ponte entra pelo canto superior esquerdo. Lá embaixo, telhados, cúpulas e um relógio dourado duplo.
- **Objetos:** um dirigível grande, claro, logo abaixo da ponte, quase diante do sol; um dirigível menor, de asas, mais longe; revoada de pássaros; canos subindo pela torre; janelas acesas, poucas.
- **Iluminação:** contraluz total. O sol está baixo, atrás da torre central, e estoura o céu em branco-creme. As estruturas são quase silhuetas azul-acinzentadas, e só as bordas voltadas para o sol recebem um filete de luz clara. Raios de luz saem de trás da torre.
- **Temperatura:** começo de manhã, ar gelado, cerca de 6 °C. Luz em torno de 4000 K, estourada; sombras frias, dessaturadas.
- **Ambientação:** névoa dourada espessa entre as torres, silêncio de altitude, o dirigível passando devagar.
- **Sentimento:** pequenez e deslumbramento. A cidade é muito maior que a protagonista, e ela vai atravessá-la mesmo assim.
- **Protagonista:** minúscula, em silhueta, de pé sobre um telhado em primeiro plano, no terço inferior central, de costas, olhando para a ponte. Ocupa menos de um décimo da altura da imagem. O lenço e a faixa da cabeça são os únicos pontos vermelhos da cena.
- **Inimigos:** nenhum por perto. Sobre a ponte, uma fila de seis Buchas em patrulha, do tamanho de formigas, em silhueta contra o céu. Um Sentinela-escudo, um pouco maior, vai à frente.
- **Texturas:** metal rebitado escuro 64x64; tijolo escurecido 64x64; janelas pintadas na textura 32x32; lona do dirigível 64x64; quase tudo escurecido por vértice até virar silhueta.
- **Paleta:** céu `#93A8C2` no alto, `#DFE2DE` no meio, `#FAEFD2` junto ao sol; silhuetas `#343846` e `#20222C`; filete de luz `#FFF1C8`; dirigível `#CFC4AA`; vermelho do lenço `#B8323A`.
- **Detalhes técnicos:** câmera fixa muito baixa e muito longe, olhando para cima, com campo de visão de 45 graus para achatar os planos. A torre no terço esquerdo, o sol atrás dela, a ponte como diagonal principal. Névoa de distância creme, forte. Cerca de 2.000 triângulos visíveis.
- **Referências:** `ref09_torres_pontes.jpg` (composição, contraluz e dirigível) e `ref07_cidade_flutuante.jpg` pela névoa dourada.

---

## Imagem 10 de 20: Ponte das Torres, golpe Meteoro

- **Momento:** combate. Finalizador aéreo com as manoplas.
- **O que é o lugar:** o tabuleiro da Ponte das Torres, no meio da travessia.
- **História do lugar:** o posto de controle do meio da ponte tem uma cancela e uma guarita. É o primeiro ponto em que os autômatos tentam barrar a protagonista de verdade.
- **Arquitetura:** tabuleiro largo de lajes de pedra, com 8 metros de largura, e balaustrada de pedra dos dois lados. Postes de lampião a cada 6 metros. Ao fundo, a cancela de ferro e uma guarita de tijolo. Dos lados, o vazio, com torres distantes e nuvens.
- **Objetos:** lampiões; a cancela quebrada; a guarita; barris; lajes rachadas em volta do ponto de impacto; pedaços de pedra no ar; anéis de onda de choque no chão.
- **Iluminação:** dia claro, sol alto. No ponto de impacto, um clarão dourado e faíscas. Os anéis da onda de choque são planos claros rentes ao chão.
- **Temperatura:** vento forte e frio no vão da ponte, cerca de 10 °C. Luz em torno de 5800 K.
- **Ambientação:** poeira e vapor subindo do impacto, vento levando a fumaça para um lado, sensação de peso e de estrondo.
- **Sentimento:** potência. É o instante de pausa do impacto, em que o jogador sente o peso do golpe.
- **Protagonista:** de cabeça para baixo, na diagonal, no instante em que o punho direito, com a manopla de pistão, crava no tabuleiro. Pernas para cima e para trás, cabelo e capa esticados pela queda. Um rastro dourado vertical marca de onde ela veio. Fica no centro, ocupando um terço da altura.
- **Inimigos:** três Buchas. Um, à esquerda, é arremessado para o alto, de lado, piscando em branco. Um, à direita, tomba para trás, com os braços abertos. O terceiro, ao fundo, pisca em amarelo `#FFE64D`, atordoado, cambaleando. Na guarita, um Artilheiro de válvula começa a mirar, com a lente ciano acesa.
- **Texturas:** laje de pedra 64x64 com rachaduras pintadas; pedra de balaustrada 32x32; latão das manoplas 32x32; ferro da cancela 32x32; poeira como sprites cinza com dithering.
- **Paleta:** céu `#3F76B8` a `#E6EEF0`, pedra `#9A9186` e `#B9AD9C`, latão `#C2913A`, golpe `#FFD973`, atordoado `#FFE64D`, clarão `#FFF2C0`, sombra `#3A342E`.
- **Detalhes técnicos:** câmera fixa lateral, baixa, a 7 metros, olhando ao longo do tabuleiro em leve diagonal, com campo de visão de 55 graus. Os anéis de choque em elipse mostram o plano do chão. Cerca de 2.500 triângulos visíveis.
- **Referências:** `ref09_torres_pontes.jpg` pelas pontes e torres do fundo. Quadros de impacto de jogos de luta e de ação com pausa no golpe.

---

## Imagem 11 de 20: Catedral de Vidro, exterior

- **Momento:** grandiosidade.
- **O que é o lugar:** a Catedral de Vidro, o maior edifício da cidade, vista da escadaria da frente.
- **História do lugar:** foi erguida como observatório e casa de máquinas, não como templo. O povo passou a chamá-la de catedral por causa do sino. O anel giratório do topo media o vento e as estrelas, e hoje gira sem que ninguém leia o que ele mede.
- **Arquitetura:** massas de pedra dourada em blocos, com ameias, torres quadradas e contrafortes. Sobre elas e entre elas, telhados e estufas de vidro azul-esverdeado em favos hexagonais, com armação dourada. No ponto mais alto, um mecanismo de três anéis concêntricos de ferro vermelho-escuro. No térreo, uma arcada de portais em arco.
- **Objetos:** bandeiras vermelhas e amarelas em mastros; uma rosácea de vidro numa torre; estátuas douradas de relojoeiros em nichos; a escadaria larga; pessoas minúsculas na praça da frente; lampiões.
- **Iluminação:** céu de nuvens altas, com o sol saindo por trás delas, do alto e da direita. O vidro dos telhados pega o sol e tem um ponto de brilho branco. A pedra fica dourada no lado do sol e marrom no outro.
- **Temperatura:** tarde clara, cerca de 17 °C. Luz em torno de 5000 K, quente sobre a pedra.
- **Ambientação:** nuvens grandes e volumosas atrás do edifício, pássaros, o anel girando devagar, o som distante do sino.
- **Sentimento:** reverência e apreensão. É o lugar mais bonito do jogo, e é onde mora o chefe.
- **Protagonista:** muito pequena, de costas, no meio da escadaria, no centro inferior, subindo, com as lâminas-ponteiro nas mãos. Ocupa cerca de um oitavo da altura da imagem.
- **Inimigos:** dois Sentinelas-escudo de guarda, um de cada lado do portal principal, pequenos pela distância. Três Zangões relojoeiros circulam o anel do topo, como pontos.
- **Texturas:** pedra dourada em blocos 64x64, com variação de tom por bloco; vidro em favos 64x64 com armação dourada pintada; ardósia 64x64; ferro vermelho 32x32; tecido das bandeiras 32x32.
- **Paleta:** céu `#3F6FAE` a `#F2E8CF`, pedra `#B48C5E`, vidro `#A8D8E2` e `#4F86A3`, armação `#D9B24C`, anel `#7A2C2C`, bandeiras `#B8323A` e `#D9A03A`.
- **Detalhes técnicos:** câmera fixa no pé da escadaria, quase no chão, olhando 30 graus para cima, com campo de visão de 65 graus. O edifício enche a imagem e some no topo. Névoa clara leve. Cerca de 4.000 triângulos visíveis.
- **Referências:** `ref08_catedral_vidro.jpg` (arquitetura, vidro em favos, anel do topo). A Catedral Silenciada de Legacy of Kain: Soul Reaver (PS1) pela escala.

---

## Imagem 12 de 20: Claustro da Catedral

- **Momento:** confronto. O duelo está para começar.
- **O que é o lugar:** um corredor longo do claustro, que leva à nave da Catedral.
- **História do lugar:** era a galeria onde os relojoeiros expunham os mecanismos premiados de cada ano. Os pedestais continuam ali, vazios. Os Sentinelas foram postos no corredor para que ninguém chegasse ao sino.
- **Arquitetura:** corredor de pedra cinza-arroxeada, com 6 metros de largura e 10 de altura. Numa parede, cinco janelas ogivais muito altas, de vidro em favos. Entre elas, pilares de seção quadrada. Teto em abóbada de arestas simples. Piso de lajes em xadrez de dois tons. No fim, uma porta dupla de madeira com ferragens de latão.
- **Objetos:** pedestais de pedra vazios, alguns com placas de latão; um tapete vermelho comprido, com faixas douradas nas bordas; candelabros de ferro; um mecanismo premiado esquecido num pedestal, parado; bancos de pedra.
- **Iluminação:** luz fria azulada entra em diagonal pelas cinco janelas e desenha cinco faixas claras no piso, feitas de planos semitransparentes. Entre as faixas, penumbra. O olho âmbar do Sentinela é o único ponto quente.
- **Temperatura:** frio de pedra, cerca de 9 °C. Luz das janelas em torno de 7000 K; penumbra violeta.
- **Ambientação:** eco, poeira nas faixas de luz, passos metálicos lentos, silêncio de antes de luta.
- **Sentimento:** tensão de duelo. Um inimigo só, maior e mais paciente que o jogador.
- **Protagonista:** em primeiro plano, à esquerda, de costas em três quartos, com as lâminas-ponteiro abaixadas e abertas, pernas afastadas, dentro de uma faixa de luz. Ocupa um terço da altura.
- **Inimigos:** um Sentinela-escudo no plano médio, à direita, de frente para ela, com o escudo de engrenagem erguido cobrindo o tronco e a alabarda de pé, apoiada no chão. Tem o dobro da altura dela. Está meio na luz, meio na sombra. Ao fundo, diante da porta, um segundo Sentinela, imóvel, em silhueta.
- **Texturas:** pedra em blocos grandes 64x64; laje em xadrez 64x64; vidro em favos 64x64; tapete 32x64 com faixa dourada; latão do escudo 64x64 com dentes e rebites pintados.
- **Paleta:** pedra `#4A4456` e `#3A3546`, piso `#5A5468`, vidro `#A9D0DE`, tapete `#B8323A` com `#D9B24C`, latão `#A9803A`, aço `#CFD6DD`, olho `#FFB03A`.
- **Detalhes técnicos:** câmera fixa baixa, atrás e à esquerda da protagonista, olhando ao longo do corredor, com ponto de fuga na porta do fundo e campo de visão de 55 graus. Névoa violeta fecha o fundo. Cerca de 2.000 triângulos visíveis.
- **Referências:** `ref03_ultrakill_salao.webp` (tapete vermelho com faixas douradas, simetria, luz colorida) e `ref08_catedral_vidro.jpg` pelo vidro em favos.

---

## Imagem 13 de 20: Nave da Catedral, O Carrilhão

- **Momento:** combate contra chefe e grandiosidade.
- **O que é o lugar:** a nave central da Catedral de Vidro, sob a grande rosácea.
- **História do lugar:** o sino da Catedral marcava as horas da cidade inteira. Quando os relojoeiros foram dispensados, o sino foi posto para se tocar sozinho. Ganhou pernas, braços e um relógio no peito, e passou a decidir a que horas a cidade faz cada coisa.
- **Arquitetura:** nave enorme e escura, com 30 metros de altura. Ao fundo, no centro, uma rosácea redonda de 12 metros, em vidro âmbar e violeta em favos, com 12 raios. Pilares altos de seção quadrada dos dois lados. Arcos em ogiva de 6 segmentos no teto. Janelas ogivais estreitas e azuis nas laterais. Piso de lajes escuras.
- **Objetos:** bancos de madeira quebrados e empurrados para os cantos; candelabros caídos; correntes pendendo do teto; a corda do sino, arrebentada; marcas circulares no piso, feitas pelo pêndulo.
- **Iluminação:** a rosácea é a fonte de luz. Dela descem feixes âmbar largos, em leque, que deixam o chefe em contraluz, com uma borda de luz quente. No piso, uma poça de luz âmbar. O resto da nave é quase preto. As janelas laterais dão filetes de azul frio.
- **Temperatura:** frio de nave de pedra, cerca de 8 °C, com bafos de calor vindos do chefe. Luz da rosácea em torno de 3200 K.
- **Ambientação:** cada passo do chefe faz o chão tremer. Vapor sai dos tubos de órgão da cabeça dele. Uma badalada grave fica no ar.
- **Sentimento:** medo e determinação. O jogador é muito pequeno diante de uma coisa que marca o tempo de todo mundo.
- **Protagonista:** de costas, no centro inferior, pequena, ocupando um sétimo da altura. Pernas afastadas, lâminas-ponteiro abertas para os lados, olhando para cima. A sombra dela é um disco escuro dentro da poça de luz.
- **Inimigos:** O Carrilhão, no centro, de frente, ocupando dois terços da altura da imagem. Corpo de sino de bronze facetado em 8 lados; mostrador de relógio no peito, marcando quase meia-noite; coroa de sete tubos de órgão; dois olhos âmbar numa fenda; pernas como pilares. O braço direito ergue o pêndulo, uma haste com um disco dentado dourado na ponta, e o disco começa a piscar em ciano, avisando o golpe.
- **Texturas:** bronze 64x64 com faixas e rebites pintados; mostrador 64x64; vidro da rosácea 128x128 em favos; pedra escura 64x64; madeira dos bancos 32x32.
- **Paleta:** escuro da nave `#161420`, pilares `#221F2C`, rosácea `#FFF3C8`, `#E89A4A` e `#7A4A6A`, bronze `#B98A3C` e `#7A5A2E`, janelas `#5F8FA8`, olhos `#FFB03A`, aviso `#33F2FF`.
- **Detalhes técnicos:** câmera fixa baixa, atrás da protagonista, olhando 20 graus para cima, simétrica, com campo de visão de 60 graus. Rosácea, chefe e protagonista alinhados no eixo central. Névoa escura fecha as laterais. Cerca de 3.500 triângulos visíveis, com perto de 600 no chefe.
- **Referências:** `ref08_catedral_vidro.jpg` (vidro em favos) e `ref03_ultrakill_salao.webp` (simetria e vitrais). Arenas de chefe de Legacy of Kain: Soul Reaver e de Vagrant Story (PS1).

---

## Imagem 14 de 20: Jardins em ruínas

- **Momento:** contemplação.
- **O que é o lugar:** os jardins da cidade antiga, numa ilha mais baixa, sob a sombra da cidade atual.
- **História do lugar:** antes do tijolo e do latão, a cidade era de arenito e jardins, e as máquinas serviam às pessoas. Quando a cidade nova subiu, a antiga foi deixada para trás. Os primeiros autômatos, jardineiros, ficaram ali até a corda acabar.
- **Arquitetura:** colunas de arenito de seção quadrada, com base e capitel em blocos, e arcos quebrados entre elas. Uma escadaria larga coberta de musgo. Um pequeno pavilhão de dois andares, com colunas finas. Um caminho de lajes claras entre gramados. Tudo com texturas muito pixeladas.
- **Objetos:** uma árvore de copa em blocos verdes facetados e tronco de 6 lados; canteiros com flores (pontos coloridos na textura); um chafariz seco com uma estátua sentada; pedras caídas; um portão de madeira num muro; borboletas (dois triângulos cada).
- **Iluminação:** pôr do sol. O céu vai do azul-escuro no alto ao laranja e ao amarelo no horizonte, com riscas de nuvens. O sol, baixo e à direita, acende um lado das colunas em dourado e deixa o outro em azul-ardósia. Sombras longas pintadas no gramado.
- **Temperatura:** tarde morna caindo para a noite, cerca de 19 °C, sem vento. Luz em torno de 3000 K.
- **Ambientação:** quietude, grilos, grama alta, o céu enorme por cima. Muito acima, na borda superior, o fundo escuro da cidade nova, com canos pendurados.
- **Sentimento:** melancolia e paz. O jogador vê que a cidade já foi mais gentil.
- **Protagonista:** de costas, no caminho de lajes, no centro inferior esquerdo, parada, olhando para um autômato caído. Braços soltos, sem arma. Ocupa um quarto da altura.
- **Inimigos:** nenhum ativo. Um Bucha de primeira geração jaz tombado de lado junto a uma coluna, no terço direito: latão esverdeado de verdete, coberto de musgo e de florezinhas, olho apagado, com um regador de metal preso à mão. Mais ao fundo, outro, de pé, imóvel, com um ninho de pássaro na cabeça.
- **Texturas:** arenito 64x64 com pixels grandes e manchas; arenito com musgo 64x64; grama 64x64 em dois verdes; casca de árvore 32x32; folhagem 32x32 em blocos; latão com verdete 64x64.
- **Paleta:** céu `#2B3F72`, `#6F6A9C`, `#E58A5C` e `#F8DE80`; arenito `#D9C08A`; pedra na sombra `#55606E`; grama `#6DA83A` e `#7FBC44`; folhagem `#8AD048` e `#5FA62E`; verdete `#4FA89A`; latão velho `#7D7A4A`.
- **Detalhes técnicos:** câmera fixa baixa, perto do chão, olhando levemente para cima, com campo de visão largo de 75 graus, que distorce as colunas nas bordas da imagem como numa lente grande-angular. Névoa laranja ao fundo. Cerca de 2.500 triângulos visíveis.
- **Referências:** `ref01_ultrakill_ruinas.webp` (colunas, arcos, árvore em blocos, céu de pôr do sol) e `ref02_ultrakill_patio.webp` (chafariz com estátua, gramado). O jardim com o robô coberto de musgo de O Castelo no Céu.

---

## Imagem 15 de 20: Salão afundado da Guilda

- **Momento:** exploração tensa.
- **O que é o lugar:** o antigo salão de reuniões da guilda dos relojoeiros, dentro das ruínas, meio alagado.
- **História do lugar:** aqui os mestres votavam as regras do ofício, sentados sob as estátuas dos fundadores. A primeira regra, gravada sobre a porta, dizia que nenhuma máquina dá corda em si mesma. O salão foi lacrado quando a regra foi quebrada.
- **Arquitetura:** salão retangular de pedra, com 12 metros de largura e teto plano de lajes rosadas. Ao fundo, uma porta dupla alta de madeira, sob um arco de pedra apoiado em duas colunas, uma pintada de vermelho, a outra de azul. De cada lado da porta, um nicho com um vitral colorido e uma estátua sentada. Paredes de blocos de pedra. O piso desce em degraus até uma parte alagada.
- **Objetos:** tapete vermelho comprido, com faixas douradas, que entra na água; duas estátuas de pedra de mestres relojoeiros sentados, cada uma com um relógio dourado no colo; um pedestal vermelho e um azul; raízes entrando pelo teto; uma mesa redonda tombada; cadeiras quebradas; uma inscrição gravada sobre a porta, ilegível.
- **Iluminação:** luz rosada e difusa, que entra por frestas do teto. Os dois vitrais projetam manchas de cor, vermelha de um lado e azul do outro. A água reflete tudo como um plano espelhado simples, em tom mais escuro.
- **Temperatura:** úmido e fresco, cerca de 14 °C. Luz em torno de 4000 K, puxada para o rosa.
- **Ambientação:** gotas caindo na água, eco, cheiro de pedra molhada, um rangido metálico que não se sabe de onde vem.
- **Sentimento:** respeito e alerta. Parece um túmulo, e alguma coisa ali ainda tem corda.
- **Protagonista:** andando devagar sobre o tapete, com a água pelos tornozelos, de costas em três quartos, uma lâmina-ponteiro na mão direita, olhando para a estátua da esquerda. Fica no centro inferior, ocupando um terço da altura.
- **Inimigos:** quatro Buchas de primeira geração, de ferro escuro com manchas de verdete e sem pintura, parados em nichos das paredes laterais, como armaduras de enfeite. Três têm o olho apagado. O quarto, mais perto, à direita, acendeu um olho âmbar fraco e virou a cabeça alguns graus na direção dela.
- **Texturas:** pedra rosada 64x64; blocos de parede 64x64 com musgo na base; madeira da porta 64x64 em tábuas; tapete 32x64; vitral 64x64 com figura de relógio em vermelho e azul; água 32x32 com ondulação pintada; ferro com verdete 64x64.
- **Paleta:** pedra `#B9A0A0` e `#7A6A72`, teto `#D8B8B0`, tapete `#B8323A` com `#D9B24C`, coluna vermelha `#C8414A`, coluna azul `#40528C`, vitral `#33A0C8` e `#E86A4A`, água `#3A5A60`, ferro velho `#4A4A52`.
- **Detalhes técnicos:** câmera fixa central, na altura do peito, olhando de frente para a porta, simétrica, com campo de visão de 65 graus. Reflexo na água feito com a cena espelhada e escurecida, como nos jogos da época. Cerca de 2.000 triângulos visíveis.
- **Referências:** `ref03_ultrakill_salao.webp` (composição quase igual: porta, colunas vermelha e azul, estátuas sentadas, vitrais, tapete com faixas douradas).

---

## Imagem 16 de 20: Casa das Caldeiras, linha de montagem

- **Momento:** exploração furtiva.
- **O que é o lugar:** o subsolo industrial da cidade, onde o vapor é gerado e os autômatos são montados.
- **História do lugar:** as caldeiras foram feitas para manter a cidade no ar. A linha de montagem foi acrescentada depois, sem registro. Ninguém da superfície sabe quantos Buchas saem dali por dia, nem quem deu a ordem.
- **Arquitetura:** galpão comprido de tijolo escurecido, com 15 metros de altura. Ao fundo, três caldeiras enormes, cilíndricas, de 8 lados, com portas redondas gradeadas. Um trilho de ferro corre pelo teto, de ponta a ponta. Passarelas de grade com corrimão em dois níveis. Canos de cobre de vários diâmetros cruzam o espaço.
- **Objetos:** ganchos no trilho, cada um com um Bucha inacabado; bancadas com braços e cabeças soltas; caixotes de peças; manômetros grandes nas caldeiras; válvulas de volante vermelho; carrinhos de carvão sobre trilhos; lâmpadas-piloto ciano junto às portas; correntes.
- **Iluminação:** quase tudo no escuro. As três portas das caldeiras despejam luz laranja forte, que recorta em silhueta tudo o que está na frente. O piso de grade recebe o laranja por baixo. Pontos pequenos de ciano nas lâmpadas-piloto.
- **Temperatura:** calor pesado, cerca de 38 °C, ar seco. Luz das fornalhas em torno de 2000 K, bem laranja.
- **Ambientação:** ronco constante, chiado de vapor escapando das juntas, batidas ritmadas de prensa, fuligem no ar.
- **Sentimento:** descoberta ruim. O jogador entende de onde vêm os inimigos e vê que não param de chegar.
- **Protagonista:** agachada na passarela de grade, em primeiro plano, à esquerda, atrás de um caixote, espiando por cima dele. Manoplas de pistão nos punhos, com o núcleo âmbar aceso. É vista de lado e de trás, com contorno laranja da luz das fornalhas. Ocupa um quarto da altura.
- **Inimigos:** seis Buchas inacabados pendurados nos ganchos, em fila, andando devagar pelo trilho: sem pintura, latão cru, alguns sem um braço ou sem cabeça, todos com olho e fornalha apagados. No piso de baixo, dois Buchas prontos patrulham, com fornalha laranja e olho âmbar. Um Sentinela-escudo está de pé junto à caldeira central, de costas.
- **Texturas:** tijolo com fuligem 64x64; chapa de caldeira rebitada 64x64; grade de piso 32x32 com recorte; cobre 32x32; grade da fornalha 32x32 sobre um degradê laranja; latão cru 64x64.
- **Paleta:** escuro `#14121A`, tijolo `#3A2A2C`, caldeira `#4A3A2E`, fornalha `#FF7A1A` e `#FFC04A`, cobre `#8A5A3A`, cano frio `#5A6A6A`, piloto `#33F2FF`, latão cru `#5A4A3A`.
- **Detalhes técnicos:** câmera fixa na passarela de cima, logo atrás da protagonista, olhando para baixo e ao longo do galpão, com campo de visão de 60 graus. O trilho de ganchos forma uma diagonal que leva às caldeiras. Névoa laranja-escura ao fundo. Cerca de 3.500 triângulos visíveis.
- **Referências:** reatores de Midgar em Final Fantasy VII e interiores industriais de Metal Gear Solid (PS1) pelas câmeras fixas.

---

## Imagem 17 de 20: Fornalha central, Rajada de vapor

- **Momento:** combate. Ataque especial.
- **O que é o lugar:** a plataforma circular diante da boca da fornalha central da Casa das Caldeiras.
- **História do lugar:** é onde os operários alimentavam a fornalha à mão, antes dos autômatos. O piso tem um anel de trilhos para os carrinhos de carvão e as marcas das botas de três gerações.
- **Arquitetura:** plataforma redonda de chapa de ferro, com 14 metros de diâmetro, cercada por um fosso de onde sobe luz laranja. Ao fundo, a boca da fornalha: um portão redondo de 5 metros, gradeado, meio aberto. Quatro pilares de ferro rebitado em volta. Canos grossos descem do teto.
- **Objetos:** anel de trilhos no piso; dois carrinhos de carvão tombados; pás; um guincho; válvulas de volante; grades de ventilação soltando vapor; brasas no ar (pontos laranja).
- **Iluminação:** luz laranja intensa vinda de trás, da boca da fornalha, e de baixo, do fosso. A Rajada de vapor da protagonista é a segunda fonte: um cone branco, com borda dourada, que ilumina de frente os inimigos atingidos.
- **Temperatura:** calor extremo, cerca de 45 °C, com o ar tremendo. Luz em torno de 1900 K. O vapor do golpe é branco-frio, em contraste.
- **Ambientação:** rugido da fornalha, chapa de ferro quente, brasas subindo, vapor cobrindo o chão.
- **Sentimento:** catarse. O jogador gastou a energia guardada e limpa a tela com um golpe só.
- **Protagonista:** no centro, de lado, com os dois punhos das manoplas de pistão estendidos para a frente, pistões recuados e núcleos âmbar no máximo, pés cravados, capa e cabelo jogados para trás. Das manoplas sai um cone largo de vapor branco, com faíscas douradas. Ocupa um terço da altura.
- **Inimigos:** três Buchas dentro do cone, arremessados para trás em alturas diferentes. Um pisca em branco, do impacto. Dois piscam em amarelo `#FFE64D`, atordoados. Um Sentinela-escudo resiste na borda do cone, com o escudo de engrenagem erguido e os pés arrastando no piso, soltando faíscas. Atrás da protagonista, fora do cone, um Bucha pisca em ciano, com o punho erguido.
- **Texturas:** chapa de ferro xadrez 64x64; ferro rebitado 64x64; grade da fornalha 64x64 sobre degradê laranja; carvão 32x32; vapor como camadas de sprites brancos com dithering.
- **Paleta:** escuro `#14121A`, ferro `#3C3C46`, fornalha `#FF7A1A`, brasa `#FFC04A`, vapor `#F4F8FA`, golpe `#FFD973`, atordoado `#FFE64D`, aviso `#33F2FF`, latão `#C2913A`.
- **Detalhes técnicos:** câmera fixa alta, a 6 metros, olhando 35 graus para baixo, de modo que a plataforma apareça como uma elipse e o cone de vapor a atravesse da esquerda para a direita. Campo de visão de 55 graus. Cerca de 3.000 triângulos visíveis.
- **Referências:** arenas circulares de chefe dos jogos de ação do PS1. Reatores de Final Fantasy VII pela luz de fornalha.

---

## Imagem 18 de 20: Doca dos Dirigíveis

- **Momento:** contemplação.
- **O que é o lugar:** o píer de carga na borda mais baixa da cidade, onde atracam os dirigíveis.
- **História do lugar:** era a porta da cidade para as outras ilhas. Chegavam ali frutas, tecidos e notícias. Faz tempo que só saem cargueiros carregados de caixotes lacrados, e nenhum passageiro desce.
- **Arquitetura:** píer largo de tábuas, que avança sobre o vazio em diagonal. Postes de amarração com lampiões. À direita, uma torre de atracação de treliça de ferro, com passarela no topo. Um guindaste de madeira e ferro. Ao longe, outra ilha da cidade: um casco de pedra com torres redondas de pedra clara e cúpulas vermelhas e azuis.
- **Objetos:** um dirigível cargueiro grande, de envelope creme com costuras, lemes vermelhos e gôndola de madeira com janelas acesas, preso por três cabos; pilhas de caixotes com cantoneiras de latão; barris; um carrinho de mão; cordas enroladas; uma balança de carga; gaivotas.
- **Iluminação:** amanhecer. O sol nasce baixo, à esquerda, atrás da ilha distante. O céu vai do azul-escuro ao rosa, ao pêssego e ao creme. O dirigível recebe luz rosada por baixo. Os lampiões ainda acesos dão pontos âmbar.
- **Temperatura:** frio úmido de madrugada, cerca de 7 °C. Luz em torno de 3500 K; sombras azul-violeta.
- **Ambientação:** mar de nuvens rosadas logo abaixo do píer, vento leve, cabos rangendo, um sino de doca ao longe.
- **Sentimento:** saudade e promessa. Existe um mundo além da cidade, e uma saída.
- **Protagonista:** de costas, parada perto da borda do píer, no centro inferior, olhando o dirigível e a ilha distante, com uma mão segurando a alça de uma bolsa do cinto. Ocupa um quarto da altura. A sombra dela é um disco escuro nas tábuas.
- **Inimigos:** dois Buchas estivadores carregam um caixote na rampa da gôndola, ao fundo, pequenos, de olho âmbar, alheios a ela. Um Artilheiro de válvula está parado no topo da torre de atracação, em silhueta, com a lente apagada.
- **Texturas:** tábua de píer 64x64 com pregos pintados; lona do envelope 64x64; madeira de caixote 32x32; treliça de ferro 32x32 recortada; corda 16x32; pedra clara da ilha distante 64x64.
- **Paleta:** céu `#30457A`, `#B9788A`, `#F2B98A` e `#FBE6B4`; nuvens `#F3D9C0`; madeira `#7A5638`; envelope `#DCCBA2`; lemes `#A8483A`; ferro `#3A3038`; pedra distante `#CDB48A`; lampião `#FFC46A`.
- **Detalhes técnicos:** câmera fixa atrás da protagonista, um pouco acima da cabeça dela, olhando ao longo do píer, com campo de visão de 60 graus. O píer é uma diagonal que leva ao dirigível, e a ilha distante fica no terço esquerdo. Névoa rosada forte. Cerca de 3.000 triângulos visíveis.
- **Referências:** `ref07_cidade_flutuante.jpg` (ilha de torres claras e cúpulas vermelhas, dirigíveis, luz dourada). Os portos de dirigíveis de Final Fantasy IX e de Skies of Arcadia.

---

## Imagem 19 de 20: Convés do cargueiro em voo

- **Momento:** combate em movimento.
- **O que é o lugar:** o convés externo de um dirigível cargueiro, em pleno voo ao lado da cidade.
- **História do lugar:** o cargueiro leva os caixotes lacrados da doca. A protagonista entrou escondida para descobrir o que eles carregam. A tripulação é toda de autômatos, e foi descoberta no meio do caminho.
- **Arquitetura:** convés de tábuas de 6 por 14 metros, com amurada de madeira e ferro, sob a barriga enorme do envelope creme, que ocupa o alto da imagem. Uma ponte de comando elevada na popa. Hélices grandes dos dois lados, girando como discos semitransparentes. Cabos e escadas de corda sobem para o envelope.
- **Objetos:** caixotes lacrados presos com cordas, um deles arrebentado, de onde caem cabeças de Bucha; barris rolando; um canhão de arpão na proa; lanternas balançando; uma bandeira esticada pelo vento; o timão de latão na ponte.
- **Iluminação:** meio da tarde. O sol vem de lado e atravessa o convés por baixo do envelope, deixando metade na sombra do balão e metade em luz dourada. O golpe da protagonista acende o centro.
- **Temperatura:** vento forte e gelado de voo, cerca de 5 °C. Luz em torno de 5000 K; sombra azulada sob o envelope.
- **Ambientação:** a cidade flutuante passa ao fundo, inclinada, com torres e pontes na névoa. Nuvens correm. O convés balança alguns graus.
- **Sentimento:** aventura e vertigem. É uma luta sem chão firme e sem para onde recuar.
- **Protagonista:** no centro do convés, no ar, a 1 metro do chão, no fim de um golpe ascendente com as lâminas-ponteiro, que lança um inimigo para cima. Um arco dourado vertical `#FFD973` marca o corte. Ocupa um terço da altura.
- **Inimigos:** cinco no total, de três tipos. Um Bucha é arremessado para o alto pelo golpe, piscando em branco. Outro Bucha corre pelo convés na direção dela, piscando em ciano, com o punho recuado. Dois Zangões relojoeiros descem em mergulho pela esquerda, de garra aberta. Na ponte de comando, um Artilheiro de válvula aponta, com a linha ciano de mira atravessando o convés.
- **Texturas:** tábua de convés 64x64; lona do envelope 64x64 com costuras e remendos; madeira e ferro da amurada 32x32; corda 16x32; latão do timão 32x32; hélice como disco 32x32 com dithering.
- **Paleta:** céu `#3F76B8` a `#E6EEF0`, envelope `#DCCBA2`, madeira `#7A5638`, ferro `#3A3C46`, latão `#B98A3C`, cidade ao fundo `#8FA0B0` na névoa, golpe `#FFD973`, aviso `#33F2FF`.
- **Detalhes técnicos:** câmera fixa presa à proa, olhando para a popa, com o horizonte inclinado 8 graus, para passar o balanço. Campo de visão de 65 graus. O envelope fecha o topo da imagem e a cidade aparece pela lateral direita. Cerca de 3.000 triângulos visíveis.
- **Referências:** `ref04_concept_varanda.jpg` e `ref09_torres_pontes.jpg` pelos dirigíveis e pela cidade ao fundo. Batalhas de convés de Skies of Arcadia.

---

## Imagem 20 de 20: A cidade inteira

- **Momento:** grandiosidade. Plano geral que fecha o conjunto.
- **O que é o lugar:** a cidade flutuante vista por inteiro, de um mirante numa ilhota afastada.
- **História do lugar:** ninguém lembra quem fez a cidade flutuar. A história contada às crianças diz que ela subiu para fugir de alguma coisa lá embaixo. O mirante é o túmulo sem nome do último mestre relojoeiro, com um relógio de sol que ele mesmo fez.
- **Arquitetura:** a cidade é um aglomerado de ilhas de pedra, em forma de casco de navio, empilhadas em três alturas e ligadas por pontes em arco. Em cima, a Catedral de Vidro, com o anel girando. No meio, a torre central, a Torre do Relógio e a Praça. Embaixo, a doca e os jardins em ruínas, em outro tom de pedra. Do fundo dos cascos pendem canos e correntes. Em primeiro plano, a ilhota do mirante: um pedaço de gramado, um muro baixo de arenito, uma árvore.
- **Objetos:** o relógio de sol de latão num pedestal; uma lápide simples; um banco de pedra; flores; uma dúzia de dirigíveis de vários tamanhos em volta da cidade; colunas de vapor subindo das caldeiras; bandos de pássaros.
- **Iluminação:** hora dourada. O sol está baixo, à esquerda, e banha as faces das torres em ouro, com sombras longas marrom-avermelhadas. As cúpulas de latão têm um ponto de brilho. O vidro da Catedral é o ponto mais claro da imagem.
- **Temperatura:** fim de tarde ameno, cerca de 16 °C, com vento calmo. Luz em torno de 3800 K, quente e dourada.
- **Ambientação:** nuvens volumosas por baixo e por trás da cidade, em tons de creme e pêssego. Névoa dourada entre as ilhas. Silêncio completo no mirante.
- **Sentimento:** amor pelo lugar e peso da tarefa. Depois de ver cada parte de perto, o jogador vê tudo junto e entende o que está em jogo.
- **Protagonista:** de costas, de pé ao lado do relógio de sol, no terço inferior esquerdo, com as lâminas-ponteiro presas às costas e o lenço esticado pelo vento, olhando a cidade. Ocupa um quinto da altura da imagem.
- **Inimigos:** nenhum por perto. Ao longe, três dirigíveis de patrulha cinza-escuros, diferentes dos cargueiros creme, circulam a Catedral. Em volta do anel do topo, um enxame de Zangões aparece como pontos escuros.
- **Texturas:** pedra clara das torres 64x64 com manchas de tempo; telhas vermelhas 32x32; cúpulas de cobre e de latão 32x32; casco de pedra 64x64; vidro em favos 64x64; grama 64x64; arenito 64x64.
- **Paleta:** céu `#6F8FB5` no alto, `#E9C48A` e `#F3DEB0` no horizonte; pedra das torres `#CDB48A` e `#EFE2BD`; cúpulas `#A8483A`, `#40528C` e `#C99A3A`; casco `#6A4A40`; vidro `#A8D8E2`; névoa `#ECD3A0`; grama `#6DA83A`.
- **Detalhes técnicos:** câmera fixa atrás da protagonista, recuada e alta, com campo de visão de 50 graus. A cidade ocupa os dois terços direitos, da base ao topo. Névoa dourada de distância forte, de modo que as ilhas do fundo sejam quase silhuetas claras. Cerca de 4.000 triângulos visíveis, com as ilhas distantes muito simplificadas.
- **Referências:** `ref07_cidade_flutuante.jpg` (torres redondas claras, cúpulas vermelhas, dirigíveis, nuvens douradas) e `ref08_catedral_vidro.jpg` para o topo. Columbia, de BioShock Infinite, e Laputa, de O Castelo no Céu, pela ideia de cidade no céu.
