INSERT INTO estadisticasgp (id_gp, id_piloto, lap_rapida, tiempo_carrera, posicion) VALUES 
(1, 8, '1:45.255', '1:32:58.007', 1),  -- Oscar Piastri
(1, 6, '1:47.067', '1:33:08.917', 2),  -- Charles Leclerc
(1, 4, '1:46.626', '1:33:29.335', 3),  -- George Russell
(1, 2, '1:45.255', '1:33:34.150', 4),  -- Lando Norris
(1, 1, '1:46.798', '1:34:35.105', 5),  -- Max Verstappen
(1, 9, '1:47.057', '1:34:43.475', 6),  -- Fernando Alonso
(1, 19, '1:47.013', '1:34:45.403', 7), -- Alexander Albon
(1, 20, '1:47.067', '1:34:47.548', 8), -- Franco Colapinto
(1, 3, '1:47.236', '1:34:50.408', 9),  -- Lewis Hamilton
(1, 7, '1:47.048', '1:34:51.134', 10), -- Oliver Bearman
(1, 16, '1:47.691', '1:34:51.472', 11), -- Nico Hulkenberg
(1, 12, '1:47.866', '1:49:45.148', 12), -- Pierre Gasly
(1, 18, '1:48.380', '1:49:45.148', 13), -- Daniel Ricciardo
(1, 14, '1:47.644', '1:49:45.148', 14), -- Zhou Guanyu
(1, 11, '1:48.831', '1:49:45.148', 15), -- Esteban Ocon
(1, 13, '1:48.148', '1:49:45.148', 16), -- Valtteri Bottas
(1, 10, '1:47.236', 'NT', 17), -- Sergio Perez
(1, 5, '1:46.866', 'NT', 18),  -- Carlos Sainz
(1, 15, '1:47.418', 'NT', 19), -- Lance Stroll
(1, 17, '1:50.887', 'NT', 20); -- Yuki Tsunoda

INSERT INTO estadisticasgp (id_gp, id_piloto, lap_rapida, tiempo_carrera, posicion) VALUES 
(2, 6, '1:37.834', '1:35:09.639', 1),  -- Charles Leclerc
(2, 5, '1:37.763', '1:35:18.201', 2),  -- Carlos Sainz Jr.
(2, 1, '1:38.171', '1:35:29.051', 3),  -- Max Verstappen
(2, 4, '1:37.679', '1:35:29.993', 4),  -- Lando Norris
(2, 8, '1:37.883', '1:35:31.560', 5),  -- Oscar Piastri
(2, 3, '1:37.656', '1:36:05.934', 6),  -- George Russell
(2, 2, '1:38.514', '1:36:08.707', 7),  -- Sergio Perez
(2, 17, '1:38.496', '1:36:12.596', 8), -- Nico Hulkenberg
(2, 18, '1:38.117', '1:36:19.202', 9), -- Liam Lawson
(2, 20, '1:37.611', '1:36:21.618', 10), -- Franco Colapinto
(2, 16, '1:38.210', '1:36:29.421', 11), -- Kevin Magnussen
(2, 12, '1:38.311', '1:36:38.197', 12), -- Pierre Gasly
(2, 14, '1:39.221', '1:36:48.300', 13), -- Fernando Alonso
(2, 19, '1:39.193', '1:36:48.300', 14), -- Yuki Tsunoda
(2, 15, '1:39.214', '1:36:48.300', 15), -- Lance Stroll
(2, 11, '1:39.084', '1:36:48.300', 16), -- Alexander Albon
(2, 9, '1:40.575', '1:36:48.300', 17), -- Valtteri Bottas
(2, 13, '1:37.330', '1:36:48.300', 18), -- Esteban Ocon
(2, 10, '1:39.292', '1:36:48.300', 19), -- Guanyu Zhou
(2, 7, '1:48.064', 'NT', 20);          -- Lewis Hamilton


INSERT INTO estadisticasgp (id_gp, id_piloto, lap_rapida, tiempo_carrera, posicion) VALUES 
(3, 2, '1:34.967', '1:40:52.571', 1),  -- Lando Norris
(3, 1, '1:34.486', '1:41:13.516', 2),  -- Max Verstappen (sumar +20.945s)
(3, 8, '1:35.745', '1:41:34.394', 3),  -- Oscar Piastri (sumar +41.823s)
(3, 4, '1:37.047', '1:41:53.611', 4),  -- George Russell (sumar +61.040s)
(3, 6, '1:35.371', '1:41:55.001', 5),  -- Charles Leclerc (sumar +62.430s)
(3, 3, '1:37.939', '1:42:17.819', 6),  -- Lewis Hamilton (sumar +85.248s)
(3, 5, '1:36.561', '1:42:28.610', 7),  -- Carlos Sainz (sumar +96.039s)
(3, 9, '1:37.781', '1:42:29.571', 8),  -- Fernando Alonso (+1 vuelta)
(3, 16, '1:37.470', '1:42:29.571', 9), -- Nico Hulkenberg (+1 vuelta)
(3, 10, '1:37.477', '1:42:29.571', 10), -- Sergio Perez (+1 vuelta)
(3, 20, '1:37.262', '1:42:29.571', 11), -- Franco Colapinto (+1 vuelta)
(3, 17, '1:36.393', '1:42:29.571', 12), -- Yuki Tsunoda (+1 vuelta)
(3, 11, '1:37.964', '1:42:29.571', 13), -- Esteban Ocon (+1 vuelta)
(3, 14, '1:37.481', '1:42:29.571', 14), -- Lance Stroll (+1 vuelta)
(3, 15, '1:37.470', '1:42:29.571', 15), -- Guanyu Zhou (+1 vuelta)
(3, 13, '1:37.524', '1:42:29.571', 16), -- Valtteri Bottas (+1 vuelta)
(3, 12, '1:36.927', '1:42:29.571', 17), -- Pierre Gasly (+1 vuelta)
(3, 18, '1:34.486', '1:42:29.571', 18), -- Daniel Ricciardo (+1 vuelta)
(3, 19, '1:36.888', 'NT', 19),         -- Alexander Albon (NT)
(3, 15, '1:37.425', 'NT', 20);         -- Kevin Magnussen (NT)


