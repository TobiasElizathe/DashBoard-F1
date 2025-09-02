CREATE DATABASE IF NOT EXISTS f1;   

use f1;

CREATE TABLE Equipos (
    id_equipo INT PRIMARY KEY AUTO_INCREMENT,  -- Unique identifier for each team
    nombre_equipo VARCHAR(100) NOT NULL,       -- Team's name
    puntos_totales INT DEFAULT 0               -- Total team points, could be calculated dynamically
);

   
    CREATE TABLE Pilotos (
    id_piloto INT PRIMARY KEY AUTO_INCREMENT,  -- Unique identifier for each driver
    nombre VARCHAR(100) NOT NULL               -- Driver's name
);

    CREATE TABLE EquipoPiloto (
    id_equipo INT,                             -- Foreign key to Equipos table
    id_piloto INT,                             -- Foreign key to Pilotos table
    PRIMARY KEY (id_equipo, id_piloto),        -- Composite primary key to avoid duplicates
    FOREIGN KEY (id_equipo) REFERENCES Equipos(id_equipo),
    FOREIGN KEY (id_piloto) REFERENCES Pilotos(id_piloto)
);

    CREATE TABLE Rendimiento (
    id_rendimiento INT PRIMARY KEY AUTO_INCREMENT,  -- Unique identifier for each performance entry
    id_piloto INT,                                  -- Foreign key to Pilotos table
    año INT NOT NULL,                               -- The year of the performance
    puntos_personales INT DEFAULT 0,                -- Personal points for the year
    puntos_equipo INT DEFAULT 0,                    -- Points contributed to the team
    FOREIGN KEY (id_piloto) REFERENCES Pilotos(id_piloto)
);
INSERT INTO Pilotos (nombre) 
VALUES 
    ('Max Verstappen'), 
    ('Sergio Perez'), 
    ('Lewis Hamilton'), 
    ('George Russell'), 
    ('Carlos Sainz'), 
    ('Charles Leclerc'), 
    ('Lando Norris'), 
    ('Oscar Piastri'), 
    ('Fernando Alonso'), 
    ('Lance Stroll'),
    ('Esteban Ocon'),
    ('Pierre Gasly'),
    ('Valtteri Bottas'),
    ('Zhou Guanyu'),
    ('Kevin Magnussen'),
    ('Nico Hulkenberg'),
    ('Yuki Tsunoda'),
    ('Daniel Ricciardo'),
    ('Alexander Albon'),
    ('Franco Colapinto');
INSERT INTO Equipos (nombre_equipo) 
VALUES 
    ('Red Bull Racing'),
    ('Mercedes'),
    ('Ferrari'),
    ('McLaren'),
    ('Aston Martin'),
    ('Alpine'),
    ('Sauber'),
    ('Haas'),
    ('RB'),
    ('Williams');
-- Red Bull Racing
INSERT INTO EquipoPiloto (id_equipo, id_piloto) VALUES 
    (1, 1),  -- Max Verstappen
    (1, 2);  -- Sergio Perez

-- Mercedes
INSERT INTO EquipoPiloto (id_equipo, id_piloto) VALUES 
    (2, 3),  -- Lewis Hamilton
    (2, 4);  -- George Russell

-- Ferrari
INSERT INTO EquipoPiloto (id_equipo, id_piloto) VALUES 
    (3, 5),  -- Carlos Sainz
    (3, 6);  -- Charles Leclerc

-- McLaren
INSERT INTO EquipoPiloto (id_equipo, id_piloto) VALUES 
    (4, 7),  -- Lando Norris
    (4, 8);  -- Oscar Piastri

-- Aston Martin
INSERT INTO EquipoPiloto (id_equipo, id_piloto) VALUES 
    (5, 9),  -- Fernando Alonso
    (5, 10); -- Lance Stroll

-- Alpine
INSERT INTO EquipoPiloto (id_equipo, id_piloto) VALUES 
    (6, 11),  -- Esteban Ocon
    (6, 12);  -- Pierre Gasly

-- Alfa Romeo
INSERT INTO EquipoPiloto (id_equipo, id_piloto) VALUES 
    (7, 13),  -- Valtteri Bottas
    (7, 14);  -- Zhou Guanyu

-- Haas
INSERT INTO EquipoPiloto (id_equipo, id_piloto) VALUES 
    (8, 15),  -- Kevin Magnussen
    (8, 16);  -- Nico Hulkenberg

-- AlphaTauri
INSERT INTO EquipoPiloto (id_equipo, id_piloto) VALUES 
    (9, 17),  -- Yuki Tsunoda
    (9, 18);  -- Daniel Ricciardo

-- Williams
INSERT INTO EquipoPiloto (id_equipo, id_piloto) VALUES 
    (10, 19), -- Alexander Albon
    (10, 20); -- Franco Colapinto
INSERT INTO Rendimiento (id_piloto, año, puntos_personales, puntos_equipo) 
VALUES 
    -- Red Bull Racing
    (1, 2024, 331, 475),  -- Max Verstappen's performance
    (2, 2024, 144, 475),  -- Sergio Perez's performance
    
    -- Mercedes
    (3, 2024, 174, 329),  -- Lewis Hamilton
    (4, 2024, 155, 329),  -- George Russell
    
    -- Ferrari
    (5, 2024, 190, 441),  -- Carlos Sainz
    (6, 2024, 245, 441),  -- Charles Leclerc
    
    -- McLaren
    (7, 2024, 279, 516),  -- Lando Norris
    (8, 2024, 237, 516),  -- Oscar Piastri
    
    -- Aston Martin
    (9, 2024, 62, 86),  -- Fernando Alonso
    (10, 2024, 24, 86),  -- Lance Stroll
    
    -- Alpine
    (11, 2024, 5, 13),  -- Esteban Ocon
    (12, 2024, 8, 13),  -- Pierre Gasly
    
    -- Sauber
    (13, 2024, 0, 0),   -- Valtteri Bottas
    (14, 2024, 0, 0),   -- Zhou Guanyu
    
    -- Haas
    (15, 2024, 7, 31),   -- Kevin Magnussen
    (16, 2024, 24, 31),   -- Nico Hulkenberg
    
    -- RB
    (17, 2024, 22, 34),   -- Yuki Tsunoda
    (18, 2024, 12, 34),   -- Daniel Ricciardo
    
    -- Williams
    (19, 2024, 12, 16),   -- Alexander Albon
    (20, 2024, 4, 16);   -- Franco

