CREATE DATABASE ESportsManagement;
USE ESportsManagement;

CREATE TABLE Team (
    Team_id INT PRIMARY KEY AUTO_INCREMENT,
    Team_Name VARCHAR(50) NOT NULL,
    Nation VARCHAR(20) NOT NULL,
    Team_owner VARCHAR(20) 
);

CREATE TABLE Player (
    Player_id INT PRIMARY KEY AUTO_INCREMENT,
    Player_Name VARCHAR(50) NOT NULL,
    Team_id INT,
    Lane_id VARCHAR(50) NOT NULL,
    Salary VARCHAR(255) NOT NULL,
    FOREIGN KEY (Team_id) REFERENCES Team(Team_id)
);

CREATE TABLE Matchs (
    Match_id INT PRIMARY KEY AUTO_INCREMENT,
    Match_Date DATE NOT NULL,
    Team1_id INT,
    Team2_id INT,
    FOREIGN KEY (Team1_id) REFERENCES Team(Team_id),
    FOREIGN KEY (Team2_id) REFERENCES Team(Team_id)
);

CREATE TABLE Match_Statistic (
    Stat_id INT PRIMARY KEY AUTO_INCREMENT,
    Match_id INT,
    Player_id INT,
    Score INT,
    FOREIGN KEY (Match_id) REFERENCES Matchs(Match_id),
    FOREIGN KEY (Player_id) REFERENCES Player(Player_id)
);

ALTER TABLE Matchs
ADD prize DECIMAL(15,2);

ALTER TABLE Team
CHANGE Nation Areas VARCHAR(20);

DROP TABLE Match_Statistic;

INSERT INTO Team VALUE 
('STT1','T1','Korea','Tom'),
('STT2','GEN','Korea','Jerry'),
('STT3','AL','China','Oggy'),
('STT4','GAM','VietNam'),
('STT5','HLE','Indonesia');

INSERT INTO Player VALUE 
('STT1','Faker','T1','MID','2000000'),
('STT2','Chovy','GEN','MID','1500000'),
('STT3','Capbibara','AL','Jungler','5000000'),
('STT4','Levi','GAM','Jungler','1800000'),
('STT5','Zues','HLE','Top','1500000');

UPDATE Player 
SET Salary = Salary + Salary * 0.2
WHERE Lane = Jungler






