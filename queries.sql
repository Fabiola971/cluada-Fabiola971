--Question  1:
SELECT e.nom, s.nom FROM employe e JOIN service s ON e.service_id = s.id ORDER BY e.nom;

SELECT e.nom, s.nom FROM employe e JOIN service s ON e.service_id = s.id ORDER BY s.nom;

--Question 2
SELECT s.nom, COUNT(e.nom) FROM employe e JOIN service s ON e.service_id = s.id GROUP BY s.nom;
         nom         | count 
---------------------+-------
 Comptabilité        |     3
 Data                |     6
 Conseil             |    12
 Commercial          |     5
 Direction           |     2
 IT                  |     4
 Ressources Humaines |     3
(7 rows)

--Question 3
SELECT SUM(prix_centimes)* 10 AS chiffreAffaires_Euros FROM transaction_cafe;
 chiffreaffaires_euros 
-----------------------
                904600

--Question 4
