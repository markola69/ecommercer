-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Tempo de geração: 29/11/2025 às 07:40
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `plugtec`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `banners`
--

CREATE TABLE `banners` (
  `id` int(11) NOT NULL,
  `imagem` varchar(255) NOT NULL,
  `titulo` varchar(100) DEFAULT NULL,
  `link` varchar(255) DEFAULT NULL,
  `ordem` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `categorias`
--

CREATE TABLE `categorias` (
  `id` int(11) NOT NULL,
  `nome` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `categorias`
--

INSERT INTO `categorias` (`id`, `nome`) VALUES
(1, 'Hardware'),
(2, 'Periféricos'),
(3, 'Computadores'),
(4, 'Monitores'),
(5, 'Cadeiras');

-- --------------------------------------------------------

--
-- Estrutura para tabela `cupons`
--

CREATE TABLE `cupons` (
  `id` int(11) NOT NULL,
  `codigo` varchar(50) NOT NULL,
  `desconto` decimal(5,2) NOT NULL,
  `validade` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `cupons`
--

INSERT INTO `cupons` (`id`, `codigo`, `desconto`, `validade`) VALUES
(1, 'BEMVINDO10', 10.00, '2025-12-31');

-- --------------------------------------------------------

--
-- Estrutura para tabela `itens_pedido`
--

CREATE TABLE `itens_pedido` (
  `id` int(11) NOT NULL,
  `pedido_id` int(11) DEFAULT NULL,
  `produto_id` int(11) DEFAULT NULL,
  `quantidade` int(11) NOT NULL,
  `preco_unitario` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `itens_pedido`
--

INSERT INTO `itens_pedido` (`id`, `pedido_id`, `produto_id`, `quantidade`, `preco_unitario`) VALUES
(1, 1, 5, 1, 199.90),
(2, 2, 1, 1, 899.90),
(3, 2, 5, 2, 199.90);

-- --------------------------------------------------------

--
-- Estrutura para tabela `mensagens_contato`
--

CREATE TABLE `mensagens_contato` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `mensagem` text NOT NULL,
  `data_envio` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `mensagens_contato`
--

INSERT INTO `mensagens_contato` (`id`, `nome`, `email`, `mensagem`, `data_envio`) VALUES
(1, 'asdasd', 'rafamerclivre@gmail.com', 'teste', '2025-11-29 01:25:31');

-- --------------------------------------------------------

--
-- Estrutura para tabela `pedidos`
--

CREATE TABLE `pedidos` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `total` decimal(10,2) NOT NULL,
  `status` enum('Pendente','Pago','Enviado','Entregue') DEFAULT 'Pendente',
  `metodo_pagamento` varchar(50) DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `pedidos`
--

INSERT INTO `pedidos` (`id`, `usuario_id`, `total`, `status`, `metodo_pagamento`, `criado_em`) VALUES
(1, 2, 199.90, 'Entregue', 'PIX', '2025-11-28 23:25:53'),
(2, 2, 1169.73, 'Entregue', 'Boleto', '2025-11-28 23:56:28');

-- --------------------------------------------------------

--
-- Estrutura para tabela `produtos`
--

CREATE TABLE `produtos` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `preco` decimal(10,2) NOT NULL,
  `imagem` varchar(255) DEFAULT NULL,
  `categoria_id` int(11) DEFAULT NULL,
  `estoque` int(11) DEFAULT 10,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  `oferta_dia` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `produtos`
--

INSERT INTO `produtos` (`id`, `nome`, `descricao`, `preco`, `imagem`, `categoria_id`, `estoque`, `criado_em`, `oferta_dia`) VALUES
(1, 'Processador AMD Ryzen 7 5700X, 8-Core, 16-Threads, 3.4GHz (4.6GHz Turbo), Cache 36MB, AM4, 100-100000926WOF', 'AMD RYZEN™ 7 5700X\r\nProcessador AMD Ryzen 7 5700X com 8 núcleos e 16 threads, Socket AM4 e temperatura máxima 95°C.', 1100.00, 'https://cdn.discordapp.com/attachments/782966717911007253/1444201970956243046/image.png?ex=692bd965&is=692a87e5&hm=b753ff0196250d351cbdaf51110b84f52d58ac8ed5f13691733fa546f9395b27&', 1, 200, '2025-11-28 23:22:38', 0),
(2, 'Monitor Gamer AOC Agon Pro CS2 24, 24.1 Pol, eSports TN, FHD, 0.3ms, 610Hz, G-Sync, HDMI/DP, CS24A', '\r\nMonitor Gamer AOC Agon Pro CS2 24, 24.1 Pol, eSports TN, FHD, 0.3ms, 610Hz, G-Sync\r\nO painel eSports TN de 24,1\" entrega nitidez e fidelidade visual para identificar cada detalhe da partida, como aquele pixel crucial antes de abrir a mira. Com tempo de resposta MPRT de 0,3ms, os movimentos se mantêm fluidos mesmo nas trocas mais intensas, garantindo precisão na hora certa para reagir como um verdadeiro profissional no CS2.', 7999.99, 'https://media.pichau.com.br/media/catalog/product/cache/ef72d3c27864510e5d4c0ce69bade259/c/s/cs24a6.jpg', 1, 20, '2025-11-28 23:22:38', 0),
(3, 'PRE VENDA - Water Cooler Acegeek CryoScreen 360, ARGB, 2.8 inch LCD, 360mm, Branco, AG-CRYOSCREEN360-WH', 'Water Cooler Acegeek CryoScreen 360, ARGB, 2.8 inch LCD, 360mm\r\nO Acegeek CryoScreen 360 combina desempenho extremo e design premium. Seu radiador de 360 mm e ventoinhas ARGB garantem resfriamento eficiente até nos processadores mais exigentes. O destaque vai para a tela LCD de 2.8”, que permite personalizar imagens, animações e acompanhar métricas em tempo real.', 799.99, 'https://media.pichau.com.br/media/catalog/product/cache/ef72d3c27864510e5d4c0ce69bade259/a/g/ag-cryoscreen360-wh3.jpg', 1, 20, '2025-11-28 23:22:38', 1),
(4, 'Gabinete Gamer Mancer CV700L, Mid Tower, Lateral De Vidro, 3 Fans ARGB, Preto, MCR-CV700L-BK3F', 'Gabinete Gamer Mancer CV700L, Mid Tower\r\nPara redefinir a sua forma de enfrentar os inimigos, a Mancer apresenta o Gabinete Gamer CV700L! Com um design inovador e ultra moderno, o CV700L é equipado com filtro magnético de poeira, entrada USB 3.0 e materiais reforçados para elevar o nível de suas batalhas.\r\n\r\nSeu próximo companheiro de aventuras está aqui!\r\n\r\n\r\n\r\nDESIGN\r\nCom o objetivo de trazer um visual limpo e deixar seu setup visível e de forma clara, o Mancer CV700L possui lateral e frontal de vidro temperado removíveis, permitindo expor com perfeição as peças do seu computador, se tornando assim um expositor extremamente customizável. Além de ostentar um desenho inovador com painel I/O de fácil acesso, é projetado com lateral de aço vazada para uma melhor circulação de ar.\r\n\r\n\r\nESPAÇO\r\nMonte seu setup com tranquilidade! O CV700L conta com um magnífico espaço interno, com suporte para placas-mãe M-ITX e M-ATX, além de comportar placas de vídeo de até 420mm de comprimento, até 9 ventoinhas de 120mm (3 já inclusas), 2x HD 3.5” e 3x SSD 2.5” instalados.\r\n\r\n\r\n\r\nMATERIAL\r\nConstruído com materiais reforçados para alcançar uma longa durabilidade, guarda uma estrutura feita em aço SPCC e vidro temperado, que fará o CV700L te acompanhar em toda a sua jornada.', 499.90, 'https://cdn.discordapp.com/attachments/782966717911007253/1444200804243472466/E4D1DF2C-C7D8-40FC-9EDE-0681DDBA2B8F.png?ex=692bd84f&is=692a86cf&hm=ac262f909a4e399b53974232ac257ea3c8d419c3e0973be2630a4e51376cb146&', 2, 30, '2025-11-28 23:22:38', 0),
(5, 'Teclado Mecanico Redragon Jax Pro, RGB, ABNT2, Switch Marrom, Wireless, Preto, K613-KBS PT-BROWN', 'Marca:	Redragon\r\nModelo:	K613-KBS PT-BROWN\r\nCaracterísticas:	- Teclado compacto no formato 60% para os usuários que buscam maximizar o espaço para o mouse.\r\n- Layout ABNT2 feito especialmente para o mercado brasileiro.\r\n- Iluminação RGB individual por tecla trazendo mais brilho para seu setup.\r\n- Keycaps feitas com o método doubleshot injection resultando em legendas duradouras.\r\nSwitches:	Redragon Marrom\r\nAcionamento:	Mecânico\r\nHotswap DIY:	Sim, 3 pinos\r\nCor:	Preto\r\nFormato:	60%\r\nEstrutura:	Tray mount\r\nDesign:	Teclas Flutuantes\r\nLayout:	ABNT2\r\nConectividade:	USB Tipo-C, USB 2.4GHz e Bluetooth\r\nSoftware:	Sim\r\nAltura Ajustável:	Sim\r\nMateriais do case:	Plástico ABS e Alumínio\r\nIluminação:	RGB\r\nRollover:	N-Key\r\nComprimento do cabo:	1,8 m\r\nKeycaps:	ABS doubleshot\r\nCapacidade da bateria:	1600 mAh, 3.7V\r\nDimensões aproximadas:	296 x 106 x 34 mm\r\nPeso aproximado:	474 g\r\nHomologação Anatel:	02981-24-16556\r\n', 299.99, 'https://media.pichau.com.br/media/catalog/product/cache/ef72d3c27864510e5d4c0ce69bade259/k/6/k613-kbs-pt-brown8.jpg', 2, 40, '2025-11-28 23:22:38', 0),
(6, 'SSD Kingston NV3, 1TB, M.2 2280, PCIe NVMe, Leitura 6000MB/s, Gravacao 4000MB/s, SNV3S-1000G', '\r\nSSD Kingston NV3 M.2 2280 PCIE NVME\r\nO SSD Kingston NV3 oferece um consumo de energia mais baixo e aquecimento reduzido, otimizando o desempenho do seu sistema sem comprometer a utilidade', 299.99, 'assets/uploads/1764395841_imagem_2025-11-29_025718053.png', 1, 10, '2025-11-29 05:57:21', 1),
(7, 'Fita de LED Pichau LD30, RGB, 500mm, Com Controladora, PG-LD30RGB', 'FITA DE LED PICHAU LD30\r\nTransforme o visual do seu setup com a Fita Led Pichau LD30! Desenvolvida para os gamers mais apaixonados, a Fita LD30 é constituída de leds com RGB e materiais selecionados para entregar o melhor da iluminação.', 12.99, 'assets/uploads/1764396613_imagem_2025-11-29_030942580.png', 1, 10, '2025-11-29 06:10:13', 1),
(8, 'Suporte Para Placa de Video Acegeek Infinity, ARGB, Branco, AG-INFINITY-WH', 'SUPORTE PARA PLACA DE VÍDEO ACEGEEK INFINITY\r\nO Suporte Para Placa de Vídeo Acegeek Infinity oferece uma solução robusta para evitar o empenamento da sua GPU, especialmente em configurações com placas de vídeo mais pesadas.\r\n\r\nCom iluminação ARGB personalizável, ele adiciona um toque estético ao interior do gabinete, complementando sistemas com iluminação sincronizada.', 99.90, 'assets/uploads/1764396650_imagem_2025-11-29_031040136.png', 1, 10, '2025-11-29 06:10:50', 0),
(9, 'Processador AMD Ryzen 5 7600X, 6-Core, 12-Threads, 4.7GHz (5.3GHz Turbo), Cache 38MB, AM5, 100-100000593WOF', 'Marca:	AMD\r\nModelo:	100-100000593WOF\r\nSoquete:	AM5\r\nNúcleos:	6\r\nThreads:	12\r\nFrequência base:	4.7 GHz\r\nFrequência Max Turbo:	5,3 GHz\r\nCache L2:	6MB\r\nCache L3:	32MB\r\nTecnologia de processador para núcleos de CPU:	TSMC 5nm FinFET\r\nSuporte de SO:	Edição Windows 11 - 64-Bit\r\nEdição Windows 10 - 64-Bit\r\nRHEL x86 64 bits\r\nUbuntu x86 64 bits\r\n*O suporte ao sistema operacional (SO) poderá variar de acordo com o fabricante.\r\nMemória:	Velocidade máxima: 1x1R: 5200 MT/s\r\nRecursos gráficos:	Modelo gráfico: Gráficos AMD Radeon™\r\nNº de núcleos de GPU: 2\r\nFrequência gráfica: 2200 MHz\r\nBase da GPU: 400 MHz\r\nTecnologias compatíveis:	Tecnologia AMD EXPO™\r\nTecnologias AMD Ryzen™\r\nTDP / TDP Padrão:	105W', 1267.92, 'assets/uploads/1764396773_imagem_2025-11-29_031216778.png', 1, 10, '2025-11-29 06:12:53', 0),
(10, 'Fonte Gigabyte P650G PG5, 650W, ATX 3.1, PCIe 5.1, 80 Plus Gold, Preto, GP-P650G-PG5', 'Fonte Gigabyte P650G PG5, 650W, ATX 3.1, PCIe 5.1, 80 Plus Gold\r\n- Pronto para ATX 3.1 e PCIe Gen 5.1\r\n- Certificado 80 PLUS Gold\r\n- Principais capacitores japoneses\r\n- Ventoinha com rolamento hidráulico silencioso (HYB) de 120 mm\r\n- Trilho único e potente de +12 V\r\n- Proteção OVP/OPP/SCP/UVP/OCP/OTP\r\n- Design compacto', 390.99, 'assets/uploads/1764396805_imagem_2025-11-29_031308062.png', 1, 10, '2025-11-29 06:13:25', 0),
(11, 'Headset Gamer Solid Gear Titanium, RGB, Surround 7.1, Drivers 50mm, Preto, H-100', 'Headset Gamer Solid Gear Titanium, RGB, Surround 7.1, Drivers 50mm\r\nO Headset Gamer Solid Titanium proporciona uma experiência sonora única que transcende a competição. Com materiais premium, áudio 7.1 Surround e um microfone de alta qualidade, este headset foi desenvolvido para os vencedores que buscam a máxima imersão.', 117.90, 'assets/uploads/1764396849_imagem_2025-11-29_031342477.png', 2, 10, '2025-11-29 06:14:09', 0),
(12, 'Processador Intel Core i5-12400F, 6-Core, 12-Threads, 2.5GHz (4.4GHz Turbo), Cache 18MB, LGA1700, BX8071512400F', 'Marca:	Intel\r\nModelo:	BX8071512400F\r\nSoquete:	LGA1700\r\nFrequência Base:	2.50 GHz\r\nFrequência Turbo Max:	Até 4.40 GHz\r\nIntel Smart Cache:	18 MB\r\nNúcleos:	6\r\nThreads:	12\r\nTecnologias:	Acelerador Gaussiano e Neural da Intel® 3.0\r\nIntel® Deep Learning Boost (Intel® DL Boost)\r\nCompatível com Intel® Optane™ Memory\r\nTecnologia Intel® Speed Shift\r\nTecnologia Intel® Turbo Boost 2.0\r\nTecnologia Hyper-Threading Intel®\r\nTecnologia de virtualização Intel® (VT-x)\r\nTecnologia de virtualização Intel® para E/S dirigida (VT-d)\r\nIntel® VT-x com Tabelas de páginas estendidas (EPT)\r\nIntel® 64\r\nConjunto de instruções 64-bit\r\nExtensões do conjunto de instruções Intel® SSE4.1, Intel® SSE4.2, Intel® AVX2\r\nEstados ociosos\r\nTecnologia Enhanced Intel SpeedStep®\r\nTecnologias de monitoramento térmico\r\nIntel® Volume Management Device (VMD - Dispositivo de Gerenciamento de Volume)\r\nProcessor Base Power:	65 W\r\nPotência turbo máxima:	117 W\r\nObservação:	*ESSE PROCESSADOR NÃO ACOMPANHA VÍDEO INTEGRADO.\r\n', 590.99, 'assets/uploads/1764396886_imagem_2025-11-29_031422038.png', 1, 10, '2025-11-29 06:14:46', 0),
(13, 'Headset Gamer Corsair HS80 Wireless, RGB, Drivers 50mm, Preto, CA-9011235-NA', '\r\nHEADSET GAMER HS80 RGB WIRELESS\r\nEsse é o som da vitória.', 690.90, 'assets/uploads/1764396921_imagem_2025-11-29_031504424.png', 2, 10, '2025-11-29 06:15:21', 0),
(14, 'Fonte Corsair CX650, 650W, 80 Plus Bronze, Preto, CP-9020278-BR', '\r\nFONTE CORSAIR CX650\r\nA Fonte Corsair CX650 é uma opção robusta e confiável para sistemas de médio porte, oferecendo uma combinação de eficiência e durabilidade com 650W de potência e certificação 80 Plus Bronze.\r\n\r\nIdeal para computadores que exigem estabilidade e eficiência energética, ela garante um desempenho sólido em tarefas diárias e cargas moderadas.', 359.90, 'assets/uploads/1764396960_imagem_2025-11-29_031540413.png', 1, 10, '2025-11-29 06:16:00', 0),
(15, 'Teclado Mecanico Mancer Shade MK3, Rainbow, Switch Huano Vermelho, Branco, MCR-SHM3-WH01', 'TECLADO MECÂNICO MANCER SHADE MK3, RAINBOW, BRANCO\r\nO Teclado Mecânico Mancer Shade MK3 é o equipamento indispensável para o gamer! Ele conta com formato TKL em padrão ABNT2 e com 26 teclas anti-ghosting. Foi desenvolvido com tudo que você precisa, pronto para te ajudar a conquistar suas batalhas!\r\n\r\n', 99.90, 'assets/uploads/1764396992_imagem_2025-11-29_031611517.png', 2, 10, '2025-11-29 06:16:32', 0),
(16, 'Placa Mae Gigabyte B650M H, DDR5, Socket AMD AM5, M-ATX, Chipset AMD B650, B650M-H', 'PLACA MÃE GIGABYTE B650M H DDR5\r\nA B650M H DDR5 suporta processadores AMD Ryzen™ 7000, conector PCIe 4.0 x4 M.2 e duas memórias DDR5 de até 6400 MHz (O.C.), sendo a escolha ideal para quem busca potência e eficiência.\r\n\r\nVRM DIGITAL DE 5+2+2 FASES\r\nAs placas-mãe da série GIGABYTE UD usam um design de MOSFETs digitais PWM Low RDS(on) de 5+2+2 fases para suportar CPUs de nova geração da AMD, oferecendo incrível precisão no fornecimento de energia para os componentes mais exigentes e sensíveis à energia da placa-mãe.', 609.90, 'assets/uploads/1764397043_imagem_2025-11-29_031644787.png', 1, 10, '2025-11-29 06:17:23', 0),
(17, 'Cadeira Office Zinnia Montreal, Preta, ZNO-MTL-BK01', 'CADEIRA OFFICE ZINNIA MONTREAL\r\nA cadeira Office Zinnia Montreal foi desenvolvida tendo em mente a priorização da ergonomia e bem estar para o usuário. Contribuindo para uma postura correta, ela evita dores nas costas e ombros graças a sua estrutura planejada para entregar total conforto durante horas e horas de uso. Estude ou trabalhe sem sentir desconforto ou cansaço.', 1396.99, 'assets/uploads/1764397078_imagem_2025-11-29_031727418.png', 5, 10, '2025-11-29 06:17:58', 0),
(18, 'Placa de Video Gigabyte Radeon RX 7600 Gaming OC, 8GB, GDDR6, 128-bit, GV-R76GAMING-OC-8GD', '\r\nPLACA DE VIDEO GIGABYTE RADEON RX 7600 GAMING OC 8GB\r\nA placa gráfica AMD Radeon™ RX 7600 estabeleceu um novo nível de desempenho para gamers e streamers. Apresentando unidades de computação AMD RDNA™ 3 unificadas e velocidades de clock extremamente rápidas, para permitir desempenho avançado de jogos com alta taxa de atualização em 1080p.', 1300.90, 'assets/uploads/1764397112_imagem_2025-11-29_031809793.png', 1, 10, '2025-11-29 06:18:32', 1),
(19, 'Mouse Gamer Redragon Neva Standard, 12000DPI, 6 Botoes, Wireless, Preto, M815-STD', '\r\nMouse Gamer Redragon Neva Standard, 12000DPI, 6 Botões, Wireless\r\nO Redragon Neva Standard combina alto desempenho e liberdade sem fio, oferecendo precisão e conforto em um design moderno e funcional. Equipado com um sensor óptico de até 12.000 DPI, o mouse garante rastreamento rápido e preciso, ideal para diferentes estilos de jogo e atividades profissionais.', 78.98, 'assets/uploads/1764397152_imagem_2025-11-29_031850262.png', 2, 10, '2025-11-29 06:19:12', 0),
(20, 'Gabinete Gamer Acegeek Tempest A370, Mid-Tower, Lateral de Vidro, Preto, AG-TEMPEST-A370-BK', 'GABINETE GAMER ACEGEEK TEMPEST A370\r\nO Gabinete Gamer Acegeek Tempest A370 combina estilo e funcionalidade em um design Mid-Tower com painel lateral de vidro, permitindo exibir o interior do seu setup.\r\n\r\nCom amplo espaço interno, ele é ideal para acomodar placas de vídeo maiores e sistemas de resfriamento eficientes.', 199.99, 'assets/uploads/1764397223_imagem_2025-11-29_031922199.png', 2, 10, '2025-11-29 06:20:23', 0),
(21, 'Placa de Video XFX Radeon RX 9070 XT Swift Triple Fan Gaming Edition, 16GB, GDDR6, 256-bit, RX-97TSWF3B9', 'Placa de Video XFX Radeon RX 9070 XT Swift Triple Fan Gaming Edition\r\nA classe Swift exemplifica um estilo aerodinâmico moderno por meio de um design limpo e elegante. É um design bem pensado com o único propósito de maximizar o fluxo de ar para melhorar o resfriamento e o desempenho.', 8918.99, 'assets/uploads/1764397271_imagem_2025-11-29_032043353.png', 1, 10, '2025-11-29 06:21:11', 0),
(22, 'Cadeira Gamer TGT Heron, Preta e Vermelha, TGT-HR-BRD01', 'TGT HERON\r\nA TGT Heron é um produto ideal se você está procurando uma cadeira gamer com ótima qualidade e custo benefício. Seu assento utiliza espuma moldada, sua base é de aço e além disso, ela utiliza um pistão de alta durabilidade, tudo para que você se sinta confortável independente se vai passar horas jogando ou trabalhando. Não importa a quão longa é a sua jornada ou quão difícil é seu caminho, a Heron vai te acompanhar.', 299.00, 'assets/uploads/1764397322_imagem_2025-11-29_032132729.png', 5, 10, '2025-11-29 06:22:02', 0),
(23, 'Memoria Team Group Elite Plus, 8GB (1x8GB), DDR5, 5600MHz, C46, Cinza, TPBD58G5600HC4601', 'MEMÓRIA TEAM GROUP ELITE PLUS\r\nCom uma capacidade de 8GB em um único módulo (1x8GB), esta memória DDR5 oferece uma impressionante velocidade de 5600MHz, proporcionando um desempenho excepcional para uma ampla gama de aplicativos e tarefas intensivas. ', 269.99, 'assets/uploads/1764397361_imagem_2025-11-29_032219987.png', 1, 10, '2025-11-29 06:22:41', 0),
(24, 'Teclado Mecanico Epomaker RT100, ARGB, Switch Wisteria Tactile, Deep Grey, RT100-DPGY-WSTC', '\r\nTeclado Mecanico Epomaker RT100\r\nEle apresenta um monitor inteligente destacável e um botão que pode registrar toques de tecla para controle multimídia. O mini display altamente agradável é muito divertido de brincar, podendo servir como um smartwatch com data e hora, previsão do tempo ou basicamente qualquer coisa que você desejar com algumas configurações e programação.', 469.99, 'assets/uploads/1764397396_imagem_2025-11-29_032255021.png', 2, 10, '2025-11-29 06:23:16', 0),
(25, 'Mesa Office Zinnia Astera, 120cm, Com Regulagem de Altura, Madeira, ZNO-ASRA12-WD01', 'MESA OFFICE ZINNIA ASTERA COM REGULAGEM DE ALTURA\r\nA Mesa Office Zinnia Astera foi criada para unir design sofisticado, praticidade e ergonomia em um único móvel. Com regulagem elétrica de altura e acabamento inspirado na madeira nogueira, ela transforma qualquer espaço em um ambiente de trabalho moderno e acolhedor.', 599.99, 'assets/uploads/1764397433_imagem_2025-11-29_032329666.png', 2, 10, '2025-11-29 06:23:53', 1),
(26, 'Mesa Digitalizadora Zinnia Momentum MT100, 5080LPI, Niveis de Pressao 8192, Preto, ZNC-ZNMT100-BL01', 'MESA DIGITALIZADORA MOMENTUM MT100\r\nA proposta da mesa digitalizadora é aumentar a produtividade e conquistar resultados mais realistas, fazendo dela um equipamento essencial para quem trabalha com edição de imagens. Por ser possível navegar na própria imagem que se está trabalhando, é mais rápida que utilizar um mouse. Este aparelho possibilita movimentos precisos, trazendo acabamentos mais realistas. Um dispositivo que auxilia a extravasar sua criatividade, levando em consideração os benefícios que traz, tanto em qualidade quanto em agilidade que proporciona.', 145.99, 'assets/uploads/1764397465_imagem_2025-11-29_032407928.png', 2, 10, '2025-11-29 06:24:25', 1),
(27, 'Fone de Ouvido Marvo BE-889, Bluetooth, Vermelho, BE-889', 'Fone de Ouvido Marvo BE-889, Bluetooth, Vermelho\r\nO Fone de Ouvido Marvo BE-889 é um fone de ouvido sem fio intra-auricular projetado para quem busca liberdade de movimento. Com sua conexão Bluetooth, ele elimina a necessidade de cabos conectados ao celular, sendo ideal para ouvir música, podcasts ou fazer chamadas enquanto você se move.', 119.91, 'assets/uploads/1764397501_imagem_2025-11-29_032439898.png', 2, 10, '2025-11-29 06:25:01', 0),
(28, 'Placa Mae Maxsun Challenger H510M-R V2, DDR4, LGA1200, M-ATX, Chipset Intel H510, MS-CHALLENGER-H510M-R-V2', 'Placa Mãe Maxsun Challenger H510M-R V2, DDR4\r\nA Placa-Mãe Maxsun Challenger H510M-R V2 foi projetada para oferecer desempenho sólido. Compatível com o socket LGA1200, ela garante suporte para as mais diversas configurações, desde computadores para uso diário até setups de jogos e produtividade. Seu formato Micro ATX traz praticidade na instalação, permitindo uso em gabinetes compactos sem abrir mão de recursos essenciais.', 479.99, 'assets/uploads/1764397531_imagem_2025-11-29_032514724.png', 1, 10, '2025-11-29 06:25:31', 0),
(29, 'Suporte Articulado Com Pistao a Gas Para Monitor Zinnia Nimbo 110, 13 Pol. a 32 Pol., Branco, ZNO-ZNNBO110-WH01', 'Suporte Articulado Para Monitor Zinnia Nimbo 110, 13 Pol. a 32 Pol\r\nA realidade de se passar em frente ao monitor durante muitas horas pode ser um tanto incômoda. Isso se dá devido ao conforto em relação ao ângulo, tanto do pescoço quanto do restante do corpo. Tendo isso em mente, a Zinnia decidiu apresentar soluções para melhorar a ergonomia e em consequência o bem-estar, com o suporte articulado para monitor Zinnia Nimbo 110.', 79.94, 'assets/uploads/1764397570_imagem_2025-11-29_032546143.png', 2, 10, '2025-11-29 06:26:10', 1),
(30, 'Teclado Mecanico Gamer Royal Kludge RKR75, QMK/VIA, RGB, ABNT2, Switch Brown, Branco e Roxo, RKR75-BB-BW-POR', '\r\nTeclado Mecanico Gamer Royal Kludge RKR75\r\nO RKR75 possui uma estrutura gasket que aumenta a elasticidade do teclado, reduzindo a rigidez ao digitar. Isso proporciona uma experiência de digitação mais confortável e melhora a acústica geral. Com essa tecnologia, o som das teclas se torna mais suave, eliminando ruídos indesejados e melhorando o feedback tátil.', 315.99, 'assets/uploads/1764397608_imagem_2025-11-29_032629902.png', 2, 10, '2025-11-29 06:26:48', 1),
(31, 'Headset Gamer Mancer Aura, Rainbow, Drivers 50mm, Branco, MCR-AUR-WH01', 'Headset Gamer Mancer Aura, Rainbow, Drivers 50mm\r\nO Mancer Aura chega para iluminar suas gameplays. Visual clean, brilho Rainbow nos earcups e um som potente para transformar suas partidas em verdadeiros espetáculos de som imersivo! Equipe-se com este headset e entre no jogo com a Aura certa.', 87.98, 'assets/uploads/1764397638_imagem_2025-11-29_032702163.png', 2, 10, '2025-11-29 06:27:18', 0),
(32, 'Mouse Keychron M2, 26000DPi, 5 Botoes, Wireless, Preto, M2-A4', '\r\nMouse Keychron M2 4K Wireless\r\nO Keychron O M2 4K vem com um receptor sem fio de 4K incluído. tem todos os melhores recursos em um corpo ultraleve de apenas 55g. Ele suporta conexões sem fio 2.4 GHz, Bluetooth 5.3, sendo ideal para qualquer cenário, seja no trabalho, em jogos ou em viagens, e oferece o melhor desempenho para maximizar a produtividade!', 452.99, 'assets/uploads/1764397666_imagem_2025-11-29_032728697.png', 2, 10, '2025-11-29 06:27:46', 0),
(33, 'Placa Mae Maxsun Challenger B450M, DDR4, Socket AMD AM4, M-ATX, Chipset AMD B450, MS-CHALLENGER-B450M', 'Placa Mae Maxsun Challenger B450M, DDR4\r\nA Placa-Mãe Maxsun Challenger B450M foi projetada para oferecer desempenho sólido. Compatível com o socket AM4 e chipset AMD B450, ela garante suporte para as mais diversas configurações, desde computadores para uso diário até setups de jogos e produtividade. Seu formato Micro ATX traz praticidade na instalação, permitindo uso em gabinetes compactos sem abrir mão de recursos essenciais.', 598.90, 'assets/uploads/1764397691_imagem_2025-11-29_032755504.png', 1, 10, '2025-11-29 06:28:11', 0),
(34, 'Kit Teclado e Mouse Marvo WS009, ABNT2, 1600DPI, Wireless, Branco e Cinza, WS009-PT', 'Kit Teclado e Mouse Marvo WS009\r\nO teclado e o mouse do kit WS009-PT, é ideal para economizar espaço na mesa. A conexão Wireless elimina a bagunça de cabos, oferecendo mais liberdade e organização ao seu setup.', 86.98, 'assets/uploads/1764397721_imagem_2025-11-29_032823081.png', 2, 10, '2025-11-29 06:28:41', 0),
(35, 'PC Gamer Mancer Odin VII, AMD Ryzen 7 5700, GeForce RTX 5060 8GB, 16GB DDR4, SSD M.2 1TB', 'Conheça o PC Gamer Mancer Odin VII, equipado com um processador AMD 5700 e 32GB de memória RAM. Este computador gamer entrega desempenho excepcional para jogos avançados e tarefas exigentes. Além disso, sua alta capacidade de memória RAM garante uma multitarefa suave e eficiente.\r\n\r\nCom SSD M.2 1TB, o PC Gamer Mancer Odin IV fornece tempos de inicialização extremamente rápidos, permitindo que você inicie suas partidas sem atrasos. Seu design robusto e contemporâneo adiciona um toque de elegância ao seu setup, enquanto o eficaz sistema de resfriamento mantém o computador em temperatura ideal durante sessões intensas de jogo.\r\n\r\nEquipado com uma GeForce RTX 5060 8GB, o Mancer PC Gamer Mancer Odin VII ainda oferece gráficos deslumbrantes e velocidade incríveis, proporcionando uma experiência de jogo totalmente imersiva e envolvente. Conheça mais detalhes sobre este incrível computador gamer Mancer abaixo:\r\n\r\n\r\n\r\nESTE GABINETE ACOMPANHA VENTOINHA\r\nEste gabinete já sai com ventoinha instalada na linha de montagem.\r\n\r\nESTE COMPUTADOR SERÁ ENVIADO MONTADO\r\nComputador enviado montado e certificado\r\n\r\n\r\nMONTAGEM\r\nOs computadores serão montados. Acompanham BIOS e Drivers atualizados. Todos os cabos são posicionados pela parte traseira do gabinete dando uma aparência mais limpa ao computador.\r\n\r\n\r\nENTREGA\r\nSão enviadas todas as caixas e acessórios presentes nos equipamentos. Embalado com caixa de papelão de ondas duplas exclusiva da Pichau e fitas de segurança com cola quimicamente ativa.\r\n\r\nIcone da garantia\r\nGARANTIA\r\nA garantia é por peça, o prazo será indicado na nota fiscal. Os computadores não acompanham lacre, portanto poderá abrir seu gabinete e modificar da forma que desejar.\r\n\r\nCARACTERÍSTICAS DO PC MANCER GAMER ODIN IV\r\n\r\nProcessador AMD Ryzen 7 5700\r\nAMD Ryzen 7 5700 têm multiplicador de clock desbloqueado. Tecnologia Simultaneous Multi-Threading, apresenta 8 núcleos e incríveis 16 threads com freqüência de Até 4.6GHz\r\n\r\n RTX 5060 Ti 8GB\r\nGeForce RTX 5060 8GB\r\nA RTX 5060 8GB é uma placa de vídeo de alto desempenho, projetada para oferecer gráficos incríveis e desempenho excepcional em jogos, criação de conteúdo e tarefas intensivas. Com 8 GB de memória GDDR7, ela garante uma experiência suave em 4K, ray tracing avançado e inteligência artificial, tornando-se ideal para quem busca potência e qualidade visual de última geração.\r\n\r\n16GB DDR4\r\nMEMÓRIA 2x8GB\r\nA memória RAM é utilizada para o armazenamento dos programas que estão sendo executados, ou arquivos abertos. Quanto mais programas em execução, maior quantidade de memória é exigida.\r\n\r\nPichau Apus RGB\r\nGABINETE APUS RGB\r\nChegando para mudar o seu conceito em gabinetes, te apresentamos o Pichau Apus RGB. Ele traz qualidade, estilo e versatilidade para seu setup. Sua gameplay vai ficar ainda melhor com o Apus ao seu lado!\r\n\r\nB550M\r\nPLACA MÃE B550M\r\nA placa-mãe é a parte do computador responsável por conectar e interligar todos os componentes, seu desempenho é fundamental para que também os outros hardwares como, processador, memória RAM, placa gráfica, entre outros, possam também trabalhar com seu máximo desempenho.\r\n\r\n600W\r\nFONTE 600W\r\nA fonte de alimentação é o dispositivo responsável por fornecer energia para os componentes do computador. Portanto, é um tipo de equipamento que deve ser escolhido e manipulado com cuidado, afinal, qualquer equívoco pode resultar em provimento inadequado de eletricidade ou em danos à máquina.', 4898.99, 'assets/uploads/1764397881_imagem_2025-11-29_032909698.png', 3, 10, '2025-11-29 06:31:21', 1),
(36, 'PC Pichau Barbatos, Intel i5-10500, UHD Intel 630, 16GB DDR4, SSD 480GB', 'Processador\r\n1 x Processador Intel Core i5-10500, 6-Core, 12-Threads, 3.10GHz (4.50GHz Turbo), Cache 12MB, LGA1200, I5-10500-TRAY\r\n\r\nCooler\r\n1 x Cooler Para Processador Mancer Vortex Rainbow RGB, MCR-VOR-01\r\n\r\nPlaca Mãe\r\n1 x Placa Mae Maxsun Challenger H510M-R V2, DDR4, LGA1200, M-ATX, Chipset Intel H510, MS-CHALLENGER-H510M-R-V2\r\n\r\nMemória\r\n2 x Memoria Mancer Astrion, 8GB (1x8GB), DDR4, 3200MHz, C19, Preto, MCR-ASTN-8GB\r\n\r\nArmazenamento\r\n1 x SSD Mancer Reaper RF, 480GB, 2.5, Sata III 6GB/s, Leitura 500MB/s, Gravacao 400MB/s, MCR-RPRF480-OEM\r\n\r\nFonte\r\n1 x Fonte Mancer Thunder 400W Bronze 80 Plus, MCR-THR400-BL01\r\n\r\nGabinete\r\n1 x Gabinete Gamer Acegeek Diamond R339, Rainbow, Mid-Tower, Lateral de Vidro, Com 3 Fans, Preto, AG-DIAMOND-R339-BK-I3F\r\n\r\nCabo de Vídeo\r\n1 x Cabo HDMI Pichau 1.8m, 5001-1A\r\n\r\nCabo de Força\r\n1 x Cabo de Forca Pichau, 1.5m, 3 Pinos, Preto, PG-PWC-BL01', 1998.90, 'assets/uploads/1764397981_imagem_2025-11-29_033300330.png', 3, 10, '2025-11-29 06:33:01', 0),
(37, 'PC Gamer Pichau MSI, Intel i7-14700K, GeForce RTX 5070 12GB, 32GB DDR5, SSD M.2 1TB', 'Processador\r\n1 x Processador Intel Core i7-14700K, 20-Core, 28-Threads, 3.4GHz (5.6GHz Turbo), Cache 33MB, LGA1700, BX8071514700K\r\n\r\nCooler\r\n1 x Water Cooler Pichau Aqua 240S, ARGB, 240mm, Preto, PCH-AQA240S-BK01\r\n\r\nPlaca Mãe\r\n1 x Placa Mae MSI B760 Gaming Plus WI-FI, DDR5, Socket LGA 1700, ATX, Chipset Intel B760, B760-GAMING-PLUS-WIFI\r\n\r\nMemória\r\n2 x Memoria Pichau Hubble, 16GB (1x16GB), DDR5, 5600MHz, C46, Preto, PCH-HBLE16DDR5-5600\r\n\r\nArmazenamento\r\n1 x SSD Kingston NV3, 1TB, M.2 2280, PCIe NVMe, Leitura 6000MB/s, Gravacao 4000MB/s, SNV3S-1000G\r\n\r\nPlaca de Vídeo\r\n1 x Placa de Video MSI GeForce RTX 5070 Shadow 3X OC, 12GB, GDDR7, 192-bit, G5070-12S3C\r\n\r\nFonte\r\n1 x Fonte Pichau Nidus 750L, 750W, 80 Plus Bronze, Preto, PG-NDL750-01BR\r\n\r\nGabinete\r\n1 x Gabinete Gamer Pichau Pouter 4B, Mid-Tower, Lateral de Vidro, Com 3 Fans, Preto, PG-PO4B-BK-3F\r\n\r\nCabo de Vídeo\r\n1 x Cabo HDMI Pichau 1.8m, 5001-1A\r\n\r\nCabo de Força\r\n1 x Cabo de Forca Pichau, 1.5m, 3 Pinos, Preto, PG-PWC-BL01', 10999.00, 'https://media.pichau.com.br/media/catalog/product/cache/ef72d3c27864510e5d4c0ce69bade259/p/c/pc-pouter-4b-3f-preto-water-gpu-g-001_6.jpg', 3, 10, '2025-11-29 06:33:40', 0),
(38, 'PC Gamer Pichau MSI, Intel i5-12400F, GeForce RTX 5060 8GB, 16GB DDR4, SSD M.2 1TB', 'Processador\r\n1 x Processador Intel Core i5-12400F, 6-Core, 12-Threads, 2.5GHz (4.4GHz Turbo), Cache 18MB, LGA1700, BX8071512400F\r\n\r\nPlaca Mãe\r\n1 x Placa Mae MSI PRO H610M-G, DDR4, Socket LGA 1700, M-ATX, Chipset Intel H610, PRO-H610M-G\r\n\r\nMemória\r\n2 x Memoria Mancer Astrion, 8GB (1x8GB), DDR4, 3200MHz, C19, Preto, MCR-ASTN-8GB\r\n\r\nArmazenamento\r\n1 x SSD Pichau Rover Z, 1TB, M.2 2280, PCIe NVMe, Leitura 3100MB/s, Gravacao 1200MB/s, PCH-RVRZ-1TB\r\n\r\nPlaca de Vídeo\r\n1 x Placa de Video MSI GeForce RTX 5060 Shadow 2X OC, 8GB, GDDR7, 128-bit, G5060-8S2C-NAC\r\n\r\nFonte\r\n1 x Fonte MSI MAG A650BNL, 650W, 80 Plus Bronze, Preto, 306-7ZPAX39-HH9\r\n\r\nGabinete\r\n1 x Gabinete Gamer Pichau Pouter 3 Lateral De Vidro Preto, PG-P03-BK\r\n\r\nCabo de Força\r\n1 x Cabo de Forca Pichau, 1.5m, 3 Pinos, Preto, PG-PWC-BL01\r\n\r\nCabo de Vídeo\r\n1 x Cabo HDMI Pichau 1.8m, 5001-1A', 5154.87, 'assets/uploads/1764398127_imagem_2025-11-29_033501552.png', 3, 10, '2025-11-29 06:35:27', 0),
(39, 'PC Gamer Pichau Cooler Master, Intel i9-14900K, GeForce RTX 5070 Ti 16GB, 32GB DDR5, SSD M.2 1TB', 'Processador\r\n1 x Processador Intel Core i9-14900K, 24-Core, 32-Threads, 3.2GHz (6.0GHz Turbo), Cache 36MB, LGA1700, BX8071514900K\r\n\r\nPlaca Mãe\r\n1 x Placa Mae Gigabyte Z790I Aorus Ultra, DDR5, Socket LGA1700, M-ITX, Chipset Intel Z790, Z790-AORUS-ULTRA\r\n\r\nMemória\r\n2 x Memoria Kingston Fury Beast, RGB, 16GB (1x16GB), DDR5, 5600MHz, C40, Preto, KF556C40BBA-16\r\n\r\nArmazenamento\r\n1 x SSD Kingston NV3, 1TB, M.2 2280, PCIe NVMe, Leitura 6000MB/s, Gravacao 4000MB/s, SNV3S-1000G\r\n\r\nPlaca de Vídeo\r\n1 x Placa de Video MSI GeForce RTX 5070 Ti Inspire 3X OC, 16GB, GDDR7, 256-bit, G507T-16I3C\r\n\r\nGabinete\r\n1 x Gabinete Gamer Cooler Master Sneaker X Red, Mini-Tower, Fonte SFX850W, Water Cooler Flux 360mm, Cabo Riser PCI-e, 1 Fan MF120 Halo, ABK-SXNN-S38L3-R1\r\n\r\nCabo de Vídeo\r\n1 x Cabo HDMI Pichau 1.8m, 5001-1A\r\n\r\nCabo de Força\r\n1 x Cabo de Forca Pichau, 1.5m, 3 Pinos, Preto, PG-PWC-BL01', 17599.99, 'assets/uploads/1764398192_imagem_2025-11-29_033603419.png', 3, 10, '2025-11-29 06:36:32', 0),
(40, 'PC Gamer Pichau Azazel X, Intel i5-14600K, Radeon RX 9060 8GB, 16GB DDR5, SSD M.2 1TB', 'Processador\r\n1 x Processador Intel Core i5-14600K, 14-Core, 20-Threads, 3.5GHz (5.3GHz Turbo), Cache 24MB, LGA1700, BX8071514600K\r\n\r\nCooler\r\n1 x Water Cooler TGT Spartel V2, Rainbow, 240mm, Preto, TGT-SPLV240-BK01\r\n\r\nPlaca Mãe\r\n1 x Placa Mae Gigabyte B760M Aorus Elite, DDR5, Socket LGA 1700, M-ATX, Chipset Intel B760, B760M-AORUS-ELITE\r\n\r\nMemória\r\n1 x Memoria Pichau Hubble, 16GB (1x16GB), DDR5, 5600MHz, C46, Preto, PCH-HBLE16DDR5-5600\r\n\r\nArmazenamento\r\n1 x SSD Pichau Rover Z, 1TB, M.2 2280, PCIe NVMe, Leitura 3100MB/s, Gravacao 1200MB/s, PCH-RVRZ-1TB\r\n\r\nPlaca de Vídeo\r\n1 x Placa de Video XFX Radeon RX 9060 Swift Gaming Edition, 8GB, GDDR6, 128-bit, RX-96SWFT8BC\r\n\r\nFonte\r\n1 x Fonte Cooler Master MWE Gold 650 V3, 650W, ATX 3.1, 80 Plus Gold, Preto, MPE-6502-ACAAG-3BBR\r\n\r\nGabinete\r\n1 x Gabinete Gamer Mancer CV450, RGB, Mini-Tower, Lateral de Vidro, Com 2 Fans, Preto, MCR-CV4502F-BK\r\n\r\nCabo de Vídeo\r\n1 x Cabo HDMI Pichau 1.8m, 5001-1A\r\n\r\nCabo de Força\r\n1 x Cabo de Forca Pichau, 1.5m, 3 Pinos, Preto, PG-PWC-BL01', 6780.93, 'assets/uploads/1764398228_imagem_2025-11-29_033647017.png', 3, 10, '2025-11-29 06:37:08', 0),
(41, 'PC Gamer Pichau Cooler Master, Intel i5-12400F, GeForce RTX 5060 8GB, 16GB DDR5, SSD M.2 1TB', 'Processador\r\n1 x Processador Intel Core i5-12400F, 6-Core, 12-Threads, 2.5GHz (4.4GHz Turbo), Cache 18MB, LGA1700, BX8071512400F\r\n\r\nPlaca Mãe\r\n1 x Placa Mae Gigabyte B760M Aorus Elite, DDR5, Socket LGA 1700, M-ATX, Chipset Intel B760, B760M-AORUS-ELITE\r\n\r\nMemória\r\n1 x Memoria Pichau Hubble, 16GB (1x16GB), DDR5, 5600MHz, C46, Preto, PCH-HBLE16DDR5-5600\r\n\r\nArmazenamento\r\n1 x SSD Kingston NV3, 1TB, M.2 2280, PCIe NVMe, Leitura 6000MB/s, Gravacao 4000MB/s, SNV3S-1000G\r\n\r\nPlaca de Vídeo\r\n1 x Placa de Video Gigabyte GeForce RTX 5060 Windforce OC, 8GB, GDDR7, 128-bit, GV-N5060WF2OC-8GD\r\n\r\nFonte\r\n1 x Fonte Cooler Master MWE Gold 650 V3, 650W, ATX 3.1, 80 Plus Gold, Preto, MPE-6502-ACAAG-3BBR\r\n\r\nGabinete\r\n1 x Gabinete Cooler Master Masterbox TD500 Mesh ARGB Lateral Vidro Temp Preto, MCB-D500D-KGNN-S01\r\n\r\nCabo de Vídeo\r\n1 x Cabo HDMI Pichau 1.8m, 5001-1A\r\n\r\nCabo de Força\r\n1 x Cabo de Forca Pichau, 1.5m, 3 Pinos, Preto, PG-PWC-BL01', 6451.86, 'assets/uploads/1764398264_imagem_2025-11-29_033722333.png', 3, 10, '2025-11-29 06:37:44', 0),
(42, 'PC Gamer Pichau Highflyer, AMD Ryzen 9 7900X, GeForce RTX 5070 Ti 16GB, 32GB DDR5, SSD M.2 2TB', 'Processador\r\n1 x Processador AMD Ryzen 9 7900X, 12-Core, 24-Threads, 4.7GHz (5.6GHz Turbo), Cache 76MB, AM5, 100-100000589WOF\r\n\r\nCooler\r\n1 x Water Cooler Aigo Darkflash Twister DX360 V2, ARGB, 360mm, Preto, DX360V2BK\r\n\r\nPlaca Mãe\r\n1 x Placa Mae Gigabyte X870 Gaming X WiFi7, DDR5, Socket AMD AM5, ATX, Chipset AMD X870, X870-GAMING-X-WIFI7\r\n\r\nMemória\r\n2 x Memoria Aitek Delta NeonPulse, RGB, 16GB (1x16GB), DDR5, 6400MHz, C32, Preto, DELTA-ME6416\r\n\r\nArmazenamento\r\n1 x SSD Kingston NV3, 2TB, M.2 2280, PCIe NVMe, Leitura 6000MB/s, Gravaçao 5000MB/s, SNV3S-2000G\r\n\r\nPlaca de Vídeo\r\n1 x Placa de Video MSI GeForce RTX 5070 Ti Shadow 3X OC, 16GB, GDDR7, 256-bit, G507T-16S3C\r\n\r\nFonte\r\n1 x Fonte Cooler Master MWE Gold 850 V3, 850W, ATX 3.1, 80 Plus Gold, Preto, MPE-8506-ACAG-BBR\r\n\r\nGabinete\r\n1 x Gabinete Gamer Pichau Voyager One, ARGB, Full-Tower, Lateral de Vidro, Com 3 Fans e 2 frontais, Preto, PG-VY1-BK-3F\r\n\r\nCabo de Vídeo\r\n1 x Cabo HDMI Pichau 1.8m, 5001-1A\r\n\r\nCabo de Força\r\n1 x Cabo de Forca Pichau, 1.5m, 3 Pinos, Preto, PG-PWC-BL01', 15768.34, 'assets/uploads/1764398306_imagem_2025-11-29_033803250.png', 3, 10, '2025-11-29 06:38:26', 0);

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `senha` varchar(255) NOT NULL,
  `admin` tinyint(1) DEFAULT 0,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  `endereco` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `usuarios`
--

INSERT INTO `usuarios` (`id`, `nome`, `email`, `senha`, `admin`, `criado_em`, `endereco`) VALUES
(1, 'Admin', 'admin@plugtec.com', '$2y$10$IGBmQCLhqMwTxCmWPhWp6ev/pOkhrRBpIgRdulIZ8vV60aj.5yFV2', 1, '2025-11-28 23:22:38', NULL),
(2, 'Rafael Ferraz', 'asdjksioajd@gmail.com', '$2y$10$mus0D4d8vJJkmz4yDM6dbe3raPCyJ5oABo454nsjodxxtX0TehgFu', 1, '2025-11-28 23:25:23', NULL),
(6, 'Rafael Ferraz', 'carlos@gmail.com', '$2y$10$kj61wZEPcLe8FDhC.Xx6m.9.g/PUlF/LWdHCqdrto3NnLQM2M6pcq', 0, '2025-11-28 23:40:53', NULL);

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `banners`
--
ALTER TABLE `banners`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `cupons`
--
ALTER TABLE `cupons`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo` (`codigo`);

--
-- Índices de tabela `itens_pedido`
--
ALTER TABLE `itens_pedido`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pedido_id` (`pedido_id`),
  ADD KEY `produto_id` (`produto_id`);

--
-- Índices de tabela `mensagens_contato`
--
ALTER TABLE `mensagens_contato`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `pedidos`
--
ALTER TABLE `pedidos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `produtos`
--
ALTER TABLE `produtos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `categoria_id` (`categoria_id`);

--
-- Índices de tabela `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `banners`
--
ALTER TABLE `banners`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `categorias`
--
ALTER TABLE `categorias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `cupons`
--
ALTER TABLE `cupons`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `itens_pedido`
--
ALTER TABLE `itens_pedido`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `mensagens_contato`
--
ALTER TABLE `mensagens_contato`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `pedidos`
--
ALTER TABLE `pedidos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `produtos`
--
ALTER TABLE `produtos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT de tabela `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `itens_pedido`
--
ALTER TABLE `itens_pedido`
  ADD CONSTRAINT `itens_pedido_ibfk_1` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`),
  ADD CONSTRAINT `itens_pedido_ibfk_2` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`);

--
-- Restrições para tabelas `pedidos`
--
ALTER TABLE `pedidos`
  ADD CONSTRAINT `pedidos_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`);

--
-- Restrições para tabelas `produtos`
--
ALTER TABLE `produtos`
  ADD CONSTRAINT `produtos_ibfk_1` FOREIGN KEY (`categoria_id`) REFERENCES `categorias` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
