--Question  1:
SELECT e.nom, s.nom FROM employe e JOIN service s ON e.service_id = s.id ORDER BY e.nom;

SELECT e.nom, s.nom FROM employe e JOIN service s ON e.service_id = s.id ORDER BY s.nom;