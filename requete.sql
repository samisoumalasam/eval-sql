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