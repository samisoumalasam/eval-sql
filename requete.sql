--1. Afficher tous les athlètes avec leur nom, l'épreuve et leur note finale
SELECT athlete.nom, e.nom, n.valeur AS note_epreuve FROM athlete
INNER JOIN run r ON athlete.id_athlete = r.id_athlete
INNER JOIN note n ON r.id_run = n.id_run
INNER JOIN epreuve e ON r.id_epreuve = e.id_epreuve;

--2. Afficher tous les sportifs ayant participé à au moins 2 épreuves, Afficher en une colonne nom, prénom
SELECT
    a.nom,
    a.prenom
FROM athlete a
JOIN participation p ON p.id_athlete = a.id_athlete
GROUP BY a.id_athlete, a.nom, a.prenom
HAVING COUNT(p.id_epreuve) >= 2;

--3. Afficher le nom et le pays des athlètes qui n'ont pas pu participer a la run mais qui était bien prévu dans l'épreuve
SELECT
    a.nom,
    a.prenom,
    p.nom AS pays,
    e.nom AS epreuve
FROM participation pa
JOIN athlete  a ON a.id_athlete = pa.id_athlete
JOIN pays     p ON p.id_pays    = a.id_pays
JOIN epreuve  e ON e.id_epreuve = pa.id_epreuve
WHERE NOT EXISTS (
    SELECT 1
    FROM run r
    WHERE r.id_athlete = pa.id_athlete
      AND r.id_epreuve = pa.id_epreuve
);


--4. Créer une procédure stockée pour avoir le classement selon une épreuve
DELIMITER //
CREATE PROCEDURE GetClassementEpreuve(IN epreuve_id INT)
BEGIN
    SELECT
        a.nom,
        a.prenom,
        n.valeur AS note_finale
    FROM run r
    JOIN athlete a ON r.id_athlete = a.id_athlete
    JOIN note n ON r.id_run = n.id_run
    WHERE r.id_epreuve = epreuve_id
    ORDER BY n.valeur DESC;
END //
DELIMITER ;
--5. Faire un trigger pour vérifier que la note soit entre 0 et 100
DELIMITER //
CREATE TRIGGER CheckNoteBeforeInsert
BEFORE INSERT ON note
FOR EACH ROW
BEGIN
    IF NEW.valeur < 0 OR NEW.valeur > 100 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La note doit être entre 0 et 100.';
    END IF;
END //
DELIMITER ;

--Bonus : amélioration possible de la base
-- Dans cette base de données il n'y a pas de genre attribué aux athlètes, alors que dans les épreuves aux JO, les épreuves sont séparés en fonction du genre
-- Plus de discipline dans les épreuves.