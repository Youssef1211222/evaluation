-- 1. Lister tous les clients.
SELECT * FROM clients;

-- 2. Lister les commandes d'au moins 100 MAD par montant décroissant.

SELECT * FROM commandes
WHERE montant_total > 200
ORDER BY montant_total DESC;

-- 3. Lister les clients qui ont une carte de fidélité.

SELECT nom,prenom,numero 
FROM clients
INNER JOIN cartes_fidelite
ON cartes_fidelite.clients_id = clients.id;

-- 4. Compter les commandes de chaque client, y compris les clients sans commande.

SELECT nom, prenom, COUNT(*) AS nombre_de_commandes
FROM clients
LEFT JOIN commandes
ON commandes.client_id = clients.id
GROUP BY nom,prenom;


-- 5. Calculer le montant total des commandes.
SELECT 
sum(montant_total)
FROM commandes;



-- 6. Trouver le montant de la commande la plus chère.

SELECT MAX(montant_total)
FROM commandes;


-- 7. Lister les clients ayant au moins deux commandes par nombre de commandes décroissant.


-- 8a. Insérer une commande de 120 MAD pour un client existant.
INSERT INTO commandes (id,date_de_commande, montant_total,)
-- 8b. Modifier le montant de cette commande à 150 MAD.

-- 8c. Supprimer cette même commande.
