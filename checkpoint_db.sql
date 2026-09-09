-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 18-10-2025 a las 17:04:46
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `checkpoint_db`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `item_lista`
--

CREATE TABLE `item_lista` (
  `id_item` int(10) UNSIGNED NOT NULL,
  `id_lista` int(10) UNSIGNED NOT NULL,
  `id_juego` int(10) UNSIGNED NOT NULL,
  `fecha_agregado` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `item_lista`
--

INSERT INTO `item_lista` (`id_item`, `id_lista`, `id_juego`, `fecha_agregado`) VALUES
(26, 2, 193, '2025-10-14 15:12:03');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `juego`
--

CREATE TABLE `juego` (
  `id_juego` int(10) UNSIGNED NOT NULL,
  `titulo` varchar(200) NOT NULL,
  `plataforma` varchar(50) DEFAULT NULL,
  `sinopsis` text DEFAULT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `portada_url` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `juego`
--

INSERT INTO `juego` (`id_juego`, `titulo`, `plataforma`, `sinopsis`, `creado_en`, `portada_url`) VALUES
(101, 'The Legend of Zelda: Breath of the Wild', 'Switch', 'The Legend of Zelda: Breath of the Wild es el primer juego de mundo abierto en 3D de la saga Zelda. Link puede viajar a cualquier lugar y equiparse con armas y armaduras que se encuentran por todo el mundo para obtener diversas bonificaciones. A diferencia de muchos juegos de la saga, Breath of the Wild no impone un orden específico para completar misiones o mazmorras.', '2017-03-03 15:37:01', '/checkpoint/assets/covers/the_legend_of_zelda_breath_of_the_wild.jpg'),
(102, 'The Legend of Zelda: Tears of the Kingdom', 'Switch', 'he Legend of Zelda: Tears of the Kingdom es la secuela de The Legend of Zelda: Breath of the Wild. El escenario de la aventura de Link se ha ampliado para incluir los cielos sobre las vastas tierras de Hyrule.', '2023-05-12 14:37:01', '/checkpoint/assets/covers/the_legend_of_zelda_tears_of_the_kingdom.jpg'),
(103, 'Super Mario Odyssey', 'Switch', 'Explora lugares increíbles lejos del Reino Champiñón y únete a Mario y su nuevo aliado Cappy en una enorme aventura trotamundos en 3D. Usa nuevas habilidades increíbles, como el poder de capturar y controlar objetos, animales y enemigos para recolectar Energilunas y así potenciar la aeronave Odyssey y salvar a la Princesa Peach de los planes de boda de Bowser.', '2017-10-27 14:37:01', '/checkpoint/assets/covers/super_mario_odyssey.jpg'),
(104, 'Mario Kart 8 Deluxe', 'Switch', '¡Lánzate a la carretera con la versión definitiva de Mario Kart 8 y juega donde y cuando quieras! Compite con tus amigos o enfréntate a ellos en un modo de batalla renovado en circuitos nuevos y antiguos. Juega localmente en modo multijugador de hasta 4 jugadores a 1080p en el Modo TV. ', '2017-04-28 14:37:01', '/checkpoint/assets/covers/mario_kart_8_deluxe.jpg'),
(105, 'Animal Crossing: New Horizons', 'Switch', 'Escápate a una isla desierta y crea tu propio paraíso explorando, creando y personalizando en Animal Crossing: New Horizons. Tu escapada isleña cuenta con una gran cantidad de recursos naturales que puedes usar para crear de todo, desde herramientas hasta comodidades. Puedes cazar insectos al amanecer, decorar tu paraíso durante todo el día o disfrutar del atardecer en la playa mientras pescas en el océano. La hora del día y la estación coinciden con la vida real, así que cada día en tu isla es una oportunidad para explorar y encontrar nuevas sorpresas durante todo el año.', '2020-03-19 15:37:01', '/checkpoint/assets/covers/animal_crossing_new_horizons.jpg'),
(106, 'Splatoon 3', 'Switch', 'Adéntrate en Splatlands, un desierto abrasador por el sol habitado por Inklings y Octolings curtidos en la batalla. Splatsville, la ciudad del caos, es el corazón cargado de adrenalina de este polvoriento páramo. Incluso en este entorno desolado, la Guerra Territorial reina suprema y las batallas se desatan en nuevos escenarios ubicados en las tierras salvajes circundantes. Nuevos movimientos dinámicos ayudan a estos luchadores a esquivar ataques y cubrir más terreno, junto con una nueva arma con forma de arco para lanzar tinta.', '2022-09-09 14:37:01', '/checkpoint/assets/covers/splatoon_3.jpg'),
(107, 'Metroid Dread', 'Switch', 'Acción y exploración 2D moderna en el planeta ZDR. Únete a la cazarrecompensas intergaláctica Samus Aran en su primera historia de Metroid 2D en 19 años. La historia de Samus continúa tras los eventos de Metroid Fusion, cuando desciende al planeta ZDR para investigar una misteriosa transmisión enviada a la Federación Galáctica. ', '2021-10-07 14:37:01', '/checkpoint/assets/covers/metroid_dread.jpg'),
(108, 'Hollow Knight', 'PC', 'Un metroidvania en 2D con énfasis en el combate cuerpo a cuerpo y la exploración en el que el jugador entra en el otrora próspero y ahora sombrío reino de los insectos de Hallownest, viaja a través de sus diversos distritos, conoce habitantes amistosos, lucha contra los hostiles y descubre la historia del reino mientras mejora sus habilidades de combate y su arsenal de movimientos luchando contra jefes y accediendo a áreas apartadas.', '2017-02-24 15:37:01', '/checkpoint/assets/covers/hollow_knight.jpg'),
(109, 'Stardew Valley', 'PC', '¡Stardew Valley es un RPG campestre con final abierto! Has heredado la antigua granja de tu abuelo en Stardew Valley. Armado con herramientas usadas y unas pocas monedas, te dispones a comenzar una nueva vida. ¿Podrás aprender a vivir de la tierra y convertir estos campos descuidados en un hogar próspero? No será fácil.', '2016-02-26 15:37:01', '/checkpoint/assets/covers/stardew_valley.jpg'),
(110, 'Hades', 'PC', 'Un juego de exploración de mazmorras rogue-lite hack and slash en el que Zagreus, hijo de Hades, el dios griego de los muertos, intenta escapar de su hogar y de su padre opresor luchando contra las almas de los muertos a través de las distintas capas del inframundo en constante cambio, mientras conoce y forja relaciones con sus habitantes.', '2020-09-17 14:37:01', '/checkpoint/assets/covers/hades.jpg'),
(111, 'Celeste', 'PC', 'Ayuda a Madeline a superar sus demonios internos en su viaje a la cima de la Montaña Celeste en este emocionante juego de plataformas de los creadores de TowerFall. Enfréntate a cientos de desafíos diseñados a medida, descubre secretos intrincados y descifra el misterio de la montaña.', '2018-01-25 15:37:01', '/checkpoint/assets/covers/celeste.jpg'),
(112, 'Dead Cells', 'PC', 'Dead Cells es un juego de plataformas y acción rogue-lite inspirado en metroidvania. Explorarás un castillo extenso y en constante cambio... suponiendo que consigas abrirte paso entre sus guardianes en un combate 2D estilo souls-lite. Sin puntos de control. Mata, muere, aprende, repite.', '2018-08-06 14:37:01', '/checkpoint/assets/covers/dead_cells.jpg'),
(113, 'Ori and the Blind Forest', 'PC', 'El bosque de Nibel se está muriendo. Tras una poderosa tormenta que desencadena una serie de eventos devastadores, un héroe improbable deberá emprender una aventura para encontrar su coraje y enfrentarse a un oscuro enemigo para salvar su hogar. Ori and the Blind Forest explora una historia profundamente emotiva sobre el amor, el sacrificio y la esperanza que todos llevamos dentro.', '2015-03-11 15:37:01', '/checkpoint/assets/covers/ori_and_the_blind_forest.jpg'),
(114, 'Ori and the Will of the Wisps', 'PC', 'El pequeño espíritu Ori no es ajeno al peligro, pero cuando un vuelo fatídico pone en peligro al búho Ku, se necesitará algo más que valentía para reunir a una familia, sanar una tierra devastada y descubrir el verdadero destino de Ori. ', '2020-03-10 15:37:01', '/checkpoint/assets/covers/ori_and_the_will_of_the_wisps.jpg'),
(115, 'Undertale', 'PC', 'Un niño pequeño cae en el Subsuelo, donde monstruos, desterrados hace tiempo por los humanos, cazan a todo humano que encuentran. El jugador controla al niño mientras intenta regresar a la Superficie a través de entornos hostiles, mientras se involucra en un sistema de combate por turnos con puzles, elementos de bullet hell y otras mecánicas de juego poco convencionales.', '2015-09-15 14:37:01', '/checkpoint/assets/covers/undertale.jpg'),
(116, 'Cuphead', 'PC', 'Cuphead es un clásico juego de acción de correr y disparar, centrado en las batallas contra jefes. Inspirado en los dibujos animados de los años 30, los gráficos y el audio se crearon minuciosamente con las mismas técnicas de la época: animación tradicional (¡dibujada y entintada a mano!), fondos de acuarela y grabaciones originales de jazz. Juega como Cuphead o Mugman (en modo individual o cooperativo) y explora mundos insólitos, consigue nuevas armas, aprende poderosos supermovimientos y descubre secretos ocultos. Cuphead es pura acción, todo el tiempo.', '2017-09-29 14:37:01', '/checkpoint/assets/covers/cuphead.jpg'),
(117, 'Minecraft', 'PC', 'Construcción y supervivencia creativa en mundos de bloques.', '2016-12-19 15:37:01', '/checkpoint/assets/covers/minecraft.jpg'),
(118, 'The Witcher 3: Wild Hunt', 'PC', 'The Witcher 3: Wild Hunt es un juego de rol de acción de mundo abierto. Ambientado en un mundo de fantasía oscura, el juego sigue a Geralt de Rivia, un cazador de monstruos que busca a su hija adoptiva, Ciri, mientras lidia con conflictos políticos y amenazas sobrenaturales. La jugabilidad incluye exploración, combate, progresión de personajes y narrativas ramificadas que se configuran según las decisiones del jugador. Ampliamente aclamado por su guion, la creación de su mundo y su profundidad, se considera uno de los juegos de rol más influyentes de su generación.', '2015-05-19 14:37:01', '/checkpoint/assets/covers/the_witcher_3_wild_hunt.jpg'),
(119, 'Cyberpunk 2077', 'PC', 'Cyberpunk 2077 es un juego de acción y aventuras de mundo abierto ambientado en Night City, una extensa metrópolis dominada por el poder, el glamour y la modificación corporal. Los jugadores asumen el papel de V, un mercenario forajido en busca de un implante único que contiene la clave de la inmortalidad. El juego permite una amplia personalización del ciberware, las habilidades y el estilo de juego. Las decisiones que tomes a lo largo del viaje influirán tanto en la narrativa como en el mundo.', '2022-12-10 15:37:01', '/checkpoint/assets/covers/cyberpunk_2077.jpg'),
(120, 'Elden Ring', 'PC', 'Elden Ring es un RPG de acción desarrollado por FromSoftware y publicado por Bandai Namco Entertainment, lanzado en febrero de 2022. Dirigido por Hidetaka Miyazaki, con la colaboración del novelista George RR Martin en la creación del mundo, el juego presenta un extenso mundo abierto llamado Lands Between. Los jugadores asumen el papel de un personaje personalizable conocido como el Deslucido, que debe explorar este mundo, luchar contra formidables enemigos y buscar restaurar el Anillo de Elden para convertirse en el Señor de Elden.', '2022-02-25 15:37:01', '/checkpoint/assets/covers/elden_ring.jpg'),
(121, 'Dark Souls III', 'PC', 'Dark Souls III es un juego de rol de acción desarrollado por FromSoftware y publicado por Bandai Namco Entertainment. Lanzado en marzo de 2016, es la cuarta entrega de la serie Souls y la última de la trilogía Dark Souls. Ambientado en el reino en decadencia de Lothric, los jugadores asumen el papel del \"Ceniciento\", un guerrero no muerto cuya misión es reavivar la Primera Llama para evitar que el mundo caiga en la oscuridad.', '2016-03-24 15:37:01', '/checkpoint/assets/covers/dark_souls_iii.jpg'),
(122, 'Bloodborne', 'PS4', 'Un juego de rol de acción en el que el jugador encarna a un cazador que, después de ser transfundido con la misteriosa sangre local de la ciudad de Yharnam, se embarca en una \"noche de la caza\", una noche extendida en la que los cazadores pueden entrar y salir del sueño y la realidad para reducir el brote de bestias abominables que plagan la tierra y, para los cazadores más resistentes y perspicaces, descubrir las respuestas a los muchos misterios de la caza.', '2015-03-24 15:37:01', '/checkpoint/assets/covers/bloodborne.jpg'),
(123, 'God of War', 'PS4', 'God of War es la secuela de God of War III, así como una continuación de la cronología canónica de God of War. A diferencia de las entregas anteriores, este juego se centra en la mitología nórdica y sigue a un Kratos más maduro y experimentado, y a su hijo Atreus, en los años transcurridos desde el tercer juego. Es en este mundo duro e implacable donde deberá luchar para sobrevivir... y enseñar a su hijo a hacer lo mismo.', '2018-04-20 14:37:01', '/checkpoint/assets/covers/god_of_war_2018.jpg'),
(124, 'God of War Ragnarök', 'PS5', 'God of War: Ragnarök es la novena entrega de la saga God of War y la secuela de God of War de 2018. Siguiendo la temática de la mitología nórdica, el juego se ambienta en la antigua Noruega y presenta a Kratos, el antiguo dios griego de la guerra, y a su joven hijo Atreus. El juego dio inicio a los eventos de Ragnarök, donde Kratos y Atreus deben viajar a cada uno de los Nueve Reinos en busca de respuestas mientras se preparan para la batalla profetizada que acabará con el mundo.', '2022-11-09 15:37:01', '/checkpoint/assets/covers/god_of_war_ragnarok.jpg'),
(125, 'Horizon Zero Dawn', 'PS4', 'Bienvenido a un mundo vibrante, repleto de la belleza de la naturaleza, pero habitado por máquinas asombrosas y altamente avanzadas. Como Aloy, una joven cazadora de máquinas, deberás desentrañar los misterios de este mundo y encontrar tu propio destino.', '2017-02-28 15:37:01', '/checkpoint/assets/covers/horizon_zero_dawn.jpg'),
(126, 'Horizon Forbidden West', 'PS5', 'Horizon Forbidden West continúa la historia de Aloy mientras se desplaza hacia el oeste, a una América del futuro lejano, para enfrentarse a una frontera majestuosa pero peligrosa, donde se enfrentará a máquinas impresionantes y a nuevas y misteriosas amenazas.', '2022-02-18 15:37:01', '/checkpoint/assets/covers/horizon_forbidden_west.jpg'),
(127, 'Marvel\'s Spider-Man', 'PS4', 'Protagonizado por el superhéroe más icónico del mundo, Spider-Man presenta las habilidades acrobáticas, la improvisación y el lanzamiento de telarañas que caracterizan al trepamuros, además de incorporar elementos nunca antes vistos en un juego de Spider-Man. Desde desplazarse con parkour y aprovechar el entorno, hasta nuevos combates y escenarios de gran éxito, es un Spider-Man como ningún otro que hayas jugado antes.', '2017-09-07 14:37:01', '/checkpoint/assets/covers/marvels_spider_man.jpg'),
(128, 'Marvel\'s Spider-Man: Miles Morales', 'PS5', 'La última aventura del universo Spider-Man se basará en \"Marvel\'s Spider-Man\" y la ampliará con una historia completamente nueva. Los jugadores vivirán el ascenso de Miles Morales mientras domina nuevos poderes para convertirse en su propio Spider-Man.', '2020-11-12 15:37:01', '/checkpoint/assets/covers/marvels_spider_man_miles_morales.jpg'),
(129, 'Ghost of Tsushima', 'PS4', 'Acción y sigilo en Japón feudal; combate con katana y exploración vibrante. Descubre las maravillas ocultas de Tsushima en esta aventura de acción en mundo abierto. Forja un nuevo camino y libra una guerra poco convencional por la libertad de Tsushima.', '2020-07-17 14:37:01', '/checkpoint/assets/covers/ghost_of_tsushima.jpg'),
(130, 'Red Dead Redemption 2', 'PC', 'Sinopsis pendiente.', '2025-10-12 14:37:01', '/checkpoint/assets/covers/red_dead_redemption_2.jpg'),
(131, 'Grand Theft Auto V', 'PC', 'Una nueva generación de Grand Theft Auto V que presenta una variedad de mejoras técnicas, mejoras visuales y mejoras de rendimiento para aprovechar al máximo el hardware más reciente, haciendo que el juego sea más hermoso y con mayor capacidad de respuesta que nunca.', '2022-04-12 14:37:01', '/checkpoint/assets/covers/grand_theft_auto_v.jpg'),
(132, 'Resident Evil 2', 'PC', 'Resident Evil 2 es un remake de Resident Evil 2 de 1998. El juego no se desarrolló con la intención de mejorar el original, sino de reinventar la historia original con mapas, personajes y elementos narrativos rediseñados. La mecánica de juego es más similar a la de Resident Evil 7: Biohazard, aunque con el uso de una cámara sobre el hombro.', '2019-01-25 15:37:01', '/checkpoint/assets/covers/resident_evil_2_2019.jpg'),
(133, 'Resident Evil 4', 'PC', 'Resident Evil 4 es un remake del Resident Evil 4 original de 2005, reimaginado para 2023 para ofrecer un survival horror de vanguardia. Resident Evil 4 conserva la esencia del juego original, a la vez que presenta una jugabilidad modernizada, una historia renovada y gráficos vívidamente detallados que lo convierten en el juego de survival horror más reciente donde la vida y la muerte, el terror y la catarsis se entrecruzan.', '2025-03-24 15:37:01', '/checkpoint/assets/covers/resident_evil_4_2023.jpg'),
(134, 'Monster Hunter: World', 'PC', '¡Bienvenido a un nuevo mundo! Ponte en la piel de un cazador y aniquila monstruos feroces en un ecosistema lleno de vida, donde podrás usar el paisaje y sus diversos habitantes para dominar el juego. Caza solo o en modo cooperativo con hasta tres jugadores más, y usa los materiales que recoges de los enemigos caídos para crear nuevo equipo y enfrentarte a bestias aún más grandes y temibles.', '2018-01-26 15:37:01', '/checkpoint/assets/covers/monster_hunter_world.jpg'),
(135, 'Monster Hunter Rise', 'Switch', '¡Acepta el desafío y únete a la caza! En Monster Hunter Rise, la última entrega de la galardonada y exitosa serie Monster Hunter, te convertirás en cazador, explorarás nuevos mapas y usarás diversas armas para derrotar a temibles monstruos en una historia completamente nueva.', '2021-03-26 15:37:01', '/checkpoint/assets/covers/monster_hunter_rise.jpg'),
(136, 'Sekiro: Shadows Die Twice', 'PC', 'Sekiro: Shadows Die Twice es un juego de acción y aventuras ambientado en un Japón reimaginado de finales del siglo XVI, la era Sengoku. Los jugadores controlan a Wolf, un shinobi cuya misión es rescatar a su señor secuestrado y vengarse de sus enemigos. El juego se centra en el combate preciso con espada, el sigilo y la movilidad, reemplazando los elementos tradicionales de los RPG con un sistema de duelo basado en la postura.', '2019-03-22 15:37:01', '/checkpoint/assets/covers/sekiro_shadows_die_twice.jpg'),
(137, 'NieR: Automata', 'PC', 'NieR: Automata cuenta la historia de los androides 2B, 9S y A2 y su batalla para recuperar la distopía controlada por máquinas invadida por poderosas máquinas.', '2017-02-23 15:37:01', '/checkpoint/assets/covers/nier_automata.jpg'),
(139, 'Final Fantasy VII Remake', 'PS5', 'Final Fantasy VII Remake, una espectacular reinvención de uno de los juegos más visionarios de la historia, reconstruye y amplía el legendario RPG para la actualidad. El primer juego de este proyecto se ambienta en la ecléctica ciudad de Midgar y ofrece una experiencia de juego completamente independiente.', '2020-04-10 14:37:01', '/checkpoint/assets/covers/final_fantasy_vii_remake.jpg'),
(140, 'Final Fantasy XVI', 'PS5', 'Final Fantasy XVI es el primer RPG de acción completo de la saga principal de Final Fantasy. Clive Rosfield tiene la misión de liberar a la humanidad de su destino y debe usar los poderes eikónicos a su disposición para superar todos los obstáculos que sus enemigos le pongan por delante.', '2023-06-22 14:37:01', '/checkpoint/assets/covers/final_fantasy_xvi.jpg'),
(141, 'Street Fighter 6', 'PC', 'La evolución de los juegos de lucha comienza con nuestro tradicional Campo de Lucha, y luego revolucionamos el género con Gira Mundial y Centro de Batalla, ofreciendo un total de tres modos donde todos pueden jugar a su gusto. Nadie empieza siendo campeón. Se llega a él paso a paso, golpe a golpe. Acepta el desafío y lleva tu juego al siguiente nivel.', '2023-06-02 14:37:01', '/checkpoint/assets/covers/street_fighter_6.jpg'),
(142, 'Tekken 7', 'PC', 'Vive la épica conclusión del clan Mishima y descubre las razones de cada paso de su incesante lucha. Con Unreal Engine 4, Tekken 7 ofrece impresionantes batallas cinemáticas con una narrativa narrativa y duelos intensos que podrás disfrutar con amigos y rivales gracias a sus innovadoras mecánicas de combate.', '2015-02-18 15:37:01', '/checkpoint/assets/covers/tekken_7.jpg'),
(143, 'Assassin\'s Creed Valhalla', 'PC', 'En Assassin\'s Creed Valhalla, conviértete en Eivor, un legendario pirata vikingo en busca de la gloria. Explora un dinámico y hermoso mundo abierto ambientado en el brutal contexto de la Edad Oscura de Inglaterra. Asalta a tus enemigos, expande tu asentamiento y forja tu poder político en la búsqueda de un lugar entre los dioses del Valhalla.', '2020-11-10 15:37:01', '/checkpoint/assets/covers/assassins_creed_valhalla.jpg'),
(144, 'Apex Legends', 'PC', 'Battle royale y héroes con habilidades únicas. Escuadrones, movimiento ágil y juego gratuito en vivo.', '2019-02-04 15:37:01', '/checkpoint/assets/covers/apex_legends.jpg'),
(145, 'Overwatch 2', 'PC', 'Shooter heroico por equipos en vivo, con roles y habilidades.', '2023-08-10 14:37:01', '/checkpoint/assets/covers/overwatch_2.jpg'),
(146, 'Rocket League', 'PC', 'Coches y fútbol: arcade competitivo con física adictiva.', '2015-07-06 14:37:01', '/checkpoint/assets/covers/rocket_league.jpg'),
(147, 'Fortnite', 'PC', 'Fortnite es un juego en línea completamente gratuito en el que tú y tus amigos luchan para ser el último en pie en Battle Royale, unen fuerzas para crear tus propios juegos creativos o disfrutan de un espectáculo en vivo en Party Royale.', '2020-01-29 15:37:01', '/checkpoint/assets/covers/fortnite.jpg'),
(148, 'Portal 2', 'PC', 'Secuela del aclamado Portal (2007), Portal 2 enfrenta a la protagonista del juego original, Chell, y a su nuevo amigo robot, Wheatley, a nuevos rompecabezas concebidos por GLaDOS, una IA cuyo único propósito es probar la mecánica de la Pistola Portal y vengarse de Chell por los sucesos de Portal. Tras varias interacciones y revelaciones, Chell intenta escapar de Aperture Science Labs una vez más.', '2011-04-18 14:37:01', '/checkpoint/assets/covers/portal_2.jpg'),
(149, 'Half-Life 2', 'PC', '1998. HALF-LIFE revolucionó la industria de los videojuegos con su combinación de acción trepidante y una narrativa continua e inmersiva. AHORA. Al retomar el suspenso, el desafío y la intensidad del original, y añadir un realismo y una capacidad de respuesta sorprendentes, Half-Life 2 abre las puertas a un mundo donde la presencia del jugador afecta todo lo que le rodea, desde el entorno físico hasta el comportamiento e incluso las emociones de amigos y enemigos.', '2004-11-16 15:37:01', '/checkpoint/assets/covers/half_life_2.jpg'),
(150, 'The Elder Scrolls V: Skyrim', 'Nintendo Switch', 'Los dragones, perdidos hace mucho tiempo en los pasajes de The Elder Scrolls, han regresado y el futuro de Skyrim pende de un hilo. Como Dragonborn, el héroe profetizado nacido con el poder de La Voz, eres el único que puede enfrentarse a ellos.', '2017-11-17 15:37:01', '/checkpoint/assets/covers/the_elder_scrolls_v_skyrim.jpg'),
(160, 'Demon\'s Souls (2020)', NULL, 'Completamente reconstruido desde cero y mejorado con maestría, Demon\'s Souls es un remake del juego de 2009 que presenta los horrores de una oscura tierra de fantasía y niebla a una nueva generación de jugadores. Quienes ya se han enfrentado a sus pruebas y tribulaciones pueden volver a desafiar la oscuridad con una calidad visual impresionante y un rendimiento increíble.', '2020-11-12 15:42:08', '/checkpoint/assets/covers/demons_souls_2020.jpg'),
(161, 'Astro\'s Playroom', NULL, 'Astro y su equipo te guían en una mágica introducción a PS5 en este divertido juego de plataformas preinstalado en PS5. Explora cuatro mundos, cada uno basado en componentes de la consola PS5. Cada área presenta una jugabilidad innovadora que aprovecha las nuevas funciones del mando inalámbrico DualSense de PS5.', '2020-11-12 15:42:08', '/checkpoint/assets/covers/astros_playroom.jpg'),
(162, 'The Last of Us', NULL, 'The Last of Us es un juego de acción y aventuras en tercera persona que combina exploración, sigilo y combate. Los jugadores se enfrentan tanto a criaturas infectadas como a enemigos humanos hostiles mientras avanzan por diversos entornos. El juego incluye una campaña narrativa para un jugador y un modo multijugador competitivo en línea llamado Facciones. Se incluye la posibilidad de conseguir trofeos y el contenido descargable adicional está disponible por separado.', '2013-06-14 14:42:08', '/checkpoint/assets/covers/the_last_of_us.jpg'),
(166, 'Final Fantasy VII', NULL, 'Además de las mejoras en la resolución gráfica con respecto a la versión anterior, este relanzamiento de la versión para PC de Final Fantasy VII también incluyó guardado en la nube, logros desbloqueables y una función de mejora de personaje. Las versiones de consola de Final Fantasy VII se basan en el relanzamiento para PC, con algunas pequeñas mejoras gráficas.\r\n\r\n', '2012-08-14 14:42:08', '/checkpoint/assets/covers/final_fantasy_vii.jpg'),
(169, 'God of War: Chains of Olympus', NULL, 'Kratos debuta en una plataforma de juegos portátil en la tercera entrega de la saga God of War. Chains of Olympus funciona como una precuela, desarrollando su narrativa una década antes de los eventos del God of War original. Si bien conserva la dinámica de juego de sus predecesores, sutiles modificaciones mejoran la experiencia general. Kratos se embarca en un viaje a través de varios niveles, participando en combates implacables contra enemigos y formidables jefes, resolviendo puzles manipulando cajas y participando en eventos de tiempo rápido.', '2008-03-04 18:13:42', '/checkpoint/assets/covers/god_of_war_chains_of_olympus.jpg'),
(173, 'Fable', NULL, 'En Fable, cada acción de los jugadores determina las habilidades, la apariencia y la moralidad de sus personajes. Se crean historias de vida desde la infancia, pasando por la edad adulta y hasta la vejez. Los jugadores pueden elegir el camino de la rectitud o dedicar la vida de sus personajes al mal, observando cómo se transforman en reflejos de sus acciones y decisiones', '2004-09-14 14:42:08', '/checkpoint/assets/covers/fable.jpg'),
(174, 'Red Dead Redemption', NULL, 'Western de Rockstar con narrativa poderosa y mundo vivo.', '2023-08-17 14:42:08', '/checkpoint/assets/covers/red_dead_redemption.jpg'),
(178, 'Wii Sports', NULL, 'Juega como un profesional o arrasa... Vive el tenis, el béisbol, el golf, los bolos y el boxeo como nunca antes. Gracias al mando de Wii, cada deporte te resultará familiar y fácil de jugar. Y, cuando te sientas listo, reta a tus amigos y familiares: ¡todos disfrutarán de la mejor diversión de Wii Sports!', '2006-11-19 15:42:08', '/checkpoint/assets/covers/wii_sports.jpg'),
(183, 'Pokémon Edición Oro', NULL, 'Pokémon Edición Oro y Pokémon Edición Plata   son remakes de la IV Generación de los juegos de la II Generación, Pokémon Oro y Plata. Al igual que Pokémon Rojo Fuego y Verde Hoja revisitaron la historia de Kanto de la I Generación, Pokémon Oro HeartGold y Plata SoulSilver recuentan la historia de Johto, con Pueblo Ladrido Nuevo como ciudad inicial del jugador. Si bien los juegos incluyen varias expansiones en zonas clave, la trama general sigue la misma dirección que los juegos Oro y Plata originales.', '2009-09-12 14:42:08', '/checkpoint/assets/covers/pokemon_heartgold.jpg'),
(185, 'The Legend of Zelda: The Minish Cap', NULL, 'The Legend of Zelda: The Minish Cap es un juego de acción y aventuras con vista cenital que narra los orígenes del malvado Vaati de Four Swords. Como la mayoría de los títulos de la serie, The Minish Cap presenta la tierra completamente explorable de Hyrule, aunque puede verse desde la perspectiva de un humano o de un Minish, una raza de seres diminutos con una forma alternativa en la que Link puede transformarse.', '2004-11-04 15:42:08', '/checkpoint/assets/covers/the_legend_of_zelda_The_Minish_Cap.jpg'),
(186, 'Pokémon X', NULL, 'Una nueva aventura de Pokémon en 3D repleta de Pokémon nunca antes vistos se lanzará en todo el mundo en octubre de 2013. Pokémon X y Pokémon Y presentarán una nueva generación de Pokémon y presentarán a los jugadores una nueva y emocionante aventura en un impresionante mundo en 3D.', '2013-10-12 14:42:08', '/checkpoint/assets/covers/pokemon_x.jpg'),
(188, 'Pokémon Rojo Fuego', NULL, 'Pokémon Rojo Fuego y Pokémon Verde Hoja son dos juegos de la serie principal de la Tercera Generación ambientados en la región de Kanto.', '2004-01-24 15:42:08', '/checkpoint/assets/covers/pokemon_red.jpg'),
(191, 'Pokémon Esmeralda', NULL, 'Entrega de GBA con Frente Batalla y crianza profunda.Pokémon Edición Esmeralda es un juego hermano de Pokémon Rubí y Zafiro. Edición Esmeralda dotó a la historia principal de mayor profundidad y duración, además de realizar pequeños cambios estéticos en el mundo y añadir animaciones únicas para cada Pokémon.', '2004-09-16 14:42:08', '/checkpoint/assets/covers/pokemon_emerald.jpg'),
(193, 'Alto\'s Odyssey', '', 'Alto\'s Odyssey es una aventura interminable de sandboarding ambientada en un paisaje desértico en constante evolución. El juego cuenta con elementos distintivos de la serie Alto, como el movimiento fluido basado en la física, el terreno generado proceduralmente y los efectos dinámicos de iluminación y clima. Los jugadores se elevarán sobre dunas azotadas por el viento, atravesarán emocionantes cañones y explorarán ciudades-templo ocultas durante mucho tiempo en un lugar fantástico, lejos del pueblo natal de Alto.', '2018-02-21 15:42:08', '/checkpoint/assets/covers/altos_odyssey.jpg'),
(195, 'Tiny Bookshop', NULL, 'Deja todo atrás y monta una librería diminuta junto al mar en este simulador narrativo con atmósfera tranquila. Gestiona tu puesto, recorre ubicaciones pintorescas y vive historias con los personajes de Bookstonbury.', '2025-10-15 16:04:45', '/checkpoint/assets/covers/tiny_bookshop.jpg'),
(196, 'Hollow Knight: Silksong', NULL, 'Secuela épica de Hollow Knight. Como Hornet, viaja a nuevas tierras, descubre poderes, enfrenta hordas de enemigos y desvela secretos antiguos en una aventura de acción y plataformas.', '2025-10-15 16:35:57', '/checkpoint/assets/covers/hollow_knight_silksong.jpg'),
(197, 'The Last of Us Part II', NULL, 'Secuela de acción y aventura ambientada cinco años después de The Last of Us. Acompaña a Ellie y Abby en un viaje de venganza y redención por escenarios post-apocalípticos, con sigilo, combate visceral y una narrativa intensa.', '2020-06-19 16:45:06', '/checkpoint/assets/covers/the_last_of_us_part_ii.jpg'),
(198, 'Marvel\'s Spider-Man 2', NULL, 'Marvel\'s Spider-Man 2 es un juego de acción y aventuras desarrollado por Insomniac Games y publicado por Sony Interactive Entertainment. El juego presenta nuevos villanos, como Kraven el Cazador y Venom, a la vez que amplía el mundo abierto con elementos más detallados e interactivos.', '2023-10-20 16:51:27', '/checkpoint/assets/covers/marvels_spider_man_2.jpg'),
(199, 'Harry Potter y la Piedra Filosofal', NULL, 'Harry Potter y la Piedra Filosofal es el primer videojuego de Harry Potter para PlayStation y uno de varios juegos basados ​​en el libro y la película. Esta versión es una aventura de acción tridimensional en la que Harry debe completar una serie de desafíos para aprobar su primer año de estudios en el Colegio Hogwarts de Magia y Hechicería. Completar las tareas con éxito suele otorgar puntos para la casa de Harry, Gryffindor, y fallar en algunas resta puntos, por lo que la carrera por la Copa de las Casas puede mantenerse abierta hasta el final.', '2001-11-16 18:32:16', '/checkpoint/assets/covers/harry_potter_and_the_philosophers_stone.jpg'),
(200, 'Harry Potter y la Cámara Secreta', NULL, 'Explora Hogwarts en el segundo año: nuevas asignaturas, criaturas y el misterio de la Cámara Secreta. ', '2002-11-15 18:32:16', '/checkpoint/assets/covers/harry_potter_and_the_chamber_of_secrets.jpg'),
(201, 'Harry Potter y el Prisionero de Azkaban', NULL, 'Tercer curso con Harry, Ron y Hermione jugables; defiende el castillo de dementores y descubre la verdad sobre Sirius Black. con Hogwarts como un mundo abierto que puedes explorar a tu antojo entre los niveles necesarios para avanzar en la historia. El gran cambio esta vez es que Ron y Hermione han pasado a ser jugables, lo que te permite jugar con los tres miembros del trío. Cada uno tiene habilidades diferentes y, según la plataforma, puedes decidir cuándo cambiar de personaje. ', '2004-05-29 17:32:16', '/checkpoint/assets/covers/harry_potter_and_the_prisoner_of_azkaban.jpg'),
(202, 'Harry Potter y el cáliz de fuego', NULL, 'Harry Potter y el Cáliz de Fuego es el cuarto título de la franquicia Harry Potter. Ofrece una experiencia de juego única con elementos inéditos en ningún otro juego de la franquicia, como una cámara en un entorno 3D que no es controlado por el jugador y un sistema que permite volver a jugar niveles anteriores a voluntad. Gracias a la mayor calidad gráfica en comparación con videojuegos anteriores de Harry Potter, los personajes se asemejan más a sus homólogos cinematográficos. También fue el primer juego de Harry Potter en incluir un modo multijugador.', '2005-11-08 18:32:16', '/checkpoint/assets/covers/harry_potter_and_the_goblet_of_fire.jpg'),
(203, 'Harry Potter y la Orden del Fénix', NULL, 'Harry Potter y la Orden del Fénix es la quinta entrega de la popular saga Harry Potter. Los jugadores controlan a Harry Potter en esta aventura en 3D mientras se enfrenta a los peligros de su quinto año en Hogwarts, evitando a la malvada profesora Dolores Umbridge, formando el Ejército de Dumbledore y enfrentándose al mismísimo Voldemort mientras la profecía continúa cumpliéndose. Los jugadores recorrerán el castillo de Hogwarts y sus alrededores, aprendiendo hechizos de quinto año, resolviendo múltiples acertijos, evitando trampas e incluso tendrán la oportunidad de jugar como los hermanos Weasley, Sirius Black y el propio Dumbledore.', '2007-06-25 17:32:16', '/checkpoint/assets/covers/harry_potter_and_the_order_of_the_phoenix.jpg'),
(204, 'Harry Potter y el Misterio del Príncipe', NULL, 'Harry Potter y el Príncipe Mestizo ofrece la exploración de Hogwarts y el lanzamiento de hechizos sobre objetos del colegio, al igual que su predecesor. El juego también incluye partidas multijugador, clases, diferentes horarios, quidditch, duelos de magos y preparación de pociones. El Mapa del Merodeador está incluido, y al avanzar se abren otras partes del colegio. Harry también puede llamar a Nick Casi Decapitado para que le muestre el colegio. ', '2009-06-30 17:32:16', '/checkpoint/assets/covers/harry_potter_and_the_half_blood_prince.jpg'),
(205, 'Harry Potter: Quidditch World Cup', NULL, 'Vive la Copa del Mundo de Quidditch con las selecciones nacionales y equipos de Hogwarts.', '2003-10-28 18:32:16', '/checkpoint/assets/covers/harry_potter_quidditch_world_cup.jpg'),
(206, 'Harry Potter y las Reliquias de la Muerte - Parte 1', NULL, 'Harry Potter y las Reliquias de la Muerte: Parte 1 es una adaptación de la película homónima. El jugador asume el papel de Harry Potter en su búsqueda de los Horrocruxes, la fuente de la inmortalidad del villano. La jugabilidad es similar a la de Harry Potter y el Cáliz de Fuego, ya que se trata de un videojuego de acción, no de preparar pociones, jugar al quidditch o explorar Hogwarts. No hay una versión RPG del juego, a diferencia de títulos anteriores.', '2010-11-16 18:32:16', '/checkpoint/assets/covers/harry_potter_and_the_deathly_hallows_part_1.jpg'),
(207, 'Harry Potter y las Reliquias de la Muerte - Parte 2', NULL, 'Batalla final en Hogwarts contra Voldemort y sus mortífagos en el cierre de la saga.', '2011-07-12 17:32:16', '/checkpoint/assets/covers/harry_potter_and_the_deathly_hallows_part_2.jpg'),
(208, 'Hades II', NULL, 'Secuela del aclamado roguelike. Desciende más allá del Inframundo como Melinoë, domina nuevas artes de hechicería, enfréntate al Titán del Tiempo y forja vínculos con dioses y héroes.', '2025-09-25 17:48:21', '/checkpoint/assets/covers/hades_2.jpg'),
(212, 'Animal Crossing', NULL, 'Debut internacional en GameCube: vida pausada, coleccionismo, vecinos carismáticos y eventos en tiempo real. Los jugadores comienzan el juego proponiéndose vivir solos en un colorido pueblo, donde les espera una oferta aparentemente infinita de cosas que hacer y personajes que conocer.', '2002-09-16 14:53:48', '/checkpoint/assets/covers/animal_crossing_gamecube.jpg'),
(213, 'Animal Crossing: Wild World', NULL, 'La experiencia se vuelve portátil y siempre contigo. El pueblo cabe en tu bolsillo, con juego en línea, chat táctil y un sistema de personalización mucho más profundo. Las estaciones y la meteorología cambian el ánimo del pueblo, y tus vecinos comentan tus hábitos cuando vuelves tras un tiempo fuera.', '2005-11-23 15:53:48', '/checkpoint/assets/covers/animal_crossing_wild_world.jpg'),
(214, 'Animal Crossing: City Folk', NULL, 'Expande la vida campestre con la gran “ciudad”: teatro de emociones, subastas, peluquería y tiendas exclusivas. Soporta Wii Speak para charlar con amigos y eventos globales sincronizados por internet. Mantiene la esencia tranquila de la saga, ahora en pantalla grande y con familia/amigos en el salón.', '2008-11-16 15:53:48', '/checkpoint/assets/covers/animal_crossing_city_folk.jpg'),
(215, 'Animal Crossing: New Leaf', NULL, 'Por primera vez eres el/la alcalde/sa: diseña proyectos públicos, regula ordenanzas del pueblo y personaliza exteriores. El museo, las tiendas y el barrio comercial crecen contigo, mientras la isla tropical y los torneos de pesca/bichos añaden objetivos a corto plazo. Su actualización Welcome amiibo amplió todavía más el catálogo y la interacción con tarjetas y figuras.', '2012-11-08 15:53:48', '/checkpoint/assets/covers/animal_crossing_new_leaf.jpg'),
(216, 'Animal Crossing: Happy Home Designer', NULL, 'Spin-off centrado en el diseño: escuchas los deseos de cada vecino y creas viviendas y espacios públicos a medida. Desbloqueas catálogos, estilos y técnicas de decoración avanzadas, con libertad total para experimentar. Ideal para quienes disfrutan el aspecto creativo de la saga.', '2015-07-30 14:53:48', '/checkpoint/assets/covers/animal_crossing_happy_home_designer.jpg'),
(217, 'Animal Crossing: Amiibo Festival', NULL, 'Un party game de tablero con ritmo pausado y enfoque familiar. Usa figuras y cartas amiibo para activar eventos, minijuegos y colecciones, celebrando personajes y músicas de la franquicia. Perfecto para sesiones en grupo, aunque menos profundo que las entregas principales.', '2015-11-12 15:53:48', '/checkpoint/assets/covers/animal_crossing_amiibo_festival.jpg'),
(218, 'Animal Crossing: Pocket Camp', NULL, 'Llevas un campamento en el móvil: fabricas muebles, cumples encargos diarios y organizas áreas temáticas para atraer a tus favoritos. Eventos temporales muy frecuentes y colaboraciones especiales mantienen vivo el juego. Ideal para partidas cortas y una dosis de AC en cualquier momento.', '2017-10-25 14:53:48', '/checkpoint/assets/covers/animal_crossing_pocket_camp.jpg'),
(220, 'Kingdom Hearts', 'PS2', 'Kingdom Hearts es un juego de rol de acción desarrollado y publicado por Squaresoft para PlayStation 2. Es el resultado de la colaboración entre Square y The Walt Disney Company. El juego combina personajes y escenarios de las películas animadas de Disney con los de la serie Final Fantasy, desarrollada por Square. Sora empuña la Llave Espada junto a Donald y Goofy para viajar por mundos Disney, cerrar las puertas de los sincorazón y buscar a sus amigos.', '2002-03-28 16:21:51', '/checkpoint/assets/covers/kingdom_hearts.jpg'),
(221, 'Kingdom Hearts: Chain of Memories', NULL, 'Kingdom Hearts: Chain of Memories es el segundo juego de la saga Kingdom Hearts. Es una secuela directa de Kingdom Hearts y es exclusivo para Game Boy Advance. Fue publicado por Square Enix y desarrollado por Jupiter, y se lanzó en 2004. Cronológicamente, es el tercer juego de la saga tras Kingdom Hearts Birth by Sleep y Kingdom Hearts, y se ambienta durante Kingdom Hearts 358/2 Days.', '2004-11-11 16:21:51', '/checkpoint/assets/covers/kingdom_hearts_chain_of_memories.jpg'),
(223, 'Kingdom Hearts II', NULL, 'Kingdom Hearts II es un juego de rol de acción, la primera entrega de la serie desde la colaboración entre Disney Interactive y Square en 2002. El juego se ambienta en una colección de varios niveles (denominados \"mundos\") por los que el jugador avanza. Al igual que en el primer juego, Kingdom Hearts II permite al jugador viajar a lugares de diversas obras de Disney, así como a mundos originales creados específicamente para la serie.', '2005-12-22 16:21:51', '/checkpoint/assets/covers/kingdom_hearts_ii.jpg'),
(224, 'Kingdom Hearts 358/2 Days', NULL, 'Kingdom Hearts 358/2 Days gira en torno a Roxas, el \"otro\" héroe de Kingdom Hearts II. Los jugadores seguirán a Roxas durante sus días en las filas de la Organización XIII, desentrañando los sucesos ocurridos durante el año en que Sora durmió y, finalmente, revelando uno de los secretos más impactantes de la saga Kingdom Hearts. Los jugadores y sus amigos se unirán a Roxas, su amigo Axel y el misterioso decimocuarto miembro de la Organización XIII en un viaje a través de mundos encantadores y vibrantes llenos de los entrañables personajes de Square Enix y Disney.', '2009-05-30 15:21:51', '/checkpoint/assets/covers/kingdom_hearts_358_2_days.jpg'),
(225, 'Kingdom Hearts Birth by Sleep', NULL, 'Precuela protagonizada por Terra, Aqua y Ventus. Tres campañas entrelazadas, sistema de comandos fusionables y un tono más oscuro que revela el origen de la Llave Espada moderna. Birth by Sleep es un juego de rol de acción que introduce un aspecto de juego llamado Sistema de Comandos, que permite a los jugadores personalizar un Mazo de Comandos con técnicas y habilidades que pueden ejecutar a voluntad, llamadas Comandos de Mazo. ', '2010-01-09 16:21:51', '/checkpoint/assets/covers/kingdom_hearts_birth_by_sleep.jpg'),
(227, 'Kingdom Hearts 3D: Dream Drop Distance', NULL, 'Kingdom Hearts 3D: Dream Drop Distance es el séptimo juego de la saga Kingdom Hearts. Originalmente desarrollado para la consola portátil Nintendo 3DS, es la secuela directa de Kingdom Hearts II, Kingdom Hearts coded y el epílogo de Kingdom Hearts Birth by Sleep. ', '2012-03-29 15:21:51', '/checkpoint/assets/covers/kingdom_hearts_dream_drop_distance.jpg'),
(232, 'Kingdom Hearts III', NULL, 'Kingdom Hearts III presenta a un Sora mayor como protagonista principal, quien se embarca en una nueva aventura para buscar a siete guardianes de la luz e intentar evitar que Xehanort provoque una segunda Guerra de las Llaves Espada. A Sora se le unen el Pato Donald, Goofy, Mickey Mouse, Riku, Kairi y otros. En el camino, Sora viaja a muchos mundos de propiedades intelectuales de Disney y Pixar, y se cruza con la verdadera Organización XIII. ', '2019-01-25 16:21:51', '/checkpoint/assets/covers/kingdom_hearts_iii.jpg'),
(234, 'Tomba!', NULL, 'Aventura de acción y plataformeo con exploración no lineal. Tomba, un salvaje de pelo rosa, persigue a los malvados Cerdos Koma a través de un mundo lleno de misiones, objetos secretos y mecánicas que combinan 2D y 3D. ¡Tomba! es un juego de plataformas de desplazamiento lateral en el que los jugadores controlan a Tomba, un niño salvaje que busca el brazalete de su abuelo, robado por unos cerdos malvados. Aunque Tomba normalmente está restringido a un plano bidimensional, hay ciertos puntos donde puede saltar o subir a un nuevo plano.', '1997-12-25 16:31:45', '/checkpoint/assets/covers/tomba.jpg'),
(235, 'Tomba! 2: The Evil Swine Return', NULL, 'Tomba! 2: El Regreso del Cerdo Malvado es un juego de plataformas de desplazamiento lateral en el que Tomba, el personaje principal, se mueve por rutas lineales predeterminadas hasta llegar a una intersección donde aparece una flecha parpadeante sobre su cabeza. En ese punto, Tomba puede moverse en cualquier dirección que indique la flecha. Algunas zonas del juego permiten explorarlas desde arriba, lo que le permite moverse libremente..', '1999-10-28 15:31:45', '/checkpoint/assets/covers/tomba_2_the_evil_swine_return.jpg'),
(236, 'El profesor Layton y la villa misteriosa', NULL, 'Primera aventura del profesor Hershel Layton y su aprendiz Luke. Viaja a Saint-Mystère para resolver el enigma de una herencia y un pueblo repleto de acertijos ingeniosos, personajes pintorescos y un gran secreto.', '2007-02-15 18:05:48', '/checkpoint/assets/covers/profesor_layton_y_la_villa_misteriosa.jpg'),
(237, 'El profesor Layton y la caja de Pandora', NULL, 'Un misterioso artefacto vinculado a la muerte de un mentor conduce a Layton y Luke a un tren de lujo y a nuevas ciudades. Más puzles, acertijos de lógica y una trama con giros muy personales.', '2007-11-29 18:05:48', '/checkpoint/assets/covers/profesor_layton_y_la_caja_de_pandora.jpg'),
(238, 'El profesor Layton y el futuro perdido', NULL, 'Tras un accidente de laboratorio, una carta enviada desde diez años en el futuro pide auxilio. Layton y Luke investigan un Londres alternativo en el caso más emotivo de la trilogía.', '2008-11-27 18:05:48', '/checkpoint/assets/covers/profesor_layton_y_el_futuro_perdido.jpg'),
(239, 'El profesor Layton y la llamada del espectro', NULL, 'El caso que dio origen al dúo Layton–Luke. Un pueblo asediado por un “espectro”, una nueva compañera, y un prólogo que abre las puertas a la saga de los Ashalanti.', '2009-11-26 18:05:48', '/checkpoint/assets/covers/profesor_layton_y_la_llamada_del_espectro.jpg'),
(240, 'El profesor Layton y la máscara de los prodigios', NULL, 'Layton investiga a un enmascarado que aterroriza una ciudad con “milagros” imposibles. Puzles renovados, escenarios en 3D y una historia que conecta con el pasado del profesor.', '2011-02-26 18:05:48', '/checkpoint/assets/covers/profesor_layton_y_la_mascara_de_los_prodigos.jpg'),
(241, 'El profesor Layton y el legado de los ashalanti', NULL, 'El cierre de la saga clásica. Una expedición arqueológica, reliquias ancestrales y ciudades perdidas conducen al mayor misterio del universo Layton.', '2013-02-28 18:05:48', '/checkpoint/assets/covers/profesor_layton_y_el_legado_de_los_ashalanti.jpg'),
(243, 'El misterioso viaje de Layton: Katrielle y la conspiración de los millonarios', NULL, 'Katrielle, hija de Layton, abre su agencia de detectives en Londres. Casos autoconclusivos, humor y muchos puzles accesibles; versión DX en Switch con contenido adicional.', '2017-07-20 17:05:48', '/checkpoint/assets/covers/elmisterioso_viaje_de_layton_katrielle_y_la_conspiracion_de_los_millonarios.jpg');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `juego_plataforma`
--

CREATE TABLE `juego_plataforma` (
  `id_juego` int(10) UNSIGNED NOT NULL,
  `id_plataforma` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `juego_plataforma`
--

INSERT INTO `juego_plataforma` (`id_juego`, `id_plataforma`) VALUES
(101, 10),
(102, 10),
(103, 10),
(104, 10),
(105, 10),
(106, 10),
(107, 10),
(108, 2),
(108, 8),
(108, 9),
(108, 10),
(108, 21),
(109, 2),
(109, 8),
(109, 9),
(109, 10),
(109, 16),
(109, 21),
(109, 27),
(109, 28),
(109, 32),
(110, 2),
(110, 4),
(110, 8),
(110, 9),
(110, 10),
(110, 19),
(110, 27),
(110, 33),
(111, 2),
(111, 8),
(111, 9),
(111, 10),
(111, 33),
(111, 34),
(112, 2),
(112, 4),
(112, 8),
(112, 9),
(112, 10),
(112, 27),
(112, 28),
(112, 33),
(112, 34),
(113, 2),
(114, 2),
(115, 2),
(115, 8),
(115, 9),
(115, 10),
(115, 16),
(115, 33),
(115, 34),
(116, 2),
(116, 8),
(116, 9),
(116, 10),
(117, 2),
(117, 4),
(117, 8),
(117, 9),
(117, 10),
(117, 27),
(118, 2),
(118, 4),
(118, 8),
(118, 9),
(118, 10),
(118, 19),
(119, 2),
(119, 4),
(119, 8),
(119, 9),
(119, 19),
(120, 2),
(120, 4),
(120, 8),
(120, 9),
(120, 19),
(120, 32),
(121, 2),
(121, 8),
(121, 9),
(122, 8),
(123, 2),
(123, 8),
(124, 2),
(124, 4),
(124, 8),
(125, 8),
(126, 2),
(126, 4),
(126, 8),
(127, 8),
(128, 4),
(129, 8),
(130, 2),
(131, 2),
(131, 4),
(131, 19),
(132, 2),
(132, 4),
(132, 8),
(132, 9),
(132, 27),
(133, 2),
(133, 4),
(133, 8),
(133, 19),
(133, 27),
(134, 2),
(135, 2),
(135, 4),
(135, 8),
(135, 9),
(135, 10),
(135, 19),
(136, 2),
(136, 4),
(136, 8),
(136, 9),
(137, 2),
(139, 2),
(139, 4),
(139, 8),
(139, 32),
(140, 2),
(140, 4),
(140, 19),
(141, 2),
(141, 8),
(141, 9),
(141, 19),
(141, 32),
(142, 2),
(143, 2),
(143, 4),
(143, 8),
(143, 9),
(143, 19),
(144, 2),
(144, 4),
(144, 8),
(144, 9),
(144, 10),
(144, 19),
(145, 2),
(146, 2),
(146, 4),
(146, 8),
(146, 10),
(146, 19),
(146, 27),
(147, 2),
(147, 4),
(147, 8),
(147, 9),
(147, 10),
(147, 19),
(147, 27),
(147, 28),
(147, 32),
(147, 33),
(148, 2),
(149, 2),
(149, 14),
(149, 18),
(149, 28),
(149, 34),
(150, 2),
(150, 10),
(160, 4),
(161, 4),
(162, 4),
(162, 8),
(162, 14),
(166, 2),
(166, 8),
(166, 9),
(166, 10),
(166, 12),
(169, 15),
(173, 17),
(174, 2),
(174, 8),
(174, 10),
(174, 18),
(178, 20),
(183, 25),
(185, 21),
(185, 24),
(185, 26),
(186, 26),
(188, 24),
(191, 24),
(193, 2),
(193, 27),
(193, 28),
(193, 33),
(195, 2),
(195, 10),
(195, 33),
(195, 34),
(196, 2),
(196, 4),
(196, 8),
(196, 9),
(196, 10),
(196, 19),
(196, 32),
(196, 33),
(196, 34),
(197, 4),
(197, 8),
(198, 2),
(198, 4),
(199, 12),
(200, 12),
(200, 13),
(201, 13),
(202, 2),
(202, 13),
(202, 17),
(203, 13),
(203, 14),
(204, 2),
(204, 13),
(204, 14),
(204, 17),
(204, 18),
(204, 20),
(204, 33),
(205, 13),
(206, 2),
(206, 14),
(206, 18),
(206, 20),
(207, 14),
(208, 2),
(208, 10),
(208, 32),
(208, 33),
(212, 102),
(213, 25),
(214, 20),
(215, 26),
(216, 26),
(217, 21),
(218, 27),
(218, 28),
(220, 13),
(221, 24),
(223, 13),
(224, 25),
(225, 15),
(227, 26),
(232, 2),
(232, 8),
(232, 9),
(232, 10),
(234, 12),
(234, 14),
(234, 15),
(234, 16),
(235, 12),
(235, 14),
(235, 15),
(235, 16),
(236, 25),
(237, 25),
(238, 25),
(239, 25),
(240, 26),
(241, 26),
(243, 10),
(243, 26),
(243, 27),
(243, 28);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `lista`
--

CREATE TABLE `lista` (
  `id_lista` int(10) UNSIGNED NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `lista`
--

INSERT INTO `lista` (`id_lista`, `id_usuario`, `nombre`, `is_default`) VALUES
(2, 1, 'Pendientes', 1),
(3, 1, 'En progreso', 1),
(4, 1, 'Completados', 1),
(12, 1, 'Favoritos', 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `plataforma`
--

CREATE TABLE `plataforma` (
  `id_plataforma` int(10) UNSIGNED NOT NULL,
  `nombre` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `plataforma`
--

INSERT INTO `plataforma` (`id_plataforma`, `nombre`) VALUES
(28, 'Android'),
(24, 'Game Boy Advance'),
(102, 'GameCube'),
(27, 'iOS'),
(34, 'Linux'),
(33, 'macOS'),
(26, 'Nintendo 3DS'),
(25, 'Nintendo DS'),
(10, 'Nintendo Switch'),
(32, 'Nintendo Switch 2'),
(2, 'PC'),
(12, 'PlayStation'),
(16, 'PS Vita'),
(13, 'PS2'),
(14, 'PS3'),
(8, 'PS4'),
(4, 'PS5'),
(15, 'PSP'),
(20, 'Wii'),
(21, 'Wii U'),
(17, 'Xbox'),
(18, 'Xbox 360'),
(9, 'Xbox One'),
(19, 'Xbox Series X|S');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `resena`
--

CREATE TABLE `resena` (
  `id_resena` int(10) UNSIGNED NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `id_juego` int(10) UNSIGNED NOT NULL,
  `puntuacion` tinyint(3) UNSIGNED NOT NULL,
  `comentario` text DEFAULT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `id_usuario` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `avatar_url` varchar(255) DEFAULT NULL,
  `pass_hash` varchar(255) NOT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`id_usuario`, `nombre`, `email`, `avatar_url`, `pass_hash`, `creado_en`) VALUES
(1, 'Rocio', 'royalbarmydl@gmail.com', '/checkpoint/uploads/avatars/u1_1760366715.jpg', '$2y$10$h0xtUfknnY0Ju4HRHu0AB.OH6LI8XKR4BNoNNf3o41GcyvTgCY.f.', '2025-10-12 13:55:07');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario_juego_plataforma`
--

CREATE TABLE `usuario_juego_plataforma` (
  `id_usuario` int(11) NOT NULL,
  `id_juego` int(10) UNSIGNED NOT NULL,
  `id_plataforma` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario_juego_plataforma`
--

INSERT INTO `usuario_juego_plataforma` (`id_usuario`, `id_juego`, `id_plataforma`) VALUES
(1, 116, 2),
(1, 116, 9),
(1, 193, 28);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `item_lista`
--
ALTER TABLE `item_lista`
  ADD PRIMARY KEY (`id_item`),
  ADD UNIQUE KEY `uq_lista_juego` (`id_lista`,`id_juego`),
  ADD KEY `idx_lista` (`id_lista`),
  ADD KEY `idx_juego` (`id_juego`);

--
-- Indices de la tabla `juego`
--
ALTER TABLE `juego`
  ADD PRIMARY KEY (`id_juego`);

--
-- Indices de la tabla `juego_plataforma`
--
ALTER TABLE `juego_plataforma`
  ADD PRIMARY KEY (`id_juego`,`id_plataforma`),
  ADD KEY `idx_jp_juego` (`id_juego`),
  ADD KEY `idx_jp_plat` (`id_plataforma`);

--
-- Indices de la tabla `lista`
--
ALTER TABLE `lista`
  ADD PRIMARY KEY (`id_lista`),
  ADD KEY `id_usuario` (`id_usuario`);

--
-- Indices de la tabla `plataforma`
--
ALTER TABLE `plataforma`
  ADD PRIMARY KEY (`id_plataforma`),
  ADD UNIQUE KEY `nombre` (`nombre`);

--
-- Indices de la tabla `resena`
--
ALTER TABLE `resena`
  ADD PRIMARY KEY (`id_resena`),
  ADD UNIQUE KEY `uq_resena_usuario_juego` (`id_usuario`,`id_juego`),
  ADD KEY `fk_resena_juego` (`id_juego`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indices de la tabla `usuario_juego_plataforma`
--
ALTER TABLE `usuario_juego_plataforma`
  ADD PRIMARY KEY (`id_usuario`,`id_juego`,`id_plataforma`),
  ADD KEY `idx_ujp_plat` (`id_plataforma`),
  ADD KEY `fk_ujp_juego` (`id_juego`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `item_lista`
--
ALTER TABLE `item_lista`
  MODIFY `id_item` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT de la tabla `juego`
--
ALTER TABLE `juego`
  MODIFY `id_juego` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=247;

--
-- AUTO_INCREMENT de la tabla `lista`
--
ALTER TABLE `lista`
  MODIFY `id_lista` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `plataforma`
--
ALTER TABLE `plataforma`
  MODIFY `id_plataforma` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=145;

--
-- AUTO_INCREMENT de la tabla `resena`
--
ALTER TABLE `resena`
  MODIFY `id_resena` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `item_lista`
--
ALTER TABLE `item_lista`
  ADD CONSTRAINT `fk_item_lista__juego` FOREIGN KEY (`id_juego`) REFERENCES `juego` (`id_juego`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_item_lista__lista` FOREIGN KEY (`id_lista`) REFERENCES `lista` (`id_lista`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `juego_plataforma`
--
ALTER TABLE `juego_plataforma`
  ADD CONSTRAINT `fk_jp_juego` FOREIGN KEY (`id_juego`) REFERENCES `juego` (`id_juego`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_jp_plataforma` FOREIGN KEY (`id_plataforma`) REFERENCES `plataforma` (`id_plataforma`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `lista`
--
ALTER TABLE `lista`
  ADD CONSTRAINT `lista_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`) ON DELETE CASCADE;

--
-- Filtros para la tabla `resena`
--
ALTER TABLE `resena`
  ADD CONSTRAINT `fk_resena_juego` FOREIGN KEY (`id_juego`) REFERENCES `juego` (`id_juego`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_resena_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`) ON DELETE CASCADE;

--
-- Filtros para la tabla `usuario_juego_plataforma`
--
ALTER TABLE `usuario_juego_plataforma`
  ADD CONSTRAINT `fk_ujp_juego` FOREIGN KEY (`id_juego`) REFERENCES `juego` (`id_juego`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_ujp_plataforma` FOREIGN KEY (`id_plataforma`) REFERENCES `plataforma` (`id_plataforma`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_ujp_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
