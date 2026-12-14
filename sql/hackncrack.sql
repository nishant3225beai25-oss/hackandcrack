CREATE DATABASE IF NOT EXISTS hackncrack;
USE hackncrack;

CREATE TABLE IF NOT EXISTS players (
    codename VARCHAR(15) PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    level INT NOT NULL DEFAULT 1,
    xp INT NOT NULL DEFAULT 0,
    total_score INT NOT NULL DEFAULT 0,
    best_score INT NOT NULL DEFAULT 0,
    games_played INT NOT NULL DEFAULT 0,
    missions_completed INT NOT NULL DEFAULT 0
);

CREATE TABLE IF NOT EXISTS scores (
    score_id INT PRIMARY KEY AUTO_INCREMENT,
    codename VARCHAR(15) NOT NULL,
    points INT NOT NULL,
    accuracy INT NOT NULL,
    time_remaining INT NOT NULL,
    game_type VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (codename) REFERENCES players(codename) ON DELETE CASCADE
);
