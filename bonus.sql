--afficher chaque livraison avec le nom du livreur responsable en utilisant une jointure.

select L.*, c.name
from deliveries as L
inner join couriers as c
on L.courier_id = c.id;

--afficher tous les livreurs avec le nombre de livraisons associées, y compris ceux qui n''ont effectué aucune livraison;

SELECT C.name, COUNT(D.courier_id) FROM couriers AS C
    LEFT JOIN deliveries AS D
           ON C.id = D.courier_id
                         GROUP BY C.name;

--identifier les livreurs qui n''ont encore effectué aucune livraison:

select c.* from couriers as c
    left join deliveries as d
        on d.courier_id = c.id
           where d.courier_id is NULL;

--calculer le montant total des livraisons pour chaque livreur;

select c.name , SUM(d.amount) from  couriers as c
left join deliveries as d
on c.id = d.courier_id
group by c.name;

--calculer le nombre de livraisons effectuées par chaque livreur;

SELECT C.name , COUNT(D.courier_id) FROM couriers AS C
LEFT JOIN deliveries AS D
ON C.id = D.courier_id
    WHERE D.status = 'delivered'
GROUP BY C.name;

--identifier les livreurs dont le montant total des livraisons dépasse 5 000 DH;

SELECT C.*, SUM(amount) AS T FROM couriers AS C
INNER JOIN deliveries AS D
ON C.id = D.courier_id
GROUP BY C.name
HAVING T > 5000;

--identifier le mois pendant lequel le montant total des livraisons était le plus élevé;

SELECT MONTH(deliveries.delivery_date), SUM(deliveries.amount) AS T
FROM deliveries
GROUP BY MONTH(deliveries.delivery_date)
HAVING T = (select MAX(SOMME)
            FROM (SELECT SUM(amount) AS SOMME
                  FROM deliveries
                  GROUP BY MONTH(delivery_date)) AS TOTALS
                  );

--afficher les livraisons dont le montant est supérieur à la moyenne des livraisons;

SELECT * FROM  deliveries
where amount > (select avg(deliveries.amount)
                from deliveries);

--comparer le montant total des livraisons entre deux mois différents;

SELECT MONTH(deliveries.delivery_date) AS MOINS,
       SUM(deliveries.amount) AS  MONTEMT
FROM deliveries
WHERE MONTH(delivery_date) IN ("09", "11")
GROUP BY MONTH(delivery_date)
