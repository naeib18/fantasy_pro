DROP DATABASE IF EXISTS fantasy_football;
CREATE DATABASE fantasy_football;

USE fantasy_football;

CREATE TABLE species (
    name VARCHAR(50) PRIMARY KEY
);

INSERT INTO species (name) VALUES
    ('Orc'),
    ('Elf'),
    ('Kobold'),
    ('Dwarf'),
    ('Hobbit');

CREATE TABLE teams (
    id INT UNSIGNED AUTO_INCREMENT,
    name VARCHAR(40) NOT NULL,
    owner VARCHAR(40) NOT NULL,

    PRIMARY KEY (id)
);

INSERT INTO teams (name, owner) VALUES
    ('Mordor', 'Lord Sauron'),
    ('The Horde', 'Thrall of Sylvanas'),
    ('The Alliance', 'Varian of Anduin'),
    ('Team Hobbits', 'Gandalf');

CREATE TABLE games (
    id INT UNSIGNED AUTO_INCREMENT,
    home_team INT UNSIGNED NOT NULL,
    away_team INT UNSIGNED NOT NULL,
    home_team_score SMALLINT,
    away_team_score SMALLINT,
    date_played DATE,

    PRIMARY KEY (id),

    FOREIGN KEY (home_team)
        REFERENCES teams(id)
        ON DELETE RESTRICT,

    FOREIGN KEY (away_team)
        REFERENCES teams(id)
        ON DELETE RESTRICT
);

CREATE TABLE players (
    id INT UNSIGNED AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,

    species VARCHAR(50) NOT NULL,
    team INT UNSIGNED,

    position VARCHAR(30) NOT NULL,

    age INT,
    strength INT,
    speed INT,
    stamina INT,

    matches_played INT DEFAULT 0,
    goals INT DEFAULT 0,
    tackles INT DEFAULT 0,
    yellow_cards INT DEFAULT 0,
    red_cards INT DEFAULT 0,

    rating DECIMAL(3,1),

    PRIMARY KEY (id),

    FOREIGN KEY (species)
        REFERENCES species(name),

    FOREIGN KEY (team)
        REFERENCES teams(id)
        ON DELETE SET NULL
);


-- welke wedstrijden heeft team X gewonnen als thuis_team
-- wat was de uitslag van wedstrijd 23
INSERT INTO players (
    name, species, team, position,
    age, strength, speed, stamina,
    matches_played, goals, tackles,
    yellow_cards, red_cards, rating
) VALUES
('Goruk', 'Orc', 1, 'Striker', 27, 92, 61, 84, 24, 18, 5, 3, 0, 8.7),
('Thrakka', 'Orc', 1, 'Defender', 31, 96, 40, 89, 28, 2, 41, 5, 1, 7.9),
('Mugrol', 'Orc', 2, 'Midfielder', 25, 88, 66, 81, 22, 7, 20, 2, 0, 8.1),
('Brug', 'Orc', 2, 'Goalkeeper', 29, 85, 35, 92, 30, 0, 3, 1, 0, 7.8),
('Snaga', 'Orc', 1, 'Winger', 21, 80, 79, 73, 19, 9, 11, 2, 0, 8.0),
('Rokhan', 'Orc', 2, 'Striker', 26, 91, 58, 85, 26, 16, 8, 4, 0, 8.5),
('Durok', 'Orc', 1, 'Defender', 33, 97, 39, 90, 31, 1, 46, 6, 1, 7.7),
('Maknar', 'Orc', 2, 'Midfielder', 24, 86, 70, 80, 20, 6, 18, 3, 0, 7.9),
('Grishnak', 'Orc', 1, 'Winger', 23, 78, 82, 76, 21, 10, 12, 1, 0, 8.2),
('Uzgul', 'Orc', 2, 'Defender', 30, 94, 44, 88, 29, 2, 38, 5, 0, 7.8),

('Legolas', 'Elf', 3, 'Winger', 2931, 72, 99, 95, 32, 21, 9, 0, 0, 9.8),
('Elrion', 'Elf', 3, 'Midfielder', 850, 68, 92, 91, 30, 11, 18, 1, 0, 9.0),
('Faelar', 'Elf', 3, 'Striker', 430, 74, 97, 88, 27, 19, 7, 0, 0, 9.3),
('Sylvar', 'Elf', 3, 'Defender', 670, 76, 84, 90, 31, 3, 33, 2, 0, 8.7),
('Aerith', 'Elf', 3, 'Goalkeeper', 540, 65, 81, 93, 29, 0, 4, 0, 0, 8.8),
('Luthien', 'Elf', 3, 'Winger', 1200, 70, 98, 89, 28, 17, 10, 1, 0, 9.2),
('Thalion', 'Elf', 3, 'Midfielder', 760, 71, 94, 92, 30, 9, 21, 1, 0, 8.9),
('Eldrin', 'Elf', 3, 'Defender', 510, 79, 82, 91, 26, 2, 36, 2, 0, 8.5),
('Caladrel', 'Elf', 3, 'Striker', 430, 73, 96, 87, 25, 18, 6, 0, 0, 9.1),
('Mythalor', 'Elf', 3, 'Winger', 980, 69, 97, 90, 29, 15, 11, 1, 0, 9.0),

('Krik', 'Kobold', 2, 'Midfielder', 18, 42, 88, 66, 17, 4, 13, 2, 0, 7.2),
('Snik', 'Kobold', 2, 'Winger', 20, 39, 91, 63, 16, 6, 9, 1, 0, 7.4),
('Tiktik', 'Kobold', 1, 'Striker', 19, 45, 86, 67, 18, 8, 5, 1, 0, 7.6),
('Razzik', 'Kobold', 2, 'Defender', 24, 51, 74, 70, 21, 1, 22, 3, 0, 7.0),
('Viknik', 'Kobold', 1, 'Goalkeeper', 26, 47, 61, 75, 23, 0, 2, 1, 0, 7.1),
('Skrit', 'Kobold', 2, 'Midfielder', 22, 44, 87, 68, 19, 5, 15, 2, 0, 7.3),
('Nibzik', 'Kobold', 1, 'Winger', 21, 41, 90, 64, 20, 7, 8, 1, 0, 7.5),
('Drik', 'Kobold', 2, 'Defender', 25, 53, 72, 71, 22, 1, 24, 4, 0, 6.9),
('Zrikka', 'Kobold', 1, 'Striker', 20, 46, 85, 69, 18, 9, 4, 1, 0, 7.7),
('Kliklak', 'Kobold', 2, 'Midfielder', 23, 43, 84, 70, 21, 4, 17, 2, 0, 7.2),

('Thorin', 'Dwarf', 2, 'Defender', 195, 93, 48, 94, 31, 3, 44, 5, 0, 8.6),
('Balin', 'Dwarf', 2, 'Midfielder', 178, 87, 55, 91, 29, 8, 27, 3, 0, 8.3),
('Dwalin', 'Dwarf', 1, 'Defender', 169, 95, 46, 95, 32, 2, 48, 6, 1, 8.5),
('Gimli', 'Dwarf', 3, 'Striker', 140, 90, 57, 89, 28, 14, 12, 4, 0, 8.4),
('Ori', 'Dwarf', 4, 'Winger', 120, 76, 68, 83, 24, 9, 10, 2, 0, 7.9),
('Nori', 'Dwarf', 4, 'Midfielder', 130, 81, 63, 86, 25, 6, 20, 2, 0, 8.0),
('Bifur', 'Dwarf', 2, 'Goalkeeper', 160, 88, 42, 93, 30, 0, 4, 1, 0, 8.2),
('Bofur', 'Dwarf', 4, 'Striker', 150, 85, 61, 87, 27, 13, 9, 3, 0, 8.1),
('Bombur', 'Dwarf', 4, 'Defender', 172, 98, 28, 96, 29, 1, 39, 5, 0, 7.8),
('Fundin', 'Dwarf', 1, 'Midfielder', 145, 84, 59, 88, 26, 7, 23, 2, 0, 8.0),

('Bilbo', 'Hobbit', 4, 'Midfielder', 111, 41, 79, 86, 23, 5, 18, 1, 0, 7.9),
('Frodo', 'Hobbit', 4, 'Winger', 50, 38, 82, 84, 21, 7, 9, 0, 0, 8.1),
('Samwise', 'Hobbit', 4, 'Defender', 38, 52, 61, 90, 25, 2, 28, 2, 0, 8.0),
('Merry', 'Hobbit', 4, 'Striker', 36, 44, 77, 81, 20, 10, 7, 1, 0, 7.8),
('Pippin', 'Hobbit', 4, 'Midfielder', 35, 42, 80, 82, 19, 6, 14, 1, 0, 7.7),
('Rosie', 'Hobbit', 4, 'Winger', 33, 39, 78, 83, 18, 8, 6, 0, 0, 7.9),
('Tolman', 'Hobbit', 4, 'Goalkeeper', 48, 47, 55, 88, 24, 0, 3, 1, 0, 7.6),
('Hamfast', 'Hobbit', 4, 'Defender', 62, 54, 49, 85, 26, 1, 31, 3, 0, 7.5),
('Lobelia', 'Hobbit', 4, 'Midfielder', 58, 43, 63, 80, 22, 4, 15, 2, 0, 7.3),
('Fredegar', 'Hobbit', 4, 'Striker', 40, 46, 75, 79, 20, 9, 5, 1, 0, 7.8),

('Zogtar', 'Orc', 1, 'Striker', 28, 90, 60, 83, 23, 15, 7, 3, 0, 8.4),
('Morkar', 'Orc', 1, 'Midfielder', 27, 87, 64, 82, 24, 8, 21, 2, 0, 8.0),
('Thok', 'Orc', 2, 'Defender', 32, 95, 41, 91, 30, 2, 43, 5, 1, 7.8),
('Rugash', 'Orc', 2, 'Winger', 24, 79, 81, 74, 22, 11, 10, 2, 0, 8.1),
('Grulk', 'Orc', 1, 'Goalkeeper', 29, 86, 38, 93, 31, 0, 2, 1, 0, 7.7),

('Aelrindel', 'Elf', 3, 'Striker', 720, 75, 98, 90, 31, 22, 5, 0, 0, 9.5),
('Vaeril', 'Elf', 3, 'Midfielder', 640, 70, 95, 91, 29, 10, 20, 1, 0, 9.0),
('Sylwen', 'Elf', 3, 'Defender', 580, 77, 83, 92, 30, 3, 35, 2, 0, 8.6),
('Ithil', 'Elf', 3, 'Winger', 410, 71, 97, 88, 27, 16, 8, 0, 0, 9.1),
('Naertho', 'Elf', 3, 'Goalkeeper', 800, 66, 80, 94, 32, 0, 4, 0, 0, 8.7),

('Skrag', 'Kobold', 1, 'Striker', 19, 44, 87, 66, 17, 8, 4, 1, 0, 7.5),
('Vrix', 'Kobold', 2, 'Midfielder', 21, 42, 86, 69, 20, 5, 16, 2, 0, 7.3),
('Takka', 'Kobold', 1, 'Defender', 24, 50, 73, 72, 22, 1, 25, 3, 0, 7.0),
('Kizzik', 'Kobold', 2, 'Winger', 20, 40, 92, 63, 18, 7, 8, 1, 0, 7.6),
('Briknik', 'Kobold', 1, 'Goalkeeper', 25, 48, 60, 76, 23, 0, 3, 1, 0, 7.1),

('Durin', 'Dwarf', 2, 'Defender', 240, 96, 44, 96, 33, 2, 50, 6, 1, 8.7),
('Farin', 'Dwarf', 1, 'Midfielder', 150, 83, 60, 89, 27, 7, 22, 2, 0, 8.1),
('Kili', 'Dwarf', 4, 'Winger', 95, 78, 72, 84, 24, 10, 11, 2, 0, 8.0),
('Fili', 'Dwarf', 4, 'Striker', 97, 82, 69, 85, 25, 12, 8, 2, 0, 8.2),
('Gror', 'Dwarf', 1, 'Goalkeeper', 180, 89, 40, 94, 31, 0, 5, 1, 0, 8.3),

('Drogo', 'Hobbit', 4, 'Midfielder', 44, 40, 76, 82, 20, 5, 13, 1, 0, 7.6),
('Primula', 'Hobbit', 4, 'Winger', 42, 37, 81, 80, 19, 8, 7, 0, 0, 7.8),
('Odo', 'Hobbit', 4, 'Defender', 53, 49, 58, 86, 23, 1, 27, 2, 0, 7.4),
('Gorbadoc', 'Hobbit', 4, 'Goalkeeper', 60, 46, 54, 87, 24, 0, 2, 1, 0, 7.3),
('Peony', 'Hobbit', 4, 'Striker', 37, 45, 74, 81, 21, 9, 6, 1, 0, 7.7),

('Urzag', 'Orc', 2, 'Striker', 26, 91, 57, 86, 27, 17, 6, 4, 0, 8.5),
('Bagron', 'Orc', 1, 'Defender', 30, 94, 43, 89, 29, 2, 40, 5, 0, 7.9),
('Krothu', 'Orc', 2, 'Midfielder', 25, 85, 68, 80, 22, 7, 19, 2, 0, 8.0),
('Nagduk', 'Orc', 1, 'Winger', 22, 77, 83, 75, 20, 10, 9, 1, 0, 8.1),
('Vorgrak', 'Orc', 2, 'Goalkeeper', 31, 84, 37, 92, 30, 0, 3, 1, 0, 7.6),

('Celemir', 'Elf', 3, 'Striker', 560, 74, 96, 89, 28, 20, 6, 0, 0, 9.2),
('Aranel', 'Elf', 3, 'Midfielder', 700, 69, 93, 92, 30, 11, 19, 1, 0, 9.0),
('Finrod', 'Elf', 3, 'Defender', 810, 78, 82, 93, 31, 3, 37, 2, 0, 8.7),
('Galathil', 'Elf', 3, 'Winger', 470, 72, 98, 87, 26, 18, 9, 0, 0, 9.3),
('Erevan', 'Elf', 3, 'Goalkeeper', 920, 67, 79, 95, 33, 0, 4, 0, 0, 8.8),

('Rikkit', 'Kobold', 1, 'Striker', 18, 43, 88, 65, 17, 7, 4, 1, 0, 7.4),
('Sniv', 'Kobold', 2, 'Midfielder', 22, 41, 85, 68, 19, 5, 14, 2, 0, 7.2),
('Triz', 'Kobold', 1, 'Defender', 24, 52, 71, 72, 21, 1, 23, 3, 0, 7.0),
('Klak', 'Kobold', 2, 'Winger', 20, 39, 90, 64, 18, 6, 8, 1, 0, 7.5),
('Vrakka', 'Kobold', 1, 'Goalkeeper', 25, 47, 59, 77, 22, 0, 3, 1, 0, 7.1),

('Dain', 'Dwarf', 2, 'Defender', 210, 97, 43, 97, 34, 2, 52, 6, 1, 8.8),
('Thrain', 'Dwarf', 1, 'Midfielder', 190, 85, 58, 90, 28, 8, 24, 2, 0, 8.2),
('Dis', 'Dwarf', 4, 'Winger', 120, 77, 70, 85, 24, 10, 10, 1, 0, 8.0),
('Frerin', 'Dwarf', 4, 'Striker', 115, 83, 67, 86, 25, 13, 7, 2, 0, 8.3),
('Narvi', 'Dwarf', 1, 'Goalkeeper', 175, 88, 41, 95, 31, 0, 5, 1, 0, 8.4),

('Daisy', 'Hobbit', 4, 'Midfielder', 39, 41, 77, 83, 20, 5, 14, 1, 0, 7.7),
('Marigold', 'Hobbit', 4, 'Winger', 34, 38, 82, 81, 18, 8, 6, 0, 0, 7.9),
('Rufus', 'Hobbit', 4, 'Defender', 52, 50, 57, 87, 23, 1, 28, 2, 0, 7.5),
('Tobold', 'Hobbit', 4, 'Goalkeeper', 58, 46, 53, 88, 24, 0, 2, 1, 0, 7.4),
('Hilda', 'Hobbit', 4, 'Striker', 36, 44, 75, 80, 21, 9, 5, 1, 0, 7.8);

INSERT INTO games (
    home_team,
    away_team,
    home_team_score,
    away_team_score,
    date_played
) VALUES
(1, 2, 3, 1, '2025-01-03'),
(3, 4, 2, 2, '2025-01-05'),
(2, 3, 1, 4, '2025-01-07'),
(4, 1, 0, 5, '2025-01-09'),
(1, 3, 2, 2, '2025-01-11'),
(2, 4, 3, 0, '2025-01-13'),
(3, 1, 1, 2, '2025-01-15'),
(4, 2, 2, 3, '2025-01-17'),
(1, 4, 4, 1, '2025-01-19'),
(2, 1, 2, 2, '2025-01-21'),

(3, 2, 5, 1, '2025-01-23'),
(4, 3, 1, 3, '2025-01-25'),
(1, 2, 2, 0, '2025-01-27'),
(3, 4, 4, 2, '2025-01-29'),
(2, 3, 2, 3, '2025-01-31'),
(4, 1, 1, 4, '2025-02-02'),
(1, 3, 3, 3, '2025-02-04'),
(2, 4, 1, 1, '2025-02-06'),
(3, 1, 0, 2, '2025-02-08'),
(4, 2, 2, 5, '2025-02-10'),

(1, 4, 6, 2, '2025-02-12'),
(2, 1, 1, 3, '2025-02-14'),
(3, 2, 2, 0, '2025-02-16'),
(4, 3, 0, 1, '2025-02-18'),
(1, 2, 5, 3, '2025-02-20'),
(3, 4, 3, 1, '2025-02-22'),
(2, 3, 0, 2, '2025-02-24'),
(4, 1, 1, 5, '2025-02-26'),
(1, 3, 2, 1, '2025-02-28'),
(2, 4, 4, 2, '2025-03-02'),

(3, 1, 1, 1, '2025-03-04'),
(4, 2, 3, 4, '2025-03-06'),
(1, 4, 4, 0, '2025-03-08'),
(2, 1, 2, 5, '2025-03-10'),
(3, 2, 3, 2, '2025-03-12'),
(4, 3, 1, 2, '2025-03-14'),
(1, 2, 3, 3, '2025-03-16'),
(3, 4, 2, 0, '2025-03-18'),
(2, 3, 1, 2, '2025-03-20'),
(4, 1, 0, 4, '2025-03-22');
