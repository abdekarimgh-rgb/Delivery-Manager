-- 1: SQL — Création de la base de données:
--=============================================
CREATE DATABASE delivery_service;
show databases;
use delivery_service;

CREATE TABLE couriers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    phone INT NOT NULL,
    vehicle_type ENUM('motorcycle', 'car') NOT NULL,
    description TEXT
);

ALTER TABLE  couriers
MODIFY name VARCHAR(100) NOT NULL UNIQUE ;

describe couriers;

CREATE TABLE deliveries (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_reference VARCHAR(50) NOT NULL,
    description TEXT NOT NULL,
    amount DECIMAL(10,2) NOT NULL CHECK (amount > 0),
    status ENUM('pending', 'delivered') NOT NULL,
    delivery_date DATE NOT NULL,
    courier_id INT NOT NULL,
    FOREIGN KEY (courier_id) REFERENCES couriers(id)
);


--1 : SQL — Insertion et manipulation des données:
--=======================================================
--insérer au minimum 6 livreurs dans la table couriers.

INSERT INTO couriers (name, phone, vehicle_type, description)
VALUES ('Ahmed Benali', '0612345678', 'motorcycle', 'Livreur à Casablanca'),
('Youssef Amrani', '0623456789', 'car', 'Livreur à Rabat'),
('Omar Idrissi', '0634567890', 'motorcycle', 'Livreur expérimenté'),
('Hamza Alaoui', '0645678901', 'car', 'Livreur à Marrakech'),
('Mehdi Tazi', '0656789012', 'motorcycle', 'Disponible à Agadir'),
('Anas Fassi', '0667890123', 'car', 'Livreur à Tanger');

select * from couriers;

--2 :insérer au minimum 30 livraisons dans la table deliveries.
--============================================================

INSERT INTO deliveries (order_reference, description, amount, status, delivery_date, courier_id )
VALUES ('CMD-001', 'Livraison de vêtements', 250.00, 'delivered', '2026-10-01', 1),
('CMD-002', 'Livraison ordinateur', 1200.00, 'pending', '2026-10-03', 2),
('CMD-003', 'Livraison documents', 80.00, 'delivered', '2026-10-05', 3),
('CMD-004', 'Livraison téléphone', 1800.00, 'delivered', '2026-10-08', 4),
('CMD-005', 'Livraison accessoires', 150.00, 'pending', '2026-10-10', 5),
('CMD-006', 'Livraison colis alimentaire', 320.00, 'delivered', '2026-10-12', 6),

('CMD-007', 'Livraison chaussures', 450.00, 'pending', '2026-10-15', 1),
('CMD-008', 'Livraison imprimante', 950.00, 'delivered', '2026-10-18', 2),
('CMD-009', 'Livraison livres', 120.00, 'delivered', '2026-10-20', 3),
('CMD-010', 'Livraison meuble', 2500.00, 'pending', '2026-10-22', 4),
('CMD-011', 'Livraison sac', 300.00, 'delivered', '2026-10-25', 5),
('CMD-012', 'Livraison matériel informatique', 1400.00, 'pending', '2026-10-28', 6),

('CMD-013', 'Livraison montre', 700.00, 'delivered', '2026-11-02', 1),
('CMD-014', 'Livraison tablette', 2200.00, 'pending', '2026-11-04', 2),
('CMD-015', 'Livraison fournitures scolaires', 180.00, 'delivered', '2026-11-06', 3),
('CMD-016', 'Livraison télévision', 3500.00, 'delivered', '2026-11-09', 4),
('CMD-017', 'Livraison produits cosmétiques', 400.00, 'pending', '2026-11-11', 5),
('CMD-018', 'Livraison casque audio', 650.00, 'delivered', '2026-11-14', 6),

('CMD-019', 'Livraison vélo', 2800.00, 'pending', '2026-11-17', 1),
('CMD-020', 'Livraison vêtements enfants', 220.00, 'delivered', '2026-11-19', 2),
('CMD-021', 'Livraison réfrigérateur', 4200.00, 'delivered', '2026-11-22', 3),
('CMD-022', 'Livraison accessoires auto', 550.00, 'pending', '2026-11-25', 4),
('CMD-023', 'Livraison produits ménagers', 190.00, 'delivered', '2026-11-27', 5),
('CMD-024', 'Livraison appareil photo', 3100.00, 'pending', '2026-11-29', 6),

('CMD-025', 'Livraison chaussures sport', 600.00, 'delivered', '2026-12-02', 1),
('CMD-026', 'Livraison ordinateur portable', 5800.00, 'pending', '2026-12-04', 2),
('CMD-027', 'Livraison documents administratifs', 90.00, 'delivered', '2026-12-06', 3),
('CMD-028', 'Livraison machine à café', 1100.00, 'pending', '2026-12-08', 4),
('CMD-029', 'Livraison parfum', 350.00, 'delivered', '2026-12-10', 5),
('CMD-030', 'Livraison écran', 1600.00, 'pending', '2026-12-12', 6);

select * from deliveries;


--répartir les livraisons sur plusieurs mois:
SELECT month(deliveries.delivery_date) AS month FROM deliveries group by month(delivery_date);

--modifier une livraison existante:
select * from deliveries where  id = 1;
UPDATE deliveries
SET delivery_date = "2027-01-02", description = "Livraison de test"
where id = 1;

-- supprimer une livraison existante:
select * from deliveries where id = 2;
DELETE FROM deliveries
where id = 2;

-- 3:SQL — Recherche et filtrage des livraisons:
--=============================================

--afficher toutes les livraisons enregistrées:
SELECT * FROM deliveries;

--afficher uniquement les livraisons en attente:
SELECT * FROM deliveries WHERE status = "pending";

--afficher uniquement les livraisons effectuées:
SELECT * FROM deliveries WHERE status = "delivered";

--rechercher les livraisons dont le montant dépasse 500 DH:
SELECT * FROM deliveries WHERE amount > 500;

--afficher les livraisons effectuées entre deux dates:
SELECT * FROM  deliveries WHERE delivery_date BETWEEN '2026-10-18' AND '2026-12-12';

--rechercher les livraisons associées à un livreur précis:
SELECT * FROM  deliveries WHERE courier_id = 1;

--rechercher les livraisons dont la description contient un mot précis:
SELECT * FROM deliveries WHERE description LIKE ("%sport%");

--afficher les livraisons triées par date ou par montant:
SELECT * FROM deliveries ORDER BY amount ASC;

--afficher les 5 livraisons ayant les montants les plus élevés:
SELECT * FROM deliveries ORDER BY amount DESC LIMIT 5;

--afficher les 10 dernières livraisons enregistrées:
SELECT * FROM deliveries ORDER BY deliveries.delivery_date DESC LIMIT 10;

--4: SQL — Calculs et statistiques sur les livraisons:
===========================================================

--calculer le montant total des livraisons:
select COUNT(*) FROM  deliveries;

--calculer le montant total des livraisons effectuées:
SELECT SUM(deliveries.amount) FROM deliveries WHERE status = "delivered";

--calculer le montant total des livraisons en attente:
SELECT SUM(deliveries.amount) FROM deliveries WHERE status = 'pending';

--calculer le nombre total de livraisons:
SELECT count(*) from deliveries;

--calculer le montant moyen des livraisons:
SELECT AVG(deliveries.amount) FROM deliveries;

--identifier la livraison ayant le montant le plus élevé:
SELECT * FROM deliveries where amount = (select max(amount) FROM deliveries);

--calculer le montant total des livraisons effectuées pendant un mois précis:
SELECT SUM(deliveries.amount) FROM deliveries WHERE MONTH(delivery_date) = 10;

-- calculer le nombre total de livraisons effectuées pendant un mois précis:
SELECT COUNT(*) FROM deliveries WHERE MONTH(delivery_date) = 10 AND  status = "delivered";