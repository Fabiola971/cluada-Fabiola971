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
SELECT SUM(prix_centimes)/ 100 AS chiffreAffaires_Euros FROM transaction_cafe;
chiffreaffaires_euros 
-----------------------
                   904

--Question 4
SELECT boisson, COUNT(boisson) FROM transaction_cafe GROUP BY boisson ORDER BY COUNT(boisson) DESC;
  boisson   | count 
------------+-------
 espresso   |   431
 chocolat   |   418
 allonge    |   411
 cappuccino |   400
 the        |   396
 -- La boisson la plus poulaire chez ADAKOR est l'expresso.

 --Question 5
 SELECT e.nom, e.prenom, SUM(prix_centimes) / 100  AS total_euros  FROM employe e JOIN transaction_cafe t ON e.id = t.employe_id GROUP BY e.nom, e.prenom ORDER BY total_euros DESC;
    nom    |  prenom  | total_euros 
-----------+----------+-------------
 Petit     | Marc     |         143
 Weber     | Julien   |          28
 Diallo    | Aïssatou |          27
 Delcourt  | Anne     |          27
 Dubois    | Elise    |          26
 Blanchard | Nicolas  |          24
 Leroy     | Antoine  |          24
 Da Silva  | Ines     |          24
 Bouaziz   | Yanis    |          23
 Vidal     | Margaux  |          23
 Garnier   | Thomas   |          23
 Kowalski  | Eva      |          23
 Perrin    | Sophie   |          23

-- Question 6
SELECT e.id, e.nom, e.prenom, COUNT(DISTINCT horodatage::date), COUNT(boisson) FROM employe e JOIN transaction_cafe t ON e.id = t.employe_id GROUP BY e.id, e.nom, e.prenom HAVING COUNT(boisson) * 1.0 / COUNT(DISTINCT horodatage::date) > 4;

-- Question 7
SELECT e.id, e.nom, e.prenom, EXTRACT(HOUR FROM t.horodatage) AS heure, t.boisson, COUNT(*)  FROM employe e JOIN transaction_cafe t ON e.id = t.employe_id WHERE t.employe_id = 3 GROUP BY e.id, e.nom, e.prenom, heure, t.boisson ORDER BY heure, t.boisson;

-- Question 8
SELECT * FROM badgeage WHERE horodatage::time > '21:00' ORDER BY horodatage::date ASC;

-- Question 9
SELECT e.id, e.nom, b.sens,b.porte, b.horodatage::date FROM badgeage b JOIN employe e ON b.employe_id = e.id  WHERE horodatage::time > '21:00' AND b.sens = 'entree' ORDER BY horodatage::date;

-- Question 10