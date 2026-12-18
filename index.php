<?php
    $order_reference = $_POST['order_reference'] ?? "";
    $description = $_POST['description'] ?? "";
    $amount = $_POST['amount'] ?? "";
    $delivery_date = $_POST['delivery_date'] ?? "";
    $status = $_POST['status'] ?? "";
    $courier_id = $_POST['courier_id'] ?? "";

    $errers = [];

        if(empty($order_reference)){
            $errers['order_reference'] = "mail obligatoire<br>";
        }

        if(empty($description)){
            $errers['description'] = "ecrire une description<br>";
        }

        if(empty($amount)){
            $errers['amount'] =  "entre un montant<br>";
        }

        if(empty($delivery_date)){
            $errers['delivery_date'] =  "entre la date de livraison<br>";
        }

        if(empty($status)){
            $errers['status'] = "choisir une status<br>";
        }

        if(empty($courier_id)){
            $errers['courier_id'] = "choisir in livreur<br>";
        }


        foreach($errers as $errer){
            echo $errer . '<br>';
        }

    // echo $order_reference;
    // echo '<br>';
    // echo $description;
    // echo '<br>';
    // echo $amount;
    // echo '<br>';
    // echo $delivery_date;
    // echo "<br>";
    // echo $status;
    // echo '<br>';
    // echo $courier_id;

    $host = "127.0.0.1";
    $port = "3307";
    $dbname = "delivery_service";
    $charset = "utf8mb4";

    $user = 'dev';
    $pass = "dev_secret_123";
 
 try {
    $db = new PDO ("mysql:host=$host;port=$port;dbname=$dbname;charset=$charset", $user, $pass);

    $sql = "INSERT INTO deliveries (order_reference, description, amount, delivery_date, status, courier_id)
    VALUES (?, ?, ?, ?, ?, ?)";

    $stmt = $db->prepare($sql);

    $stmt->execute([
        $order_reference,
        $description,
        $amount,
        $delivery_date,
        $status,
        $courier_id
        ]);

    echo "connexion reussie";
    } catch (PDOException $error) {

        echo "Error:" . $error ->getMessage();
    }

?>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Delivery Manager - Nouvelle livraison</title>
    <link rel="stylesheet" href="style.css">
    
</head>

<body>

    <main class="container">

        <header class="header">
            <h1>Nouvelle livraison</h1>
            <p>Remplissez les informations pour enregistrer une livraison.</p>
        </header>

        <form id="deliveryForm" action="index.php" method="post" onsubmit="confirm('Êtes-vous sûr de vouloir ajouter cette livraison ?')">

            <div class="form-group">
                <label for="order_reference">
                    Référence de la commande *
                </label>
                <input
                    type="text"
                    id="order_reference"
                    name="order_reference"
                    placeholder="Ex : CMD-001"
                >
                
<?php  if(empty($order_reference)){ ?>
        <p>mail obligatoire</p>
<?php } ?>
 
            </div>

            <div class="form-group">
                <label for="description">
                    Description de la commande *
                </label>
                <textarea
                    id="description"
                    name="description"
                    placeholder="Décrivez la commande..."
                    required
                ></textarea>
            </div>

            <div class="row">

                <div class="form-group">
                    <label for="amount">Montant (DH) *</label>
                    <input
                        type="number"
                        id="amount"
                        name="amount"
                        placeholder="Ex : 250.00"
                        min="0.01"
                        step="0.01"
                        required
                    >
                </div>

                <div class="form-group">
                    <label for="delivery_date">
                        Date de livraison *
                    </label>
                    <input
                        type="date"
                        id="delivery_date"
                        name="delivery_date"
                        required
                    >
                </div>

            </div>

            <div class="form-group">
                <label for="status">Statut de la livraison *</label>
                <select id="status" name="status" required>
                    <option value="">Choisir un statut</option>
                    <option value="pending">Pending</option>
                    <option value="delivered">Delivered</option>
                </select>
            </div>

            <div class="form-group">
                <label for="courier_id">Livreur *</label>
                <select id="courier_id" name="courier_id" required>
                    <option value="">Sélectionner un livreur</option>
                    <option value="1">Ahmed Benali</option>
                    <option value="2">Youssef Amrani</option>
                    <option value="4">Omar Idrissi</option>
                    <option value="4">Hamza Alaoui</option>
                    <option value="5">Mehdi Tazi</option>
                    <option value="6">Anas Fassi</option>
                </select>
            </div>

            <button type="submit">Ajouter la livraison</button>

            <div id="message" role="status"></div>

        </form>

    </main>

</body>
</html>
