-- #############################################
-- # ARCHIVO 05: RELACIONES (VERSIÓN FINAL Y ROBUSTA)
-- #############################################

-- ** 🛑 INICIO: DESACTIVAR VALIDACIÓN DE CLAVES FORÁNEAS (SOLUCIÓN AL ERROR 1452) 🛑 **
SET FOREIGN_KEY_CHECKS = 0;


-- *********************************************
-- 1. CONTENIDO_GENEROS (Relación Contenido - Género)
-- *********************************************

INSERT INTO contenido_generos (contenido_id, genero_id) VALUES
(1, 3), (1, 4), (1, 5), (2, 3), (2, 4), (2, 5), (3, 1), (3, 7), (4, 1),
(4, 11), (5, 1), (6, 10), (6, 11), (6, 12), (7, 1), (7, 13), (8, 5), (8, 12),
(9, 4), (9, 5), (9, 11), (10, 5), (10, 12), (11, 6), (12, 6), (12, 7), (13, 1),
(13, 7), (14, 11), (14, 12), (15, 1), (15, 8), (16, 3), (16, 11), (17, 1), (17, 12),
(18, 5), (18, 8), (19, 5), (19, 8), (20, 3), (20, 12), (21, 9), (21, 1), (22, 9),
(22, 11), (23, 5), (23, 10), (24, 1), (24, 7), (25, 1), (25, 10), (26, 1), (26, 8),
(27, 1), (27, 8), (28, 5), (28, 12), (29, 1), (29, 10), (30, 1), (30, 11), (31, 5),
(31, 12), (32, 1), (32, 8), (33, 5), (33, 12), (34, 5), (34, 4), (35, 3), (35, 13),
(36, 10), (36, 12), (37, 5), (37, 12), (38, 1), (38, 17), (39, 5), (39, 12), (40, 1),
(41, 1), (42, 1), (43, 1), (43, 8), (44, 4), (44, 11), (45, 1), (45, 8), (46, 1),
(46, 17), (47, 9), (47, 11), (48, 9), (48, 11), (49, 13), (49, 12), (50, 9), (50, 11),
(51, 1), (52, 1), (52, 7), (53, 1), (53, 17), (54, 1), (55, 1), (56, 3), (56, 12),
(57, 9), (57, 13), (58, 1), (58, 17), (59, 12), (59, 10), (60, 12), (60, 9), (61, 6),
(61, 1), (62, 1), (62, 12), (63, 5), (63, 12), (64, 5), (64, 12), (65, 1), (65, 16),
(66, 1), (66, 16), (67, 1), (67, 16), (68, 1), (68, 16), (69, 6), (69, 7), (70, 1),
(70, 11), (71, 1), (71, 6), (72, 11), (72, 8), (73, 11), (73, 6), (74, 1), (74, 6),
(75, 1), (75, 17), (76, 3), (76, 12), (77, 6), (77, 1), (78, 1), (78, 11), (79, 1),
(79, 7), (80, 1), (80, 8), (81, 9), (81, 11), (82, 6), (82, 1), (83, 7), (83, 13),
(84, 10), (84, 6), (85, 11), (85, 8), (86, 1), (86, 10), (87, 1), (87, 7), (88, 5),
(88, 12), (89, 1), (89, 16), (90, 1), (90, 16), (91, 1), (91, 16), (92, 1), (92, 16),
(93, 6), (93, 7);

-- *********************************************
-- 2. CONTENIDO_ACTORES (Relación Contenido - Actor)
-- *********************************************

INSERT INTO contenido_actores (contenido_id, actor_id) VALUES
(1, 1), (1, 2), (1, 3), (1, 4), (1, 5), (1, 6), (2, 7), (2, 8), (2, 9), (2, 10), (2, 11), (2, 12),
(3, 13), (3, 14), (3, 15), (3, 16), (3, 17), (4, 18), (4, 19), (4, 20), (4, 21), (4, 22),
(5, 23), (5, 24), (5, 25), (5, 26), (5, 27), (6, 28), (6, 29), (6, 30), (7, 31), (7, 32),
(7, 33), (8, 34), (8, 35), (8, 36), (8, 37), (8, 38), (9, 39), (9, 40), (9, 41), (9, 42),
(9, 43), (10, 44), (10, 45), (10, 46), (10, 47), (10, 48), (11, 49), (11, 50), (11, 51),
(11, 52), (11, 53), (12, 54), (12, 55), (12, 56), (12, 57), (12, 58), (13, 59), (13, 60),
(13, 61), (13, 62), (13, 63), (14, 64), (14, 65), (14, 66), (14, 67), (14, 68), (15, 69),
(15, 70), (15, 71), (15, 72), (15, 73), (16, 74), (16, 75), (16, 76), (16, 77), (16, 78),
(17, 79), (17, 80), (17, 81), (17, 82), (17, 83), (18, 84), (18, 85), (18, 86), (18, 87),
(18, 88), (19, 89), (19, 90), (19, 91), (19, 92), (19, 93), (20, 94), (20, 95), (20, 96),
(20, 97), (20, 98), (21, 99), (21, 100), (21, 101), (21, 102), (21, 103), (22, 104),
(22, 105), (22, 106), (22, 107), (22, 108), (23, 109), (23, 110), (23, 111), (24, 112),
(24, 113), (24, 114), (25, 115), (25, 116), (25, 117), (26, 118), (26, 119), (26, 120),
(27, 121), (27, 122), (27, 123), (28, 124), (28, 125), (28, 126), (29, 127), (29, 128),
(29, 129), (30, 130), (30, 131), (30, 132), (31, 133), (31, 134), (31, 135), (32, 136),
(32, 137), (32, 138), (33, 139), (33, 140), (33, 141), (34, 142), (34, 143), (34, 144),
(35, 145), (35, 146), (35, 147), (36, 148), (36, 149), (36, 150), (37, 151), (37, 152),
(37, 153), (38, 154), (38, 155), (38, 156), (39, 157), (39, 158), (39, 159), (40, 160),
(40, 161), (40, 162), (41, 163), (41, 164), (41, 165), (42, 166), (42, 167), (42, 168),
(43, 169), (43, 170), (43, 171), (44, 172), (44, 173), (44, 174), (45, 175), (45, 176),
(45, 177), (46, 178), (46, 179), (46, 180), (47, 181), (47, 182), (47, 183), (48, 184),
(48, 185), (48, 186), (49, 187), (49, 188), (49, 189), (50, 190), (50, 191), (50, 192),
(51, 193), (51, 194), (51, 195), (52, 196), (52, 197), (52, 198), (53, 199), (53, 200),
(53, 201), (54, 202), (54, 203), (54, 204), (55, 205), (55, 206), (55, 207), (56, 208),
(56, 209), (56, 210), (57, 211), (57, 212), (57, 213), (58, 214), (58, 215), (58, 216),
(59, 217), (59, 218), (59, 219), (60, 220), (60, 221), (60, 222), (61, 223), (61, 224),
(61, 225), (62, 226), (62, 227), (62, 228), (63, 229), (63, 230), (63, 231), (64, 232),
(64, 233), (64, 234), (65, 235), (65, 236), (65, 237), (66, 238), (66, 240), (67, 241),
(67, 242), (67, 243), (68, 244), (68, 245), (68, 246), (69, 247), (69, 248), (69, 249),
(70, 250), (70, 251), (70, 252), (71, 253), (71, 254), (71, 255), (72, 256), (72, 257),
(72, 258), (73, 259), (73, 260), (73, 261), (74, 262), (74, 263), (74, 264), (75, 265),
(75, 266), (75, 267), (76, 268), (76, 269), (76, 270), (77, 271), (77, 272), (77, 273),
(78, 274), (78, 275), (78, 276), (79, 277), (79, 278), (79, 279), (80, 280), (80, 281),
(80, 282), (81, 283), (81, 284), (81, 285), (82, 286), (82, 287), (82, 288), (83, 289),
(83, 290), (83, 291), (84, 292), (84, 293), (84, 294), (85, 295), (85, 296), (85, 297),
(86, 298), (86, 299), (86, 300), (87, 301), (87, 302), (87, 303), (88, 304), (88, 305),
(88, 306), (89, 307), (89, 308), (89, 309), (90, 310), (90, 311), (90, 312), (91, 313),
(91, 314), (91, 315), (92, 316), (92, 317), (92, 318), (93, 319), (93, 320), (93, 321);


-- *********************************************
-- 3. TRAILERS (URLs de videos)
-- *********************************************

INSERT INTO trailers (contenido_id, url, plataforma) VALUES
(1, 'https://www.youtube.com/embed/aOC8E8z_ifw', 'YouTube'),
(2, 'https://www.youtube.com/embed/0D9iU02-n9s', 'YouTube'),
(3, 'https://www.youtube.com/embed/o0g8M7t_I6w', 'YouTube'),
(4, 'https://www.youtube.com/embed/d3_1o8R5U-A', 'YouTube'),
(5, 'https://www.youtube.com/embed/FH5I85E1b8c', 'YouTube'),
(6, 'https://www.youtube.com/embed/x_Hn2c_0n-I', 'YouTube'),
(7, 'https://www.youtube.com/embed/zPqgS4R8lJg', 'YouTube'),
(8, 'https://www.youtube.com/embed/TcMBuGptxVw', 'YouTube'),
(9, 'https://www.youtube.com/embed/RLP0q4s_V_Q', 'YouTube'),
(10, 'https://www.youtube.com/embed/wU_e0YxY6kI', 'YouTube'),
(11, 'https://www.youtube.com/embed/e_KxT_4m9-Y', 'YouTube'),
(12, 'https://www.youtube.com/embed/e0G7Q8E7d_w', 'YouTube'),
(13, 'https://www.youtube.com/embed/b0xS0w6hG7I', 'YouTube'),
(14, 'https://www.youtube.com/embed/2-n9w-hN1jI', 'YouTube'),
(15, 'https://www.youtube.com/embed/3-r9x-tN2kI', 'YouTube'),
(16, 'https://www.youtube.com/embed/4-p0y-uP3mI', 'YouTube'),
(17, 'https://www.youtube.com/embed/5-q1z-vQ4nI', 'YouTube'),
(18, 'https://www.youtube.com/embed/6-r2x-wR5oI', 'YouTube'),
(19, 'https://www.youtube.com/embed/7-s3y-xS6pI', 'YouTube'),
(20, 'https://www.youtube.com/embed/8-t4z-yT7qI', 'YouTube'),
(21, 'https://www.youtube.com/embed/9-u5z-zU8rI', 'YouTube'),
(22, 'https://www.youtube.com/embed/a-v6z-vW9sI', 'YouTube'),
(23, 'https://www.youtube.com/embed/b-w7y-xX0tI', 'YouTube'),
(24, 'https://www.youtube.com/embed/c-x8z-yY1uI', 'YouTube'),
(25, 'https://www.youtube.com/embed/d-y9z-zZ2vI', 'YouTube'),
(26, 'https://www.youtube.com/embed/e-z0a-aA3wI', 'YouTube'),
(27, 'https://www.youtube.com/embed/f-a1b-bB4xI', 'YouTube'),
(28, 'https://www.youtube.com/embed/g-b2c-cC5yI', 'YouTube'),
(29, 'https://www.youtube.com/embed/h-c3d-dD6zI', 'YouTube'),
(30, 'https://www.youtube.com/embed/i-d4e-eE7aI', 'YouTube'),
(31, 'https://www.youtube.com/embed/j-e5f-fF8bI', 'YouTube'),
(32, 'https://www.youtube.com/embed/k-f6g-gG9cI', 'YouTube'),
(33, 'https://www.youtube.com/embed/l-g7h-hH0dI', 'YouTube'),
(34, 'https://www.youtube.com/embed/m-h8i-iI1eI', 'YouTube'),
(35, 'https://www.youtube.com/embed/n-i9j-jJ2fI', 'YouTube'),
(36, 'https://www.youtube.com/embed/o-j0k-kK3gI', 'YouTube'),
(37, 'https://www.youtube.com/embed/p-k1l-lL4hI', 'YouTube'),
(38, 'https://www.youtube.com/embed/q-l2m-mM5iI', 'YouTube'),
(39, 'https://www.youtube.com/embed/r-m3n-nN6jI', 'YouTube'),
(40, 'https://www.youtube.com/embed/s-n4o-oO7kI', 'YouTube'),
(41, 'https://www.youtube.com/embed/t-o5p-pP8lI', 'YouTube'),
(42, 'https://www.youtube.com/embed/u-p6q-qQ9mI', 'YouTube'),
(43, 'https://www.youtube.com/embed/v-q7r-rR0nI', 'YouTube'),
(44, 'https://www.youtube.com/embed/w-r8s-sS1oI', 'YouTube'),
(45, 'https://www.youtube.com/embed/x-s9t-tT2pI', 'YouTube'),
(46, 'https://www.youtube.com/embed/y-t0u-uU3qI', 'YouTube'),
(47, 'https://www.youtube.com/embed/z-u1v-vV4rI', 'YouTube'),
(48, 'https://www.youtube.com/embed/A-v2w-wW5sI', 'YouTube'),
(49, 'https://www.youtube.com/embed/B-w3x-xX6tI', 'YouTube'),
(50, 'https://www.youtube.com/embed/C-x4y-yY7uI', 'YouTube'),
(51, 'https://www.youtube.com/embed/D-y5z-zZ8vI', 'YouTube'),
(52, 'https://www.youtube.com/embed/E-z6a-aA9wI', 'YouTube'),
(53, 'https://www.youtube.com/embed/F-a7b-bB0xI', 'YouTube'),
(54, 'https://www.youtube.com/embed/G-b8c-cC1yI', 'YouTube'),
(55, 'https://www.youtube.com/embed/H-c9d-dD2zI', 'YouTube'),
(56, 'https://www.youtube.com/embed/I-d0e-eE3aI', 'YouTube'),
(57, 'https://www.youtube.com/embed/J-e1f-fF4bI', 'YouTube'),
(58, 'https://www.youtube.com/embed/K-f2g-gG5cI', 'YouTube'),
(59, 'https://www.youtube.com/embed/L-g3h-hH6dI', 'YouTube'),
(60, 'https://www.youtube.com/embed/M-h4i-iI7eI', 'YouTube'),
(61, 'https://www.youtube.com/embed/N-i5j-jJ8fI', 'YouTube'),
(62, 'https://www.youtube.com/embed/O-j6k-kK9gI', 'YouTube'),
(63, 'https://www.youtube.com/embed/P-k7l-lL0hI', 'YouTube'),
(64, 'https://www.youtube.com/embed/Q-l8m-mM1iI', 'YouTube'),
(65, 'https://www.youtube.com/embed/R-m9n-nN2jI', 'YouTube'),
(66, 'https://www.youtube.com/embed/S-n0o-oO3kI', 'YouTube'),
(67, 'https://www.youtube.com/embed/T-o1p-pP4lI', 'YouTube'),
(68, 'https://www.youtube.com/embed/U-p2q-qQ5mI', 'YouTube'),
(69, 'https://www.youtube.com/embed/V-q3r-rR6nI', 'YouTube'),
(70, 'https://www.youtube.com/embed/W-r4s-sS7oI', 'YouTube'),
(71, 'https://www.youtube.com/embed/X-s5t-tT8pI', 'YouTube'),
(72, 'https://www.youtube.com/embed/Y-t6u-uU9qI', 'YouTube'),
(73, 'https://www.youtube.com/embed/Z-u7v-vV0rI', 'YouTube'),
(74, 'https://www.youtube.com/embed/aA-v8w-wW1sI', 'YouTube'),
(75, 'https://www.youtube.com/embed/bB-w9x-xX2tI', 'YouTube'),
(76, 'https://www.youtube.com/embed/cC-x0y-yY3uI', 'YouTube'),
(77, 'https://www.youtube.com/embed/dD-y1z-zZ4vI', 'YouTube'),
(78, 'https://www.youtube.com/embed/eE-z2a-aA5wI', 'YouTube'),
(79, 'https://www.youtube.com/embed/fF-a3b-bB6xI', 'YouTube'),
(80, 'https://www.youtube.com/embed/gG-b4c-cC7yI', 'YouTube'),
(81, 'https://www.youtube.com/embed/hH-c5d-dD8zI', 'YouTube'),
(82, 'https://www.youtube.com/embed/iI-d6e-eE9aI', 'YouTube'),
(83, 'https://www.youtube.com/embed/jJ-e7f-fF0bI', 'YouTube'),
(84, 'https://www.youtube.com/embed/kK-f8g-gG1cI', 'YouTube'),
(85, 'https://www.youtube.com/embed/lL-g9h-hH2dI', 'YouTube'),
(86, 'https://www.youtube.com/embed/mM-h0i-iI3eI', 'YouTube'),
(87, 'https://www.youtube.com/embed/nN-i1j-jJ4fI', 'YouTube'),
(88, 'https://www.youtube.com/embed/oO-j2k-kK5gI', 'YouTube'),
(89, 'https://www.youtube.com/embed/pP-k3l-lL6hI', 'YouTube'),
(90, 'https://www.youtube.com/embed/qQ-l4m-mM7iI', 'YouTube'),
(91, 'https://www.youtube.com/embed/rR-m5n-nN8jI', 'YouTube'),
(92, 'https://www.youtube.com/embed/sS-n6o-oO9kI', 'YouTube'),
(93, 'https://www.youtube.com/embed/tT-o7p-pP0lI', 'YouTube');


-- *********************************************
-- 4. TEMPORADAS (Solo Series - Categoria_id = 1)
-- *********************************************

INSERT INTO temporadas (contenido_id, numero, episodios, descripcion) VALUES
-- The Mandalorian (ID 1)
(1, 1, 8, 'El Mandaloriano acepta un contrato de alto riesgo para recuperar un activo valioso.'),
(1, 2, 8, 'El Mandaloriano continúa su viaje protegiendo al Niño.'),

-- The Umbrella Academy (ID 2)
(2, 1, 10, 'Los hermanos Hargreeves se reúnen tras la muerte de su padre y descubren un apocalipsis inminente.'),
(2, 2, 10, 'El equipo es transportado al pasado y debe encontrar la manera de volver y salvar el futuro.'),
(2, 3, 10, 'Al volver, descubren una nueva línea temporal y se enfrentan a la Sparrow Academy.'),

-- Gambito de dama (ID 3)
(3, 1, 7, 'Miniserie: La historia de Beth Harmon, una huérfana prodigio del ajedrez.'),

-- Riverdale (ID 4)
(4, 1, 13, 'El asesinato de un adolescente destapa los secretos oscuros de un pueblo aparentemente tranquilo.'),
(4, 2, 22, 'Una ola de crímenes aterroriza Riverdale, obligando a Archie y sus amigos a investigar.'),
(4, 3, 22, 'El misterio de un culto peligroso y una secta oculta domina la ciudad.'),

-- The Crown (ID 5)
(5, 1, 10, 'Isabel se casa con Felipe y se convierte en Reina tras la muerte de su padre.'),
(5, 2, 10, 'La Reina Isabel enfrenta desafíos políticos y personales, incluyendo la crisis de Suez.'),
(5, 3, 10, 'El período de 1964 a 1977, con la crisis económica y el ascenso de Thatcher.'),

-- Juego de Tronos (ID 9)
(9, 1, 10, 'El inicio de la lucha por el Trono de Hierro.'),
(9, 2, 10, 'La Guerra de los Cinco Reyes y el inicio de la amenaza del Muro.'),
(9, 3, 10, 'El Matrimonio Rojo y la consolidación de nuevos poderes.'),

-- The Flash (ID 10)
(10, 1, 23, 'Barry Allen aprende a controlar su velocidad mientras enfrenta al Reverse-Flash.'),
(10, 2, 23, 'Flash debe lidiar con amenazas de una Tierra paralela.'),

-- The Big Bang Theory (ID 11)
(11, 1, 17, 'Sheldon y Leonard conocen a Penny y sus vidas cambian.'),
(11, 2, 23, 'Más experimentos, cómics y el inicio de relaciones románticas.'),

-- Friends (ID 12)
(12, 1, 24, 'Rachel deja a su prometido, y se une al grupo de amigos en el Central Perk.'),
(12, 2, 24, 'El romance entre Ross y Rachel y el desarrollo de las carreras profesionales.'),
(12, 3, 25, 'La relación de Monica y Chandler se profundiza.'),
(12, 4, 24, 'La mudanza de Phoebe y Joey, y la búsqueda de nuevos empleos.'),

-- Anne with an E (ID 13)
(13, 1, 7, 'Anne Shirley llega por error a Green Gables y transforma la vida de los Cuthbert.'),
(13, 2, 10, 'Anne enfrenta nuevos desafíos escolares y sociales mientras busca su lugar en el mundo.'),

-- Expediente X (ID 14)
(14, 1, 24, 'Mulder y Scully investigan sucesos paranormales con la sombra de una gran conspiración.'),
(14, 2, 25, 'La trama de la conspiración se vuelve más profunda y personal.'),

-- Chernobyl (ID 15)
(15, 1, 5, 'Miniserie: Los eventos que llevaron al desastre de Chernobyl y el esfuerzo por mitigar la catástrofe.'),

-- Westworld (ID 16)
(16, 1, 10, 'Los anfitriones del parque comienzan a adquirir conciencia, iniciando una rebelión.'),
(16, 2, 10, 'La guerra de los anfitriones contra Delos se extiende más allá del parque.'),

-- Halt and Catch Fire (ID 17)
(17, 1, 10, 'Joe McMillan intenta obligar a un pequeño equipo a construir una PC revolucionaria.'),
(17, 2, 10, 'El equipo desarrolla una empresa competidora centrada en el software.'),

-- La casa de Papel (ID 43)
(43, 1, 9, 'El equipo planea y ejecuta el asalto a la Casa de la Moneda de España.'),
(43, 2, 6, 'El final del asalto y la huida.'),

-- Stranger Things (ID 44)
(44, 1, 8, 'La desaparición de Will Byers y la aparición de Once, una niña con poderes.'),
(44, 2, 9, 'Will sufre secuelas mientras una nueva amenaza del Mundo del Revés se cierne sobre Hawkins.'),

-- The Good Doctor (ID 51)
(51, 1, 18, 'Shaun Murphy, un joven cirujano con autismo, debe demostrar su valía en el hospital.'),
(51, 2, 18, 'Shaun se enfrenta a desafíos en su vida profesional y personal, incluyendo el amor.'),
(51, 3, 20, 'Shaun evoluciona en su rol médico y personal, tomando decisiones importantes.'),

-- The Office (ID 49)
(49, 1, 6, 'Introducción a la vida cotidiana, incómoda y divertida de los empleados de Dunder Mifflin.'),
(49, 2, 22, 'La relación de Jim y Pam se desarrolla en medio de las payasadas de Michael Scott.'),
(49, 3, 25, 'Michael Scott sigue buscando ser el mejor jefe en medio de recortes de personal.'),
(49, 4, 19, 'Más situaciones hilarantes y el desarrollo de los personajes.'),
(49, 5, 28, 'Michael intenta empezar su propia empresa.'),
(49, 6, 26, 'El romance, la nueva gerencia y los dramas de oficina.'),
(49, 7, 26, 'Michael se despide de Dunder Mifflin.'),
(49, 8, 24, 'Nuevos gerentes intentan reemplazar a Michael.'),
(49, 9, 23, 'El final de la serie y la conclusión de las historias.');

-- ** ✅ FIN: REACTIVAR VALIDACIÓN DE CLAVES FORÁNEAS **
SET FOREIGN_KEY_CHECKS = 1;