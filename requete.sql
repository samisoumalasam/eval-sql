--1. Afficher tous les athlètes avec leur nom, l'épreuve et leur note finale
SELECT athlete.nom, e.nom, n.valeur AS note_epreuve FROM athlete
INNER JOIN run r ON athlete.id_athlete = r.id_athlete
INNER JOIN note n ON r.id_run = n.id_run
INNER JOIN epreuve e ON r.id_epreuve = e.id_epreuve;

