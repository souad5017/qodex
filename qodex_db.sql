CREATE TABLE categories (
  id_categorie INT AUTO_INCREMENT PRIMARY KEY,
  nom_categorie VARCHAR(50) NOT NULL
);
--@block
CREATE TABLE utilisateurs (
  id_utilisateur INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL,
  email VARCHAR(100) NOT NULL UNIQUE,
  motdepasse VARCHAR(255) NOT NULL,
  role ENUM('enseignant','etudiant') NOT NULL
);
--@block
CREATE TABLE quiz (
  id_quiz INT AUTO_INCREMENT PRIMARY KEY,
  titre_quiz VARCHAR(100) NOT NULL,
  description TEXT,
  id_categorie INT NOT NULL,
  id_enseignant INT NOT NULL,
  duree_minutes INT,
  FOREIGN KEY (id_categorie) REFERENCES categories(id_categorie),
  FOREIGN KEY (id_enseignant) REFERENCES utilisateurs(id_utilisateur)
);
--@block
CREATE TABLE questions (
  id_question INT AUTO_INCREMENT PRIMARY KEY,
  texte_question TEXT,
  reponse_correcte TEXT,
  points INT NOT NULL,
  id_quiz INT NOT NULL,
  FOREIGN KEY (id_quiz) REFERENCES quiz(id_quiz)
);
--@block
CREATE TABLE resultats (
  id_resultat INT AUTO_INCREMENT PRIMARY KEY,
  score DECIMAL(4,2) NOT NULL,
  date_passage TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  id_etudiant INT NOT NULL,
  id_quiz INT NOT NULL,
  FOREIGN KEY (id_etudiant) REFERENCES utilisateurs(id_utilisateur),
  FOREIGN KEY (id_quiz) REFERENCES quiz(id_quiz)
);

--@block

INSERT INTO categories (nom_categorie) VALUES
('Mathématiques'),
('Programmation'),
('Physique'),
('Culture Générale');



--@block
INSERT INTO utilisateurs (nom, email, motdepasse, role) VALUES
('Ahmed El Idrissi', 'ahmed@gmail.com', 'pass123', 'enseignant'),
('Sara Bennani', 'sara@gmail.com', 'pass123', 'etudiant'),
('Khalid Mansouri', 'khalid@gmail.com', 'pass123', 'etudiant'),
('Imane Fassi', 'imane@gmail.com', 'pass123', 'enseignant');

--@block
INSERT INTO quiz (titre_quiz, description, id_categorie, id_enseignant, duree_minutes) VALUES
('Quiz Algèbre', 'Questions sur les équations et matrices', 1, 1, 30),
('Quiz JavaScript', 'Test de base en JS', 2, 4, 25),
('Quiz Physique Générale', 'Forces, mouvement et énergie', 3, 1, 20);

--@block

INSERT INTO questions (texte_question, reponse_correcte, points, id_quiz) VALUES
('Combien vaut 2 + 2 ?', '4', 2, 1),
('Quelle méthode permet de convertir un nombre en string en JS ?', 'toString()', 3, 2),
('Quelle est la formule de la force ?', 'F = m * a', 5, 3),
('Résoudre: 3x + 9 = 0', 'x = -3', 4, 1),
('Quel mot-clé déclare une variable constante en JS ?', 'const', 2, 2);

--@block
INSERT INTO resultats (score, id_etudiant, id_quiz) VALUES
(12.50, 2, 1),
(15.00, 3, 2),
(9.75, 2, 3),
(18.00, 3, 1);

--@block 
SELECT * FROM questions

--@block
SELECT * FROM resultats;

--@block

INSERT INTO quiz(titre_quiz , description , id_categorie , id_enseignant , duree_minutes)
VALUES ('HTML & CSS Débutant', 'Évaluation sur les bases du web', 2, 1, 15);

--@block
UPDATE quiz set duree_minutes = 45 WHERE id_quiz = 1;

--@block
SELECT * FROM utilisateurs

--@block
SELECT nom, email FROM utilisateurs;

--@block
SELECT * FROM quiz

--@block
SELECT titre_quiz FROM quiz;

--@block
SELECT * FROM categories

--@block 
SELECT * FROM utilisateurs
 WHERE role = 'enseignant'

--@block
SELECT * FROM  utilisateurs 
WHERE role = 'etudiant'

--@block
SELECT * FROM quiz
WHERE duree_minutes > 30

--@block
SELECT * FROM quiz
WHERE duree_minutes <= 45;

--@block 
SELECT * FROM questions
WHERE points > 5 

--@block
SELECT * FROM quiz
WHERE duree_minutes BETWEEN 20 AND 40 

--@block
SELECT * FROM resultats
WHERE score >= 60

--@block
SELECT * FROM resultats
WHERE score < 50

--@block
SELECT * FROM questions
WHERE points BETWEEN 5 AND 15

--@block 
SELECT * FROM quiz
WHERE id_enseignant = 1;

--@block
SELECT * FROM quiz
ORDER BY duree_minutes ASC;

--@block
SELECT * FROM resultats
ORDER BY score DESC;

--@block 
SELECT * FROM resultats
ORDER BY score DESC
LIMIT 5;

--@block
SELECT * FROM questions
ORDER BY points ASC

--@block
SELECT * FROM resultats
ORDER BY date_passage DESC
LIMIT 3;

--@block
SELECT quiz.titre_quiz, categories.nom_categorie
FROM quiz 
JOIN categories ON quiz.id_categorie = categories.id_categorie;
